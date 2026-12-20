// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    name: "sink"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            root.down()
        }
    }

    function start(params) {
        monster.memory.forget()
        down()
    }

    function down() {
        if (monster.level > 0) {
            monster.level -= 1
            monster.playMove(monster.levelMoves[monster.level], "BACKWARD")
            return
        }
        if (monster.level === 0) {
            monster.level = -1
            monster.playMove("Temp1_to_Floor", "BACKWARD")
            return
        }
        if (monster.sequences[monster.sequence].name === "Temp1_to_Floor") {
            monster.playMove("rise_to_Temp1", "BACKWARD")
            return
        }
        monster.health = monster.fullHealth
        finish()
    }
}
