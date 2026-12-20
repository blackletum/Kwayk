// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property bool flown: false

    name: "pushed"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onOnGroundChanged() {
            if (!root.monster.onGround)
                root.flown = true
            else if (root.flown)
                root.finish()
        }
    }

    function start(params) {
        flown = false
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        const jumps = ["jump", "jump_variation1", "jump_variation2"]
        monster.animate(jumps[Math.floor(Math.random() * jumps.length)], "ONCE")
    }
}
