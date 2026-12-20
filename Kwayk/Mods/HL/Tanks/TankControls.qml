// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    property var tank: null
    property var brush: null

    classname: "func_tankcontrols"

    body: sensor

    touch: tankControlsTouch
    untouch: tankControlsUntouch

    onBrushChanged: {
        if (brush)
            brush.visible = false
    }

    Body {
        id: sensor
        position: root.center
        shape: BoxShape {
            extents: root.size.plus(Qt.vector3d(0.08, 0.08, 0.08))
        }
        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
        activation: Body.DontActivate
    }

    Component.onCompleted: Qt.callLater(findTank)

    function tankControlsTouch(other) {
        if (other.classname === "player")
            other.controlTank = tank
    }

    function tankControlsUntouch(other) {
        if (other.classname === "player" && other.controlTank === tank)
            other.controlTank = null
    }

    function findTank() {
        tank = world.find("targetname", target).find(ent => ent.classname.startsWith("func_tank")) ?? null
        if (!tank)
            console.log("No tank", target)
    }
}
