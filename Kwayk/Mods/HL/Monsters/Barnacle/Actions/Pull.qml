// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property vector3d from
    property real since: 0

    name: "pull"
    channels: ["body"]

    function start(params) {
        from = params.from
        since = 0
        monster.animate("attack1", "LOOP")
    }

    function update(dt) {
        if (monster.lost()) {
            fail("lost")
            return
        }
        since += dt
        const pulls = Math.floor(since / 0.5)
        const pulled = M.smoothstep((since - pulls * 0.5) / 0.5)
        const mouth = monster.mouth()
        const height = Math.min(from.y + 0.4 * (pulls + pulled), mouth.y)

        const line = Qt.vector3d(mouth.x, height, mouth.z)
        const aside = Qt.vector3d(from.x, height, from.z)
        const over = M.smoothstep(since / 0.5)
        const point = aside.plus(line.minus(aside).times(over))
        if (!monster.moveVictim(point)) {
            fail("stopped")
            return
        }
        if (height >= mouth.y && since >= 0.5)
            finish()
    }
}
