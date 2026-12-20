// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

WalkingMonster {
    id: root

    readonly property alias ragdoll: ragdoll
    readonly property alias friendly: friendly
    property bool shotRefused: false
    readonly property bool frightened: friendly.afraid || friendly.hurt
    property real cryFinished: 0

    readonly property var fearRecords: [
        { record: "scientist/nooo.wav", length: 0.6 },
        { record: "scientist/startle1.wav", length: 0.4 },
        { record: "scientist/startle2.wav", length: 0.4 },
        { record: "scientist/startle3.wav", length: 0.9 },
        { record: "scientist/startle4.wav", length: 0.5 },
        { record: "scientist/startle5.wav", length: 1.5 },
        { record: "scientist/startle6.wav", length: 1.1 },
        { record: "scientist/startle7.wav", length: 0.7 },
        { record: "scientist/startle8.wav", length: 1.2 },
        { record: "scientist/startle9.wav", length: 1.2 },
        { record: "scientist/dontwantdie.wav", length: 1.8 },
        { record: "scientist/getoutalive.wav", length: 2.5 }
    ]

    readonly property var plfearRecords: [
        { record: "scientist/whatyoudoing.wav", length: 2.0 },
        { record: "scientist/canttakemore.wav", length: 1.9 },
        { record: "scientist/madness.wav", length: 2.7 },
        { record: "scientist/noplease.wav", length: 1.3 },
        { record: "scientist/getoutofhere.wav", length: 3.1 },
        { record: "scientist/sorryimleaving.wav", length: 1.4 }
    ]

    readonly property var screamRecords: [
        { record: "scientist/sci_fear1.wav", length: 0.7 },
        { record: "scientist/sci_fear2.wav", length: 0.7 },
        { record: "scientist/sci_fear3.wav", length: 0.5 },
        { record: "scientist/sci_fear4.wav", length: 0.6 },
        { record: "scientist/sci_fear5.wav", length: 0.9 },
        { record: "scientist/sci_fear6.wav", length: 0.6 },
        { record: "scientist/sci_fear7.wav", length: 0.8 },
        { record: "scientist/sci_fear8.wav", length: 0.6 },
        { record: "scientist/sci_fear9.wav", length: 1.2 },
        { record: "scientist/sci_fear10.wav", length: 0.6 },
        { record: "scientist/sci_fear11.wav", length: 1.3 },
        { record: "scientist/sci_fear12.wav", length: 0.8 },
        { record: "scientist/sci_fear13.wav", length: 0.5 },
        { record: "scientist/sci_fear14.wav", length: 0.6 },
        { record: "scientist/sci_fear15.wav", length: 0.5 }
    ]

    readonly property var healRecords: [
        { record: "scientist/heal1.wav", length: 2.5 },
        { record: "scientist/heal2.wav", length: 1.3 },
        { record: "scientist/heal3.wav", length: 1.8 },
        { record: "scientist/heal4.wav", length: 1.6 },
        { record: "scientist/heal5.wav", length: 1.9 }
    ]

    classname: "monster_scientist"
    componentUrl: Qt.resolvedUrl("Scientist.qml")
    side: "civilians"
    canOpenDoors: true
    modelComponent: Assets.Scientist {}
    health: 20
    painRecords: ["scientist/sci_pain1", "scientist/sci_pain2", "scientist/sci_pain3", "scientist/sci_pain4",
        "scientist/sci_pain5"]
    deathRecords: painRecords
    takedamage: damageYes
    busy: moveTo.running || follow.running || heal.running || evade.running || cower.running
          || friendly.afraid || friendly.hurt
    view_ofs: Qt.vector3d(0, 0.6, 0)
    caps: capPress

    useSentence: "SC_OK"
    unUseSentence: "SC_WAIT"

    use: scientistUse
    pain: scientistPain

    canSaySentence: phrase => friendly.canSaySentence(phrase)
    saySentence: phrase => friendly.saySentence(phrase)

    moveTo {
        walk: "walk"
        walkYawSpeed: 360
        run: "run"
        runYawSpeed: 300
        standYawSpeed: 240
        turnLeft: "180_Left"
        turnRight: "180_Right"
    }

    onFrightenedChanged: {
        if (!frightened)
            return
        const byPlayer = fear.source === player || hurt.source === player
        cry(byPlayer ? plfearRecords : fearRecords)
    }

    Component.onCompleted: {
        if (modelBody < 0)
            modelBody = Math.floor(Math.random() * 4)
        modelSkin = modelBody === 2 ? 1 : 0
    }

    Sight {
        id: sight
        range: 20
        fov: 135
    }

    Follow {
        id: follow
        agent: world.humanAgent
        walk: "walk"
        walkYawSpeed: 360
        run: "run"
        runYawSpeed: 300
        standYawSpeed: 240
        turnLeft: "180_Left"
        turnRight: "180_Right"
    }

    Evade {
        id: evade
        agent: world.humanAgent
        walk: "walk"
        walkYawSpeed: 360
        run: "run1"
        runYawSpeed: 300
        standYawSpeed: 240
        turnLeft: "180_Left"
        turnRight: "180_Right"
    }

    Talk {
        id: talk
    }

    LookAt {
        id: look
    }

    Push {
        id: push
        speed: 0.5
    }

    Danger {
        id: danger
    }

    Fear {
        id: fear
        sight: sight
    }

    Hurt {
        id: hurt
    }

    Report {
        id: report
        sides: ["civilians", "allies"]
    }

    Cower {
        id: cower
        onRunningChanged: {
            if (running && Math.random() < 0.3)
                root.cry(root.screamRecords)
        }
    }

    Heal {
        id: heal
        walk: "walk"
        yawSpeed: 240
        onReady: root.sayHeal()
        onFailed: root.shotRefused = true
    }

    Friendly {
        id: friendly
        senses: [sight, push, danger, fear, hurt, report]
        actions: [moveTo, follow, heal, evade, talk, look, cower]
        greetingRecords: (root.spawnflags & friendly.friendlyBeforeDisaster) ? [
            { record: "scientist/hellofreeman.wav", length: 3.5 },
            { record: "scientist/greetings2.wav", length: 2.1 },
            { record: "scientist/goodtoseeyou.wav", length: 3.2 },
            { record: "scientist/greetings.wav", length: 2.3 },
            { record: "scientist/hello.wav", length: 2.5 },
            { record: "scientist/hellothere.wav", length: 0.8 },
            { record: "scientist/freeman.wav", length: 0.5 }
        ] : [
            { record: "scientist/hellothere.wav", length: 0.8 },
            { record: "scientist/freemanalive.wav", length: 3.6 },
            { record: "scientist/afellowsci.wav", length: 1.4 },
            { record: "scientist/greetings2.wav", length: 2.1 },
            { record: "scientist/hello.wav", length: 2.5 },
            { record: "scientist/goodtoseeyou.wav", length: 3.2 },
            { record: "scientist/newhevsuit.wav", length: 4.4 },
            { record: "scientist/hellofromlab.wav", length: 4.4 },
            { record: "scientist/inmesstoo.wav", length: 3.7 }
        ]
        idleRecords: (root.spawnflags & friendly.friendlyBeforeDisaster) ? [
            { record: "scientist/hideglasses.wav", length: 2.3 },
            { record: "scientist/weartie.wav", length: 3.5 },
            { record: "scientist/runtest.wav", length: 3.5 },
            { record: "scientist/limitsok.wav", length: 2.2 },
            { record: "scientist/asexpected.wav", length: 1.5 },
            { record: "scientist/thatsodd.wav", length: 1.3 },
            { record: "scientist/allnominal.wav", length: 2.2 },
            { record: "scientist/shutdownchart.wav", length: 3.4 },
            { record: "scientist/reportflux.wav", length: 2.6 },
            { record: "scientist/simulation.wav", length: 3.2 },
            { record: "scientist/hopenominal.wav", length: 3.1 }
        ] : [
            { record: "scientist/ipredictedthis.wav", length: 2.8 },
            { record: "scientist/containfail.wav", length: 3.2 },
            { record: "scientist/chaostheory.wav", length: 2.5 },
            { record: "scientist/howinteresting.wav", length: 2.9 },
            { record: "scientist/neverseen.wav", length: 4.8 },
            { record: "scientist/peculiarmarks.wav", length: 3.9 },
            { record: "scientist/whoresponsible.wav", length: 2.8 },
            { record: "scientist/nogrant.wav", length: 2.2 },
            { record: "scientist/bloodsample.wav", length: 3.6 },
            { record: "scientist/administrator.wav", length: 4.5 },
            { record: "scientist/improbable.wav", length: 3.5 },
            { record: "scientist/organicmatter.wav", length: 4.6 },
            { record: "scientist/lambdalab.wav", length: 4.2 },
            { record: "scientist/ihearsomething.wav", length: 0.8 }
        ]
        stareRecords: [
            { record: "scientist/yees.wav", length: 1.5 },
            { record: "scientist/areyouthink.wav", length: 1.7 },
            { record: "scientist/noidea.wav", length: 3.6 }
        ]
        refusalRecords: [
            { record: "scientist/sci_alone.wav", length: 3.1 },
            { record: "scientist/sci_bother.wav", length: 1.4 },
            { record: "scientist/sci_busy.wav", length: 2.6 },
            { record: "scientist/sci_aftertest.wav", length: 2.9 },
            { record: "scientist/sci_somewhere.wav", length: 2.9 }
        ]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: ScientistRagdoll {}
        flinches: ({
            "Bip02 L Arm": activityLeftArmFlinch,
            "Bip02 L Arm1": activityLeftArmFlinch,
            "Bip02 L Arm2": activityLeftArmFlinch,
            "Bip02 R Arm": activityRightArmFlinch,
            "Bip02 R Arm1": activityRightArmFlinch,
            "Bip02 R Arm2": activityRightArmFlinch,
            "Bip02 L Leg": activityLeftLegFlinch,
            "Bip02 L Leg1": activityLeftLegFlinch,
            "Bip02 L Foot": activityLeftLegFlinch,
            "Bip02 R Leg": activityRightLegFlinch,
            "Bip02 R Leg1": activityRightLegFlinch,
            "Bip02 R Foot": activityRightLegFlinch
        })
    }

    function cry(records) {
        if (!(health > 0) || script || !friendly.mayTalk())
            return
        const record = records[Math.floor(Math.random() * records.length)]
        cryFinished = time + record.length
        friendly.talkPhrase({ source: Qt.resolvedUrl("../../Assets/sounds/" + record.record), length: record.length })
    }

    function sayHeal() {
        if (spawnflags & friendly.friendlySilent)
            return
        const record = healRecords[Math.floor(Math.random() * healRecords.length)]
        const source = Qt.resolvedUrl("../../Assets/sounds/" + record.record)
        cryFinished = time + record.length
        friendly.startTalk(record.length, { source, volume: 1, attenuationType: Defs.attnSmall, length: record.length })
    }

    function scientistPain(attacker) {
        if (time < cryFinished)
            friendly.stopTalking()
        root.playPain()
        if (!evade.running)
            flinch()
        root.hurt(attacker)
    }

    function saveOwnState() {
        return Object.assign(monsterState(), { healLeft: heal.healFinished - time })
    }

    function restoreOwnState(state, shift) {
        restoreMonster(state, shift)
        heal.healFinished = time + state.healLeft
    }

    function scientistUse(other) {
        if (!heal.running)
            friendly.answer(other)
    }

    function decide() {
        if (!tryHeal())
            friendly.decide()
    }

    function tryHeal() {
        if (heal.running)
            return true
        const leader = friendly.leader
        if (!leader)
            return false
        if (!follow.reached(leader)) {
            shotRefused = false
            return false
        }
        if (shotRefused || !(leader.health > 0) || leader.health > 50 || time < heal.healFinished)
            return false
        if (friendly.fighting || friendly.hurt || friendly.afraid || !isBodyFree)
            return false
        startAction(heal, { target: leader })
        return true
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "heads", models: ["heads_0", "heads_1", "heads_2", "heads_3"] },
        { name: "needle", models: ["", "needle_1"] }
    ]

    skins: [
        [{ from: "Sci2_Hand1.png", to: "Sci2_Hand(Black)1.png" }, { from: "Sci2_Knuckles.png", to: "Sci2_Knuckles(Blk).png" }]
    ]

    controllers: [
        { bone: "head", type: 0x0008, axis: Qt.vector3d(1, 0, 0), index: 0, start: -60, end: 60 },
        { bone: "mouth", type: 0x0020, axis: Qt.vector3d(0, 0, 1), index: 4, start: 0, end: 20 }
    ]

    sequences: [
        { name: "walk", index: 0, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(46.99994659423828, 0, 0), loop: true, activity: 3, actWeight: 1, events: [{ frame: 0, event: 1004, options: "common/npc_step1.wav" }, { frame: 8, event: 1004, options: "common/npc_step3.wav" }] },
        { name: "walk_scared", index: 1, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(33.82380676269531, 0, 0), loop: true, activity: 63, actWeight: 1, events: [{ frame: 0, event: 1004, options: "common/npc_step1.wav" }, { frame: 8, event: 1004, options: "common/npc_step3.wav" }] },
        { name: "run", index: 2, startFrame: 0, endFrame: 720, fps: 25, numFrames: 19, linearMovement: Qt.vector3d(198.25286865234375, 0, 0), loop: true, activity: 4, actWeight: 1, events: [{ frame: 0, event: 1004, options: "common/npc_step2.wav" }, { frame: 9, event: 1004, options: "common/npc_step4.wav" }] },
        { name: "run1", index: 3, startFrame: 0, endFrame: 567, fps: 30, numFrames: 18, linearMovement: Qt.vector3d(178.796630859375, 0, 0), loop: true, activity: 64, actWeight: 1, events: [{ frame: 0, event: 1004, options: "common/npc_step2.wav" }, { frame: 9, event: 1004, options: "common/npc_step4.wav" }] },
        { name: "run2", index: 4, startFrame: 0, endFrame: 567, fps: 30, numFrames: 18, linearMovement: Qt.vector3d(178.796630859375, 0, 0), loop: true, activity: 64, actWeight: 1, events: [{ frame: 0, event: 1004, options: "common/npc_step2.wav" }, { frame: 9, event: 1004, options: "common/npc_step4.wav" }] },
        { name: "180_Left", index: 5, startFrame: 0, endFrame: 400, fps: 30, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 15, actWeight: 1 },
        { name: "180_Right", index: 6, startFrame: 0, endFrame: 800, fps: 15, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 16, actWeight: 1 },
        { name: "flinch", index: 7, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 27, actWeight: 1 },
        { name: "flinch1", index: 8, startFrame: 0, endFrame: 400, fps: 20, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "laflinch", index: 9, startFrame: 0, endFrame: 533, fps: 15, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 73, actWeight: 1 },
        { name: "raflinch", index: 10, startFrame: 0, endFrame: 533, fps: 15, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 74, actWeight: 1 },
        { name: "llflinch", index: 11, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 75, actWeight: 1 },
        { name: "rlflinch", index: 12, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 76, actWeight: 1 },
        { name: "idle1", index: 13, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 50 },
        { name: "idle3", index: 14, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle4", index: 15, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 2 },
        { name: "idle5", index: 16, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle6", index: 17, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle7", index: 18, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 10 },
        { name: "crouchstand", index: 19, startFrame: 0, endFrame: 1167, fps: 18, numFrames: 22, linearMovement: Qt.vector3d(0, 0, 0), activity: 19, actWeight: 1 },
        { name: "crouch_idle", index: 20, startFrame: 0, endFrame: 556, fps: 18, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 18, actWeight: 1 },
        { name: "crouch_idle2", index: 21, startFrame: 0, endFrame: 833, fps: 18, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 18, actWeight: 1 },
        { name: "crouch_idle3", index: 22, startFrame: 0, endFrame: 833, fps: 18, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 18, actWeight: 1 },
        { name: "crouch_idle32", index: 23, startFrame: 0, endFrame: 833, fps: 18, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 18, actWeight: 1 },
        { name: "panic", index: 24, startFrame: 0, endFrame: 1111, fps: 18, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 59, actWeight: 1 },
        { name: "fear1", index: 25, startFrame: 0, endFrame: 3056, fps: 18, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), activity: 58, actWeight: 1 },
        { name: "fear2", index: 26, startFrame: 0, endFrame: 2222, fps: 18, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 58, actWeight: 1 },
        { name: "eye_wipe", index: 27, startFrame: 0, endFrame: 2778, fps: 18, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 58, actWeight: 1 },
        { name: "pull_needle", index: 28, startFrame: 0, endFrame: 2333, fps: 15, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 33, actWeight: 1, events: [{ frame: 25, event: 2, options: "" }] },
        { name: "return_needle", index: 29, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 34, actWeight: 1, events: [{ frame: 11, event: 3, options: "" }] },
        { name: "give_shot", index: 30, startFrame: 0, endFrame: 1533, fps: 15, numFrames: 24, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 17, event: 1, options: "" }] },
        { name: "diesimple", index: 31, startFrame: 0, endFrame: 792, fps: 24, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 8, event: 2001, options: "" }] },
        { name: "dieforward", index: 32, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 1, events: [{ frame: 26, event: 2001, options: "" }] },
        { name: "dieforward1", index: 33, startFrame: 0, endFrame: 1500, fps: 16, numFrames: 25, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 11, event: 2001, options: "" }] },
        { name: "diebackward", index: 34, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 8, event: 2001, options: "" }] },
        { name: "headshot", index: 35, startFrame: 0, endFrame: 1400, fps: 15, numFrames: 22, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 20, events: [{ frame: 18, event: 2001, options: "" }] },
        { name: "gutshot", index: 36, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 68, actWeight: 1, events: [{ frame: 16, event: 2001, options: "" }] },
        { name: "lying_on_back", index: 37, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lying_on_stomach", index: 38, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_sitting", index: 39, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_table1", index: 40, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_table2", index: 41, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_table3", index: 42, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "barnacled1", index: 43, startFrame: 0, endFrame: 444, fps: 18, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 40, actWeight: 1 },
        { name: "barnacled2", index: 44, startFrame: 0, endFrame: 1429, fps: 28, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 41, actWeight: 1 },
        { name: "barnacled3", index: 45, startFrame: 0, endFrame: 1944, fps: 18, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 42, actWeight: 1 },
        { name: "barnacled4", index: 46, startFrame: 0, endFrame: 2333, fps: 15, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 43, actWeight: 1 },
        { name: "console", index: 47, startFrame: 0, endFrame: 3333, fps: 18, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "checktie", index: 48, startFrame: 0, endFrame: 3333, fps: 12, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "scientist/weartie.wav" }] },
        { name: "dryhands", index: 49, startFrame: 0, endFrame: 4167, fps: 12, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "tieshoe", index: 50, startFrame: 0, endFrame: 4333, fps: 12, numFrames: 53, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "writeboard", index: 51, startFrame: 0, endFrame: 5714, fps: 14, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "studycart", index: 52, startFrame: 0, endFrame: 6667, fps: 12, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lean", index: 53, startFrame: 0, endFrame: 5000, fps: 12, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "pondering", index: 54, startFrame: 0, endFrame: 2917, fps: 12, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "pondering2", index: 55, startFrame: 0, endFrame: 4667, fps: 15, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "pondering3", index: 56, startFrame: 0, endFrame: 2917, fps: 12, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "buysoda", index: 57, startFrame: 0, endFrame: 6667, fps: 15, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 50, event: 1004, options: "*buttons/blip1.wav" }, { frame: 81, event: 1004, options: "*buttons/latchunlocked2.wav" }, { frame: 88, event: 1004, options: "*buttons/latchunlocked1.wav" }] },
        { name: "pause", index: 58, startFrame: 0, endFrame: 56, fps: 18, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "yes", index: 59, startFrame: 0, endFrame: 1875, fps: 16, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "no", index: 60, startFrame: 0, endFrame: 1875, fps: 16, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "push_button", index: 61, startFrame: 0, endFrame: 1563, fps: 16, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "converse1", index: 62, startFrame: 0, endFrame: 4615, fps: 13, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "converse2", index: 63, startFrame: 0, endFrame: 4615, fps: 13, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "retina", index: 64, startFrame: 0, endFrame: 3611, fps: 18, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "talkleft", index: 65, startFrame: 0, endFrame: 15000, fps: 12, numFrames: 181, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "talkright", index: 66, startFrame: 0, endFrame: 12857, fps: 14, numFrames: 181, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "deskidle", index: 67, startFrame: 0, endFrame: 9000, fps: 20, numFrames: 181, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 20, event: 1003, options: "intro" }] },
        { name: "coffee", index: 68, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "franticbutton", index: 69, startFrame: 0, endFrame: 2571, fps: 14, numFrames: 37, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "startle", index: 70, startFrame: 0, endFrame: 1000, fps: 16, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitlookleft", index: 71, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitlookright", index: 72, startFrame: 0, endFrame: 2000, fps: 10, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitscared", index: 73, startFrame: 0, endFrame: 6400, fps: 25, numFrames: 161, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitting2", index: 74, startFrame: 0, endFrame: 5000, fps: 20, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitting3", index: 75, startFrame: 0, endFrame: 8000, fps: 15, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "cprscientist", index: 76, startFrame: 0, endFrame: 7950, fps: 20, numFrames: 160, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "cprscientistrevive", index: 77, startFrame: 0, endFrame: 10250, fps: 20, numFrames: 206, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "cowering_in_corner", index: 78, startFrame: 0, endFrame: 7222, fps: 18, numFrames: 131, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 3, event: 1003, options: "gameover" }] },
        { name: "sstruggleidle", index: 79, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "sstruggle", index: 80, startFrame: 0, endFrame: 2321, fps: 28, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "headcrabbed", index: 81, startFrame: 0, endFrame: 10000, fps: 20, numFrames: 201, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 165, event: 1000, options: "" }] },
        { name: "c1a0_catwalkidle", index: 82, startFrame: 0, endFrame: 4083, fps: 12, numFrames: 50, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "c1a0_catwalk", index: 83, startFrame: 0, endFrame: 5000, fps: 16, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1008, options: "*scientist/c1a0_sci_stayback.wav" }, { frame: 43, event: 1008, options: "*scientist/c1a0_sci_catscream.wav" }] },
        { name: "ceiling_dangle", index: 84, startFrame: 0, endFrame: 3333, fps: 15, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1001, options: "" }, { frame: 5, event: 1004, options: "*scientist/sci_dragoff.wav" }] },
        { name: "ventpull1", index: 85, startFrame: 0, endFrame: 3867, fps: 15, numFrames: 59, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1001, options: "" }, { frame: 8, event: 1004, options: "*player/pl_metal1.wav" }, { frame: 16, event: 1004, options: "*player/pl_metal2.wav" }, { frame: 28, event: 1004, options: "*player/pl_metal4.wav" }, { frame: 31, event: 1004, options: "*player/pl_metal1.wav" }] },
        { name: "ventpull2", index: 86, startFrame: 0, endFrame: 3867, fps: 15, numFrames: 59, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1001, options: "" }] },
        { name: "ventpullidle1", index: 87, startFrame: 0, endFrame: 3867, fps: 15, numFrames: 59, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "ventpullidle2", index: 88, startFrame: 0, endFrame: 3867, fps: 15, numFrames: 59, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "sitidle", index: 89, startFrame: 0, endFrame: 2143, fps: 14, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "sitstand", index: 90, startFrame: 0, endFrame: 4444, fps: 18, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "keypad", index: 91, startFrame: 0, endFrame: 3333, fps: 18, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 15, event: 1008, options: "*buttons/blip1.wav" }, { frame: 24, event: 1008, options: "*buttons/blip1.wav" }, { frame: 34, event: 1008, options: "*buttons/blip1.wav" }, { frame: 44, event: 1008, options: "*buttons/blip1.wav" }] },
        { name: "panic1", index: 92, startFrame: 0, endFrame: 1111, fps: 18, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lookwindow", index: 93, startFrame: 0, endFrame: 1867, fps: 15, numFrames: 29, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "wave", index: 94, startFrame: 0, endFrame: 1818, fps: 22, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "pulldoor", index: 95, startFrame: 0, endFrame: 1944, fps: 18, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 11, event: 1004, options: "*buttons/latchlocked2.wav" }, { frame: 26, event: 1004, options: "*buttons/latchlocked1.wav" }] },
        { name: "beatdoor", index: 96, startFrame: 0, endFrame: 1563, fps: 16, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 8, event: 1004, options: "*buttons/latchunlocked1.wav" }, { frame: 19, event: 1004, options: "*buttons/latchunlocked2.wav" }] },
        { name: "fallingloop", index: 97, startFrame: 0, endFrame: 857, fps: 35, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "crawlwindow", index: 98, startFrame: 0, endFrame: 2750, fps: 20, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "divewindow", index: 99, startFrame: 0, endFrame: 1800, fps: 30, numFrames: 55, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1001, options: "" }] },
        { name: "locked_door", index: 100, startFrame: 0, endFrame: 2500, fps: 16, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 11, event: 1004, options: "*buttons/latchlocked1.wav" }, { frame: 21, event: 1004, options: "*buttons/latchlocked2.wav" }, { frame: 31, event: 1004, options: "*buttons/latchlocked1.wav" }] },
        { name: "push_button2", index: 101, startFrame: 0, endFrame: 1563, fps: 16, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1008, options: "*scientist/c1a2_sci_darkroom.wav" }] },
        { name: "unlock_door", index: 102, startFrame: 0, endFrame: 4667, fps: 15, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 56, event: 1004, options: "*buttons/latchlocked1.wav" }] },
        { name: "quicklook", index: 103, startFrame: 0, endFrame: 2813, fps: 16, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "handrailidle", index: 104, startFrame: 0, endFrame: 2143, fps: 14, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "handrail", index: 105, startFrame: 0, endFrame: 1091, fps: 22, numFrames: 25, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "hanging_idle", index: 106, startFrame: 0, endFrame: 3000, fps: 20, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "fall", index: 107, startFrame: 0, endFrame: 7950, fps: 20, numFrames: 160, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1000, options: "" }, { frame: 19, event: 1008, options: "*scientist/scream3.wav" }] },
        { name: "scientist_get_pulled", index: 108, startFrame: 0, endFrame: 7059, fps: 17, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "hanging_idle2", index: 109, startFrame: 0, endFrame: 3000, fps: 20, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 0, event: 1008, options: "*scientist/c1a2_sci_dangling.wav" }] },
        { name: "fall_elevator", index: 110, startFrame: 0, endFrame: 3450, fps: 20, numFrames: 70, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1000, options: "" }, { frame: 34, event: 1008, options: "*scientist/scream3.wav" }] },
        { name: "scientist_idlewall", index: 111, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "ickyjump_sci", index: 112, startFrame: 0, endFrame: 1889, fps: 18, numFrames: 35, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1001, options: "" }, { frame: 8, event: 1003, options: "scream" }, { frame: 30, event: 1003, options: "gib" }] },
        { name: "haulscientist", index: 113, startFrame: 0, endFrame: 6111, fps: 18, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1001, options: "" }] },
        { name: "c1a4_wounded_idle", index: 114, startFrame: 0, endFrame: 4000, fps: 12, numFrames: 49, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "c1a4_dying_speech", index: 115, startFrame: 0, endFrame: 9333, fps: 15, numFrames: 141, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 10, event: 1008, options: "*scientist/c1a4_sci_rocket.wav" }, { frame: 105, event: 1008, options: "*scientist/sci_pain3.wav" }] },
        { name: "tentacle_grab", index: 116, startFrame: 0, endFrame: 11333, fps: 15, numFrames: 171, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 2, event: 1004, options: "*scientist/scream02.WAV" }, { frame: 18, event: 1003, options: "smash" }, { frame: 65, event: 1004, options: "*scientist/c1a4_sci_tent.WAV" }] },
        { name: "helicack", index: 117, startFrame: 0, endFrame: 3000, fps: 18, numFrames: 55, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 9, event: 1003, options: "gunmedown" }, { frame: 9, event: 1000, options: "" }, { frame: 4, event: 1008, options: "*scientist/sci_pain4.wav" }] },
        { name: "windive", index: 118, startFrame: 0, endFrame: 1500, fps: 30, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1001, options: "" }] },
        { name: "scicrashidle", index: 119, startFrame: 0, endFrame: 1765, fps: 34, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "scicrash", index: 120, startFrame: 0, endFrame: 1000, fps: 20, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "onguard", index: 121, startFrame: 0, endFrame: 4167, fps: 12, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "seeya", index: 122, startFrame: 0, endFrame: 5606, fps: 33, numFrames: 186, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 163, event: 1003, options: "putdown" }] },
        { name: "rocketcrawl", index: 123, startFrame: 0, endFrame: 5000, fps: 20, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "portal", index: 124, startFrame: 0, endFrame: 10000, fps: 20, numFrames: 201, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 19, event: 1008, options: "*buttons/blip1.wav" }, { frame: 22, event: 1008, options: "*buttons/blip1.wav" }, { frame: 25, event: 1008, options: "*buttons/blip2.wav" }, { frame: 32, event: 1008, options: "*buttons/blip2.wav" }, { frame: 47, event: 1008, options: "*buttons/blip1.wav" }, { frame: 98, event: 1008, options: "*buttons/blip2.wav" }, { frame: 102, event: 1008, options: "*buttons/blip1.wav" }, { frame: 110, event: 1008, options: "*buttons/blip2.wav" }, { frame: 119, event: 1008, options: "*buttons/blip1.wav" }] },
        { name: "gluonshow", index: 125, startFrame: 0, endFrame: 1389, fps: 18, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "crouch", index: 126, startFrame: 0, endFrame: 1111, fps: 18, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "kneel", index: 127, startFrame: 0, endFrame: 7273, fps: 22, numFrames: 161, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
