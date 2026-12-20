// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Play {
    name: "deploy"

    function start(params) {
        mode = "ONCE"
        monster.shine(true)
        monster.animate("delpoy", mode)
    }
}
