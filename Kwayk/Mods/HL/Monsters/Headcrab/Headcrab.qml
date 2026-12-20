// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property alias ragdoll: ragdoll
    readonly property alias sight: sight
    readonly property alias chase: chase
    readonly property alias leap: leap
    readonly property alias hostile: hostile

    property real soundVolume: 1
    property real idleFinished: 0

    classname: "monster_headcrab"
    componentUrl: Qt.resolvedUrl("Headcrab.qml")
    side: "alienPrey"
    modelComponent: Assets.Headcrab {}
    takedamage: damageYes
    health: 10
    yellowBlood: true
    busy: hostile.enemy !== null
    mins: Qt.vector3d(-0.12, 0, -0.12)
    maxs: Qt.vector3d(0.12, 0.24, 0.12)
    view_ofs: Qt.vector3d(0, 0.2, 0)
    aimOffset: Qt.vector3d(0, 0.06, 0)

    pain: (attacker, damage) => hostile.pain(attacker, damage)

    moveTo {
        agent: world.headcrabAgent
        walk: "walk"
        walkYawSpeed: 200
        run: "run"
        runYawSpeed: 200
        standYawSpeed: 600
        turnLeft: "180_left"
        turnRight: "180_right"
    }

    Sight {
        id: sight
        range: 20
        fov: 60
        rangeNear: 1.2
    }

    Chase {
        id: chase
        agent: world.headcrabAgent
        run: "run"
        runYawSpeed: 200
    }

    Leap {
        id: leap
        activity: 28
        range: 2.56
        angle: 50
        yawSpeed: 300
        damage: 10
        ignored: ["monster_headcrab", "monster_babycrab"]
    }

    Pushed {
        id: pushedJump
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, leap]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: HeadcrabRagdoll {}
    }

    Sound {
        id: hcIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_idle1.wav")
    }

    Sound {
        id: hcIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_idle2.wav")
    }

    Sound {
        id: hcIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 4.4
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_idle3.wav")
    }

    Sound {
        id: hcPain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_pain1.wav")
    }

    Sound {
        id: hcPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_pain2.wav")
    }

    Sound {
        id: hcPain3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_pain3.wav")
    }

    Sound {
        id: hcDie1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 2.5
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_die1.wav")
    }

    Sound {
        id: hcDie2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 3.3
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_die2.wav")
    }

    Connections {
        target: root

        function onHurt(attacker) {
            if (time < root.painFinished)
                return
            root.painFinished = time + 0.6
            root.idleFinished = time + 5 + Math.random() * 5
            Helpers.randomItem([hcPain1Sound, hcPain2Sound, hcPain3Sound]).play()
        }

        function onDied(attacker) {
            Helpers.randomItem([hcDie1Sound, hcDie2Sound]).play()
        }
    }

    Sound {
        id: hcAlert1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.soundVolume
        length: 1.8
        source: Qt.resolvedUrl("../../Assets/sounds/headcrab/hc_alert1.wav")
    }

    Connections {
        target: hostile

        function onEnemyChanged() {
            if (!hostile.enemy || !root.sight.seen.includes(hostile.enemy))
                return
            if (root.script || root.waitsForScript || root.health <= 0)
                return
            hcAlert1Sound.play()
        }
    }

    function decide() {
        hostile.decide()
        if (!hostile.enemy)
            patrol()
        if (!script && !hostile.enemy && !waitsForScript && health > 0 && time >= idleFinished) {
            idleFinished = time + 5 + Math.random() * 5
            Helpers.randomItem([hcIdle1Sound, hcIdle2Sound, hcIdle3Sound]).play()
        }
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    function toss(v, pushed = false) {
        if (pushed)
            startAction(pushedJump, {}, 3)
        velocity = v
        walkVelocity = Qt.vector3d(0, 0, 0)
        onGround = false
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 15 },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle3", index: 2, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "walk", index: 3, startFrame: 0, endFrame: 1133, fps: 30, numFrames: 35, linearMovement: Qt.vector3d(10.806999206542969, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "run", index: 4, startFrame: 0, endFrame: 933, fps: 30, numFrames: 29, linearMovement: Qt.vector3d(46.854278564453125, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "angry", index: 5, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "flinch", index: 6, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "dieback", index: 7, startFrame: 0, endFrame: 1667, fps: 30, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1 },
        { name: "180_left", index: 8, startFrame: 0, endFrame: 1467, fps: 15, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 15, actWeight: 1 },
        { name: "180_right", index: 9, startFrame: 0, endFrame: 1467, fps: 15, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 16, actWeight: 1 },
        { name: "jump", index: 10, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 2, events: [{ frame: 0, event: 2, options: "" }] },
        { name: "jump_variation1", index: 11, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 0, event: 2, options: "" }] },
        { name: "jump_variation2", index: 12, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 0, event: 2, options: "" }] },
        { name: "yaw_adjustment", index: 13, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 31, actWeight: 1 },
        { name: "headcrabbed#1", index: 14, startFrame: 0, endFrame: 10000, fps: 20, numFrames: 201, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 110, event: 1003, options: "splat" }, { frame: 109, event: 1, options: "" }] },
        { name: "headcrabbed#2", index: 15, startFrame: 0, endFrame: 10000, fps: 20, numFrames: 201, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 165, event: 1, options: "" }] },
        { name: "headidle", index: 16, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "crashidle", index: 17, startFrame: 0, endFrame: 1765, fps: 34, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "crash", index: 18, startFrame: 0, endFrame: 1000, fps: 20, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "hstruggleidle", index: 19, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "hstruggle", index: 20, startFrame: 0, endFrame: 2321, fps: 28, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] }
    ]
}
