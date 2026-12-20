// Adapted from Xash3D FWGS, original code Copyright (C) 2008 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int shakeEverywhere: 1

    property real amplitude: 0
    property real frequency: 0
    property real duration: 0
    property real radius: 0

    readonly property real force: Math.min(amplitude, 16)
    readonly property real rate: Math.min(frequency, 256)
    readonly property real length: Math.min(duration, 16)

    property real shakeAmplitude: 0
    property real shakeTime: 0
    property real nextShake: 0
    property vector3d shakeTarget: Qt.vector3d(0, 0, 0)
    property real shakeTargetAngle: 0

    classname: "env_shake"
    use: shakeUse

    Connections {
        target: world
        enabled: player && player.activeShake === root

        function onPhysics() {
            root.calc()
        }
    }

    function shakeUse(activator, caller, useType, value) {
        const reach = spawnflags & shakeEverywhere ? 0 : radius
        if (!player || !player.onGround)
            return
        if (reach > 0 && player.scenePosition.minus(scenePosition).length() >= reach)
            return
        start()
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/parse/cl_parse.c, CL_ParseScreenShake.
    function start() {
        const current = player.activeShake ? player.activeShake.shakeAmplitude : 0
        shakeAmplitude = Math.max(force, current)
        shakeTime = time + length
        nextShake = 0
        player.activeShake = root
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/dll_int/cl_game.c, pfnCalcShake.
    function calc() {
        if (time > shakeTime || shakeAmplitude <= 0 || rate <= 0 || length <= 0) {
            player.shake = 0
            player.shakeOffset = Qt.vector3d(0, 0, 0)
            player.activeShake = null
            return
        }

        if (time > nextShake) {
            nextShake = time + rate / length
            shakeTarget = Qt.vector3d((Math.random() * 2 - 1) * shakeAmplitude,
                                      (Math.random() * 2 - 1) * shakeAmplitude,
                                      (Math.random() * 2 - 1) * shakeAmplitude)
            shakeTargetAngle = (Math.random() * 2 - 1) * shakeAmplitude * 0.25
        }

        const left = (shakeTime - time) / length
        const freq = left !== 0 ? rate * rate / left : 0
        const fraction = left * left * Math.sin(time * freq)

        player.shakeOffset = shakeTarget.times(fraction)
        player.shake = shakeTargetAngle * fraction

        shakeAmplitude -= shakeAmplitude * (frameTime / (rate * length))
    }
}
