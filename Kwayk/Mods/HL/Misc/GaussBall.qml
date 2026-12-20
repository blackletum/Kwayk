// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    property real life: 0
    property real fadeStart: 0

    Component {
        id: bodyComponent

        Body {
            shape: SphereShape {
                diameter: 0.02
            }

            objectLayer: Layers.Item
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            gravityFactor: 0.5
            restitution: 0.5
            friction: 0.5
            // Jolt has no rolling resistance
            angularDamping: 2
        }
    }

    SpriteModel {
        id: glow
        source: Qt.resolvedUrl("../Assets/sprites/hotglow.png")
        renderMode: RenderMode.Add
        alphaFactor: M.bound(0, 1 - (time - root.fadeStart) / 2, 1)
        depthOffset: 0.08
    }

    Connections {
        target: world
        enabled: !root.removed
        function onPhysics() {
            if (time >= root.fadeStart + 2)
                root.subRemove()
        }
    }

    Component.onCompleted: {
        const size = 0.064 + Math.random() * 0.064
        glow.width = size
        glow.height = size
        fadeStart = time + life + Math.random() * 4

        body = bodyComponent.createObject(world, { position: root.position })
        position = Qt.binding(function() { return body.position })
        body.setLinearVelocity(velocity)
    }

    Component.onDestruction: {
        body?.destroy()
    }
}
