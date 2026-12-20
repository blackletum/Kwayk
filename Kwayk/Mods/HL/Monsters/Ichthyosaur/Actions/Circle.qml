// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Action {
    id: root

    property var target: null
    property real speed: 0
    property real radius: 0
    property int turn: 0

    name: "circle"
    channels: ["move"]

    function start(params) {
        target = params.target
        speed = params.speed
        radius = params.radius
        turn = 0
    }

    function update(dt) {
        const eyes = target.position.plus(target.view_ofs)
        const middle = monster.middle()
        const nose = monster.axes().forward
        let out = Qt.vector3d(middle.x - eyes.x, 0, middle.z - eyes.z)
        out = out.length() > 0.01 ? out.normalized() : Qt.vector3d(-nose.x, 0, -nose.z).normalized()
        const around = Qt.vector3d(0, 1, 0).crossProduct(out)
        if (turn === 0)
            turn = nose.dotProduct(around) >= 0 ? 1 : -1

        const angle = 30 * Math.PI / 180
        const dir = out.times(Math.cos(angle)).plus(around.times(turn * Math.sin(angle)))
        let point = eyes.plus(dir.times(radius))
        const hit = physicsSystem.castRay(eyes, point.minus(eyes), Layers.World, [])
        if (hit.fraction < 1)
            point = hit.position.minus(dir.times(monster.size.x * 0.75))

        monster.swimWay(point.minus(middle), speed)
    }
}
