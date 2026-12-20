// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property int alienGruntQuiet: 2

    readonly property alias ragdoll: ragdoll

    readonly property var shellJoints: ["Bip01 Pelvis", "Bip01 L Foot", "Bip01 R Foot", "Bip01 Spine3", "Bip01 L Arm",
        "Bip01 R Arm"]
    property real shellHitAt: -1

    property var meal: null
    property string feastStep: ""
    property real mumbleFinished: 0
    property var lastWord: null
    property var alertedEnemy: null

    classname: "monster_alien_grunt"
    componentUrl: Qt.resolvedUrl("AlienGrunt.qml")
    side: "alienMilitary"
    modelComponent: Assets.Agrunt {}
    health: 90
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 0.64, 0.32)
    view_ofs: Qt.vector3d(0, 0.75, 0)
    busy: hostile.enemy !== null || evade.running
    deathRecords: ["agrunt/ag_die1", "agrunt/ag_die4", "agrunt/ag_die5"]

    pain: (attacker, damage) => {
        if (time >= painFinished) {
            painFinished = time + 0.6
            Helpers.randomItem([agPain1Sound, agPain2Sound, agPain3Sound, agPain4Sound, agPain5Sound]).play()
        }
        hush()
        stopFeast()
        hostile.pain(attacker, damage)
    }

    armor: (trace, damage) => {
        if (!onShell(trace))
            return null
        if (shellHitAt !== time || Math.random() < 1 / 11) {
            particles.sparkEffect(trace.position)
            materialSounds.ric(trace.position)
        }
        shellHitAt = time
        flinchActivity = activitySmallFlinch
        const left = damage - 20
        return left > 0 ? left : 0.1
    }

    moveTo {
        walk: "walk"
        walkYawSpeed: 100
        run: "run"
        runYawSpeed: 100
        standYawSpeed: 110
        turnLeft: "turnl"
        turnRight: "turnr"
    }

    Component.onCompleted: mumbleFinished = time + 10 + Math.random() * 10

    Sight {
        id: sight
        range: 20.48
        fov: 78
        rangeNear: 1.2
    }

    Danger {
        id: danger
        onSensed: data => root.flee(data)
    }

    Connections {
        target: root.moveTo

        function onFinished() {
            if (root.feastStep === "walk")
                root.squat()
        }
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: "run"
        runYawSpeed: 100
    }

    Evade {
        id: evade
        agent: world.humanAgent
        walk: "walk"
        walkYawSpeed: 100
        run: "run"
        runYawSpeed: 100
        standYawSpeed: 110
        turnLeft: "turnl"
        turnRight: "turnr"
        onFailed: root.flinch()
    }

    Melee {
        id: melee
        activity: 30
        range: 1
        angle: 53
        yawSpeed: 100
        blows: [
            { event: 13, damage: 20, side: -2.5, playerPushOnly: true, hand: "rightHand" },
            { event: 12, damage: 20, side: 2.5, playerPushOnly: true, hand: "leftHand" }
        ]
        reach: 1
        box: Qt.vector3d(0.32, 0.36, 0.32)
        viewPunch: 8
        viewTurn: 25
        ignored: ["monster_snark", "hornet"]

        onRunningChanged: {
            if (!running)
                return
            Helpers.randomItem([agAttack1Sound, agAttack2Sound, agAttack3Sound]).play()
            root.hush()
        }
        onStruck: hit => {
            if (hit)
                Helpers.randomItem([clawStrike1Sound, clawStrike2Sound, clawStrike3Sound]).play()
            else
                Helpers.randomItem([clawMiss1Sound, clawMiss2Sound]).play()
        }
    }

    HornetShot {
        id: hornets
        activity: 28
        range: 10.24
        minRange: 1
        angle: 60
        yawSpeed: 100
        sees: () => hostile.enemyVisible
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, melee, hornets]
    }

    Connections {
        target: hostile

        function onEnemyVisibleChanged() {
            if (!hostile.enemyVisible || !hostile.enemy || root.alertedEnemy === hostile.enemy)
                return
            if (root.script || root.dead || root.health <= 0)
                return
            root.alertedEnemy = hostile.enemy
            Helpers.randomItem([agAlert1Sound, agAlert3Sound, agAlert4Sound, agAlert5Sound]).play()
            root.hush()
        }
    }

    Connections {
        target: root

        function onSequenceEvent(event, options) {
            if (event === 10)
                Helpers.randomItem([plLadder2Sound, plLadder4Sound]).play()
            else if (event === 11)
                Helpers.randomItem([plLadder1Sound, plLadder3Sound]).play()
        }
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: AlienGruntRagdoll {}
        flinches: ({
            "Bip01 L Arm1": activityLeftArmFlinch,
            "Bip01 L Arm2": activityLeftArmFlinch,
            "Bip01 R Arm1": activityRightArmFlinch,
            "Bip01 R Arm2": activityRightArmFlinch,
            "Bip01 L Leg": activityLeftLegFlinch,
            "Bip01 L Leg1": activityLeftLegFlinch,
            "Bip01 R Leg": activityRightLegFlinch,
            "Bip01 R Leg1": activityRightLegFlinch
        })
    }

    Sound {
        id: agAlert1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.8
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_alert1.wav")
    }

    Sound {
        id: agAlert3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.4
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_alert3.wav")
    }

    Sound {
        id: agAlert4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.5
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_alert4.wav")
    }

    Sound {
        id: agAlert5Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_alert5.wav")
    }

    Sound {
        id: agAttack1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.8
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_attack1.wav")
    }

    Sound {
        id: agAttack2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_attack2.wav")
    }

    Sound {
        id: agAttack3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_attack3.wav")
    }

    Sound {
        id: agIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_idle1.wav")
    }

    Sound {
        id: agIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_idle2.wav")
    }

    Sound {
        id: agIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_idle3.wav")
    }

    Sound {
        id: agIdle4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_idle4.wav")
    }

    Sound {
        id: agPain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_pain1.wav")
    }

    Sound {
        id: agPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_pain2.wav")
    }

    Sound {
        id: agPain3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_pain3.wav")
    }

    Sound {
        id: agPain4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_pain4.wav")
    }

    Sound {
        id: agPain5Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.8
        source: Qt.resolvedUrl("../../Assets/sounds/agrunt/ag_pain5.wav")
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
        id: plLadder1Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_ladder1.wav")
    }

    Sound {
        id: plLadder2Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_ladder2.wav")
    }

    Sound {
        id: plLadder3Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_ladder3.wav")
    }

    Sound {
        id: plLadder4Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/player/pl_ladder4.wav")
    }

    Connections {
        target: root.play

        function onFinished() {
            if (root.feastStep === "squat") {
                root.feastStep = "eat"
                root.startAction(root.play, { name: "victoryeat", mode: "LOOP" })
            }
        }
    }

    function onShell(trace) {
        const part = ragdoll.partOf(trace.body)
        if (!part)
            return false
        const local = trace.body.mapPositionFromScene(trace.position)
        if (part.jointName === "Bip01 Head")
            return local.y < 0.06
        if (part.jointName === "Bip01 L Arm1" || part.jointName === "Bip01 R Arm1")
            return local.x < 0.14
        return shellJoints.includes(part.jointName)
    }

    function flee(threat) {
        if (evade.running)
            return
        if (health <= 0 || melee.running || !breakScript())
            return
        stopFeast()
        stopAction(hornets)
        startAction(evade, { from: threat.position, distance: threat.radius + 0.5, motion: "RUN" }, 3)
    }

    function feast(body) {
        const at = body.ragdoll?.loose ? body.ragdoll.pelvisPosition() : body.position
        const away = Qt.vector3d(position.x - at.x, 0, position.z - at.z)
        const side = away.length() > 0.01 ? away.normalized() : forward
        const spot = Qt.vector3d(at.x, position.y, at.z).plus(side.times(0.5))
        meal = body
        feastStep = "walk"
        startAction(moveTo, { goal: spot, motion: "WALK" })
        if (moveTo.corners.length)
            return
        stopFeast()
        startAction(play, { name: "threat" })
    }

    function squat() {
        const at = meal.ragdoll?.loose ? meal.ragdoll.pelvisPosition() : meal.position
        idealYaw = yawTo(at)
        feastStep = "squat"
        startAction(play, { name: "victorysquat" })
    }

    function stopFeast() {
        if (!meal)
            return
        const step = feastStep
        meal = null
        feastStep = ""
        if (step === "walk")
            stopAction(moveTo)
        else
            stopAction(play)
    }

    function decide() {
        const was = hostile.enemy
        hostile.decide()
        if (hostile.enemy)
            stopFeast()
        if (hornets.running && hornets.target !== hostile.enemy)
            stopAction(hornets)
        if (was && !hostile.enemy && !(was.health > 0) && !meal)
            feast(was)
        if ((spawnflags & alienGruntQuiet) && !was && hostile.enemy)
            mumbleFinished = Math.max(mumbleFinished, time + 3)
        mumble()
    }

    function mumble() {
        if (health <= 0 || time < mumbleFinished)
            return
        if ((spawnflags & alienGruntQuiet) && !hostile.enemy)
            return
        const words = [agIdle1Sound, agIdle2Sound, agIdle3Sound, agIdle4Sound].filter(word => word !== lastWord)
        lastWord = Helpers.randomItem(words)
        lastWord.play()
        if (Math.random() < 0.1)
            hush()
        else
            mumbleFinished = time + 0.5 + Math.random() * 0.5
    }

    function hush() {
        mumbleFinished = time + 10 + Math.random() * 10
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    bodyParts: [
        { name: "body", models: ["body_0"] },
        { name: "arm", models: ["arm_0", "arm_1"] }
    ]

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 50 },
        { name: "threat", index: 1, startFrame: 0, endFrame: 5933, fps: 15, numFrames: 90, linearMovement: Qt.vector3d(0, 0, 0), activity: 57, actWeight: 1 },
        { name: "walk", index: 2, startFrame: 0, endFrame: 1267, fps: 15, numFrames: 20, linearMovement: Qt.vector3d(58.4340705871582, 0, 0), loop: true, activity: 3, actWeight: 1, events: [{ frame: 9, event: 10, options: "" }, { frame: 19, event: 11, options: "" }] },
        { name: "run", index: 3, startFrame: 0, endFrame: 714, fps: 35, numFrames: 26, linearMovement: Qt.vector3d(208.73484802246094, 0, 0), loop: true, activity: 4, actWeight: 1, events: [{ frame: 11, event: 10, options: "" }, { frame: 23, event: 11, options: "" }] },
        { name: "turnl", index: 4, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 15, actWeight: 1 },
        { name: "turnr", index: 5, startFrame: 0, endFrame: 1267, fps: 15, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), activity: 16, actWeight: 1 },
        { name: "smallflinch", index: 6, startFrame: 0, endFrame: 600, fps: 15, numFrames: 10, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "bigflinch", index: 7, startFrame: 0, endFrame: 3600, fps: 15, numFrames: 55, linearMovement: Qt.vector3d(0, 0, 0), activity: 27, actWeight: 1 },
        { name: "mattack2", index: 8, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 8, event: 13, options: "" }] },
        { name: "mattack3", index: 9, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 7, event: 12, options: "" }] },
        { name: "victorysquat", index: 10, startFrame: 0, endFrame: 2800, fps: 5, numFrames: 15, linearMovement: Qt.vector3d(0, 0, 0), activity: 17, actWeight: 1 },
        { name: "victoryeat", index: 11, startFrame: 0, endFrame: 3625, fps: 8, numFrames: 30, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 65, actWeight: 1 },
        { name: "victorysquat2", index: 12, startFrame: 0, endFrame: 2800, fps: 5, numFrames: 15, linearMovement: Qt.vector3d(0, 0, 0), activity: 19, actWeight: 1 },
        { name: "larmflinch", index: 13, startFrame: 0, endFrame: 600, fps: 20, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 73, actWeight: 1 },
        { name: "llegflinch", index: 14, startFrame: 0, endFrame: 650, fps: 20, numFrames: 14, linearMovement: Qt.vector3d(0, 0, 0), activity: 75, actWeight: 1 },
        { name: "rarmflinch", index: 15, startFrame: 0, endFrame: 600, fps: 20, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 74, actWeight: 1 },
        { name: "rlegflinch", index: 16, startFrame: 0, endFrame: 650, fps: 20, numFrames: 14, linearMovement: Qt.vector3d(0, 0, 0), activity: 76, actWeight: 1 },
        { name: "attack3", index: 17, startFrame: 0, endFrame: 1500, fps: 10, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "attack32", index: 18, startFrame: 0, endFrame: 1500, fps: 10, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "hornetattack", index: 19, startFrame: 0, endFrame: 1500, fps: 10, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, blendType: [8,  0], blendStart: [-30,  0], blendEnd: [45,  0], events: [{ frame: 3, event: 1, options: "" }, { frame: 5, event: 2, options: "" }, { frame: 7, event: 3, options: "" }, { frame: 8, event: 4, options: "" }, { frame: 11, event: 5, options: "" }] },
        { name: "quickshoot", index: 20, startFrame: 0, endFrame: 1100, fps: 10, numFrames: 12, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, blendType: [8,  0], blendStart: [-30,  0], blendEnd: [45,  0], events: [{ frame: 5, event: 1, options: "" }, { frame: 7, event: 1, options: "" }] },
        { name: "longshoot", index: 21, startFrame: 0, endFrame: 2000, fps: 10, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, blendType: [8,  0], blendStart: [-30,  0], blendEnd: [45,  0], events: [{ frame: 3, event: 1, options: "" }, { frame: 5, event: 2, options: "" }, { frame: 7, event: 3, options: "" }, { frame: 9, event: 4, options: "" }, { frame: 11, event: 5, options: "" }, { frame: 13, event: 5, options: "" }, { frame: 15, event: 5, options: "" }] },
        { name: "diehead", index: 22, startFrame: 0, endFrame: 1250, fps: 20, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 1, events: [{ frame: 15, event: 2002, options: "" }] },
        { name: "diegut", index: 23, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 68, actWeight: 1, events: [{ frame: 14, event: 2002, options: "" }] },
        { name: "dieforward", index: 24, startFrame: 0, endFrame: 1250, fps: 16, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 10, event: 2002, options: "" }] },
        { name: "diesimple", index: 25, startFrame: 0, endFrame: 1000, fps: 10, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 6, event: 2002, options: "" }] },
        { name: "diebackward", index: 26, startFrame: 0, endFrame: 2333, fps: 15, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 25, event: 2002, options: "" }] },
        { name: "float", index: 27, startFrame: 0, endFrame: 3333, fps: 15, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "scare", index: 28, startFrame: 0, endFrame: 4300, fps: 20, numFrames: 87, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1004, options: "weapons/bullet_hit1.wav" }, { frame: 24, event: 1004, options: "weapons/bullet_hit2.wav" }, { frame: 44, event: 1004, options: "agrunt/ag_alert3.wav" }, { frame: 62, event: 1004, options: "weapons/bullet_hit1.wav" }] },
        { name: "bigopen", index: 29, startFrame: 0, endFrame: 1750, fps: 20, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 2, event: 1003, options: "door" }, { frame: 5, event: 1008, options: "agrunt/ag_alert1.wav" }] },
        { name: "smashrail", index: 30, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "landhard", index: 31, startFrame: 0, endFrame: 1100, fps: 20, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
