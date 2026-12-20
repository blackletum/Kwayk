// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    property real modifier: 0
    property var brush: null

    classname: "func_friction"
    visible: true

    touch: frictionTouch
    untouch: frictionUntouch

    // reach the capsule past its padding
    Body {
        id: trigger

        shape: BoxShape {
            extents: root.size.plus(Qt.vector3d(0, 0.08, 0))
        }

        position: root.center

        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
        activation: Body.DontActivate
    }

    Component.onCompleted: {
        brush = body
        brush.objectLayer = Layers.NonSolid
        body = trigger
    }

    function frictionTouch(other) {
        if (other.monster || (other.classname === "player" && modifier > 0))
            other.friction = modifier / 100
    }

    function frictionUntouch(other) {
        if (other.monster || other.classname === "player")
            other.friction = 1
    }
}
