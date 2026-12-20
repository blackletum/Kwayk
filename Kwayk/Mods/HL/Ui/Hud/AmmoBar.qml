// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property real fraction: 0
    readonly property int filled: fraction > 0 ? Math.max(1, Math.floor(20 * Math.min(1, fraction))) : 0

    width: 20
    height: 4

    Game.HudFill {
        visible: width > 0
        width: root.filled
        height: 4
        color: Game.Defs.hudGreen
    }

    Game.HudFill {
        visible: width > 0
        x: root.filled
        width: 20 - root.filled
        height: 4
        brightness: 128
    }
}
