// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Fade {
    property real loadtime: 0

    classname: "player_loadsaved"

    use: () => {
        start()
        th.next(load, loadtime)
    }

    function load() {
        game.restart()
    }
}
