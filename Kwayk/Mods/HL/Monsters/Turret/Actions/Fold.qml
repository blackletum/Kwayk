// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property real foldFinished: 0
    readonly property bool folding: foldFinished > 0

    name: "fold"
    channels: ["body"]

    function start(params) {
        foldFinished = 0
        monster.gun.aimPoint = monster.eyes().plus(monster.forward.times(10))
        if (monster.sequences[monster.sequence]?.name === "fire")
            monster.animate("spin", "LOOP")
    }

    function update(dt) {
        if (folding) {
            if (time >= foldFinished)
                finish()
            return
        }
        if (monster.gun.angleOff() > 0.5)
            return
        if (monster.spinning) {
            monster.spinDown()
            return
        }
        foldFinished = time + monster.playOnce("retire")
    }
}
