// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

SpriteModel {
    id: root

    property real born: 0

    source: Qt.resolvedUrl("../Assets/sprites/muz1.png")
    frameCount: 8
    frameRate: 10
    loops: 1
    running: true
    width: 0.128
    height: 0.128
    renderMode: RenderMode.Add
    alphaFactor: 128 / 255

    Connections {
        target: world
        function onPhysics() {
            if (time >= root.born + 0.7)
                root.destroy()
        }
    }

    Component.onCompleted: born = time
}
