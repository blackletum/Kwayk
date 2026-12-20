// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int rotatingStartOn: 1
    readonly property int rotatingBackwards: 2
    readonly property int rotatingRoll: 4
    readonly property int rotatingPitch: 8
    readonly property int rotatingAcceleration: 16
    readonly property int rotatingHurt: 32
    readonly property int rotatingNotSolid: 64
    readonly property int rotatingSoundSmall: 128
    readonly property int rotatingSoundMedium: 256

    property real speed: 0
    property real fanfriction: 0
    property real dmg: 0
    property real damageFinished: 0
    property int sounds: 0
    property string message: ""
    property real volume: 0
    property bool looped: false

    readonly property string soundRecord: {
        if (message)
            return message
        if (sounds >= 1 && sounds <= 5)
            return "fans/fan" + sounds + ".wav"
        return ""
    }

    readonly property bool turning: !removed && avelocity.length() > 0

    classname: "func_rotating"
    solid: !(spawnflags & rotatingNotSolid)
    use: rotatingUse
    blocked: rotatingBlocked
    touch: (spawnflags & rotatingHurt) ? hurtTouch : null

    onTurningChanged: {
        if (turning)
            moveSound.play()
        else
            moveSound.stop()
    }

    Combat {
        id: combat
    }

    Sound {
        id: moveSound
        ent: root
        attenuationType: {
            if (root.spawnflags & root.rotatingSoundSmall)
                return Defs.attnSmall
            if (root.spawnflags & root.rotatingSoundMedium)
                return Defs.attnMedium
            return Defs.attnNorm
        }
        source: root.soundRecord ? Qt.resolvedUrl("../Assets/sounds/" + root.soundRecord) : ""
        volume: root.speed > 0 ? Math.min(root.avelocity.length() / root.speed, 1) * root.volume / 10 : 0
        loops: root.looped ? -1 : 1
        preload: true
    }

    Component.onCompleted: {
        if (!fanfriction)
            fanfriction = 100

        axis = (spawnflags & rotatingRoll) ? Qt.vector3d(0, 0, -1)
             : (spawnflags & rotatingPitch) ? Qt.vector3d(-1, 0, 0)
             : Qt.vector3d(0, 1, 0)
        if (spawnflags & rotatingBackwards)
            axis = axis.times(-1)

        __state = "OFF"

        if (spawnflags & rotatingStartOn) {
            th.think = () => rotatingUse(root, root, useToggle, 0)
            th.nextthink = ltime + 1.5
        }
    }

    function rotatingUse(other, caller, useType, value) {
        if (speed <= 0)
            return

        if (__state === "DOWN")
            return

        if (__state !== "OFF") {
            __state = "DOWN"
            th.think = spinDown
            th.nextthink = ltime + 0.1
            return
        }

        if (spawnflags & rotatingAcceleration) {
            __state = "UP"
            th.think = spinUp
            th.nextthink = ltime + 0.1
            return
        }

        avelocity = axis.times(speed)
        __state = "ON"
        spin()
    }

    function resume(state) {
        if (__state === "ON") {
            spin()
        } else if (__state === "UP") {
            th.think = spinUp
            th.nextthink = ltime + 0.1
        } else if (__state === "DOWN") {
            th.think = spinDown
            th.nextthink = ltime + 0.1
        } else if (state.wait >= 0) {
            th.think = () => rotatingUse(root, root, useToggle, 0)
            th.nextthink = ltime + state.wait
        }
    }

    function spin() {
        th.think = spin
        th.nextthink = ltime + 10
    }

    function spinUp() {
        const next = avelocity.dotProduct(axis) + speed * fanfriction / 100
        if (next >= speed) {
            avelocity = axis.times(speed)
            __state = "ON"
            spin()
            return
        }

        avelocity = axis.times(next)
        th.think = spinUp
        th.nextthink = ltime + 0.1
    }

    function spinDown() {
        const next = avelocity.dotProduct(axis) - speed * fanfriction / 100
        if (next <= 0) {
            avelocity = Qt.vector3d(0, 0, 0)
            __state = "OFF"
            th.nextthink = -1
            return
        }

        avelocity = axis.times(next)
        th.think = spinDown
        th.nextthink = ltime + 0.1
    }

    function rotatingBlocked(other) {
        if (!other || !dmg || time < damageFinished)
            return
        damageFinished = time + 0.1
        combat.t_damage(other, root, root, dmg, "crush")
    }

    function hurtTouch(other) {
        if (!other.takedamage || !(other.health > 0) || time < damageFinished)
            return
        const damage = Math.abs(avelocity.dotProduct(axis)) / 10
        if (damage <= 0)
            return
        damageFinished = time + 0.1

        const delta = other.position.minus(root.position)
        const dir = delta.minus(axis.times(delta.dotProduct(axis))).normalized()
        other.velocity = dir.times(damage / 100)
        combat.t_damage(other, root, root, damage, "crush")
    }
}
