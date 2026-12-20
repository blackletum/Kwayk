// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property alias ragdoll: ragdoll
    readonly property alias hostile: hostile

    classname: "monster_alien_slave"
    componentUrl: Qt.resolvedUrl("AlienSlave.qml")
    side: "alienMilitary"
    canOpenDoors: true
    modelComponent: Assets.Islave {}
    health: 30
    takedamage: damageYes
    yellowBlood: true
    view_ofs: Qt.vector3d(0, 0.43, 0)
    busy: hostile.enemy !== null || evade.running

    pain: (attacker, damage) => {
        if (damage >= 20)
            stopAction(zap)
        hostile.pain(attacker, damage)
    }

    die: () => {
        if (root.dead)
            return
        for (const child of root.data) {
            if (child instanceof Sound && child.channel === Defs.chanVoice)
                child.stop()
        }
        Helpers.randomItem([slvDie1Sound, slvDie2Sound]).play()
        ragdoll.fall()
    }

    // the model names its turns the other way round
    moveTo {
        walk: "walk1"
        walkYawSpeed: 90
        run: "run1"
        runYawSpeed: 90
        standYawSpeed: 90
        turnLeft: "right"
        turnRight: "left"
    }

    Sight {
        id: sight
        range: 20.48
        fov: 134
        rangeNear: 1.2
    }

    Danger {
        id: danger
        onSensed: data => root.flee(data)
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: "run1"
        runYawSpeed: 90
    }

    Evade {
        id: evade
        agent: world.humanAgent
        walk: "walk1"
        walkYawSpeed: 90
        run: "run1"
        runYawSpeed: 90
        standYawSpeed: 90
        turnLeft: "right"
        turnRight: "left"
        onFailed: root.flinch()
    }

    Melee {
        id: melee
        activity: 30
        range: 0.64
        angle: 45
        yawSpeed: 90
        blows: [
            { event: 1, damage: 10, swing: -1 },
            { event: 1, damage: 10, swing: 1 },
            { event: 1, damage: 10, swing: -1 }
        ]
        reach: 0.7
        box: Qt.vector3d(0.32, 0.36, 0.32)
        viewPunch: 5
        viewRoll: 18
        ignored: ["monster_snark", "hornet"]

        onStruck: hit => {
            if (root.dead || root.health <= 0)
                return
            if (hit)
                Helpers.randomItem([clawStrike1Sound, clawStrike2Sound, clawStrike3Sound]).play()
            else
                Helpers.randomItem([clawMiss1Sound, clawMiss2Sound]).play()
        }
    }

    Zap {
        id: zap
        activity: 28
        range: 7.84
        minRange: 0.64
        angle: 60
        yawSpeed: 90
        seenAt: () => hostile.enemySeenAt
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, melee, zap]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: AlienSlaveRagdoll {}
        flinches: ({
            "Bip01 L Arm": activityLeftArmFlinch,
            "Bip01 L Arm1": activityLeftArmFlinch,
            "Bip01 L Arm2": activityLeftArmFlinch,
            "Bip01 L Hand": activityLeftArmFlinch,
            "Bip01 R Arm": activityRightArmFlinch,
            "Bip01 R Arm1": activityRightArmFlinch,
            "Bip01 R Arm2": activityRightArmFlinch,
            "Bip01 R Hand": activityRightArmFlinch,
            "Bip01 L Leg": activityLeftLegFlinch,
            "Bip01 L Leg1": activityLeftLegFlinch,
            "Bip01 L Foot": activityLeftLegFlinch,
            "Bip01 R Leg": activityRightLegFlinch,
            "Bip01 R Leg1": activityRightLegFlinch,
            "Bip01 R Foot": activityRightLegFlinch
        })
    }

    Sound {
        id: clawStrike1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_strike1.wav")
    }

    Sound {
        id: clawStrike2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_strike2.wav")
    }

    Sound {
        id: clawStrike3Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_strike3.wav")
    }

    Sound {
        id: clawMiss1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_miss1.wav")
    }

    Sound {
        id: clawMiss2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_miss2.wav")
    }

    Sound {
        id: slvPain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/aslave/slv_pain1.wav")
    }

    Sound {
        id: slvPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/aslave/slv_pain2.wav")
    }

    Sound {
        id: slvDie1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/aslave/slv_die1.wav")
    }

    Sound {
        id: slvDie2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.8
        source: Qt.resolvedUrl("../../Assets/sounds/aslave/slv_die2.wav")
    }

    Connections {
        target: root

        function onHurt(attacker) {
            if (root.dead || root.health <= 0 || time < root.painFinished)
                return
            root.painFinished = time + 0.6
            if (Math.random() < 1 / 3)
                Helpers.randomItem([slvPain1Sound, slvPain2Sound]).play()
        }
    }

    function flee(threat) {
        if (evade.running)
            return
        if (health <= 0 || !breakScript())
            return
        stopAction(zap)
        startAction(evade, { from: threat.position, distance: threat.radius + 0.5, motion: "RUN" }, 3)
    }

    function decide() {
        if (zap.running && hostile.enemy && melee.ready(hostile.enemy))
            stopAction(zap)
        hostile.decide()
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2133, fps: 15, numFrames: 33, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 2133, fps: 15, numFrames: 33, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 2 },
        { name: "idle3", index: 2, startFrame: 0, endFrame: 1267, fps: 15, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 8 },
        { name: "crouch", index: 3, startFrame: 0, endFrame: 1600, fps: 15, numFrames: 25, linearMovement: Qt.vector3d(0, 0, 0), activity: 17, actWeight: 1 },
        { name: "walk1", index: 4, startFrame: 0, endFrame: 2200, fps: 15, numFrames: 34, linearMovement: Qt.vector3d(59.88873291015625, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "walk2", index: 5, startFrame: 0, endFrame: 2200, fps: 15, numFrames: 34, linearMovement: Qt.vector3d(59.88873291015625, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "run1", index: 6, startFrame: 0, endFrame: 1000, fps: 25, numFrames: 26, linearMovement: Qt.vector3d(171.8856658935547, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "right", index: 7, startFrame: 0, endFrame: 1267, fps: 15, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), activity: 15, actWeight: 1 },
        { name: "left", index: 8, startFrame: 0, endFrame: 933, fps: 15, numFrames: 15, linearMovement: Qt.vector3d(0, 0, 0), activity: 16, actWeight: 1 },
        { name: "jump", index: 9, startFrame: 0, endFrame: 2933, fps: 15, numFrames: 45, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "stairsup", index: 10, startFrame: 0, endFrame: 1667, fps: 15, numFrames: 26, linearMovement: Qt.vector3d(32.47993087768555, 0, 16.195148468017578), loop: true, activity: 0, actWeight: 0 },
        { name: "attack1", index: 11, startFrame: 0, endFrame: 1455, fps: 22, numFrames: 33, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 4, events: [{ frame: 7, event: 1, options: "" }, { frame: 13, event: 1, options: "" }, { frame: 21, event: 1, options: "" }] },
        { name: "zapattack1", index: 12, startFrame: 0, endFrame: 2267, fps: 15, numFrames: 35, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 0, event: 3, options: "" }, { frame: 4, event: 3, options: "" }, { frame: 10, event: 3, options: "" }, { frame: 15, event: 3, options: "" }, { frame: 24, event: 4, options: "" }, { frame: 29, event: 5, options: "" }] },
        { name: "flinch2", index: 13, startFrame: 0, endFrame: 467, fps: 15, numFrames: 8, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "laflinch", index: 14, startFrame: 0, endFrame: 667, fps: 15, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 73, actWeight: 1 },
        { name: "raflinch", index: 15, startFrame: 0, endFrame: 667, fps: 15, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 74, actWeight: 1 },
        { name: "llflinch", index: 16, startFrame: 0, endFrame: 667, fps: 15, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 75, actWeight: 1 },
        { name: "rlflinch", index: 17, startFrame: 0, endFrame: 667, fps: 15, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 76, actWeight: 1 },
        { name: "dieheadshot", index: 18, startFrame: 0, endFrame: 1950, fps: 20, numFrames: 40, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 1 },
        { name: "diesimple", index: 19, startFrame: 0, endFrame: 950, fps: 20, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1 },
        { name: "diebackward", index: 20, startFrame: 0, endFrame: 1700, fps: 20, numFrames: 35, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1 },
        { name: "dieforward", index: 21, startFrame: 0, endFrame: 725, fps: 40, numFrames: 30, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1 },
        { name: "collar1", index: 22, startFrame: 0, endFrame: 3278, fps: 18, numFrames: 60, linearMovement: Qt.vector3d(0, 0, 0), activity: 32, actWeight: 1 },
        { name: "collar2", index: 23, startFrame: 0, endFrame: 1611, fps: 18, numFrames: 30, linearMovement: Qt.vector3d(0, 0, 0), activity: 32, actWeight: 1 },
        { name: "pushup", index: 24, startFrame: 0, endFrame: 2450, fps: 20, numFrames: 50, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "grab", index: 25, startFrame: 0, endFrame: 3200, fps: 20, numFrames: 65, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "updown", index: 26, startFrame: 0, endFrame: 2450, fps: 20, numFrames: 50, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "downup", index: 27, startFrame: 0, endFrame: 3200, fps: 20, numFrames: 65, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "jibber", index: 28, startFrame: 0, endFrame: 1967, fps: 30, numFrames: 60, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 19, event: 1008, options: "aslave/slv_word5.wav" }, { frame: 52, event: 1008, options: "aslave/slv_word7.wav" }] },
        { name: "jabber", index: 29, startFrame: 0, endFrame: 1967, fps: 30, numFrames: 60, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 9, event: 1008, options: "aslave/slv_word3.wav" }, { frame: 39, event: 1008, options: "aslave/slv_word4.wav" }] }
    ]
}
