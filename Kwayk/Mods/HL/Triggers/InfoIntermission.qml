// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    classname: "info_intermission"

    Component.onCompleted: {
        th.think = aim
        th.nextthink = time + 2
    }

    function aim() {
        if (!target)
            return

        const targets = world.find("targetname", target)
        if (targets.length === 0)
            return

        const goal = targets[0].position
        if (goal.fuzzyEquals(position))
            return

        eulerRotation = M.vectoangles(goal.minus(position))
    }
}
