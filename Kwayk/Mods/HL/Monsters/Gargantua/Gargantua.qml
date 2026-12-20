// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property int eventLeftStep: 3
    readonly property int eventRightStep: 4
    readonly property int eventBreathe: 6

    property real eyeGlow: 0
    property real armorHitAt: -1
    property bool dying: false
    property real diedAt: 0
    property vector3d diedWhere
    property vector3d spiralCenter
    property int blasts: 0

    readonly property alias ragdoll: ragdoll

    classname: "monster_gargantua"
    componentUrl: Qt.resolvedUrl("Gargantua.qml")
    side: "alienMonsters"
    modelComponent: Assets.Garg {}
    health: 800
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 2, 0.32)
    view_ofs: Qt.vector3d(0, 1.4, 0)
    hurtBy: ["blast", "beam", "laser", "crush", "fire"]
    controllerValues: [flames.yaw, flames.pitch, 0, 0]

    armor: (trace, damage, kind) => {
        if (kind === "blast")
            return damage
        if (kind === "beam" || kind === "laser")
            return null
        if (armorHitAt !== time) {
            particles.sparkEffect(trace.position)
            materialSounds.ric(trace.position)
        }
        armorHitAt = time
        return 0
    }

    pain: (attacker, damage) => {
        if (time >= root.painFinished) {
            root.painFinished = time + 3
            Helpers.randomItem([garPain1Sound, garPain2Sound, garPain3Sound]).play()
        }
        root.monsterPain(attacker)
    }

    moveTo {
        agent: world.gargantuaAgent
        walk: "walk"
        walkYawSpeed: 60
        run: "run"
        runYawSpeed: 60
        standYawSpeed: 60
        turnLeft: "180left"
        turnRight: "180right"
    }

    controllers: [
        { bone: "spine", type: 0x0008, axis: Qt.vector3d(1, 0, 0), index: 0, start: -60, end: 60 },
        { bone: "spine", type: 0x0020, axis: Qt.vector3d(0, 0, -1), index: 1, start: -35, end: 35 }
    ]

    onDeadChanged: {
        if (!dead)
            return
        dying = true
        diedAt = time
        diedWhere = position
        spiralCenter = position.plus(forward)
        blasts = 0
    }

    onSequenceEvent: (event, options) => {
        if (event === root.eventLeftStep || event === root.eventRightStep) {
            stepShake.position = root.position
            stepShake.use(root, root, stepShake.useOn, 0)
            Helpers.randomItem([garStep1Sound, garStep2Sound]).play()
        }
        if (event === root.eventBreathe)
            Helpers.randomItem([garBreathe1Sound, garBreathe2Sound, garBreathe3Sound]).play()
    }

    Connections {
        target: world
        enabled: !root.removed && (hostile.enemyVisible || root.eyeGlow > 0)

        function onPhysics() {
            if (root.dead) {
                root.eyeGlow = 0
                return
            }
            if (hostile.enemyVisible)
                root.eyeGlow = 200 / 255
            else
                root.eyeGlow = Math.max(root.eyeGlow - frameTime * 200 / 255, 0)
            eye.position = root.modelItem.eye.scenePosition
        }
    }

    Connections {
        target: world
        enabled: root.dying

        function onPhysics() {
            const age = time - root.diedAt

            if (age <= 1.5) {
                const along = age / 1.5
                const turn = along * 8 * 2 * Math.PI
                const radius = 1.25 * along
                const offset = Qt.vector3d(Math.cos(turn) * radius, 1.3 * along, Math.sin(turn) * radius)
                particles.sparkEffect(root.spiralCenter.plus(offset), 2)
            }

            const middle = root.ragdoll.mapped ? root.ragdoll.pelvisPosition() : root.position.plus(root.center)
            if (root.blasts < 4 && age >= root.blasts * 0.6) {
                const aside = Qt.vector3d((Math.random() * 2 - 1) * 0.7, 0, (Math.random() * 2 - 1) * 0.7)
                const height = root.diedWhere.y + 0.3 + root.blasts * 0.15
                const point = Qt.vector3d(middle.x, height, middle.z).plus(aside)
                particles.fireballSprite(point, 1 + root.blasts * 0.5)
                const record = Helpers.randomItem(["explode3", "explode4", "explode5"])
                blastComponent.createObject(world, {
                    position: point,
                    source: Qt.resolvedUrl("../../Assets/sounds/weapons/" + record + ".wav")
                })
                root.blasts += 1
            }

            if (age >= 2.5) {
                particles.smokeSprite(middle.plus(Qt.vector3d(0, 0.5, 0)), 4.6)
                root.dying = false
            }
        }
    }

    SpriteModel {
        id: eye
        parent: world
        visible: root.eyeGlow > 0
        source: Qt.resolvedUrl("../../Assets/sprites/gargeye1.png")
        renderMode: RenderMode.Add
        alphaFactor: root.eyeGlow
        width: 0.32
        height: 0.32
    }

    Shake {
        id: stepShake
        parent: world
        amplitude: 4
        frequency: 50
        duration: 1
        radius: 7.5
    }

    Sight {
        id: sight
        range: 20
        fov: 100
        rangeNear: 1.2
    }

    Chase {
        id: chase
        agent: world.gargantuaAgent
        run: "run"
        runYawSpeed: 60
    }

    Melee {
        id: melee
        activity: 30
        range: 0.8
        measure: "across"
        angle: 45
        yawSpeed: 60
        blows: [
            { event: 1, damage: 30, side: -1 }
        ]
        reach: 0.9
        box: Qt.vector3d(0.32, 0.59, 0.32)
        strikeFrom: () => root.position.plus(Qt.vector3d(0, 0.5, 0))
        viewPunch: -30
        viewTurn: 30
        viewRoll: 30

        onStruck: hit => {
            if (root.dead || root.health <= 0)
                return
            if (hit)
                Helpers.randomItem([clawStrike1Sound, clawStrike2Sound, clawStrike3Sound]).play()
            else
                Helpers.randomItem([clawMiss1Sound, clawMiss2Sound]).play()
        }
    }

    Stomp {
        id: stomp
        activity: 28
        range: 10
        minRange: 0.8
        angle: 45
        yawSpeed: 60
        seenFor: () => time - hostile.enemySeenSince
    }

    Flames {
        id: flames
        activity: 31
        range: 3.3
        minRange: 0.8
        angle: 35
        yawSpeed: 60
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: GargantuaRagdoll {}
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, melee, stomp, flames]
    }

    Sound {
        id: garStep1Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_step1.wav")
    }

    Sound {
        id: garStep2Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_step2.wav")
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
        id: garBreathe1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.4
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_breathe1.wav")
    }

    Sound {
        id: garBreathe2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.8
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_breathe2.wav")
    }

    Sound {
        id: garBreathe3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.9
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_breathe3.wav")
    }

    Sound {
        id: garPain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_pain1.wav")
    }

    Sound {
        id: garPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.9
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_pain2.wav")
    }

    Sound {
        id: garPain3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.2
        source: Qt.resolvedUrl("../../Assets/sounds/garg/gar_pain3.wav")
    }

    Component {
        id: blastComponent

        Node {
            id: blast

            property alias source: explodeSound.source

            Sound {
                id: explodeSound
                ent: blast
                attenuationType: Defs.attnBlast
                length: 1.4
                autoPlay: true
            }

            Think {
                Component.onCompleted: next(() => blast.destroy(), 1.5)
            }
        }
    }

    function decide() {
        hostile.decide()
    }

    // the egon does not tear it to pieces
    function gib() {
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    sequences: [
        { name: "idle3", index: 0, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 3, events: [{ frame: 8, event: 6, options: "" }] },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 6500, fps: 10, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1, events: [{ frame: 7, event: 1008, options: "garg/gar_attack1.wav" }] },
        { name: "idle1", index: 2, startFrame: 0, endFrame: 5000, fps: 15, numFrames: 76, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "idle4", index: 3, startFrame: 0, endFrame: 5500, fps: 10, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "walk", index: 4, startFrame: 0, endFrame: 1650, fps: 20, numFrames: 34, linearMovement: Qt.vector3d(150.5967254638672, 0, 0), loop: true, activity: 3, actWeight: 1, events: [{ frame: 1, event: 3, options: "" }, { frame: 7, event: 6, options: "" }, { frame: 18, event: 4, options: "" }] },
        { name: "run", index: 5, startFrame: 0, endFrame: 1111, fps: 18, numFrames: 21, linearMovement: Qt.vector3d(395.51123046875, 0, 0), loop: true, activity: 4, actWeight: 1, events: [{ frame: 9, event: 3, options: "" }, { frame: 19, event: 4, options: "" }] },
        { name: "shootflames1", index: 6, startFrame: 0, endFrame: 1067, fps: 15, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 21, actWeight: 1 },
        { name: "shootflames2", index: 7, startFrame: 0, endFrame: 750, fps: 8, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 31, actWeight: 1 },
        { name: "Attack", index: 8, startFrame: 0, endFrame: 1500, fps: 36, numFrames: 55, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 28, event: 1, options: "" }] },
        { name: "stomp", index: 9, startFrame: 0, endFrame: 1429, fps: 14, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 19, event: 5, options: "" }] },
        { name: "180left", index: 10, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 15, actWeight: 1 },
        { name: "180right", index: 11, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 16, actWeight: 1 },
        { name: "Flinchlight", index: 12, startFrame: 0, endFrame: 429, fps: 14, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "Flinchheavy", index: 13, startFrame: 0, endFrame: 1786, fps: 14, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 27, actWeight: 1 },
        { name: "die", index: 14, startFrame: 0, endFrame: 5000, fps: 15, numFrames: 76, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1 },
        { name: "bitehead", index: 15, startFrame: 0, endFrame: 4125, fps: 16, numFrames: 67, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "throwbody", index: 16, startFrame: 0, endFrame: 1625, fps: 16, numFrames: 27, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "smash", index: 17, startFrame: 0, endFrame: 1250, fps: 16, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "rollcar", index: 18, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 19, event: 1003, options: "roll" }, { frame: 10, event: 1003, options: "roar3" }, { frame: 22, event: 1003, options: "stomp1" }] },
        { name: "kickcar", index: 19, startFrame: 0, endFrame: 1000, fps: 22, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 9, event: 1003, options: "kick" }, { frame: 9, event: 1003, options: "stomp" }, { frame: 13, event: 1003, options: "roar1" }] },
        { name: "pushcar", index: 20, startFrame: 0, endFrame: 2045, fps: 22, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 10, event: 1003, options: "push" }, { frame: 10, event: 1003, options: "step1" }, { frame: 24, event: 1003, options: "step2" }, { frame: 25, event: 1003, options: "roar2" }, { frame: 45, event: 1003, options: "step1" }] },
        { name: "bust", index: 21, startFrame: 0, endFrame: 1136, fps: 22, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 10, event: 1003, options: "stomp" }] }
    ]
}
