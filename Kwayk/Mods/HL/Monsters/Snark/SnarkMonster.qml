// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../js/helpers.js" as Helpers
import "../../js/contents.js" as Contents

WalkingMonster {
    id: root

    readonly property alias ragdoll: ragdoll
    readonly property alias sight: sight

    property var thrower: null
    property bool passing: thrower
    property real burstFinished: 0
    property real squeakAt: 0
    property real swimAt: 0
    property real floorNoiseFinished: 0

    property bool hunting: false
    property bool touching: false
    property real biteFinished: 0
    property int bites: 0

    classname: "monster_snark"
    componentUrl: Qt.resolvedUrl("SnarkMonster.qml")
    side: "alienBioweapons"
    modelComponent: Assets.W_squeak {}
    health: 2
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.04, 0, -0.04)
    maxs: Qt.vector3d(0.04, 0.08, 0.04)
    view_ofs: Qt.vector3d(0, 0.01, 0)
    characterPadding: 0.005
    stepHeight: 0.02
    stepDown: 0.02
    mass: 1
    gravity: 0.5
    friction: 0.5
    die: burst
    maySleep: false

    Sound {
        id: sqkHunt1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/squeek/sqk_hunt1.wav")
    }

    Sound {
        id: sqkHunt2Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.2
        source: Qt.resolvedUrl("../../Assets/sounds/squeek/sqk_hunt2.wav")
    }

    Sound {
        id: sqkHunt3Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.2
        source: Qt.resolvedUrl("../../Assets/sounds/squeek/sqk_hunt3.wav")
    }

    Sound {
        id: sqkDeploy1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 1.2
        source: Qt.resolvedUrl("../../Assets/sounds/squeek/sqk_deploy1.wav")
    }

    Sound {
        id: sqkDie1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/squeek/sqk_die1.wav")
    }

    Sound {
        id: sqkBlast1Sound
        ent: root
        attenuationType: Defs.attnFar
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/squeek/sqk_blast1.wav")
    }

    Sound {
        id: bodysplatSound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.75
        length: 2
        source: Qt.resolvedUrl("../../Assets/sounds/common/bodysplat.wav")
    }

    Component.onCompleted: {
        burstFinished = time + 15
        squeakAt = burstFinished - M.random(0.3, 0.5)
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: SnarkRagdoll {}
    }

    Combat {
        id: combat
    }

    Sight {
        id: sight
        range: 5.12
        fov: 90
    }

    Hostile {
        id: hostile
        senses: [sight]
        forgetTime: 2

        function findTarget() {
            let best = null
            let bestDist = Infinity
            for (const ent of sight.seen) {
                if (!isEnemy(ent))
                    continue
                const dist = ent.position.minus(root.position).length()
                if (dist < bestDist) {
                    best = ent
                    bestDist = dist
                }
            }
            enemy = best
        }
    }

    Hop {
        id: hop
    }

    Connections {
        target: root.body

        function onCharacterContact(other, position, normal) {
            const into = root.velocity.dotProduct(normal) < 0
            root.letThrowerGo()
            if (into)
                root.bite(other?.userData, position)
            if (normal.y > 0.7 && root.velocity.length() < 0.3)
                root.velocity = Qt.vector3d(0, 0, 0)
            root.bounceOff(normal)
            root.makeNoise(normal)
            root.touching = true
            root.hunting = true
        }
    }

    function decide() {
        if (time >= burstFinished) {
            burst()
            return
        }
        if (squeakAt && time >= squeakAt) {
            squeakAt = 0
            sqkDie1Sound.play()
            world.addNoise(position, 2.56, 0.25)
        }
        if (!hunting)
            return
        if (!hostile.track()) {
            stopAction(hop)
            return
        }
        if (!hop.running || hop.target !== hostile.enemy)
            startAction(hop, { target: hostile.enemy })
    }

    function bite(other, point) {
        if (!other || other === root || other.classname === classname || !other.takedamage)
            return
        if (time < biteFinished)
            return
        biteFinished = time + 0.5
        bites += 1
        sqkDeploy1Sound.play()
        if (other.bleeds)
            combat.spawnBlood(point, 10, other.yellowBlood, other.bloodScale ?? 1)
        combat.t_damage(other, root, thrower ?? root, 10)
    }

    function moveStep() {
        bounced = false
        touching = false
        const flat = Qt.vector3d(velocity.x, 0, velocity.z)
        if (flat.length() > 0.01) {
            idealYaw = M.vectoyaw(flat)
            eulerRotation.y = idealYaw
        }
        updateSettings.walkStairsStepUp = Qt.vector3d(0, onGround ? stepHeight : 0, 0)
        updateSettings.stickToFloorStepDown = Qt.vector3d(0, onGround ? -stepDown : 0, 0)
        if (Contents.pointContents(position.plus(center)).inWater)
            swim()
        else
            addGravity()
        updatePosition()
    }

    function swim() {
        if (time < swimAt)
            return
        swimAt = time + 0.1
        velocity = velocity.times(0.9).plus(Qt.vector3d(0, 0.08, 0))
    }

    function makeNoise(normal) {
        if (bounced && !onGround) {
            Helpers.randomItem([sqkHunt1Sound, sqkHunt2Sound, sqkHunt3Sound]).play()
            world.addNoise(position, 2.56, 0.25)
            return
        }
        if (normal.y > 0.7 && time >= floorNoiseFinished) {
            floorNoiseFinished = time + 0.1
            world.addNoise(position, 1, 0.1)
        }
    }

    function letThrowerGo() {
        if (!passing)
            return
        passing = false
        passes = []
        thrower.passes = thrower.passes.filter(other => other !== body)
    }

    function burst() {
        if (dead || removed)
            return
        health = 0
        becomeDead()
        letThrowerGo()
        combat.spawnBlood(position.plus(center), 160, true)
        ragdoll.destroyBody()
        // a contact can arrive inside extendedUpdate: delete after it returns
        body?.destroy()
        sqkBlast1Sound.play()
        bodysplatSound.play()
        solid = false
        visible = false
        takedamage = damageNo
        th.next(subRemove, 2)
        // gone first: the blast does not meet it
        const damage = 5 + 5 * bites
        combat.t_radiusDamage({ position }, thrower ?? root, damage, damage / 40)
    }

    function gib() {
    }

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 938, fps: 16, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "fidget", index: 1, startFrame: 0, endFrame: 1875, fps: 16, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "jump", index: 2, startFrame: 0, endFrame: 1563, fps: 16, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "run", index: 3, startFrame: 0, endFrame: 178, fps: 45, numFrames: 9, linearMovement: Qt.vector3d(13.702773094177246, 0, 0), loop: true, activity: 1, actWeight: 1 }
    ]
}
