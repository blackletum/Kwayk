// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Sense {
    id: root

    property var ear: null
    property bool deaf: false

    property real yaw: 0
    property int level: 0
    property real heardFinished: 0
    property real heardAt: -Infinity
    property var trail: []

    name: "noiseMemory"

    Hearing {
        monster: root.monster
        reach: 2
        ear: root.ear
        onSensed: data => root.keep(data.position)
    }

    function forget() {
        heardFinished = 0
        trail = []
    }

    function remembers() {
        return time < heardFinished
    }

    function driftTo(back) {
        const step = M.random(2, 8)
        yaw = M.anglemod(yaw + M.bound(-step, M.angleDistance(back, yaw), step))
    }

    function levelAt(point) {
        const height = point.y - monster.position.y
        if (height < 2.2)
            return 0
        if (height < 4.1)
            return 1
        if (height < 6)
            return 2
        return 3
    }

    function keep(position) {
        if (deaf)
            return
        trail = trail.filter(item => time - item.time <= 0.6)
        trail.push({ position, time })
        let point = position
        const earlier = trail.find(item => time - item.time >= 0.5)
        if (earlier) {
            const velocity = position.minus(earlier.position).times(1 / (time - earlier.time))
            point = point.plus(velocity)
        }

        yaw = monster.yawTo(point)
        level = levelAt(point)
        heardFinished = time + M.random(5, 10)
        heardAt = time
        sensed({ position: point })
    }
}
