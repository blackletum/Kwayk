// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property var target: null
    property real speed: 3
    property real hoppedAt: 0
    property vector3d hopPosition: Qt.vector3d(0, 0, 0)
    property vector3d direction: Qt.vector3d(0, 0, 0)

    name: "hop"
    channels: ["move"]

    function start(params) {
        target = params.target
        hoppedAt = -Infinity
        aim()
    }

    function update(dt) {
        if (monster.touching && time >= hoppedAt + 0.1 || time >= hoppedAt + 2)
            hop()
    }

    function aim() {
        if (monster.sight.isVisible(target))
            direction = target.position.plus(target.view_ofs).minus(monster.position.plus(monster.view_ofs)).normalized()
    }

    function hop() {
        const stuck = monster.position.minus(hopPosition).length() < 0.01
        hoppedAt = time
        hopPosition = monster.position

        aim()
        let kept = monster.velocity
        if (kept.length() > 0.5)
            kept = kept.normalized().times(0.5)
        let leap = direction.times(speed).plus(kept)
        if (stuck)
            leap = Qt.vector3d(M.crandom(), leap.y, M.crandom())
        monster.toss(leap)
    }
}
