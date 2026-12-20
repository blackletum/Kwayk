// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Node {
    id: root

    property real interval: 0.2
    property real margin: 0.5
    property real keepTime: 1

    property var targets: []
    property var seenTimes: new Map()

    Think {
        id: th
    }

    Component.onCompleted: th.next(probe, interval)

    function probe() {
        th.next(probe, interval)
        if (!view.camera)
            return

        const pos = view.camera.position
        const times = new Map()
        for (const target of targets) {
            let seen = seenTimes.get(target) ?? -Infinity
            if (visible(pos, target))
                seen = time
            times.set(target, seen)
            target.probed = time - seen < keepTime
        }
        seenTimes = times
    }

    function visible(pos, target) {
        const head = target.position.plus(target.view_ofs)
        if (traceline(pos, head) === 1)
            return true

        const margins = Qt.vector3d(margin, margin, margin)
        const mins = target.absmin.minus(margins)
        const maxs = target.absmax.plus(margins)
        const middle = mins.plus(maxs).times(0.5)
        if (traceline(pos, middle) === 1)
            return true

        for (let i = 0; i < 8; ++i) {
            const x = i & 1 ? maxs.x : mins.x
            const y = i & 2 ? maxs.y : mins.y
            const z = i & 4 ? maxs.z : mins.z
            const corner = Qt.vector3d(x, y, z)
            if (traceline(pos, corner) === 1)
                return true
        }
        return false
    }

    function traceline(start, end) {
        const delta = end.minus(start)
        const ignore = []
        for (let i = 0; i < 8; ++i) {
            const hit = physicsSystem.castRay(start, delta, Layers.World, ignore)
            if (hit.fraction >= 1 || !hit.body)
                return 1
            if (hit.body.userData === world)
                return hit.fraction
            ignore.push(hit.body)
        }
        return 1
    }
}
