// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property real turnAngle: 0
    property var depth: null

    property real speed: 0
    property real heading: 0
    property real level: 0
    property real turnFinished: 0
    property real levelFinished: 0

    name: "cruise"
    channels: ["move"]

    function start(params) {
        speed = params.speed
        heading = monster.eulerRotation.y
        level = monster.middle().y
        turnFinished = time + M.random(0.5, 1.5)
        levelFinished = time
    }

    function update(dt) {
        const middle = monster.middle()
        if (monster.avoidance.length() > 0)
            heading = monster.eulerRotation.y
        if (turnAngle > 0 && time >= turnFinished) {
            turnFinished = time + M.random(0.5, 1.5)
            heading = monster.eulerRotation.y + M.random(-turnAngle, turnAngle)
        }
        const ahead = M.makevectors(Qt.vector3d(0, heading, 0)).forward

        let rise = 0
        if (depth && isFinite(depth.lowest)) {
            if (time >= levelFinished) {
                levelFinished = time + M.random(1, 4)
                level = middle.y + (M.random(depth.lowest, depth.highest) - middle.y) / 2
            }
            level = M.bound(depth.lowest, level, depth.highest)
            rise = M.bound(-1, (level - middle.y) * 2, 1)
        }
        monster.swimWay(Qt.vector3d(ahead.x, rise, ahead.z), speed)
    }
}
