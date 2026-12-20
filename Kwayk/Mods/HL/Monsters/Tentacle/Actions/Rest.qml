// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Play {
    id: root

    readonly property int activityRest: 1010

    name: "rest"

    function start(params) {
        mode = "ONCE"
        monster.playMove(monster.level < 0 ? "Pit_Idle" : pick())
    }

    function pick() {
        const activity = activityRest + monster.level
        const rests = monster.sequences.filter(seq => seq.activity === activity && seq.actWeight > 0)
        let total = 0
        for (const seq of rests)
            total += seq.actWeight
        let left = Math.random() * total
        for (const seq of rests) {
            left -= seq.actWeight
            if (left < 0)
                return seq.name
        }
        return rests[0].name
    }
}
