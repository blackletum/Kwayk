// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    property var brush: null

    classname: "func_ladder"
    body: sensor
    touch: ladderTouch
    untouch: ladderUntouch

    onBrushChanged: {
        if (brush)
            brush.visible = false
    }

    // reach the capsule past its padding
    Body {
        id: sensor
        position: root.center
        shape: BoxShape {
            extents: root.size.plus(Qt.vector3d(0.08, 0, 0.08))
        }
        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
        activation: Body.DontActivate
    }

    function ladderTouch(other) {
        if (other.classname !== "player")
            return
        const ladder = other.ladder
        if (other.health <= 0) {
            ladder.ent = null
            return
        }
        if (other.grabber.ent || other.driving.train)
            return
        if (ladder.ent === root)
            return
        ladder.ent = root
        ladder.time = time
    }

    function ladderUntouch(other) {
        if (other.ladder?.ent === root)
            other.ladder.ent = null
    }
}
