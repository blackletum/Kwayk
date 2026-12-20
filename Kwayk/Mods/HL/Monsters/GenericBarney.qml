// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

GenericMonster {
    modelComponent: Assets.Barney {}

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "gun", models: ["gun_0", "gun_1", ""] }
    ]

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 50 },
        { name: "laseridle", index: 57, startFrame: 0, endFrame: 167, fps: 6, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "laser_top", index: 58, startFrame: 0, endFrame: 167, fps: 6, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1000, options: "" }] },
        { name: "laser_bottom", index: 59, startFrame: 0, endFrame: 167, fps: 6, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1000, options: "" }] }
    ]
}
