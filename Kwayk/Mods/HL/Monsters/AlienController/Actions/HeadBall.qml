// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    readonly property int eventOpen: 1
    readonly property int eventShot: 2

    property bool charging: false

    name: "headBall"

    Component {
        id: ballComponent
        ControllerHeadBall {}
    }

    Component {
        id: lightComponent
        Dlight {}
    }

    onSequenceEvent: (event, options) => {
        if (event === root.eventOpen)
            root.open()
        else if (event === root.eventShot)
            root.shoot()
    }

    function mayAttack(enemy) {
        return !running
    }

    function playAnimation(params) {
        charging = false
        monster.animate("shoot", "ONCE")
    }

    function stop() {
        charging = false
    }

    function outlet() {
        return monster.modelItem.head.mapPositionToScene(Qt.vector3d(0.24, -0.19, 0))
    }

    function flash(radius, duration) {
        const light = lightComponent.createObject(world, {
            position: outlet(),
            color: Qt.rgba(255 / 255, 128 / 255, 64 / 255, 1),
            radius,
            die: time + duration
        })
        light.expired.connect(() => light.destroy())
    }

    function open() {
        charging = true
        flash(1.2, 0.5)
    }

    function shoot() {
        charging = false
        if (!target)
            return
        flash(1.6, 0.1)
        const ball = ballComponent.createObject(world, { position: outlet(), owner: monster, enemy: target })
        ball.release.connect(() => ball.destroy())
    }
}
