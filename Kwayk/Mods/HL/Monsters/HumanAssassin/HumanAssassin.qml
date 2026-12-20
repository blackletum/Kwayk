// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property real unseenAmount: 25
    readonly property real attackTime: 3

    readonly property alias ragdoll: ragdoll
    property var lastEnemy: null
    property real lurkFinished: -1
    property real shootingSince: -1
    property real retreatTime: -1
    property string afterShot: ""
    property real stepFinished: 0

    classname: "monster_human_assassin"
    componentUrl: Qt.resolvedUrl("HumanAssassin.qml")
    side: "military"
    modelComponent: Assets.Hassassin {}
    health: 50
    takedamage: damageYes
    canOpenDoors: true
    view_ofs: Qt.vector3d(0, 0.64, 0)
    busy: hostile.enemy !== null || evade.running
    renderamt: 255
    rendermode: renderamt < 255 ? RenderMode.Texture : RenderMode.Normal

    pain: (attacker, damage) => {
        const fighting = hostile.enemy !== null
        hurt(attacker)
        if (!fighting) {
            if (attacker && !script)
                hostile.face(attacker.position)
            return
        }
        lurkFinished = -1
        if (damage >= 20 && (pistol.running || grenade.running)) {
            afterShot = ""
            stopAction(pistol)
            stopAction(grenade)
        }
    }

    moveTo {
        walk: "walk"
        walkYawSpeed: 360
        run: "run"
        runYawSpeed: 360
        standYawSpeed: 360
    }

    Component {
        id: shellComponent

        Shell {
            hull: Qt.resolvedUrl("../../Assets/models/shell/meshes/studio_0_mesh.mesh")

            Assets.Shell {}
        }
    }

    Component {
        id: grenadeComponent
        TimedGrenade {}
    }

    Connections {
        target: world

        function onPhysics() {
            const still = Math.hypot(root.wishVelocity.x, root.wishVelocity.z) < 0.01
            const unseen = hostile.enemy !== null && !root.dead && root.onGround && still
            const goal = unseen ? root.unseenAmount : 255
            if (goal < 255 && root.renderamt === 255)
                beamstart1Sound.play()
            const step = (255 - root.unseenAmount) / 0.5 * frameTime
            root.renderamt += M.bound(-step, goal - root.renderamt, step)

            if (!still && root.onGround && !root.dead && time >= root.stepFinished) {
                root.stepFinished = time + 0.2
                Helpers.randomItem([plStep1Sound, plStep2Sound, plStep3Sound, plStep4Sound]).play()
            }
        }
    }

    Sound {
        id: plStep1Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_step1.wav")
    }

    Sound {
        id: plStep2Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_step2.wav")
    }

    Sound {
        id: plStep3Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_step3.wav")
    }

    Sound {
        id: plStep4Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_step4.wav")
    }

    Sound {
        id: beamstart1Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.2
        length: 2.7
        source: Qt.resolvedUrl("../../Assets/sounds/debris/beamstart1.wav")
    }

    Sight {
        id: sight
        range: 20.48
        fov: 135
        rangeNear: 1.2
    }

    Danger {
        onSensed: data => root.flee(data)
    }

    Hearing {
        onSensed: data => root.listen(data.position)
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: "run"
        runYawSpeed: 360
    }

    Evade {
        id: evade
        agent: world.humanAgent
        walk: "walk"
        walkYawSpeed: 360
        run: "run"
        runYawSpeed: 360
        standYawSpeed: 360

        onFinished: {
            if (hostile.enemy)
                hostile.face(hostile.enemy.position)
        }
        onFailed: root.cornered()
    }

    Pistol {
        id: pistol
        activity: 28
        range: 20
        minRange: 0.65
        yawSpeed: 360
        shell: shellComponent
        sees: () => hostile.enemyVisible

        onFinished: root.shotDone()
    }

    Jump {
        id: jump
        range: 1.3
        yawSpeed: 360
        gun: pistol
        seenAt: hostile.enemySeenAt
        sees: () => hostile.enemyVisible
    }

    Toss {
        id: grenade
        minRange: 2.5
        yawSpeed: 360
        throwSequence: "grenadethrow"
        event: 2
        grenade: grenadeComponent
        fuse: duration + 1
        speed: 5
        outlet: () => root.position.plus(root.forward.times(0.35)).plus(Qt.vector3d(0, 0.3, 0))
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: HumanAssassinRagdoll {}
    }

    function decide() {
        const had = lastEnemy
        if (!hostile.track()) {
            lastEnemy = null
            lurkFinished = -1
            retreatTime = -1
            shootingSince = -1
            return
        }
        const enemy = hostile.enemy
        const fresh = enemy !== had
        lastEnemy = enemy
        if (fresh)
            lurkFinished = -1
        if (fresh || !hostile.enemyVisible)
            shootingSince = -1

        const body = channelOwners.body
        if (body === jump || body === grenade || (body === evade && evade.priority > 0))
            return
        if (jump.ready(enemy)) {
            leap()
            return
        }
        if (body === pistol || (body === evade && !fresh) || (body === moveTo && moveTo.facing))
            return
        if (body === chase && !pistol.ready(enemy))
            return

        if (retreatTime >= 0 && !fresh) {
            if (time < retreatTime)
                return
            retreatTime = -1
            if (health <= 30 && pistol.ready(enemy)) {
                afterShot = "run"
                startAction(pistol, { target: enemy })
            } else {
                run()
            }
            return
        }
        fight()
    }

    function fight() {
        const enemy = hostile.enemy
        const seen = hostile.enemyVisible
        const waited = lurkFinished
        lurkFinished = -1
        retreatTime = -1
        afterShot = ""

        if (canThrow(enemy)) {
            attack(grenade)
            return
        }
        if (seen && foundOut()) {
            shootingSince = -1
            if (pistol.ready(enemy)) {
                afterShot = "retreat"
                attack(pistol)
            } else {
                retreat()
            }
            return
        }
        if (pistol.ready(enemy)) {
            attack(pistol)
            return
        }
        if (seen) {
            if (!hostile.faces(enemy.position, 5))
                hostile.face(enemy.position)
            return
        }
        if (waited < 0) {
            lurkFinished = time + 2
            hostile.face(hostile.enemySeenAt)
        } else if (time < waited) {
            lurkFinished = waited
        } else {
            startAction(chase, { target: enemy })
        }
    }

    function canThrow(enemy) {
        return hostile.enemyVisible && enemy.onGround && grenade.ready(enemy)
    }

    function attack(action) {
        const enemy = hostile.enemy
        if (!hostile.faces(enemy.position, 5)) {
            hostile.face(enemy.position)
            return
        }
        if (startAction(action, { target: enemy }) && action === pistol && shootingSince < 0)
            shootingSince = time
    }

    function foundOut() {
        return shootingSince >= 0 && time - shootingSince > attackTime
    }

    function leap() {
        lurkFinished = -1
        retreatTime = -1
        afterShot = ""
        startAction(jump, { target: hostile.enemy }, 3)
    }

    function retreat() {
        if (!hostile.enemy || dead)
            return
        stand()
        retreatTime = time + 0.2
    }

    function run() {
        const enemy = hostile.enemy
        if (!enemy)
            return
        const across = Math.hypot(enemy.position.x - position.x, enemy.position.z - position.z)
        startAction(evade, { from: enemy.position, distance: across + 4, motion: "RUN" })
    }

    function shotDone() {
        const next = afterShot
        afterShot = ""
        if (next === "retreat")
            retreat()
        else if (next === "run")
            run()
    }

    function cornered() {
        const enemy = hostile.enemy
        if (!enemy || dead)
            return
        if (jump.ready(enemy, true))
            leap()
        else if (pistol.ready(enemy))
            startAction(pistol, { target: enemy })
    }

    function flee(threat) {
        if (evade.running)
            return
        if (dead || channelOwners.body === jump || !breakScript())
            return
        lurkFinished = -1
        retreatTime = -1
        afterShot = ""
        startAction(evade, { from: threat.position, distance: threat.radius + 0.5, motion: "RUN" }, 2)
    }

    function listen(pos) {
        if (hostile.enemy || dead || script || busy)
            return
        if (moveTo.running)
            return
        const nearest = navigationSystem.findNearestPoly(moveTo.agent, pos, Qt.vector3d(1, 1, 1))
        startAction(moveTo, { goal: nearest.ref ? nearest.position : pos, motion: "WALK" })
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    bodyParts: [
        { name: "body", models: ["body_0"] },
        { name: "weapons", models: ["weapons_0"] }
    ]

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 6000, fps: 30, numFrames: 181, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "idle3", index: 1, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "idle2", index: 2, startFrame: 0, endFrame: 1364, fps: 22, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 20 },
        { name: "run", index: 3, startFrame: 0, endFrame: 500, fps: 40, numFrames: 21, linearMovement: Qt.vector3d(241.72311401367188, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "walk", index: 4, startFrame: 0, endFrame: 2314, fps: 35, numFrames: 82, linearMovement: Qt.vector3d(110.83841705322266, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "shoot", index: 5, startFrame: 0, endFrame: 267, fps: 30, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 28, actWeight: 1, blendType: [8,  0], blendStart: [-22.5,  0], blendEnd: [45,  0], events: [{ frame: 2, event: 1, options: "" }, { frame: 2, event: 5001, options: "31" }] },
        { name: "grenadethrow", index: 6, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 29, actWeight: 1, events: [{ frame: 8, event: 2, options: "" }] },
        { name: "kick", index: 7, startFrame: 0, endFrame: 914, fps: 35, numFrames: 33, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1 },
        { name: "kickshort", index: 8, startFrame: 0, endFrame: 700, fps: 30, numFrames: 22, linearMovement: Qt.vector3d(0, 0, 0), activity: 31, actWeight: 1 },
        { name: "death_during_run", index: 9, startFrame: 0, endFrame: 3243, fps: 37, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 14, event: 2001, options: "" }] },
        { name: "die_backwards", index: 10, startFrame: 0, endFrame: 917, fps: 24, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 8, event: 2001, options: "" }] },
        { name: "die_simple", index: 11, startFrame: 0, endFrame: 2143, fps: 28, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 40, event: 2001, options: "" }] },
        { name: "jump", index: 12, startFrame: 0, endFrame: 720, fps: 25, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0), activity: 7, actWeight: 1, events: [{ frame: 5, event: 3, options: "" }] },
        { name: "fly_up", index: 13, startFrame: 0, endFrame: 440, fps: 25, numFrames: 12, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "fly_down", index: 14, startFrame: 0, endFrame: 833, fps: 30, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "fly_attack", index: 15, startFrame: 0, endFrame: 833, fps: 30, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 9, event: 1, options: "" }, { frame: 9, event: 5001, options: "31" }, { frame: 17, event: 1, options: "" }, { frame: 17, event: 5001, options: "31" }, { frame: 23, event: 1, options: "" }, { frame: 23, event: 5001, options: "31" }] },
        { name: "landfromjump", index: 16, startFrame: 0, endFrame: 833, fps: 30, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
