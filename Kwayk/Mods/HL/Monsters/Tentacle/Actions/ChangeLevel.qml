// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Play {
    id: root

    name: "changeLevel"

    function start(params) {
        if (params.up) {
            mode = "ONCE"
            monster.playMove(monster.levelMoves[monster.level], mode)
            monster.level += 1
            return
        }
        monster.level -= 1
        mode = "BACKWARD"
        monster.playMove(monster.levelMoves[monster.level], mode)
    }
}
