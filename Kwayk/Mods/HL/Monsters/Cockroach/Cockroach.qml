// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

WalkingMonster {
    id: root

    readonly property alias ragdoll: ragdoll

    property real standFinished: 0
    property real restFinished: 0
    property real fedFinished: 0
    property var meal: null

    classname: "monster_cockroach"
    componentUrl: Qt.resolvedUrl("Cockroach.qml")
    modelComponent: Assets.Roach {}
    health: 1
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.01, 0, -0.01)
    maxs: Qt.vector3d(0.01, 0.02, 0.01)
    characterPadding: 0.002
    stepHeight: 0.02
    stepDown: 0.02
    mass: 0.01
    die: squash

    Component.onCompleted: standFinished = time + M.random(30, 90)

    Sound {
        id: rchWalkSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/roach/rch_walk.wav")
    }

    Sound {
        id: rchDieSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        volume: 0.8
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/roach/rch_die.wav")
    }

    Sound {
        id: rchSmashSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.7
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/roach/rch_smash.wav")
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: CockroachRagdoll {}
    }

    onTouched: other => {
        if (dead || removed || other.removed || !(other.health > 0))
            return
        if (other !== player && !other.monster || other.classname === classname)
            return
        health = 0
        die(other)
    }

    // nearer than rangeNear it sees behind too
    Sight {
        id: sight
        range: 1.5
        rangeNear: 1.5
    }

    Lit {
        id: lit
    }

    Smell {
        id: smell
    }

    // the stand is also called run in the model
    Evade {
        id: evade
        agent: world.cockroachAgent
        walk: "run"
        run: "run"
        walkYawSpeed: 120
        runYawSpeed: 120
        standYawSpeed: 120

        onFinished: root.rest()
        onFailed: {
            stop()
            root.rest()
        }
    }

    MoveTo {
        id: toFood
        agent: world.cockroachAgent
        walk: "run"
        run: "run"
        walkYawSpeed: 120
        runYawSpeed: 120
        standYawSpeed: 120

        function enough() {
            const dist = goal.minus(root.position).length()
            return dist < 0.1 || root.blocked && dist < 0.5
        }

        function noPath() {
            fail("nowhere")
        }

        onFinished: root.rest()
        onFailed: {
            stop()
            root.meal = null
            root.rest()
        }
    }

    function rest() {
        restFinished = time + 1
        standFinished = time + M.random(30, 90)
    }

    function decide() {
        if (dead || removed || !onGround || !isBodyFree || time < restFinished)
            return
        if (navigationSystem.status !== NavigationSystem.Ready)
            return
        if (time >= standFinished || sight.seen.some(ent => ent.classname !== classname) || lit.active()) {
            dash()
            return
        }
        if (meal || time < fedFinished)
            return
        const food = smell.nearest()
        if (food) {
            meal = food
            startAction(toFood, { goal: food.position, motion: "WALK" })
        }
    }

    function dash() {
        if (meal) {
            meal = null
            fedFinished = time + 30
        }
        if (Math.random() < 0.1)
            rchWalkSound.play()
        startAction(evade, { from: position, distance: M.random(2.5, 5), motion: "WALK" })
    }

    function squash() {
        if (dead || removed)
            return
        health = 0
        becomeDead()
        posed = true

        if (Math.random() < 0.2)
            rchDieSound.play()
        else
            rchSmashSound.play()

        const floor = physicsSystem.castRay(position.plus(Qt.vector3d(0, 0.04, 0)),
                                            Qt.vector3d(0, -0.2, 0), Layers.World, [])
        if (floor.fraction < 1)
            world.decals.spawnBloodDecal(floor.position, floor.normal, true)

        ragdoll.destroyBody()
        // a contact can arrive inside extendedUpdate: delete after it returns
        body?.destroy()
        subRemove()
    }

    sequences: [
        { name: "run", index: 0, startFrame: 0, endFrame: 200, fps: 30, numFrames: 7, linearMovement: Qt.vector3d(23.21073341369629, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "run2", index: 1, startFrame: 0, endFrame: 3750, fps: 8, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 }
    ]
}
