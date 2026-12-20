// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    classname: "player_weaponstrip"
    solid: false

    use: () => player.removeAllItems()
}
