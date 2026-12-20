// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

MoveTo {
    id: root

    property bool brakes: true
    property var route: null

    name: "flyTo"
    channels: ["move"]
    cornerRange: 0.5

    function findGoal(params) {
        speed = params.speed
        brakes = params.brakes ?? true
        route = params.route ?? null
        return params.goal ?? route[route.length - 1]
    }

    function setMotion(name) {
        motion = name
    }

    function findPath() {
        return route ?? [goal]
    }

    function updateGoal() {
        if (corners[corners.length - 1]?.fuzzyEquals(goal))
            return false
        route = null
        return true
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
        const flat = Qt.vector3d(delta.x, 0, delta.z)
        const distance = flat.length()
        let most = speed
        if (brakes)
            most = Math.min(most, Math.sqrt(2 * monster.acceleration * wayLeft()))
        const along = distance > 0.01 ? flat.times(most / distance) : Qt.vector3d(0, 0, 0)
        const climb = M.bound(-monster.climbSpeed, delta.y, monster.climbSpeed)
        monster.wishVelocity = along.plus(Qt.vector3d(0, climb, 0))
    }

    function wayLeft() {
        let way = distanceTo(corners[corner])
        for (let i = corner + 1; i < corners.length; ++i)
            way += corners[i].minus(corners[i - 1]).length()
        return way
    }
}
