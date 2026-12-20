// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

MoveTo {
    id: root

    property var target: null
    property real dashRange: 0
    property real dashPace: 1
    property vector3d targetPosition

    name: "chase"

    function findGoal(params) {
        target = params.target
        targetPosition = target.position
        return snap(targetPosition)
    }

    function updateGoal() {
        const pos = target.position
        if (Math.hypot(pos.x - targetPosition.x, pos.z - targetPosition.z) <= 0.5)
            return false
        targetPosition = pos
        goal = snap(pos)
        return true
    }

    function pace() {
        return target.position.minus(monster.position).length() < dashRange ? dashPace : 1
    }

    function chooseMotion() {
        return "RUN"
    }

    function partialPath(start, end, refs) {
        return nearestPath(start, end, refs)
    }

    function noPath() {
        fail("no path")
    }
}
