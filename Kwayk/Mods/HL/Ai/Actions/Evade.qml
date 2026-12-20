// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

MoveTo {
    id: root

    property vector3d startPosition
    property vector3d from
    property real distance: 0
    property bool searched: false

    name: "evade"

    function findGoal(params) {
        startPosition = monster.position
        from = params.from
        distance = params.distance ?? 0
        searched = false
        let away = monster.position.minus(from)
        away = Qt.vector3d(away.x, 0, away.z)
        if (away.length() < 0.01) {
            const angle = Math.random() * 2 * Math.PI
            away = Qt.vector3d(Math.cos(angle), 0, Math.sin(angle))
        }
        return monster.position.plus(away.normalized().times(Math.max(1, distance - away.length())))
    }

    function checkStuck() {
        if (!monster.blocked) {
            blockedTime = -1
            return false
        }
        if (blockedTime < 0) {
            blockedTime = time
            return false
        }
        if (time - blockedTime < 0.2)
            return false
        stop()
        finish()
        return true
    }

    function chooseMotion() {
        return motion === "RUN" ? "RUN" : "WALK"
    }

    function enough() {
        return Math.hypot(monster.position.x - startPosition.x, monster.position.z - startPosition.z) >= 1
                && Math.hypot(monster.position.x - from.x, monster.position.z - from.z) >= distance
    }

    function noPath() {
        if (searched) {
            fail("nowhere")
            return
        }
        searched = true

        const filter = monster.navigationFilter
        const start = navigationSystem.findNearestPoly(agent, monster.position, Qt.vector3d(0.6, agent.height, 0.6),
                                                       filter)
        let best = null
        let bestDist = -1
        for (let i = 0; start.ref && i < 10; ++i) {
            const point = navigationSystem.findRandomPointAroundCircle(agent, start.ref, monster.position, distance,
                                                                       filter)
            if (!point.ref)
                continue
            const pos = point.position
            if (Math.hypot(pos.x - monster.position.x, pos.z - monster.position.z) > distance)
                continue
            goal = pos
            if (!findPath().length)
                continue
            const dist = Math.hypot(pos.x - from.x, pos.z - from.z)
            if (dist > bestDist) {
                best = pos
                bestDist = dist
            }
        }

        if (!best) {
            fail("nowhere")
            return
        }
        goal = best
        updatePath()
    }
}
