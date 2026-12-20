// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property real started: 0

    name: "search"
    channels: ["body"]

    function start(params) {
        started = time
        monster.gun.aimPoint = null
        monster.animate("spin", "LOOP")
    }

    function update(dt) {
        const gun = monster.gun
        const step = monster.searchSpeed * dt
        gun.yaw = M.angleDistance(gun.yaw + step, 0)
        gun.pitch += M.bound(-step, -gun.pitch, step)
    }
}
