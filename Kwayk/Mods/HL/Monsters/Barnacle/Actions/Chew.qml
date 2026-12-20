// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property real duration: 10
    property real interval: 5

    property real since: 0
    property int bites: 0

    // the first is 0
    signal bite(int number)

    name: "chew"
    channels: ["body"]

    function start(params) {
        since = 0
        bites = 0
        monster.animate("chewcycle", "LOOP")
    }

    function update(dt) {
        const held = monster.victim !== null
        if (held && monster.lost()) {
            fail("lost")
            return
        }
        if (held && !monster.moveVictim(monster.mouth())) {
            fail("stopped")
            return
        }
        since += dt
        if (since >= duration) {
            finish()
            return
        }
        if (held && since >= bites * interval) {
            bites += 1
            bite(bites - 1)
        }
    }
}
