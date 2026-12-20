// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

WalkingMonster {
    id: root

    readonly property int eventDrawGun: 2
    readonly property int eventHolsterGun: 4
    readonly property int drawPriority: 3

    readonly property alias ragdoll: ragdoll
    readonly property alias friendly: friendly
    property bool gunDrawn: false
    property real reportFinished: 0

    classname: "monster_barney"
    componentUrl: Qt.resolvedUrl("Barney.qml")
    side: "allies"
    canOpenDoors: true
    modelComponent: Assets.Barney {}
    health: 35
    painRecords: ["barney/ba_pain1", "barney/ba_pain2", "barney/ba_pain3"]
    deathRecords: ["barney/ba_die1", "barney/ba_die2", "barney/ba_die3"]
    takedamage: damageYes
    busy: talk.running || moveTo.running || follow.running || evade.running || hostile.enemy !== null
          || friendly.hurt || gunDrawn
    view_ofs: Qt.vector3d(0, 0.63, 0)
    caps: capPress
    useSentence: "BA_OK"
    unUseSentence: "BA_WAIT"

    use: other => friendly.answer(other)

    die: () => {
        ragdoll.fall()
        dropWeapon()
    }

    canSaySentence: phrase => friendly.canSaySentence(phrase)
    saySentence: phrase => friendly.saySentence(phrase)

    moveTo {
        walk: "walk"
        walkYawSpeed: 140
        run: "run"
        runYawSpeed: 180
        standYawSpeed: 140
        turnLeft: "turnleft"
        turnRight: "turnright"
    }

    onGunDrawnChanged: modelBody = gunDrawn ? 1 : 0

    onSequenceEvent: (event, options) => {
        if (event === eventDrawGun)
            gunDrawn = true
        else if (event === eventHolsterGun)
            gunDrawn = false
    }

    Component {
        id: glockItem
        GlockItem {}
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
        walkYawSpeed: 140
        run: "run"
        runYawSpeed: 180
        standYawSpeed: 140
        turnLeft: "turnleft"
        turnRight: "turnright"
    }

    Evade {
        id: evade
        agent: world.humanAgent
        walk: "walk"
        walkYawSpeed: 140
        run: "run"
        runYawSpeed: 180
        standYawSpeed: 140
        turnLeft: "turnleft"
        turnRight: "turnright"
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: "run"
        runYawSpeed: 180
    }

    Shoot {
        id: shoot
        activity: 28
        range: 10.24
        angle: 60
        yawSpeed: 180

        onEnemyKilled: enemy => {
            if (root.dead || root.health <= 0 || root.script || root.waitsForScript)
                return
            if (root.spawnflags & friendly.friendlyBeforeDisaster)
                return
            // the hurt sense may still remember the enemy just killed
            if (hurt.source?.health > 0 || friendly.afraid || hostile.enemy?.health > 0)
                return
            if (friendly.talking || time < friendly.sentenceFinished || !friendly.mayTalk())
                return
            const phrase = Sentences.randomPhrase("BA_KILL")
            if (phrase)
                friendly.talkPhrase(phrase)
        }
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

    Hurt {
        id: hurt
    }

    Report {
        id: report
        sides: ["civilians", "allies"]
    }

    // no Fear
    Friendly {
        id: friendly
        senses: [push, danger, sight, hurt, report]
        actions: [moveTo, follow, evade, talk, look]
        fighting: hostile.enemy !== null
        runAway: source => root.fight(source)
        turnAgainst: (source, position) => root.turnTo(position)
        greetingState: () => {
            if (root.spawnflags & friendly.friendlyBeforeDisaster)
                return ""
            if (root.script || root.waitsForScript || friendly.hurt)
                return ""
            return friendly.standingOrWalking()
        }
        startsTalks: !(root.spawnflags & friendly.friendlyBeforeDisaster)
        greetingRecords: [
            { record: "barney/hellonicesuit.wav", length: 0.5 },
            { record: "barney/howdy.wav", length: 0.9 },
            { record: "barney/howyoudoing.wav", length: 0.8 },
            { record: "barney/haybuddy.wav", length: 0.6 },
            { record: "barney/hayfella.wav", length: 0.3 },
            { record: "barney/heybuddy.wav", length: 0.6 },
            { record: "barney/heyfella.wav", length: 0.3 }
        ]
        idleRecords: [
            { record: "barney/whatisthat.wav", length: 1.7 },
            { record: "barney/coldone.wav", length: 2.6 },
            { record: "barney/guyresponsible.wav", length: 3.4 },
            { record: "barney/bigmess.wav", length: 2.7 },
            { record: "barney/luckwillturn.wav", length: 2.1 },
            { record: "barney/bigplace.wav", length: 2.2 },
            { record: "barney/targetpractice.wav", length: 3.3 },
            { record: "barney/badfeeling.wav", length: 2.8 },
            { record: "barney/ambush.wav", length: 2.5 },
            { record: "barney/survive.wav", length: 2.4 },
            { record: "barney/stophere.wav", length: 3.2 }
        ]
        stareRecords: [
            { record: "barney/yup.wav", length: 0.5 },
            { record: "barney/yessir.wav", length: 0.5 },
            { record: "barney/howyoudoing.wav", length: 0.8 },
            { record: "barney/heyfella.wav", length: 0.3 }
        ]
        refusalRecords: [
            { record: "barney/ba_post.wav", length: 2.3 },
            { record: "barney/ba_duty.wav", length: 2.3 },
            { record: "barney/ba_raincheck.wav", length: 1.1 },
            { record: "barney/ba_later.wav", length: 2.1 }
        ]
        madSentence: "BA_MAD"
        shotSentence: "BA_SHOT"
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, shoot]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: BarneyRagdoll {}
        flinches: ({
            "Bip01 L Arm": activityLeftArmFlinch,
            "Bip01 L Arm1": activityLeftArmFlinch,
            "Bip01 L Arm2": activityLeftArmFlinch,
            "Bip01 R Arm": activityRightArmFlinch,
            "Bip01 R Arm1": activityRightArmFlinch,
            "Bip01 R Arm2": activityRightArmFlinch,
            "Bip01 L Leg": activityLeftLegFlinch,
            "Bip01 L Leg1": activityLeftLegFlinch,
            "Bip01 L Foot": activityLeftLegFlinch,
            "Bip01 R Leg": activityRightLegFlinch,
            "Bip01 R Leg1": activityRightLegFlinch,
            "Bip01 R Foot": activityRightLegFlinch
        })
    }

    function dropWeapon() {
        if (modelBody === 2 || script?.dying)
            return

        const muzzle = modelItem.muzzle.scenePosition
        gunDrawn = false
        modelBody = 2
        Qt.callLater(() => {
            const torn = !modelItem.visible
            const velocity = torn ? Qt.vector3d(M.crandom(), 2 + Math.random(), M.crandom()) : Qt.vector3d(0, 0, 0)
            glockItem.createObject(world, { position: muzzle, velocity })
        })
    }

    function saveOwnState() {
        return Object.assign(monsterState(), { gunDrawn })
    }

    function restoreOwnState(state, shift) {
        restoreMonster(state, shift)
        gunDrawn = state.gunDrawn
    }

    function decide() {
        const enemy = hostile.enemy
        if (enemy === player && enemy.health > 0 && time >= reportFinished && sight.isVisible(enemy)) {
            reportFinished = time + 1
            world.enemySpotted(root, enemy.position, 15)
        }
        if (enemy?.health > 0) {
            const standing = sight.isVisible(enemy) && enemy.position.minus(position).length() < shoot.range
            if (standing && !gunDrawn) {
                draw(enemy)
                return
            }
            if (!standing && shoot.running)
                return
            if (!standing && gunDrawn) {
                holster(drawPriority)
                return
            }
            if (standing) {
                if (!shoot.running)
                    startAction(shoot, { target: enemy })
                return
            }
        }
        if (!hostile.enemy && friendly.offended && player.health > 0 && sight.isVisible(player))
            fight(player)
        hostile.decide()
        if (!script && !waitsForScript && !friendly.hurt)
            friendly.decide()
        if (!hostile.enemy)
            calmDown()
    }

    function draw(enemy) {
        if (play.running)
            return
        friendly.stopLooking()
        startAction(play, { name: "draw", facing: enemy, yawSpeed: shoot.yawSpeed }, drawPriority)
    }

    function fight(source) {
        hostile.enemy = source
    }

    function turnTo(position) {
        if (hostile.enemy || !isBodyFree)
            return
        hostile.face(position)
    }

    function calmDown() {
        if (gunDrawn && isBodyFree)
            holster()
    }

    function holster(priority = 0) {
        if (play.running)
            return
        startAction(play, { name: "disarm" }, priority)
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "gun", models: ["gun_0", "gun_1", ""] }
    ]

    controllers: [
        { bone: "head", type: 0x0008, axis: Qt.vector3d(1, 0, 0), index: 0, start: -60, end: 60 },
        { bone: "mouth", type: 0x0020, axis: Qt.vector3d(0, 0, -1), index: 4, start: 0, end: 45 }
    ]

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 50 },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 3333, fps: 15, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle3", index: 2, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle4", index: 3, startFrame: 0, endFrame: 2500, fps: 12, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 10 },
        { name: "walk", index: 4, startFrame: 0, endFrame: 1033, fps: 30, numFrames: 32, linearMovement: Qt.vector3d(63.4615364074707, 0, 0), loop: true, activity: 3, actWeight: 1, events: [{ frame: 3, event: 1004, options: "common/npc_step1.wav" }, { frame: 18, event: 1004, options: "common/npc_step3.wav" }] },
        { name: "run", index: 5, startFrame: 0, endFrame: 600, fps: 25, numFrames: 16, linearMovement: Qt.vector3d(217.43014526367188, 0, 0), loop: true, activity: 4, actWeight: 1, events: [{ frame: 5, event: 1004, options: "common/npc_step2.wav" }, { frame: 13, event: 1004, options: "common/npc_step4.wav" }] },
        { name: "shootgun", index: 6, startFrame: 0, endFrame: 600, fps: 25, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 0, event: 5001, options: "21" }, { frame: 0, event: 3, options: "" }], blends: [{ startFrame: 601, endFrame: 1201 }], blendType: [8, 0], blendStart: [-50, 0], blendEnd: [50, 0] },
        { name: "shootgun2", index: 7, startFrame: 0, endFrame: 375, fps: 40, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 2, events: [{ frame: 0, event: 5001, options: "21" }, { frame: 0, event: 3, options: "" }], blends: [{ startFrame: 376, endFrame: 751 }], blendType: [8, 0], blendStart: [-50, 0], blendEnd: [50, 0] },
        { name: "draw", index: 8, startFrame: 0, endFrame: 750, fps: 20, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 33, actWeight: 1, events: [{ frame: 7, event: 2, options: "" }] },
        { name: "disarm", index: 9, startFrame: 0, endFrame: 2000, fps: 10, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 34, actWeight: 1, events: [{ frame: 15, event: 4, options: "" }] },
        { name: "reload", index: 10, startFrame: 0, endFrame: 1667, fps: 15, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 32, actWeight: 1 },
        { name: "turnleft", index: 11, startFrame: 0, endFrame: 800, fps: 15, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 15, actWeight: 1 },
        { name: "turnright", index: 12, startFrame: 0, endFrame: 800, fps: 15, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 16, actWeight: 1 },
        { name: "laflinch", index: 13, startFrame: 0, endFrame: 500, fps: 16, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 73, actWeight: 1 },
        { name: "raflinch", index: 14, startFrame: 0, endFrame: 500, fps: 16, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 74, actWeight: 1 },
        { name: "llflinch", index: 15, startFrame: 0, endFrame: 500, fps: 20, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 75, actWeight: 1 },
        { name: "rlflinch", index: 16, startFrame: 0, endFrame: 500, fps: 20, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 76, actWeight: 1 },
        { name: "smlflinch", index: 17, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "cower_stand", index: 18, startFrame: 0, endFrame: 3571, fps: 14, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "locked_door", index: 19, startFrame: 0, endFrame: 2143, fps: 28, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "fall_loop", index: 20, startFrame: 0, endFrame: 1036, fps: 28, numFrames: 30, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "barn_wave", index: 21, startFrame: 0, endFrame: 2500, fps: 22, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "beat_grunt", index: 22, startFrame: 0, endFrame: 3786, fps: 14, numFrames: 54, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "beat_gruntidle", index: 23, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "flashlight", index: 24, startFrame: 0, endFrame: 1143, fps: 14, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 5, event: 1004, options: "*buttons/latchunlocked2.wav" }] },
        { name: "diesimple", index: 25, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 1, events: [{ frame: 5, event: 2001, options: "" }] },
        { name: "dieviolent", index: 26, startFrame: 0, endFrame: 1000, fps: 20, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 1, events: [{ frame: 10, event: 2001, options: "" }] },
        { name: "diegutshot", index: 27, startFrame: 0, endFrame: 2667, fps: 15, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 68, actWeight: 1, events: [{ frame: 33, event: 2001, options: "" }] },
        { name: "dieforward", index: 28, startFrame: 0, endFrame: 722, fps: 18, numFrames: 14, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 8, event: 2001, options: "" }] },
        { name: "diebackward", index: 29, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 19, event: 2001, options: "" }] },
        { name: "diecrump", index: 30, startFrame: 0, endFrame: 889, fps: 18, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 2, events: [{ frame: 13, event: 2001, options: "" }] },
        { name: "barnaclehit", index: 31, startFrame: 0, endFrame: 533, fps: 15, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 40, actWeight: 1 },
        { name: "barnaclepull", index: 32, startFrame: 0, endFrame: 889, fps: 45, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 41, actWeight: 1 },
        { name: "barnaclecrunch", index: 33, startFrame: 0, endFrame: 7000, fps: 5, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 42, actWeight: 1 },
        { name: "barnaclechew", index: 34, startFrame: 0, endFrame: 7000, fps: 5, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 43, actWeight: 1 },
        { name: "lying_on_back", index: 35, startFrame: 0, endFrame: 1000, fps: 1, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lying_on_side", index: 36, startFrame: 0, endFrame: 1000, fps: 1, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lying_on_stomach", index: 37, startFrame: 0, endFrame: 1000, fps: 1, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "stuffed_in_vent", index: 38, startFrame: 0, endFrame: 1000, fps: 1, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "standing_idle", index: 39, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "cprbarney", index: 40, startFrame: 0, endFrame: 7950, fps: 20, numFrames: 160, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "cprbarneyrevive", index: 41, startFrame: 0, endFrame: 11000, fps: 20, numFrames: 221, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "barney_dragvent", index: 42, startFrame: 0, endFrame: 3733, fps: 15, numFrames: 57, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "dying_barney", index: 43, startFrame: 0, endFrame: 3333, fps: 18, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "dying_barneyidle", index: 44, startFrame: 0, endFrame: 2500, fps: 12, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "dying_friend", index: 45, startFrame: 0, endFrame: 4111, fps: 18, numFrames: 75, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dying_friendidle", index: 46, startFrame: 0, endFrame: 2500, fps: 12, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "c1a3_bidle", index: 47, startFrame: 0, endFrame: 333, fps: 3, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "c1a3_ventb", index: 48, startFrame: 0, endFrame: 6667, fps: 18, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "c1a3_emergeidle", index: 49, startFrame: 0, endFrame: 63, fps: 16, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "c1a3_emerge", index: 50, startFrame: 0, endFrame: 9375, fps: 16, numFrames: 151, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "haulbarney", index: 51, startFrame: 0, endFrame: 6111, fps: 18, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "intropush", index: 52, startFrame: 0, endFrame: 3750, fps: 16, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 15, event: 1004, options: "*buttons/blip1.wav" }, { frame: 24, event: 1004, options: "*buttons/blip1.wav" }, { frame: 34, event: 1004, options: "*buttons/blip1.wav" }, { frame: 44, event: 1004, options: "*buttons/blip1.wav" }] },
        { name: "fence", index: 53, startFrame: 0, endFrame: 5000, fps: 24, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 70, event: 1000, options: "" }, { frame: 70, event: 1003, options: "lightning" }, { frame: 70, event: 1001, options: "" }, { frame: 72, event: 1004, options: "weapons/electro4.wav" }, { frame: 100, event: 1008, options: "barney/ba_pain2.wav" }] },
        { name: "sit1", index: 54, startFrame: 0, endFrame: 12500, fps: 20, numFrames: 251, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 50, event: 1003, options: "introchair" }, { frame: 102, event: 1003, options: "introchair" }] },
        { name: "almostidle", index: 55, startFrame: 0, endFrame: 2375, fps: 16, numFrames: 39, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "almost", index: 56, startFrame: 0, endFrame: 3038, fps: 26, numFrames: 80, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "laseridle", index: 57, startFrame: 0, endFrame: 167, fps: 6, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "laser_top", index: 58, startFrame: 0, endFrame: 167, fps: 6, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1000, options: "" }] },
        { name: "laser_bottom", index: 59, startFrame: 0, endFrame: 167, fps: 6, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1000, options: "" }] },
        { name: "barneyfallidle", index: 60, startFrame: 0, endFrame: 3030, fps: 33, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "barneyfall", index: 61, startFrame: 0, endFrame: 1938, fps: 32, numFrames: 63, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 2, event: 1008, options: "barney/ba_pain1.wav" }, { frame: 24, event: 1008, options: "barney/ba_pain2.wav" }, { frame: 55, event: 1003, options: "bsplat" }, { frame: 55, event: 1008, options: "debris/bustflesh1.wav" }] },
        { name: "c3a2_draw", index: 62, startFrame: 0, endFrame: 3750, fps: 16, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 13, event: 2, options: "" }] },
        { name: "unlatch", index: 63, startFrame: 0, endFrame: 2083, fps: 12, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 7, event: 1003, options: "barney_door_lock" }] },
        { name: "retina", index: 64, startFrame: 0, endFrame: 3500, fps: 20, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "relaxstand", index: 65, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "assassinated", index: 66, startFrame: 0, endFrame: 722, fps: 18, numFrames: 14, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 1, event: 1003, options: "blood1" }, { frame: 2, event: 1003, options: "blood2" }] },
        { name: "trackswitch", index: 67, startFrame: 0, endFrame: 1818, fps: 22, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 14, event: 1003, options: "trainarmswitch" }] },
        { name: "pepsiswing", index: 68, startFrame: 0, endFrame: 960, fps: 25, numFrames: 25, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1003, options: "die" }, { frame: 8, event: 1003, options: "swing" }] },
        { name: "pepsipush", index: 69, startFrame: 0, endFrame: 5556, fps: 18, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 51, event: 1003, options: "topple" }, { frame: 90, event: 1003, options: "horror" }] },
        { name: "buttonpush", index: 70, startFrame: 0, endFrame: 1100, fps: 20, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 7, event: 1003, options: "button" }] }
    ]
}
