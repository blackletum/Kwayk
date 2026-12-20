// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    readonly property var thrashes: ["Engine_Sway", "Engine_Swat", "Engine_Bob"]

    property var moves: []

    name: "thrash"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            root.advance()
        }
    }

    function start(params) {
        moves = monster.engineMoves()
        advance()
    }

    function advance() {
        if (moves.length) {
            monster.playMove(moves.shift())
            return
        }
        monster.playMove(thrashes[Math.floor(Math.random() * thrashes.length)])
    }
}
