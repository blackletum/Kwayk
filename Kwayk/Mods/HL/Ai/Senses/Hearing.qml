// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Sense {
    id: root

    property real reach: 1
    property var ear: null

    name: "hearing"

    Think {
        id: th
        running: root.monster && root.monster.health > 0 && !root.monster.asleep
    }

    Component.onCompleted: th.next(listen, 0.1)

    function listen() {
        th.next(listen, 0.1)
        const noise = nearest()
        if (noise)
            sensed({ position: noise.position, loudness: noise.loudness })
    }

    function nearest() {
        const at = ear ? ear() : monster.position
        const noises = world.noises.slice()
        if (player && player.health > 0 && !player.noTarget)
            noises.push({ position: player.position, loudness: player.noise })

        let best = null
        let bestDist = Infinity
        for (const item of noises) {
            const dist = item.position.minus(at).length()
            if (dist >= item.loudness * reach)
                continue
            if (dist < bestDist) {
                best = item
                bestDist = dist
            }
        }
        return best
    }
}
