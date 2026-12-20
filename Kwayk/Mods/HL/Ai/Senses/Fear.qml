// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Sense {
    id: root

    readonly property real shotDistance: 3
    readonly property real maximumLevel: 5
    readonly property real calmingTime: 2

    property var sight: null

    property real level: 0
    property var source: null
    property real shotTime: -1

    name: "fear"

    Think {
        id: th
        running: root.source !== null && root.monster?.health > 0
    }

    Connections {
        target: world
        enabled: root.enabled && root.monster?.health > 0

        function onShot(start, end, shooter) {
            if (root.shotTime === time || root.distanceTo(start, end) >= root.shotDistance)
                return
            root.shotTime = time
            root.level = Math.min(root.level + 1, root.maximumLevel)
            root.source = shooter
            th.next(root.watch)
            root.sensed({ source: shooter, level: root.level })
        }
    }

    Connections {
        target: root.sight
        enabled: root.enabled && root.monster?.health > 0

        function onSeenChanged() {
            if (root.monster.script)
                return
            const enemy = root.sight.seen.find(ent => root.isEnemy(ent))
            if (!enemy)
                return
            root.level = root.maximumLevel
            root.source = enemy
            th.next(root.watch)
            root.sensed({ source: enemy, level: root.level })
        }
    }

    function isEnemy(ent) {
        const relation = Relations.of(monster, ent)
        return relation !== "ally" && relation !== "ignore"
    }

    function distanceTo(start, end) {
        const middle = monster.position.plus(Qt.vector3d(0, (monster.mins.y + monster.maxs.y) / 2, 0))
        const path = end.minus(start)
        const squared = path.dotProduct(path)
        const along = squared > 0 ? M.bound(0, middle.minus(start).dotProduct(path) / squared, 1) : 0
        const nearest = start.plus(path.times(along))
        return nearest.minus(middle).length()
    }

    function watch() {
        const interval = 0.1
        level -= interval / calmingTime
        if (level <= 0) {
            level = 0
            source = null
            return
        }
        th.next(watch, interval)
    }
}
