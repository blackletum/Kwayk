// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Play {
    id: root

    readonly property int eventDraw: 5
    readonly property int eventSphere: 4

    property var charger: null
    property int crystal: 0

    name: "recharge"

    onSequenceEvent: (event, options) => {
        if (event === root.eventDraw) {
            root.monster.drawFrom(root.crystal)
            root.monster.useTarget("crystal" + root.crystal + "_draw_beam_sound")
        } else if (event === root.eventSphere && root.monster.spheres.length < 20) {
            root.monster.addSphere(Math.random() * 2 * Math.PI, root.charger.position)
        }
    }

    function start(params) {
        charger = params.charger
        crystal = params.crystal
        mode = "ONCE"
        monster.animate("recharge", "ONCE")
    }

    function update(dt) {
        if (charger.removed)
            fail("crystal broken")
    }
}
