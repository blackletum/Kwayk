// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Pusher {
    id: root

    readonly property int pendulumStartOn: 1
    readonly property int pendulumNotSolid: 8
    readonly property int pendulumAutoReturn: 16
    readonly property int pendulumRoll: 64
    readonly property int pendulumPitch: 128

    property real distance: 0
    property real speed: 100
    property real damp: 0

    property real acceleration: 0
    property real center: 0
    property real swingSpeed: 0
    property real dampSpeed: 0
    property real lastTime: 0
    property bool swinging: false

    classname: "func_pendulum"
    solid: !(spawnflags & pendulumNotSolid)
    use: pendulumUse

    Component.onCompleted: {
        if (!distance)
            return

        axis = (spawnflags & pendulumRoll) ? Qt.vector3d(0, 0, -1)
             : (spawnflags & pendulumPitch) ? Qt.vector3d(-1, 0, 0)
             : Qt.vector3d(0, 1, 0)
        pos1 = root.eulerRotation
        acceleration = speed * speed / (2 * Math.abs(distance))
        center = axisAngle + distance / 2

        if (spawnflags & pendulumStartOn) {
            th.think = () => pendulumUse(root, root, useToggle, 0)
            th.nextthink = ltime + 0.1
        }
    }

    function saveOwnState() {
        return Object.assign(pusherState(), { swinging, swingSpeed, dampSpeed })
    }

    function resume(state) {
        swinging = state.swinging
        swingSpeed = state.swingSpeed
        dampSpeed = state.dampSpeed
        if (swinging) {
            lastTime = ltime
            th.think = swing
            th.nextthink = ltime + 0.1
        } else if (state.wait >= 0 && avelocity.length() > 0) {
            mover.calcAngle(pos1, speed, null)
        } else if (state.wait >= 0) {
            th.think = () => pendulumUse(root, root, useToggle, 0)
            th.nextthink = ltime + state.wait
        }
    }

    function pendulumUse(other, caller, useType, value) {
        if (!distance)
            return

        if (swinging) {
            swinging = false
            if (spawnflags & pendulumAutoReturn) {
                mover.calcAngle(pos1, speed, null)
                return
            }
            avelocity = Qt.vector3d(0, 0, 0)
            th.nextthink = -1
            return
        }

        swinging = true
        swingSpeed = 0
        dampSpeed = speed
        lastTime = ltime
        th.think = swing
        th.nextthink = ltime + 0.1
    }

    function swing() {
        const dt = ltime - lastTime
        lastTime = ltime

        swingSpeed += axisAngle > center ? -acceleration * dt : acceleration * dt
        swingSpeed = M.bound(-speed, swingSpeed, speed)

        if (damp) {
            dampSpeed -= damp * 0.001 * dampSpeed * dt
            swingSpeed = M.bound(-dampSpeed, swingSpeed, dampSpeed)
            if (dampSpeed < 30) {
                root.eulerRotation = root.eulerRotation.plus(axis.times(center - axisAngle))
                swinging = false
                avelocity = Qt.vector3d(0, 0, 0)
                th.nextthink = -1
                return
            }
        }

        avelocity = axis.times(swingSpeed)
        th.think = swing
        th.nextthink = ltime + 0.1
    }
}
