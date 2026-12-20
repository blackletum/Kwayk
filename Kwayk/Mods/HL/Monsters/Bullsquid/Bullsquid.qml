// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property int eventThrow: 6

    readonly property alias ragdoll: ragdoll
    property var alertedEnemy: null

    property bool blinking: false
    property url eyeSource
    property real idleFinished: 0

    classname: "monster_bullchicken"
    componentUrl: Qt.resolvedUrl("Bullsquid.qml")
    side: "alienPredators"
    modelComponent: Assets.Bullsquid {}
    health: 40
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 0.64, 0.32)
    view_ofs: Qt.vector3d(0, 0.28, 0)
    busy: hostile.enemy !== null

    pain: (attacker, damage) => hostile.pain(attacker, damage)

    die: () => {
        if (root.dead)
            return
        for (const child of root.data) {
            if (child instanceof Sound && child.channel === Defs.chanVoice)
                child.stop()
        }
        Helpers.randomItem([bcDie1Sound, bcDie2Sound, bcDie3Sound]).play()
        ragdoll.fall()
    }

    moveTo {
        walk: "walk"
        walkYawSpeed: 90
        run: "run"
        runYawSpeed: 90
        standYawSpeed: 90
        turnLeft: "turnleft"
        turnRight: "turnright"
    }

    Sight {
        id: sight
        range: 20.48
        fov: 78
        rangeNear: 1.2
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: "run"
        runYawSpeed: 90
        dashRange: 2.56
        dashPace: 1.25
    }

    Melee {
        id: bite
        name: "bite"
        activity: 31
        range: 0.85
        angle: 45
        yawSpeed: 90
        blows: [
            { event: 2, damage: 25 },
            {
                event: root.eventThrow, forward: 3, up: 3, playerPushOnly: true,
                shake: { amplitude: 25, frequency: 1.5, duration: 0.7, radius: 2 }
            }
        ]
        reach: 0.7
        box: Qt.vector3d(0.32, 0.36, 0.32)
        ignored: ["monster_snark", "hornet"]
        suits: enemy => enemy.health > 35

        onStruck: (hit, event) => {
            if (root.dead || root.health <= 0)
                return
            if (hit && event === root.eventThrow)
                Helpers.randomItem([bcBite2Sound, bcBite3Sound]).play()
        }
    }

    Melee {
        id: whip
        name: "whip"
        activity: 30
        range: 0.85
        angle: 45
        yawSpeed: 90
        blows: [{ event: 4, damage: 35, side: 2, up: 1 }]
        reach: 0.7
        box: Qt.vector3d(0.32, 0.36, 0.32)
        viewPunch: 20
        viewRoll: 20
        ignored: ["monster_snark", "hornet"]
        suits: enemy => enemy.health <= 35
    }

    Connections {
        target: whip

        function onRunningChanged() {
            if (!whip.running || root.dead || root.health <= 0)
                return
            Helpers.randomItem([bcAttackgrowlSound, bcAttackgrowl2Sound, bcAttackgrowl3Sound]).play()
        }
    }

    Spit {
        id: spit
        activity: 28
        range: 15.68
        minRange: 0.64
        angle: 60
        yawSpeed: 90
        sees: () => hostile.enemyVisible
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, whip, bite, spit]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: BullsquidRagdoll {}
    }

    Think {
        id: blinkThink
        running: !root.dead
    }

    Component.onCompleted: blinkThink.next(blink)

    function blink() {
        blinkThink.next(blink)
        blinking = Math.random() < 1 / 40
    }

    onSequenceEvent: (event, options) => {
        if (event === 3)
            blinking = true
    }

    onBlinkingChanged: {
        for (const obj of modelItem?.data ?? []) {
            if (obj.objectName !== "images/eye.png")
                continue
            if (!eyeSource.toString())
                eyeSource = obj.source
            obj.source = eyeSource.toString().replace(/eye\.png$/, blinking ? "eye2.png" : "eye.png")
        }
    }

    Sound {
        id: bcBite2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_bite2.wav")
    }

    Sound {
        id: bcBite3Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_bite3.wav")
    }

    Sound {
        id: bcAttackgrowlSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.2
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_attackgrowl.wav")
    }

    Sound {
        id: bcAttackgrowl2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.3
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_attackgrowl2.wav")
    }

    Sound {
        id: bcAttackgrowl3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.5
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_attackgrowl3.wav")
    }

    Sound {
        id: bcIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 1.5
        length: 4.6
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_idle1.wav")
    }

    Sound {
        id: bcIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 1.5
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_idle2.wav")
    }

    Sound {
        id: bcIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 1.5
        length: 2.2
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_idle3.wav")
    }

    Sound {
        id: bcIdle4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 1.5
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_idle4.wav")
    }

    Sound {
        id: bcIdle5Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 1.5
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_idle5.wav")
    }

    Sound {
        id: bcPain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_pain1.wav")
    }

    Sound {
        id: bcPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_pain2.wav")
    }

    Sound {
        id: bcPain3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_pain3.wav")
    }

    Sound {
        id: bcPain4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_pain4.wav")
    }

    Sound {
        id: bcDie1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 3.8
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_die1.wav")
    }

    Sound {
        id: bcDie2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.7
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_die2.wav")
    }

    Sound {
        id: bcDie3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.9
        source: Qt.resolvedUrl("../../Assets/sounds/bullchicken/bc_die3.wav")
    }

    Connections {
        target: hostile

        function onEnemyVisibleChanged() {
            if (!hostile.enemyVisible || !hostile.enemy || root.alertedEnemy === hostile.enemy)
                return
            if (root.script || root.waitsForScript || root.dead || root.health <= 0)
                return
            root.alertedEnemy = hostile.enemy
            const sound = Helpers.randomItem([bcIdle1Sound, bcIdle2Sound])
            sound.attenuationType = Defs.attnNorm
            sound.play()
        }
    }

    Connections {
        target: root

        function onHurt(attacker) {
            if (root.dead || root.health <= 0 || time < root.painFinished)
                return
            root.painFinished = time + 0.6
            root.idleFinished = time + 5 + Math.random() * 5
            Helpers.randomItem([bcPain1Sound, bcPain2Sound, bcPain3Sound, bcPain4Sound]).play()
        }
    }

    function decide() {
        spit.moving = chase.running
        hostile.decide()
        if (!script && !hostile.enemy && !waitsForScript && health > 0 && time >= idleFinished) {
            idleFinished = time + 5 + Math.random() * 5
            const sound = Helpers.randomItem([bcIdle1Sound, bcIdle2Sound, bcIdle3Sound, bcIdle4Sound, bcIdle5Sound])
            sound.attenuationType = 1.5
            sound.play()
        }
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    sequences: [
        { name: "walk", index: 0, startFrame: 0, endFrame: 4967, fps: 30, numFrames: 150, linearMovement: Qt.vector3d(255.51539611816406, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "run", index: 1, startFrame: 0, endFrame: 1200, fps: 30, numFrames: 37, linearMovement: Qt.vector3d(359.0596618652344, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "suprisedhop", index: 2, startFrame: 0, endFrame: 952, fps: 42, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 7, actWeight: 1, events: [{ frame: 11, event: 5, options: "" }] },
        { name: "flinchs", index: 3, startFrame: 0, endFrame: 233, fps: 30, numFrames: 8, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "flinchb", index: 4, startFrame: 0, endFrame: 533, fps: 30, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 27, actWeight: 1 },
        { name: "turnleft", index: 5, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 15, actWeight: 1 },
        { name: "turnright", index: 6, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 16, actWeight: 1 },
        { name: "idle", index: 7, startFrame: 0, endFrame: 5000, fps: 30, numFrames: 151, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "whip", index: 8, startFrame: 0, endFrame: 1800, fps: 30, numFrames: 55, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 23, event: 4, options: "" }] },
        { name: "bite", index: 9, startFrame: 0, endFrame: 933, fps: 30, numFrames: 29, linearMovement: Qt.vector3d(0, 0, 0), activity: 31, actWeight: 1, events: [{ frame: 7, event: 2, options: "{" }, { frame: 10, event: 6, options: "" }] },
        { name: "range", index: 10, startFrame: 0, endFrame: 1367, fps: 30, numFrames: 42, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 11, event: 1, options: "" }] },
        { name: "look", index: 11, startFrame: 0, endFrame: 5750, fps: 20, numFrames: 116, linearMovement: Qt.vector3d(0, 0, 0), activity: 46, actWeight: 1, events: [{ frame: 10, event: 3, options: "" }, { frame: 25, event: 3, options: "" }] },
        { name: "seecrab", index: 12, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 59, actWeight: 1 },
        { name: "eat", index: 13, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 35, actWeight: 1 },
        { name: "inspectdown", index: 14, startFrame: 0, endFrame: 6667, fps: 30, numFrames: 201, linearMovement: Qt.vector3d(0, 0, 0), activity: 45, actWeight: 1 },
        { name: "sniff", index: 15, startFrame: 0, endFrame: 3733, fps: 15, numFrames: 57, linearMovement: Qt.vector3d(0, 0, 0), activity: 54, actWeight: 1 },
        { name: "die", index: 16, startFrame: 0, endFrame: 667, fps: 15, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 2, event: 2002, options: "" }] },
        { name: "die1", index: 17, startFrame: 0, endFrame: 3750, fps: 20, numFrames: 76, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 12, event: 2002, options: "" }] },
        { name: "bulljump", index: 18, startFrame: 0, endFrame: 3160, fps: 25, numFrames: 80, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "draggruntidle", index: 19, startFrame: 0, endFrame: 2214, fps: 14, numFrames: 32, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "draggrunt", index: 20, startFrame: 0, endFrame: 3100, fps: 10, numFrames: 32, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1004, options: "bullchicken/bc_idle3.wav" }, { frame: 12, event: 1004, options: "bullchicken/bc_idle1.wav" }] },
        { name: "scare", index: 21, startFrame: 0, endFrame: 1100, fps: 20, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 8, event: 1004, options: "bullchicken/bc_attackgrowl3.wav" }] },
        { name: "squidfallidle", index: 22, startFrame: 0, endFrame: 3030, fps: 33, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "squidfall", index: 23, startFrame: 0, endFrame: 2031, fps: 32, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 3, event: 1008, options: "bullchicken/bc_attackgrowl2.wav" }, { frame: 33, event: 1008, options: "bullchicken/bc_attackgrowl3.wav" }, { frame: 59, event: 1003, options: "bssplat" }, { frame: 59, event: 1008, options: "debris/bustflesh2.wav" }] }
    ]
}
