// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property var target: null
    property real durationFinished: 0
    property bool turnBody: false
    property var keep: null

    name: "lookAt"
    channels: ["head"]

    function start(params) {
        target = params.target
        durationFinished = time + (params.duration ?? Infinity)
        turnBody = params.turnBody ?? false
        keep = params.keep ?? null
        monster.idealHeadYaw = 0
    }

    function update(dt) {
        if (time >= durationFinished || !target) {
            stop()
            finish()
            return
        }
        if (keep && !keep()) {
            stop()
            fail("lost")
            return
        }
        const yaw = monster.yawTo(target.position)
        const delta = M.angleDistance(yaw, monster.eulerRotation.y)
        monster.idealHeadYaw = M.bound(-60, delta, 60)

        yawSpeed = turnBody && monster.isBodyFree ? 75 : 0
        if (yawSpeed > 0)
            monster.idealYaw = yaw - M.bound(-40, delta, 40)
    }

    function stop() {
        monster.idealHeadYaw = 0
    }
}
