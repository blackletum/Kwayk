// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

MoveTo {
    id: root

    property var target: null
    property real nearRange: 1.28
    property real floorHeight: 0.72
    property real walkRange: 1.9
    property real runRange: 2.7
    property real moveOff: 0.64
    property vector3d targetPosition

    name: "follow"

    function reached(ent) {
        const line = ent.position.minus(monster.position)
        const along = Math.hypot(line.x, line.z)
        const feet = ent.position.y + ent.mins.y - monster.position.y - monster.mins.y
        return along < nearRange && Math.abs(feet) < floorHeight
    }

    function findGoal(params) {
        target = params.target
        targetPosition = target.position
        return snap(targetPosition)
    }

    function updateGoal() {
        const pos = target.position
        if (Math.hypot(pos.x - targetPosition.x, pos.z - targetPosition.z) <= moveOff)
            return false
        targetPosition = pos
        goal = snap(pos)
        return true
    }

    function chooseMotion() {
        if (!target)
            return motion
        const line = target.position.minus(monster.position)
        const along = Math.hypot(line.x, line.z)
        if (along < walkRange)
            return "WALK"
        if (along >= runRange)
            return "RUN"
        return motion === "RUN" ? "RUN" : "WALK"
    }

    function enough() {
        return reached(target)
    }

    function partialPath(start, end, refs) {
        return nearestPath(start, end, refs)
    }
}
