// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

QtObject {
    id: root

    property vector3d size: Qt.vector3d(0.64, 0.64, 0.64)

    property var points: null
    property var links: []

    property BoxShape box: BoxShape {}

    function build() {
        if (points)
            return
        const found = world.find("classname", "info_node_air").map(ent => ent.position)
        const joined = found.map(() => [])
        for (let i = 0; i < found.length; ++i) {
            for (let j = i + 1; j < found.length; ++j) {
                if (!clear(found[i], found[j]))
                    continue
                joined[i].push(j)
                joined[j].push(i)
            }
        }
        links = joined
        points = found
    }

    function clear(from, to, layer = Layers.World, ignored = []) {
        box.extents = size.minus(Qt.vector3d(0.04, 0.04, 0.04))
        const trans = Qt.matrix4x4()
        trans.translate(from.plus(Qt.vector3d(0, size.y / 2, 0)))
        return physicsSystem.castShape(box, trans, to.minus(from), Qt.vector3d(0, 0, 0), layer, ignored, 1).length === 0
    }

    function entry(from) {
        build()
        let best = -1
        let bestDist = Infinity
        for (let i = 0; i < points.length; ++i) {
            const distance = points[i].minus(from).length()
            if (distance < bestDist && clear(from, points[i])) {
                best = i
                bestDist = distance
            }
        }
        return best
    }

    function ways(start) {
        const distance = points.map(() => Infinity)
        const before = points.map(() => -1)
        const done = points.map(() => false)
        distance[start] = 0
        for (;;) {
            let current = -1
            for (let i = 0; i < points.length; ++i) {
                if (!done[i] && distance[i] < Infinity && (current < 0 || distance[i] < distance[current]))
                    current = i
            }
            if (current < 0)
                break
            done[current] = true
            for (const next of links[current]) {
                const through = distance[current] + points[next].minus(points[current]).length()
                if (through < distance[next]) {
                    distance[next] = through
                    before[next] = current
                }
            }
        }
        return { distance, before }
    }

    function route(ways, point) {
        const out = []
        for (let i = point; i >= 0; i = ways.before[i])
            out.unshift(points[i])
        return out
    }
}
