// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Play {
    id: root

    readonly property int eventKnock: 6

    property real distance: 0

    name: "tap"

    onSequenceEvent: (event, options) => {
        if (event === root.eventKnock)
            root.monster.knock(10)
    }

    function start(params) {
        mode = "ONCE"
        monster.playMove(monster.levelNames[monster.level] + "_Tap", mode)
        distance = reach()
        monster.setBlending(0, distance * 100)
    }

    function reach() {
        const head = monster.head()
        const lower = lineLength(head.minus(Qt.vector3d(0, 0.1, 0)), monster.forward)
        const upper = lineLength(head.plus(Qt.vector3d(0, 0.1, 0)), monster.forward)
        return M.random(Math.min(lower, upper), Math.max(lower, upper))
    }

    function lineLength(start, forward) {
        const hit = physicsSystem.castRay(start, forward.times(5.12), Layers.World, [])
        return 5.12 * hit.fraction
    }
}
