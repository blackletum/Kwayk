// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property real fade: 0

    property real brightness: 100
    property real filled: 0

    anchors.fill: parent

    Item {
        width: 640
        height: 480

        anchors.left: parent.left
        anchors.bottom: parent.bottom

        scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
        transformOrigin: Item.BottomLeft

        Game.HudSprite {
            id: suitEmpty
            x: 160
            y: 432
            sprite: "640hud7.png"
            rect: Qt.rect(40, 24, 40, 40)
            brightness: root.brightness
        }

        Game.HudSprite {
            id: suitFull
            visible: root.filled > 0
            x: 160
            y: 432 + 40 - root.filled
            sprite: "640hud7.png"
            rect: Qt.rect(0, 24 + 40 - root.filled, 40, root.filled)
            brightness: root.brightness
        }

        Game.Num {
            id: armorNum
            x: 200
            y: 440
            digits: 3
            brightness: root.brightness
        }
    }

    function update() {
        if (!visible) {
            clear()
            return
        }

        const armor = Math.max(0, Math.floor(player.armorvalue))
        if (armorNum.str !== "" && Number(armorNum.str) !== armor)
            fade = 5
        fade = Math.max(0, fade - frameTime)
        armorNum.str = armor

        filled = 40 - Math.floor(40 * (100 - Math.min(100, armor)) / 100)
        brightness = 100 + fade / 5 * 128
    }

    function clear() {
        armorNum.str = ""
        fade = 0
    }
}
