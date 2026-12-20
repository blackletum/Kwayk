// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property color color: Game.Defs.hudAmber
    property real brightness: 100
    property int spent: 0
    property bool on: false

    anchors.fill: parent

    Item {
        width: 640
        height: 480

        anchors.right: parent.right
        anchors.top: parent.top

        scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
        transformOrigin: Item.TopRight

        Game.HudSprite {
            id: flashEmpty
            x: 640 - 48
            y: 16
            sprite: "640hud7.png"
            rect: Qt.rect(112, 24, 32, 32)
            color: root.color
            brightness: root.brightness
        }

        Game.HudSprite {
            id: flashFull
            visible: root.spent < 32
            x: 640 - 48 + root.spent
            y: 16
            sprite: "640hud7.png"
            rect: Qt.rect(160 + root.spent, 24, 32 - root.spent, 32)
            color: root.color
            brightness: root.brightness
        }

        Game.HudSprite {
            id: flashBeam
            visible: root.on
            x: 640 - 16
            y: 16
            sprite: "640hud7.png"
            rect: Qt.rect(144, 24, 16, 32)
            color: root.color
            brightness: root.brightness
        }
    }

    function update() {
        if (!visible)
            return

        const battery = player.flashlight.battery
        on = player.flashlight.visible
        spent = Math.floor(32 * (1 - battery / 100))
        color = battery < 20 ? Game.Defs.hudRed : Game.Defs.hudAmber
        brightness = on ? 225 : 100
    }
}
