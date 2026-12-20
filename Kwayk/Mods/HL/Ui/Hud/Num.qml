// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property string str: ""
    property int digits: 0
    property color color: Game.Defs.hudAmber
    property real brightness: 255

    readonly property int count: str.length > digits ? digits : str.length

    implicitWidth: digits * 20
    implicitHeight: 24

    Repeater {
        model: root.count
        Game.HudSprite {
            x: (root.digits - index - 1) * 20
            sprite: "640hud7.png"
            rect: Qt.rect(24 * Number(root.str.charAt(root.str.length - index - 1)), 0, 20, 24)
            color: root.color
            brightness: root.brightness
        }
    }
}
