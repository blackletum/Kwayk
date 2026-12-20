// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Sense {
    id: root

    name: "smell"

    function nearest() {
        let best = null
        let bestDist = 4
        for (const item of world.food) {
            if (!item.source || item.source.removed)
                continue
            if (Math.abs(item.position.y - monster.position.y) > 0.1)
                continue
            const dist = item.position.minus(monster.position).length()
            if (dist < bestDist) {
                best = item
                bestDist = dist
            }
        }
        return best
    }
}
