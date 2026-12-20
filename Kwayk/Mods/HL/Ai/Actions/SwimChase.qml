// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property var depth: null

    property var target: null
    property real speed: 0

    name: "chase"
    channels: ["move"]

    function start(params) {
        target = params.target
        speed = params.speed
        monster.chased = target
    }

    function stop() {
        monster.chased = null
    }

    function update(dt) {
        const goal = target.position.plus(target.center)
        const level = depth ? M.bound(depth.lowest, goal.y, depth.highest) : goal.y
        monster.swimWay(Qt.vector3d(goal.x, level, goal.z).minus(monster.middle()), speed)
    }
}
