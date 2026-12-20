// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property string sequence: ""
    property bool again: false

    name: "flinch"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            if (!root.again) {
                root.finish()
                return
            }
            root.again = false
            root.monster.animate(root.sequence, "ONCE")
        }
    }

    function start(params) {
        sequence = params.name
        again = false
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        monster.animate(sequence, "ONCE")
    }
}
