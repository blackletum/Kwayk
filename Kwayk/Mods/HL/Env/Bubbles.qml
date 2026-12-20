// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int bubblesStartOff: 1

    property int density: 0
    property real frequency: 0
    property real current: 0
    property real angle: 0

    property bool on: false

    readonly property real interval: frequency > 19 ? 0.5 : 2.5 - 0.1 * frequency
    readonly property vector3d drift: Qt.vector3d(Math.cos(angle * Math.PI / 180) * current, 0,
                                                  -Math.sin(angle * Math.PI / 180) * current)

    classname: "env_bubbles"
    solid: false
    visible: false
    use: bubblesUse

    Component.onCompleted: {
        if (spawnflags & bubblesStartOff)
            return

        on = true
        th.think = fizz
        th.nextthink = time + 2
    }

    function saveOwnState() {
        return { on }
    }

    function restoreOwnState(state) {
        on = state.on
        if (!on) {
            th.nextthink = 0
            return
        }
        th.think = fizz
        th.nextthink = time + 0.1
    }

    function bubblesUse(activator, caller, useType, value) {
        if ((on && useType === useOn) || (!on && useType === useOff))
            return

        if (on) {
            on = false
            th.nextthink = 0
            return
        }

        on = true
        th.think = fizz
        th.nextthink = time + 0.1
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/cl_tent.c, R_FizzEffect.
    function fizz() {
        const height = absmax.y - absmin.y
        for (let i = 0; i <= density; ++i) {
            const pos = Qt.vector3d(absmin.x + Math.random() * (absmax.x - absmin.x), absmin.y,
                                    absmin.z + Math.random() * (absmax.z - absmin.z))
            const rise = 0.8 + Math.random() * 0.6
            const life = height / rise - 0.1
            if (life > 0)
                particles.spawnBubble(pos, drift.plus(Qt.vector3d(0, rise, 0)), life)
        }
        th.nextthink = time + interval
    }
}
