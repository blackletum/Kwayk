// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL

MoveTo {
    id: root

    name: "swimTo"
    channels: ["move"]
    cornerRange: 0.5

    function findGoal(params) {
        speed = params.speed
        return params.goal
    }

    function setMotion(name) {
        motion = name
    }

    function findPath() {
        return [goal]
    }

    function updateGoal() {
        return !corners[corners.length - 1]?.fuzzyEquals(goal)
    }

    function checkStuck() {
        if (!monster.blocked)
            return false
        stop()
        fail("blocked")
        return true
    }

    function distanceTo(point) {
        return point.minus(monster.position).length()
    }

    function head(point, dt) {
        const delta = point.minus(monster.position)
        const distance = delta.length()
        const most = Math.min(speed, Math.sqrt(2 * monster.acceleration * distance))
        monster.wishVelocity = distance > 0.01 ? delta.times(most / distance) : Qt.vector3d(0, 0, 0)
    }
}
