// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property var moves: []

    name: "burn"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            root.advance()
        }
    }

    function start(params) {
        moves = params.thrashing ? [] : monster.engineMoves()
        moves.push("Engine_death1")
        advance()
    }

    function advance() {
        if (moves.length) {
            monster.playMove(moves.shift())
            return
        }
        finish()
    }
}
