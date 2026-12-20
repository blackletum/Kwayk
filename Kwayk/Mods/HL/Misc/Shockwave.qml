// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

Node {
    id: root

    property color color: "white"
    property real endRadius: 0
    property real life: 0
    // destroy() may not be called while being made
    property real born: -1
    readonly property real age: born < 0 ? 0 : time - born

    onAgeChanged: {
        if (age >= life)
            destroy()
    }

    Component.onCompleted: born = time

    BeamCylinder {
        sprite: Qt.resolvedUrl("../Assets/sprites/shockwave.png")
        beamColor: root.color
        radius: root.endRadius * root.age / root.life
        endRadius: root.endRadius
    }
}
