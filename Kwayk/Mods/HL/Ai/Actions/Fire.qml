// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property real lostTime: 0.5

    property var target: null
    property vector3d seenAt
    property real lostAt: -1
    property real diedAt: -1
    property real readyAt: 0
    property bool firing: false
    property real targetWidth: 0
    property real sweepStarted: 0

    name: "fire"
    channels: ["body"]

    onRunningChanged: {
        if (running)
            return
        const gun = monster.gun
        gun.triggerHeld = false
        gun.sweepYaw = 0
        gun.aimPoint = null
    }

    function start(params) {
        target = params.target
        targetWidth = target.size.x
        seenAt = middle(target)
        lostAt = -1
        diedAt = -1
        readyAt = time + (params.delay ?? 0)
        firing = false
    }

    function update(dt) {
        if (!(target?.health > 0) || target.removed) {
            if (diedAt < 0)
                diedAt = time
        } else if (monster.sight.seen.includes(target)) {
            seenAt = middle(target)
            lostAt = -1
        } else if (lostAt < 0) {
            lostAt = time
        }
        const died = diedAt >= 0 && time - diedAt >= 0.5
        const lost = lostAt >= 0 && time - lostAt >= lostTime
        if (died || lost) {
            finish()
            return
        }

        const gun = monster.gun
        gun.aimPoint = seenAt
        gun.triggerHeld = time >= readyAt && (monster.barrelReady?.() ?? true)
        if (gun.firing !== firing) {
            firing = gun.firing
            sweepStarted = time
        }
        gun.sweepYaw = firing ? sweep() : 0
    }

    function middle(ent) {
        return ent.position.plus(ent.center)
    }

    function sweep() {
        const eyes = monster.position.plus(monster.view_ofs)
        const distance = seenAt.minus(eyes).length()
        const margin = 0.05 * M.bound(0, (10 - distance) / 5, 1)
        const half = targetWidth / 2 + margin
        const amplitude = Math.atan2(half, distance) * 180 / Math.PI
        const progress = ((time - sweepStarted) / 0.4) % 1
        const triangle = progress < 0.25 ? 4 * progress : progress < 0.75 ? 2 - 4 * progress : 4 * progress - 4
        return amplitude * triangle
    }
}
