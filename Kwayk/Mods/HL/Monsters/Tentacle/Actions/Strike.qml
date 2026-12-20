// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Play {
    id: root

    readonly property int eventHit: 1
    readonly property int eventSwing: 3
    readonly property int eventSwung: 4

    property bool swinging: false

    name: "strike"

    onRunningChanged: {
        if (!running)
            swinging = false
    }

    onSequenceEvent: (event, options) => {
        if (event === root.eventSwing)
            root.swinging = true
        else if (event === root.eventSwung)
            root.swinging = false
        else if (event === root.eventHit) {
            root.monster.strikeAll()
            root.monster.knock(20)
        }
    }

    function start(params) {
        mode = "ONCE"
        swinging = false
        monster.playMove(monster.levelNames[monster.level] + "_Strike", mode)
    }
}
