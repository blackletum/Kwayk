// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    property vector3d velocity
    readonly property real bornAt: time
    property bool gone: false

    SpriteModel {
        source: Qt.resolvedUrl("../../Assets/sprites/exit1.png")
        frameCount: 25
        frameRate: 10
        running: true
        renderMode: RenderMode.Add
        width: 0.8
        height: 0.8
    }

    Connections {
        target: world
        enabled: !root.gone

        function onPhysics() {
            root.fly(frameTime)
        }
    }

    function fly(dt) {
        const step = velocity.times(dt)
        const hit = physicsSystem.castRay(position, step, Layers.World, [])
        if (hit.fraction < 1 || time - bornAt > 10) {
            gone = true
            destroy()
            return
        }
        position = position.plus(step)
    }
}
