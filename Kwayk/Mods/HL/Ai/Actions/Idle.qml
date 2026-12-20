// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    name: "idle"
    channels: ["body"]

    function start(params) {
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        monster.playIdle()
    }
}
