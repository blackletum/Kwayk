// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int changeStartBottom: 8
    readonly property int changeRotateOnly: 16
    readonly property int changeRoll: 64
    readonly property int changePitch: 128

    property string toptrack: ""
    property string bottomtrack: ""
    property string train: ""
    property real height: size.y - 0.08
    property real angle: 0
    property real speed: 1.5
    property int movesnd: 0
    property int stopsnd: 0
    property real volume: 0

    property var top: null
    property var bottom: null
    readonly property var ownTrack: __state === "TOP" ? top : bottom
    readonly property bool moving: __state === "DOWN" || __state === "UP"
    property vector3d topAngles: Qt.vector3d(0, 0, 0)
    property vector3d bottomAngles: Qt.vector3d(0, 0, 0)
    property vector3d finaldest: Qt.vector3d(0, 0, 0)
    property vector3d finalangle: Qt.vector3d(0, 0, 0)
    property real rideTime: 0

    property var tracktrain: null
    property vector3d trainOffset: Qt.vector3d(0, 0, 0)
    property vector3d trainAngles: Qt.vector3d(0, 0, 0)
    property real startAngle: 0

    readonly property real loudness: volume > 0 ? Math.min(volume, 1) : 0.85

    classname: "func_trackchange"
    blocked: changeBlocked
    use: trackChangeUse

    Combat {
        id: combat
    }

    Sound {
        id: moveSound
        ent: root
        offset: root.center
        attenuationType: Defs.attnNorm
        loops: -1
        volume: root.loudness
        preload: true
        source: root.platMoveSound(root.movesnd)
    }

    Sound {
        id: stopSound
        ent: root
        offset: root.center
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: root.loudness
        length: 2.2
        source: root.platStopSound(root.stopsnd)
    }

    Sound {
        id: button11Sound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../Assets/sounds/buttons/button11.wav")
    }

    Connections {
        target: world
        enabled: root.tracktrain !== null
        function onPhysics() {
            root.carry()
        }
    }

    Component.onCompleted: {
        axis = (spawnflags & changeRoll) ? Qt.vector3d(0, 0, -1)
             : (spawnflags & changePitch) ? Qt.vector3d(-1, 0, 0)
             : Qt.vector3d(0, 1, 0)

        pos1 = root.position
        pos2 = (spawnflags & changeRotateOnly) ? pos1 : pos1.minus(Qt.vector3d(0, height, 0))
        bottomAngles = root.eulerRotation
        topAngles = bottomAngles.plus(axis.times(angle))

        if (spawnflags & changeStartBottom) {
            root.position = pos2
            __state = "BOTTOM"
        } else {
            root.eulerRotation = topAngles
            __state = "TOP"
        }

        th.think = find
        th.nextthink = ltime + 0.1
    }

    function trackChangeUse(activator, caller, useType, value) {
        if (moving)
            return

        const other = world.find("targetname", train)[0] ?? null
        if (!other || !byOwnTrack(other)) {
            ride(null)
            return
        }
        if (other.currentSpeed) {
            button11Sound.play()
            return
        }

        const dist = trainDistance(other)
        if (dist < other.wheels)
            ride(other)
        else if (dist > other.wheels + 1.5)
            ride(null)
        else
            button11Sound.play()
    }

    function find() {
        const box = root.position.plus(center)
        top = world.find("targetname", toptrack)[0]?.nearest(box) ?? null
        bottom = world.find("targetname", bottomtrack)[0]?.nearest(box) ?? null
        updateSwitch()
    }

    function resume(state) {
        th.think = find
        th.nextthink = ltime + 0.1
    }

    function updateSwitch() {
        setOpen(top, __state === "TOP")
        setOpen(bottom, __state === "BOTTOM")
    }

    function setOpen(point, open) {
        if (!point)
            return
        if (open)
            point.spawnflags &= ~point.trackDisabled
        else
            point.spawnflags |= point.trackDisabled
    }

    function byOwnTrack(other) {
        const own = ownTrack
        if (!own || !other.track)
            return false
        return other.track === own || other.track === own.prevTrack || other.track === own.nextTrack
    }

    function trainDistance(other) {
        return Math.hypot(other.position.x - root.position.x, other.position.z - root.position.z)
    }

    function ride(other) {
        tracktrain = other
        if (other) {
            other.leaveTrack()
            other.carrier = root
            trainOffset = other.position.minus(root.position)
            trainAngles = other.eulerRotation
            startAngle = axisAngle
        }

        const down = __state === "TOP"
        __state = down ? "DOWN" : "UP"
        finaldest = down ? pos2 : pos1
        finalangle = down ? bottomAngles : topAngles

        rideTime = (spawnflags & changeRotateOnly) ? Math.abs(angle) / speed : height / speed
        velocity = finaldest.minus(root.position).times(1 / rideTime)
        avelocity = finalangle.minus(root.eulerRotation).times(1 / rideTime)
        th.think = arrive
        th.nextthink = ltime + rideTime
        moveSound.play()

        updateSwitch()
    }

    function changeBlocked(other) {
        if (!moving)
            return
        if (other)
            combat.t_damage(other, root, root, 1, "crush")

        const gone = rideTime - (th.nextthink - ltime)
        const down = __state === "UP"
        __state = down ? "DOWN" : "UP"
        finaldest = down ? pos2 : pos1
        finalangle = down ? bottomAngles : topAngles
        velocity = velocity.times(-1)
        avelocity = avelocity.times(-1)
        th.nextthink = ltime + gone
    }

    function carry() {
        const turned = axisAngle - startAngle
        const turn = Quaternion.fromAxisAndAngle(axis, turned)
        tracktrain.position = root.position.plus(turn.times(trainOffset))
        tracktrain.eulerRotation = trainAngles.plus(axis.times(turned))
    }

    function arrive() {
        root.position = finaldest
        root.eulerRotation = finalangle
        velocity = Qt.vector3d(0, 0, 0)
        avelocity = Qt.vector3d(0, 0, 0)
        th.nextthink = -1
        if (tracktrain)
            carry()
        __state = __state === "DOWN" ? "BOTTOM" : "TOP"
        moveSound.stop()
        stopSound.play()

        if (!tracktrain) {
            updateSwitch()
            return
        }

        const other = tracktrain
        tracktrain = null
        other.carrier = null
        other.track = ownTrack?.nearest(other.position) ?? null
        updateSwitch()
        trainArrived(other)
    }

    function trainArrived(other) {
        if (other.currentSpeed)
            other.next()
    }
}
