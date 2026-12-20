// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property string levelName: ""
    property bool returning: false

    name: "rear"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            root.advance(name)
        }
    }

    function start(params) {
        levelName = monster.levelNames[monster.level]
        returning = false
        monster.playMove(levelName + "_Rotate")
    }

    function advance(name) {
        if (name === levelName + "_Rotate" && returning) {
            finish()
            return
        }
        if (name === levelName + "_Rotate") {
            monster.playMove(levelName + "_Rear")
            return
        }
        if (returning) {
            monster.playMove(levelName + "_Rotate", "BACKWARD")
            return
        }
        if (monster.noiseBehind() && monster.memory.level === monster.level) {
            monster.playMove(levelName + "_Rear_Idle")
            return
        }
        returning = true
        monster.playMove(levelName + "_Rear", "BACKWARD")
    }
}
