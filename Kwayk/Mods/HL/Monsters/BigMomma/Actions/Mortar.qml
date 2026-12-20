// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Toss {
    id: root

    name: "mortar"

    gravity: -physicsSystem.gravity.y
    grenade: Component {
        MommaSpit {}
    }
    outlet: () => monster.position.plus(Qt.vector3d(0, 1.8, 0))
    aimAt: enemy => enemy.position.plus(enemy.center)

    onThrown: {
        pauseFinished = time + M.random(2, 15)
        particles.mommaSpray(outlet(), Qt.vector3d(0, 1, 0), 10, 2, 0.5)
    }

    function find(point) {
        const start = outlet()
        const across = Math.hypot(point.x - monster.position.x, point.z - monster.position.z)
        if (across > range)
            return null

        const middle = start.plus(point).times(0.5)
        const below = Qt.vector3d(middle.x, start.y, middle.z)
        const peak = M.random(1.5, 5)
        const ceiling = physicsSystem.castRay(below, Qt.vector3d(0, peak, 0), Layers.World, [])
        const height = start.y + peak * ceiling.fraction
        if (height <= point.y)
            return null

        const rise = Math.sqrt((height - start.y) * 2 / gravity)
        const fall = Math.sqrt((height - point.y) * 2 / gravity)
        if (rise < 0.1)
            return null
        duration = rise + fall

        const along = point.minus(start).times(1 / duration)
        const launch = Qt.vector3d(along.x, gravity * rise, along.z)
        const top = Qt.vector3d(start.x + launch.x * rise, height, start.z + launch.z * rise)
        return clearTo(start, top) ? launch : null
    }

    function clearTo(start, top) {
        for (const hit of physicsSystem.collectRay(start, top.minus(start), Layers.Shot, [], 16)) {
            if (hit.body?.userData !== monster)
                return false
        }
        return true
    }
}
