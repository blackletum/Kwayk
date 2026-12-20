// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Sense {
    id: root

    property real margin: 0

    property real lowest: -Infinity
    property real highest: Infinity
    property real measureFinished: 0
    property bool wasInWater: true

    name: "depth"

    Think {
        id: th
        running: !root.monster?.asleep && root.monster?.health > 0
    }

    Component.onCompleted: th.next(look)

    function look() {
        th.next(look)
        if (!monster.inWaterAt(monster.middle())) {
            wasInWater = false
            return
        }
        if (!wasInWater) {
            wasInWater = true
            measure()
            measureFinished = time + 2
        } else if (time >= measureFinished) {
            measure()
            measureFinished = time + M.random(5, 7)
        }
    }

    function measure() {
        const from = monster.middle()
        const down = physicsSystem.castRay(from, Qt.vector3d(0, -20.48, 0), Layers.World, [])
        const bottom = down.fraction < 1 ? down.position.y : from.y - 20.48
        const depth = surfaceOver(from) - bottom
        lowest = bottom + depth * margin
        highest = bottom + depth * (1 - margin)
    }

    function surfaceOver(point) {
        const up = physicsSystem.castRay(point, Qt.vector3d(0, 20.48, 0), Layers.World, [])
        let wet = point.y
        let dry = up.fraction < 1 ? up.position.y : point.y + 20.48
        if (monster.inWaterAt(Qt.vector3d(point.x, dry, point.z)))
            return dry
        while (dry - wet > 0.01) {
            const half = (wet + dry) / 2
            if (monster.inWaterAt(Qt.vector3d(point.x, half, point.z)))
                wet = half
            else
                dry = half
        }
        return wet
    }
}
