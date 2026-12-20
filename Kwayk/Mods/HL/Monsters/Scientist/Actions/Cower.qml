// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property real durationFinished: 0
    property bool rising: false

    name: "cower"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            if (root.rising)
                root.finish()
            else
                root.monster.animate("crouch_idle", "ONCE")
        }
    }

    function start(params) {
        durationFinished = time + params.duration
        rising = false
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        monster.animate("crouch", "ONCE")
    }

    function update(dt) {
        if (rising || time < durationFinished)
            return
        rising = true
        monster.animate("crouchstand", "ONCE")
    }
}
