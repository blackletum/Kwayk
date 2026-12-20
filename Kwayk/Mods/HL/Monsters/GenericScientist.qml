// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

GenericMonster {
    modelComponent: Assets.Scientist {}

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "heads", models: ["heads_0", "heads_1", "heads_2", "heads_3"] },
        { name: "needle", models: ["", "needle_1"] }
    ]

    sequences: [
        { name: "idle1", index: 13, startFrame: 0, endFrame: 1667, fps: 18, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 50 },
        { name: "idle3", index: 14, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle4", index: 15, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 2 },
        { name: "idle5", index: 16, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle6", index: 17, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle7", index: 18, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 10 }
    ]
}
