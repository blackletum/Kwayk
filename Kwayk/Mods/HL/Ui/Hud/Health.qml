// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property real fade: 0

    property color color: Game.Defs.hudAmber
    property real brightness: 100

    anchors.fill: parent

    Item {
        width: 640
        height: 480

        anchors.left: parent.left
        anchors.bottom: parent.bottom

        scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
        transformOrigin: Item.BottomLeft

        Game.HudSprite {
            id: cross
            x: 16
            y: 437
            sprite: "640hud7.png"
            rect: Qt.rect(80, 24, 32, 32)
            color: root.color
            brightness: root.brightness
        }

        Game.Num {
            id: healthNum
            x: 42
            y: 440
            digits: 3
            color: root.color
            brightness: root.brightness
        }

        Game.HudFill {
            id: divider
            x: 112
            y: 440
            width: 2
            height: 24
            brightness: root.brightness
        }
    }

    function update() {
        if (!visible) {
            clear()
            return
        }

        const health = Math.max(0, Math.ceil(player.health))
        if (healthNum.str !== "" && Number(healthNum.str) !== health)
            fade = 5
        fade = Math.max(0, fade - frameTime)
        healthNum.str = health

        color = health <= 25 ? Game.Defs.hudHealthRed : Game.Defs.hudAmber
        brightness = health <= 15 ? 255 : 100 + fade / 5 * 128
    }

    function clear() {
        healthNum.str = ""
        fade = 0
    }
}
