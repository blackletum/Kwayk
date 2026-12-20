// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property alias ragdoll: ragdoll
    property real idleFinished: 0
    property var alertedEnemy: null

    classname: "monster_zombie"
    componentUrl: Qt.resolvedUrl("Zombie.qml")
    side: "alienMonsters"
    canOpenDoors: true
    modelComponent: Assets.Zombie {}
    health: 50
    takedamage: damageYes
    yellowBlood: true
    bulletScale: 0.3
    busy: hostile.enemy !== null
    view_ofs: Qt.vector3d(0, 0.55, 0)

    pain: (attacker, damage) => hostile.pain(attacker, damage)

    moveTo {
        walk: "walk"
        walkYawSpeed: 120
        run: "walk"
        runYawSpeed: 120
        standYawSpeed: 120
        turnLeft: "turnleft"
        turnRight: "turnright"
    }

    Sight {
        id: sight
        range: 20.48
        fov: 60
        rangeNear: 1.2
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: "walk"
        runYawSpeed: 120
    }

    Melee {
        id: melee
        activity: 30
        range: 0.64
        angle: 45
        yawSpeed: 120
        blows: [
            { event: 1, damage: 20, side: -1 },
            { event: 2, damage: 20, side: 1 },
            { event: 3, damage: 40, forward: 1 }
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
            if (Math.random() < 0.5)
                Helpers.randomItem([zoAttack1Sound, zoAttack2Sound]).play()
        }
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, melee]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: ZombieRagdoll {}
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
        id: zoAlert10Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_alert10.wav")
    }

    Sound {
        id: zoAlert20Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_alert20.wav")
    }

    Sound {
        id: zoAlert30Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_alert30.wav")
    }

    Sound {
        id: zoAttack1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.6
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_attack1.wav")
    }

    Sound {
        id: zoAttack2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_attack2.wav")
    }

    Sound {
        id: zoIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_idle1.wav")
    }

    Sound {
        id: zoIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_idle2.wav")
    }

    Sound {
        id: zoIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_idle3.wav")
    }

    Sound {
        id: zoIdle4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_idle4.wav")
    }

    Sound {
        id: zoPain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.2
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_pain1.wav")
    }

    Sound {
        id: zoPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/zo_pain2.wav")
    }

    Component.onCompleted: idleFinished = time + 5 + Math.random() * 5

    Connections {
        target: hostile

        function onEnemyVisibleChanged() {
            if (!hostile.enemyVisible || !hostile.enemy || root.alertedEnemy === hostile.enemy)
                return
            if (root.script || root.waitsForScript || root.dead || root.health <= 0)
                return
            root.alertedEnemy = hostile.enemy
            Helpers.randomItem([zoAlert10Sound, zoAlert20Sound, zoAlert30Sound]).play()
        }
    }

    Connections {
        target: root

        function onHurt(attacker) {
            if (root.dead || root.health <= 0 || time < root.painFinished)
                return
            root.painFinished = time + 0.6
            root.idleFinished = time + 5 + Math.random() * 5
            if (Math.random() < 1 / 3)
                Helpers.randomItem([zoPain1Sound, zoPain2Sound]).play()
        }

        function onDeadChanged() {
            if (!root.dead)
                return
            for (const child of root.data) {
                if (child instanceof Sound && child.channel === Defs.chanVoice)
                    child.stop()
            }
        }
    }

    function decide() {
        hostile.decide()
        if (!script && !hostile.enemy && !waitsForScript && health > 0 && !dead && time >= idleFinished) {
            idleFinished = time + 5 + Math.random() * 5
            Helpers.randomItem([zoIdle1Sound, zoIdle2Sound, zoIdle3Sound, zoIdle4Sound]).play()
        }
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 4 },
        { name: "turnleft", index: 1, startFrame: 0, endFrame: 750, fps: 20, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 15, actWeight: 1 },
        { name: "turnright", index: 2, startFrame: 0, endFrame: 750, fps: 20, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 16, actWeight: 1 },
        { name: "flinchsmall", index: 3, startFrame: 0, endFrame: 273, fps: 22, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 5 },
        { name: "flinch", index: 4, startFrame: 0, endFrame: 909, fps: 22, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "bigflinch", index: 5, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 27, actWeight: 1 },
        { name: "getup", index: 6, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "falling", index: 7, startFrame: 0, endFrame: 769, fps: 26, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 9, actWeight: 1 },
        { name: "attack1", index: 8, startFrame: 0, endFrame: 2333, fps: 15, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 5, events: [{ frame: 10, event: 1, options: "" }, { frame: 19, event: 2, options: "" }] },
        { name: "attack2", index: 9, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 6, event: 3, options: "" }] },
        { name: "walk", index: 10, startFrame: 0, endFrame: 2682, fps: 22, numFrames: 60, linearMovement: Qt.vector3d(194.37171936035156, 0, 0), loop: true, activity: 3, actWeight: 1, events: [{ frame: 2, event: 1004, options: "common/npc_step1.wav" }, { frame: 12, event: 1004, options: "common/npc_step3.wav" }, { frame: 22, event: 1004, options: "common/npc_step2.wav" }, { frame: 31, event: 1004, options: "common/npc_step4.wav" }, { frame: 41, event: 1004, options: "common/npc_step1.wav" }, { frame: 51, event: 1004, options: "common/npc_step3.wav" }] },
        { name: "laflinch", index: 11, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 73, actWeight: 1 },
        { name: "raflinch", index: 12, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 74, actWeight: 1 },
        { name: "llflinch", index: 13, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 75, actWeight: 1 },
        { name: "rlflinch", index: 14, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 76, actWeight: 1 },
        { name: "dieheadshot", index: 15, startFrame: 0, endFrame: 1300, fps: 20, numFrames: 27, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 1, events: [{ frame: 19, event: 2001, options: "" }] },
        { name: "dieheadshot2", index: 16, startFrame: 0, endFrame: 1273, fps: 22, numFrames: 29, linearMovement: Qt.vector3d(0, 0, 0), activity: 68, actWeight: 1, events: [{ frame: 18, event: 2001, options: "" }] },
        { name: "diesimple", index: 17, startFrame: 0, endFrame: 1000, fps: 20, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 13, event: 2001, options: "" }] },
        { name: "diebackward", index: 18, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 10, event: 2001, options: "" }] },
        { name: "dieforward", index: 19, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 21, event: 2001, options: "" }] },
        { name: "pause", index: 20, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "busting_through_wall", index: 21, startFrame: 0, endFrame: 1050, fps: 20, numFrames: 22, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "kick_punch_wall", index: 22, startFrame: 0, endFrame: 4643, fps: 14, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "bust_window", index: 23, startFrame: 0, endFrame: 3731, fps: 26, numFrames: 98, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "soda", index: 24, startFrame: 0, endFrame: 3269, fps: 26, numFrames: 86, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 63, event: 1004, options: "*buttons/latchunlocked1.wav" }] },
        { name: "slideidle", index: 25, startFrame: 0, endFrame: 2500, fps: 16, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "slidewall", index: 26, startFrame: 0, endFrame: 2222, fps: 18, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "ventclimbidle", index: 27, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "ventclimb", index: 28, startFrame: 0, endFrame: 5500, fps: 20, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadidle", index: 29, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "deadwall", index: 30, startFrame: 0, endFrame: 1563, fps: 16, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "freakdie", index: 31, startFrame: 0, endFrame: 667, fps: 12, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1000, options: "" }] },
        { name: "freak", index: 32, startFrame: 0, endFrame: 1000, fps: 16, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 2, event: 1003, options: "freak" }] },
        { name: "eatbodytable", index: 33, startFrame: 0, endFrame: 3000, fps: 20, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "eatbody", index: 34, startFrame: 0, endFrame: 2667, fps: 15, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "eatbodystand", index: 35, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "ripdoor", index: 36, startFrame: 0, endFrame: 6000, fps: 20, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*debris/bustcrate1.wav" }] },
        { name: "zombie_pull_scientist", index: 37, startFrame: 0, endFrame: 7059, fps: 17, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "zombie_eating", index: 38, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "eat_to_stand", index: 39, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "vent_zidle", index: 40, startFrame: 0, endFrame: 56, fps: 18, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "vent_c1a3", index: 41, startFrame: 0, endFrame: 6667, fps: 18, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "haulzombie", index: 42, startFrame: 0, endFrame: 6111, fps: 18, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "c2a3_snack_getup", index: 43, startFrame: 0, endFrame: 10000, fps: 12, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
