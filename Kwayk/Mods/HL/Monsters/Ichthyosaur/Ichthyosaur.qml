// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/contents.js" as Contents
import "../../js/helpers.js" as Helpers

SwimmingMonster {
    id: root

    readonly property real calmSpeed: 0.8
    readonly property real alarmedSpeed: 1.5
    readonly property real fullSpeed: 4
    readonly property real circleRadius: 3.8
    readonly property real attackTime: 6
    readonly property real watchTime: 8
    readonly property real retreatDistance: 4
    readonly property real retreatTime: 3

    readonly property alias ragdoll: ragdoll
    property string phase: "watch"
    readonly property bool rage: phase === "attack"
    property bool provoked: false
    property bool alarmed: false
    property real attackStarted: 0
    property real watchFinished: -1
    property bool thrashing: false
    property real thrashFinished: 0
    property real blockedSince: -1
    property bool blinking: false
    property real blinkFinished: 0
    property url eyeSource
    readonly property string eye: blinking ? "close_eye" : rage ? "mad_eye" : "baseeye"
    property vector3d spineUp: Qt.vector3d(0, 1, 0)
    property real idleFinished: 0
    property real alertFinished: 0

    classname: "monster_ichthyosaur"
    componentUrl: Qt.resolvedUrl("Ichthyosaur.qml")
    side: "alienMonsters"
    modelComponent: Assets.Icky {}
    health: 200
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.32, -0.32, -0.32)
    maxs: Qt.vector3d(0.32, 0.32, 0.32)
    view_ofs: Qt.vector3d(0, 0.14, 0)
    busy: hostile.enemy !== null

    bodyShape: BoxShape {
        extents: root.size
    }

    acceleration: 4
    slowSpeed: calmSpeed
    turnRate: 100
    minYawSpeed: 80
    maxYawSpeed: 400
    pitchSpeed: 50
    maxPitch: 80
    maxRoll: 20
    maxBend: 15
    probeRange: 1.5
    sideRange: 0.7
    jumpSpeed: 2
    swimSequence: "swim"
    thrustSequence: "thrust"
    thrustSpeed: 1.8
    sequenceSpeed: 1.5
    controllerValues: [bend, bend, bend, bend]

    pain: (attacker, damage) => root.feelPain(attacker, damage)
    die: () => root.dieInWater()
    use: (activator, caller, useType, value) => root.toggleRage()

    controllers: [
        { bone: "tail", type: 0x0010, axis: Qt.vector3d(0, 1, 0), index: 0, start: -45, end: 45 },
        { bone: "tail1", type: 0x0010, axis: Qt.vector3d(0, 1, 0), index: 1, start: -45, end: 45 },
        { bone: "tail2", type: 0x0010, axis: Qt.vector3d(0, 1, 0), index: 2, start: -45, end: 45 },
        { bone: "tail3", type: 0x0010, axis: Qt.vector3d(0, 1, 0), index: 3, start: -45, end: 45 }
    ]

    Component.onCompleted: {
        setEye()
        blinkThink.next(blink)
        idleFinished = time + 5 + Math.random() * 10
    }

    onEyeChanged: setEye()

    Connections {
        target: root
        function onModelItemChanged() { root.setEye() }
    }

    Sight {
        id: sight
        range: 20.48
        fov: 135
    }

    Hearing {
        onSensed: data => root.alarmed = true
    }

    Hostile {
        id: hostile
        senses: [sight]
    }

    Cruise {
        id: cruise
    }

    SwimChase {
        id: chase
    }

    SwimAway {
        id: swimAway
    }

    Circle {
        id: circle
    }

    Bite {
        id: bite
        activity: 30
        range: 0.64
        angle: 45
        blows: [
            { event: 1, damage: 35, side: -3 },
            { event: 2, damage: 35, side: -3 }
        ]
        viewRoll: 18
        viewPunch: 5
        yank: Qt.vector2d(90, 35)
        sees: () => hostile.enemyVisible
        mouth: 0.32
        bubbles: 16

        onStruck: hit => Helpers.randomItem([ichyBite1Sound, ichyBite2Sound]).play()
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: IchthyosaurRagdoll {}
        buoyancy: 1.3
        deadBodyNeeded: false
    }

    // heard as far as 16.67
    Sound {
        id: ichyIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_idle1.wav")
    }

    Sound {
        id: ichyIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_idle2.wav")
    }

    Sound {
        id: ichyIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_idle3.wav")
    }

    Sound {
        id: ichyIdle4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_idle4.wav")
    }

    Sound {
        id: ichyAlert2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_alert2.wav")
    }

    Sound {
        id: ichyAlert3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 2
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_alert3.wav")
    }

    Sound {
        id: ichyAttack1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1.3
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_attack1.wav")
    }

    Sound {
        id: ichyAttack2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_attack2.wav")
    }

    Sound {
        id: ichyBite1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: 0.6
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_bite1.wav")
    }

    Sound {
        id: ichyBite2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: 0.6
        length: 1.5
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_bite2.wav")
    }

    Sound {
        id: ichyPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_pain2.wav")
    }

    Sound {
        id: ichyPain3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_pain3.wav")
    }

    Sound {
        id: ichyPain5Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 1.3
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_pain5.wav")
    }

    Sound {
        id: ichyDie2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 3.1
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_die2.wav")
    }

    Sound {
        id: ichyDie4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.6
        length: 3.1
        source: Qt.resolvedUrl("../../Assets/sounds/ichy/ichy_die4.wav")
    }

    Think {
        id: blinkThink
        running: !root.dead
    }

    Connections {
        target: world
        enabled: root.dead && ragdoll.loose && ragdoll.body !== null
        function onPhysics() { root.turnBellyUp() }
    }

    function blink() {
        blinkThink.next(blink)
        if (blinking) {
            blinking = time < blinkFinished
        } else if (Math.random() < 1 / 35) {
            blinking = true
            blinkFinished = time + 0.2
        }
    }

    function setEye() {
        for (const obj of modelItem?.data ?? []) {
            if (obj.objectName !== "images/mad_eye.png")
                continue
            if (!eyeSource.toString())
                eyeSource = obj.source
            obj.source = eyeSource.toString().replace(/mad_eye\.png$/, eye + ".png")
        }
    }

    function feelPain(attacker, damage) {
        if (time >= painFinished) {
            painFinished = time + 0.6
            Helpers.randomItem([ichyPain2Sound, ichyPain3Sound, ichyPain5Sound]).play()
        }
        hostile.pain(attacker, damage)
        if (!provoked)
            provoke()
    }

    onTouched: other => {
        if (dead || !(other.health > 0) || !hostile.isEnemy(other))
            return
        hostile.enemy = other
        if (!provoked)
            provoke()
    }

    function toggleRage() {
        if (rage)
            retreat()
        else
            provoke()
    }

    function provoke() {
        provoked = true
        attack()
    }

    function inWater(ent) {
        return Contents.pointContents(ent.position.plus(ent.center)).inWater
    }

    function chooseEnemy() {
        if (provoked || waitsForScript)
            return
        if (hostile.enemy?.health > 0 && inWater(hostile.enemy))
            return
        const wet = sight.seen.find(ent => hostile.isEnemy(ent) && inWater(ent))
        if (wet)
            hostile.enemy = wet
    }

    function watching(enemy) {
        if (!inWater(enemy)) {
            watchFinished = -1
            return true
        }
        if (watchFinished < 0)
            watchFinished = time + watchTime
        return time < watchFinished
    }

    function decide() {
        if (thrashing) {
            if (time < thrashFinished)
                return
            thrashing = false
            stopAction(play)
        }
        if (checkStuck())
            return

        chooseEnemy()
        if (!hostile.track() || !hostile.enemyVisible) {
            lose()
            return
        }
        const enemy = hostile.enemy
        alarmed = true
        if (!provoked && watching(enemy)) {
            if (!circle.running) {
                startAction(circle, { target: enemy, speed: alarmedSpeed, radius: circleRadius })
                alertFinished = time + 3 + Math.random() * 2
            } else if (time >= alertFinished) {
                alertFinished = time + 3 + Math.random() * 2
                Helpers.randomItem([ichyAlert2Sound, ichyAlert3Sound]).play()
            }
            return
        }

        if (phase === "retreat") {
            if (swimAway.running)
                return
            attack()
        }
        if (phase === "attack" && time - attackStarted >= attackTime) {
            retreat()
            return
        }
        if (phase === "watch")
            provoke()

        if (bite.ready(enemy))
            startAction(bite, { target: enemy })
        if (!chase.running)
            startAction(chase, { target: enemy, speed: fullSpeed })
    }

    function attack() {
        phase = "attack"
        attackStarted = time
        Helpers.randomItem([ichyAttack1Sound, ichyAttack2Sound]).play()
    }

    function retreat() {
        const enemy = hostile.enemy
        if (!enemy) {
            phase = "watch"
            return
        }
        phase = "retreat"
        stopAction(bite)
        startAction(swimAway, { target: enemy, speed: fullSpeed, distance: retreatDistance, duration: retreatTime })
    }

    function lose() {
        phase = "watch"
        watchFinished = -1
        if (time >= idleFinished) {
            idleFinished = time + 5 + Math.random() * 10
            Helpers.randomItem([ichyIdle1Sound, ichyIdle2Sound, ichyIdle3Sound, ichyIdle4Sound]).play()
        }
        const speed = alarmed ? alarmedSpeed : calmSpeed
        if (!cruise.running || cruise.speed !== speed)
            startAction(cruise, { speed })
    }

    function checkStuck() {
        if (!blocked) {
            blockedSince = -1
            return false
        }
        if (blockedSince < 0)
            blockedSince = time
        if (time - blockedSince < 0.5)
            return false
        blockedSince = -1
        const enemy = hostile.enemy
        if (enemy && enemy.position.plus(enemy.center).minus(middle()).length() < 1)
            return false
        thrashing = true
        thrashFinished = time + 2
        if (channelOwners.move)
            stopAction(channelOwners.move)
        wishVelocity = Qt.vector3d(0, 0, 0)
        startAction(play, { name: "thrust", mode: "LOOP" })
        return true
    }

    function dieInWater() {
        spineUp = modelItem.spine.sceneRotation.inverted().times(modelItem.sceneRotation.times(Qt.vector3d(0, 1, 0)))
        Helpers.randomItem([ichyDie2Sound, ichyDie4Sound]).play()
        ragdoll.fall()
    }

    function turnBellyUp() {
        if (!ragdoll.body.isActive())
            return
        const part = ragdoll.body.body(modelItem.spine.objectName)
        if (!part || !Contents.pointContents(part.getCenterOfMassPosition()).inWater)
            return
        const up = modelItem.spine.sceneRotation.times(spineUp)
        part.addTorque(up.crossProduct(Qt.vector3d(0, -1, 0)).times(8))
    }

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 10000, fps: 15, numFrames: 151, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "swim", index: 1, startFrame: 0, endFrame: 2000, fps: 50, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "thrust", index: 2, startFrame: 0, endFrame: 1000, fps: 17, numFrames: 18, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "die1", index: 3, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1 },
        { name: "die2", index: 4, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 39, actWeight: 1 },
        { name: "smflinch", index: 5, startFrame: 0, endFrame: 267, fps: 30, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "bgflinch", index: 6, startFrame: 0, endFrame: 767, fps: 30, numFrames: 24, linearMovement: Qt.vector3d(0, 0, 0), activity: 27, actWeight: 1 },
        { name: "bellyup", index: 7, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "bite_r", index: 8, startFrame: 0, endFrame: 1133, fps: 15, numFrames: 18, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 30, actWeight: 1, events: [{ frame: 9, event: 1, options: "" }] },
        { name: "bite_l", index: 9, startFrame: 0, endFrame: 1133, fps: 15, numFrames: 18, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 30, actWeight: 1, events: [{ frame: 9, event: 2, options: "" }] },
        { name: "srattack1", index: 10, startFrame: 0, endFrame: 1700, fps: 30, numFrames: 52, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 30, actWeight: 1, events: [{ frame: 14, event: 1, options: "" }, { frame: 26, event: 2, options: "" }] },
        { name: "rturn", index: 11, startFrame: 0, endFrame: 1167, fps: 30, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lturn", index: 12, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "180turn", index: 13, startFrame: 0, endFrame: 1333, fps: 30, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "hitcage", index: 14, startFrame: 0, endFrame: 1143, fps: 14, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "new_ickyjump", index: 15, startFrame: 0, endFrame: 1889, fps: 18, numFrames: 35, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 4, event: 1003, options: "catwalk" }, { frame: 7, event: 1003, options: "iscream" }] }
    ]
}
