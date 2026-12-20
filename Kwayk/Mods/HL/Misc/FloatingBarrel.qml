// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Pushable {
    id: root

    property Body platform: null

    buoyancy: 1.2
    waterDrag: 0.5 + Math.random() * 1.5

    Component {
        id: platformComponent

        Body {
            shape: BoxShape {
                extents: root.size
            }

            objectLayer: Layers.Vehicle
            motionType: Body.Kinematic
        }
    }

    Component.onCompleted: {
        body.objectLayer = Layers.Parts
        // Jolt moves the box to the barrel each step
        platform = platformComponent.createObject(world, {
            position: root.position,
            kinematicPosition: Qt.binding(() => root.position),
            userData: root,
            simulationEnabled: Qt.binding(() => root.solid)
        })
    }

    Component.onDestruction: platform?.destroy()
}
