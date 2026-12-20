// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "qrc:/Kwayk/Core/js/math.js" as M

SpriteModel {
    id: root

    property real brightness: 1
    property real life: 0
    property real fadeStart: 0

    source: Qt.resolvedUrl("../Assets/sprites/hotglow.png")
    renderMode: RenderMode.Add
    alphaFactor: brightness * M.bound(0, 1 - (time - fadeStart) / 2, 1)
    depthOffset: 0.08

    Connections {
        target: world
        function onPhysics() {
            if (time >= root.fadeStart + 2)
                root.destroy()
        }
    }

    Component.onCompleted: {
        fadeStart = time + life
    }
}
