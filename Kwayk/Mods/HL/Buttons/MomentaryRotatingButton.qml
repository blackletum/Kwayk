// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int momentaryNotUsable: 1
    readonly property int momentaryAutoReturn: 16
    readonly property int momentaryRoll: 64
    readonly property int momentaryPitch: 128

    property real speed: 100
    property real returnspeed: 0
    property real distance: 0

    property real startAngle: 0
    readonly property real travel: Math.abs(distance)
    readonly property real part: (axisAngle - startAngle) / travel
    property int direction: 1
    property bool held: false
    property int sounds: 0
    property real useFinished: 0

    classname: "momentary_rot_button"
    caps: (spawnflags & momentaryNotUsable) ? 0 : capHold

    use: wheelUse

    Sound {
        id: pressSound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.5
        source: root.buttonSound(root.sounds)
    }

    Component.onCompleted: {
        axis = (spawnflags & momentaryRoll) ? Qt.vector3d(0, 0, -1)
             : (spawnflags & momentaryPitch) ? Qt.vector3d(-1, 0, 0)
             : Qt.vector3d(0, 1, 0)
        startAngle = axisAngle
        direction = -1
        if (distance < 0) {
            startAngle = axisAngle + distance
            direction = 1
        }
    }

    function wheelUse(activator, caller, useType, value) {
        root.activator = activator
        const pressed = time >= useFinished
        useFinished = time + 0.1
        if (!held)
            direction = -direction
        held = true

        const heldPart = part
        const atEnd = direction > 0 ? heldPart >= 1 : heldPart <= 0
        const wheels = target ? world.find("target", target) : [root]
        for (const wheel of wheels) {
            if (!(wheel instanceof MomentaryRotatingButton))
                continue
            wheel.turn(heldPart, direction, wheel.speed)
            if (pressed && !atEnd)
                wheel.press()
        }

        // so they keep up with the wheel
        const ahead = avelocity.dotProduct(axis) * (th.nextthink - ltime)
        useTargets(useSet, (axisAngle + ahead - startAngle) / travel)
    }

    function press() {
        pressSound.play()
    }

    function turn(heldPart, heldDirection, rate) {
        th.think = stop
        if (heldDirection > 0 && heldPart >= 1) {
            root.eulerRotation = root.eulerRotation.plus(axis.times(startAngle + travel - axisAngle))
            avelocity = Qt.vector3d(0, 0, 0)
            th.nextthink = ltime + 0.1
            return
        }
        if (heldDirection < 0 && heldPart <= 0) {
            root.eulerRotation = root.eulerRotation.plus(axis.times(startAngle - axisAngle))
            avelocity = Qt.vector3d(0, 0, 0)
            th.nextthink = ltime + 0.1
            return
        }
        avelocity = axis.times(heldDirection * rate)
        th.nextthink = ltime + 0.2
    }

    function stop() {
        avelocity = Qt.vector3d(0, 0, 0)
        if (!held)
            return
        held = false

        if (!(spawnflags & momentaryAutoReturn) || returnspeed <= 0)
            return
        direction = -1
        th.think = goBack
        th.nextthink = ltime + 0.1
    }

    function goBack() {
        const heldPart = part
        const wheels = target ? world.find("target", target) : [root]
        for (const wheel of wheels) {
            if (wheel instanceof MomentaryRotatingButton)
                wheel.turn(heldPart, -1, wheel.returnspeed)
        }
        if (heldPart <= 0)
            return

        useTargets(useSet, heldPart)
        th.think = goBack
        th.nextthink = ltime + 0.1
    }
}
