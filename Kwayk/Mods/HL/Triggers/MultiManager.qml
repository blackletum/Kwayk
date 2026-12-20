// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property var targets: []

    property var list: []
    property int index: 0
    property real startTime: 0
    property real stepTime: 0

    classname: "multi_manager"

    use: managerUse

    Component.onCompleted: {
        list = targets
            .map((t, i) => ({ name: t.name, delay: t.delay, order: i }))
            .sort((a, b) => a.delay - b.delay || a.order - b.order)
    }

    function targetName(name) {
        const hash = name.indexOf("#")
        return hash === -1 ? name : name.slice(0, hash)
    }

    function hasTarget(name) {
        for (let i = 0; i < list.length; ++i) {
            if (targetName(list[i].name) === name)
                return true
        }
        return false
    }

    function managerUse(activator, caller, useType, value) {
        if (spawnflags === 0 && th.think)
            return

        root.activator = activator
        index = 0
        startTime = time
        stepTime = time
        // a manager that targets itself loops once a frame
        th.think = step
        th.nextthink = time
    }

    function step() {
        const elapsed = Math.max(time, stepTime) - startTime

        const targets = []
        while (index < list.length && list[index].delay <= elapsed) {
            targets.push(targetName(list[index].name))
            index++
        }

        if (index < list.length) {
            th.think = step
            stepTime = startTime + list[index].delay
            th.nextthink = stepTime
        } else {
            th.think = null
            th.nextthink = 0
        }

        for (const name of targets)
            useTarget(name, useToggle, 0)
    }
}
