// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    name: "rise"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            if (name === "rise_to_Temp1")
                root.monster.playMove("Temp1_to_Floor")
            else
                root.finish()
        }
    }

    function start(params) {
        monster.level = 0
        monster.playMove("rise_to_Temp1")
    }
}
