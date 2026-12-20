// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property real radius: 0

    classname: "target_cdaudio"

    use: play

    Connections {
        target: world
        enabled: root.radius > 0 && !root.removed
        function onPhysics() {
            if (!player)
                return
            const middle = player.position.plus(player.center)
            if (middle.minus(root.position).length() > root.radius)
                return
            root.play()
        }
    }

    function play() {
        Music.play(health, false)
        subRemove()
    }
}
