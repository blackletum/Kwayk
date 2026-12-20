// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Furniture {
    id: root

    modelComponent: Assets.Filecabinet {}

    Component {
        id: shapeComponent

        FileCabinetShape {
            monster: root
        }
    }

    function createShape() {
        return shapeComponent.createObject(root)
    }

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 0, fps: 30, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "headcrabbed", index: 1, startFrame: 0, endFrame: 10000, fps: 20, numFrames: 201, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] }
    ]
}
