// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../js/helpers.js" as Helpers

SwimmingMonster {
    id: root

    readonly property real calmSpeed: 0.5
    readonly property real chaseSpeed: 1

    readonly property alias ragdoll: ragdoll
    property real chaseFinished: 0
    property real biteStarted: -1
    property real restFinished: 0
    property real biteSoundFinished: 0

    classname: "monster_leech"
    componentUrl: Qt.resolvedUrl("Leech.qml")
    side: "alienVermin"
    modelComponent: Assets.Leech {}
    health: 2
    takedamage: damageYes
    yellowBlood: true
    busy: hostile.enemy !== null
    mins: Qt.vector3d(-0.01, -0.01, -0.01)
    maxs: Qt.vector3d(0.01, 0.01, 0.01)

    bodyShape: SphereShape {
        diameter: 0.02
    }

    acceleration: 0.8
    slowSpeed: calmSpeed
    minYawSpeed: 90
    maxYawSpeed: 90
    pitchSpeed: 90
    maxPitch: 45
    maxRoll: 30
    probeRange: 0.45
    sideRange: 0.25
    jumpSpeed: 1
    thrustSequence: swimSequence
    thrustSpeed: calmSpeed
    sequenceSpeed: calmSpeed
    strandSequence: "hover"
    turnLeft: "leftturn"
    turnRight: "rightturn"

    pain: (attacker, damage) => root.pushedFrom(attacker)

    Sight {
        id: sight
        range: 7.5
        fov: 120
    }

    Depth {
        id: waterDepth
        margin: 0.2
    }

    Hostile {
        id: hostile
        senses: [sight]
    }

    Cruise {
        id: cruise
        turnAngle: 30
        depth: waterDepth
    }

    SwimChase {
        id: chase
        depth: waterDepth
    }

    SwimAway {
        id: swimAway
    }

    Bite {
        id: bite
        activity: 30
        range: 0.4
        angle: 25
        blows: [{ event: 1, damage: 2 }]

        onStruck: hit => {
            if (time < root.biteSoundFinished)
                return
            root.biteSoundFinished = time + 0.5
            Helpers.randomItem([leechBite1Sound, leechBite2Sound, leechBite3Sound]).play()
        }
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: LeechRagdoll {}
        buoyancy: 1.2
        deadBodyNeeded: false
    }

    // twice as far as usual
    Sound {
        id: leechAlert1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.4
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/leech/leech_alert1.wav")
    }

    Sound {
        id: leechAlert2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.4
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/leech/leech_alert2.wav")
    }

    Sound {
        id: leechBite1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/leech/leech_bite1.wav")
    }

    Sound {
        id: leechBite2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.2
        source: Qt.resolvedUrl("../../Assets/sounds/leech/leech_bite2.wav")
    }

    Sound {
        id: leechBite3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/leech/leech_bite3.wav")
    }

    Component.onCompleted: swimSequence = Math.random() < 0.5 ? "swim" : "swim2"

    function decide() {
        if (!inWaterAt(middle())) {
            leave()
            return
        }
        chooseEnemy()
        const enemy = hostile.enemy
        if (enemy && hostile.track() && !chaseOver(enemy)) {
            if (bite.ready(enemy)) {
                if (biteStarted < 0)
                    biteStarted = time
                startAction(bite, { target: enemy })
            }
            if (!chase.running)
                startAction(chase, { target: enemy, speed: chaseSpeed })
            return
        }
        if (!swimAway.running && !cruise.running)
            startAction(cruise, { speed: calmSpeed })
    }

    function chooseEnemy() {
        if (hostile.enemy || time < restFinished || waitsForScript)
            return
        const wet = sight.seen.find(ent => hostile.isEnemy(ent) && ent.waterlevel >= 1)
        if (!wet)
            return
        hostile.enemy = wet
        chaseFinished = time + 20
        biteStarted = -1
        Helpers.randomItem([leechAlert1Sound, leechAlert2Sound]).play()
    }

    function chaseOver(enemy) {
        const biting = biteStarted < 0 || time - biteStarted < 2
        if (time < chaseFinished && biting && enemy.waterlevel >= 1)
            return false
        leave()
        restFinished = time + M.random(3, 6)
        startAction(swimAway, { target: enemy, speed: chaseSpeed, distance: 1, duration: 2 })
        return true
    }

    function leave() {
        hostile.enemy = null
        stopAction(bite)
        stopAction(chase)
        stopAction(swimAway)
    }

    function pushedFrom(attacker) {
        if (!attacker || !body)
            return
        const away = middle().minus(attacker.position.plus(attacker.view_ofs)).normalized()
        body.setLinearVelocity(body.getLinearVelocity().plus(away.times(0.25)))
    }

    sequences: [
        { name: "swim", index: 0, startFrame: 0, endFrame: 750, fps: 40, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 6, actWeight: 1 },
        { name: "swim2", index: 1, startFrame: 0, endFrame: 750, fps: 40, numFrames: 31, linearMovement: Qt.vector3d(22.485965728759766, 0, 0), loop: true, activity: 6, actWeight: 1 },
        { name: "attack", index: 2, startFrame: 0, endFrame: 200, fps: 150, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 30, actWeight: 1, events: [{ frame: 0, event: 1, options: "" }] },
        { name: "hover", index: 3, startFrame: 0, endFrame: 900, fps: 50, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 24, actWeight: 1 },
        { name: "leftturn", index: 4, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: false, activity: 15, actWeight: 1 },
        { name: "rightturn", index: 5, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: false, activity: 16, actWeight: 1 },
        { name: "death", index: 6, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: false, activity: 36, actWeight: 1 },
        { name: "death_end", index: 7, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: false, activity: 38, actWeight: 1 }
    ]
}
