// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

FlyingMonster {
    id: root

    readonly property int alienControllerQuiet: 2
    readonly property real dimGlow: 1 / 3

    readonly property alias ragdoll: ragdoll
    readonly property alias hostile: hostile
    property bool armed: false
    property real glow: 0
    property real hoverFinished: 0
    property real departure: -1
    property real idleFinished: 0
    property bool alerted: false

    classname: "monster_alien_controller"
    componentUrl: Qt.resolvedUrl("AlienController.qml")
    side: "alienMilitary"
    modelComponent: Assets.Controller {}
    health: 60
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 0.64, 0.32)
    view_ofs: Qt.vector3d(0, 0.33, 0)
    yawSpeed: 120
    acceleration: 1

    bodyShape: RotatedTranslatedShape {
        position: root.center
        shape: SphereShape {
            diameter: root.size.x
        }
    }

    flightSequences: ({
        forward: "forward",
        backward: "backward",
        right: "right",
        left: "left",
        up: "up",
        down: "down"
    })

    busy: hostile.enemy !== null
    painRecords: ["controller/con_pain1", "controller/con_pain2", "controller/con_pain3"]
    deathRecords: ["controller/con_die1", "controller/con_die2"]

    pain: (attacker, damage) => {
        if (Math.random() < 1 / 3)
            playPain()
        hostile.pain(attacker, damage)
    }

    Component.onCompleted: idleFinished = time + 5 + Math.random() * 10

    onSequenceEvent: (event, options) => {
        if (event === burst.eventShot)
            Helpers.randomItem([conAttack1Sound, conAttack2Sound, conAttack3Sound]).play()
    }

    Sight {
        id: sight
        range: 20.48
        fov: 180
    }

    Connections {
        target: root.flyTo

        function onFinished() {
            root.hoverFinished = time + 1
        }

        function onFailed() {
            root.hoverFinished = time + 2
        }
    }

    BallBurst {
        id: burst
        range: 20
        minRange: 2.5
        angle: 60
        yawSpeed: 120
        sees: () => hostile.enemyVisible
        seenAt: () => hostile.enemySeenAt
    }

    HeadBall {
        id: headBall
        range: 2.5
        minRange: 0.65
        angle: 60
        yawSpeed: 120
        sees: () => hostile.enemyVisible
    }

    Hostile {
        id: hostile
        senses: [sight]
    }

    Connections {
        target: hostile

        function onEnemyChanged() {
            if (!hostile.enemy) {
                root.alerted = false
                return
            }
            if (root.alerted || root.script || root.health <= 0)
                return
            root.alerted = true
            Helpers.randomItem([conAlert1Sound, conAlert2Sound, conAlert3Sound]).play()
        }
    }

    Sound {
        id: conAlert1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_alert1.wav")
    }

    Sound {
        id: conAlert2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_alert2.wav")
    }

    Sound {
        id: conAlert3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_alert3.wav")
    }

    Sound {
        id: conAttack1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_attack1.wav")
    }

    Sound {
        id: conAttack2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_attack2.wav")
    }

    Sound {
        id: conAttack3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.1
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_attack3.wav")
    }

    Sound {
        id: conIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_idle1.wav")
    }

    Sound {
        id: conIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_idle2.wav")
    }

    Sound {
        id: conIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_idle3.wav")
    }

    Sound {
        id: conIdle4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_idle4.wav")
    }

    Sound {
        id: conIdle5Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../../Assets/sounds/controller/con_idle5.wav")
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: AlienControllerRagdoll {}
    }

    Connections {
        target: world
        enabled: !root.removed && (root.armed || root.glow > 0)

        function onPhysics() {
            const charging = burst.charging || headBall.charging
            const goal = root.dead || !root.armed ? 0 : charging ? 1 : root.dimGlow
            const step = frameTime / (root.dead ? 4 : 0.5)
            root.glow += Math.max(-step, Math.min(goal - root.glow, step))
            leftLight.position = root.modelItem.leftHand.mapPositionToScene(Qt.vector3d(0.08, 0.08, 0))
            rightLight.position = root.modelItem.rightHand.mapPositionToScene(Qt.vector3d(0.08, 0.08, 0))
        }
    }

    HandLight {
        id: leftLight
        glow: root.removed ? 0 : root.glow
    }

    HandLight {
        id: rightLight
        glow: root.removed ? 0 : root.glow
    }

    // bright at glow 1
    component HandLight: Node {
        id: handLight

        property real glow: 0

        parent: world
        visible: glow > 0.01

        SpriteModel {
            source: Qt.resolvedUrl("../../Assets/sprites/xspark4.png")
            frameCount: 11
            frameRate: 10
            running: handLight.visible
            renderMode: RenderMode.Add
            alphaFactor: handLight.glow
            width: 0.32
            height: 0.32
        }

        Dlight {
            color: Qt.rgba(255 / 255, 128 / 255, 64 / 255, 1)
            radius: 0.3 * handLight.glow
        }
    }

    function idleSound() {
        if (time < idleFinished)
            return
        idleFinished = time + 5 + Math.random() * 10
        if (script || waitsForScript || (spawnflags & alienControllerQuiet))
            return
        Helpers.randomItem([conIdle1Sound, conIdle2Sound, conIdle3Sound, conIdle4Sound, conIdle5Sound]).play()
    }

    function noseYaw() {
        return idealYaw
    }

    function decide() {
        if (!hostile.track()) {
            departure = -1
            if (!flyTo.running && !idling && isBodyFree)
                playIdle()
            idleSound()
            return
        }
        const enemy = hostile.enemy
        idealYaw = yawTo(enemy.position)
        const canBurst = burst.ready(enemy)
        const canBall = headBall.ready(enemy)
        move(canBurst, canBall)
        if (!burst.running && !headBall.running) {
            if (canBurst)
                attack(burst)
            else if (canBall)
                attack(headBall)
        }
        if (!flyTo.running)
            hang()
    }

    function attack(action) {
        if (startAction(action, { target: hostile.enemy }))
            armed = true
    }

    function move(canBurst, canBall) {
        if (flyTo.running)
            return
        if (departure >= 0) {
            if (time < departure)
                return
            departure = -1
            flyOff(true)
            return
        }
        if (time < hoverFinished)
            return
        if (canBurst)
            departure = time + 0.2
        else if (canBall)
            hoverFinished = time + 1
        else if (!hostile.enemyVisible)
            flyOff(false)
        else
            hoverFinished = time + 2
    }

    function flyOff(away) {
        const nodes = world.airNodes
        const start = nodes.entry(position)
        if (start < 0) {
            hoverFinished = time + 2
            return
        }
        const enemy = hostile.enemy
        const middle = enemy.position.plus(enemy.center)
        const ways = nodes.ways(start)
        let best = -1
        for (let i = 0; i < nodes.points.length; ++i) {
            const point = nodes.points[i]
            if (ways.distance[i] === Infinity || (best >= 0 && ways.distance[i] >= ways.distance[best]))
                continue
            if (point.minus(enemy.position).length() < 1.3 || (away && point.minus(position).length() < 2))
                continue
            const eyes = point.plus(view_ofs)
            if (physicsSystem.castRay(eyes, middle.minus(eyes), Layers.World, []).fraction < 1)
                continue
            best = i
        }
        if (best < 0) {
            hoverFinished = time + 2
            return
        }
        startAction(flyTo, { route: nodes.route(ways, best), speed: 4, near: 0.16 })
    }

    function hang() {
        if (!isBodyFree)
            return
        if (idling || sequences[sequence]?.name !== "up")
            animate("up", "LOOP")
    }

    sequences: [
        { name: "attack1", index: 0, startFrame: 0, endFrame: 3333, fps: 15, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 28, actWeight: 1, events: [{ frame: 0, event: 5, options: "29" }, { frame: 29, event: 3, options: "6" }] },
        { name: "attack2", index: 1, startFrame: 0, endFrame: 3333, fps: 15, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 28, actWeight: 1, events: [{ frame: 0, event: 4, options: "25" }, { frame: 25, event: 3, options: "20" }] },
        { name: "throw", index: 2, startFrame: 0, endFrame: 2250, fps: 20, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1 },
        { name: "idle2", index: 3, startFrame: 0, endFrame: 3333, fps: 15, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 30, actWeight: 1 },
        { name: "block", index: 4, startFrame: 0, endFrame: 1667, fps: 15, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1 },
        { name: "shoot", index: 5, startFrame: 0, endFrame: 2333, fps: 30, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 29, actWeight: 1, events: [{ frame: 28, event: 1, options: "" }, { frame: 56, event: 2, options: "" }] },
        { name: "flinch1", index: 6, startFrame: 0, endFrame: 400, fps: 20, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "flinch2", index: 7, startFrame: 0, endFrame: 2000, fps: 20, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 27, actWeight: 1 },
        { name: "fall", index: 8, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "forward", index: 9, startFrame: 0, endFrame: 1200, fps: 15, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "backward", index: 10, startFrame: 0, endFrame: 1667, fps: 15, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "up", index: 11, startFrame: 0, endFrame: 1533, fps: 15, numFrames: 24, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "down", index: 12, startFrame: 0, endFrame: 1800, fps: 15, numFrames: 28, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "right", index: 13, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "left", index: 14, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "float", index: 15, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "walk", index: 16, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "run", index: 17, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "die1", index: 18, startFrame: 0, endFrame: 2500, fps: 20, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1 }
    ]
}
