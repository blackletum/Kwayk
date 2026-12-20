// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Play {
    id: root

    property var gun: null
    property string clipSequence: ""

    signal loaded()

    name: "reload"

    onSequenceEvent: (event, options) => {
        if (event === 2) {
            gun.ammo = gun.clip
            loaded()
        }
    }

    function ready() {
        return gun.ammo <= 0
    }

    function start(params) {
        mode = "ONCE"
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        monster.animate(clipSequence, "ONCE")
    }
}
