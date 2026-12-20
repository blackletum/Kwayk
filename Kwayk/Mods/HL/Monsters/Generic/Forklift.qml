// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

GenericMonster {
    modelComponent: Assets.Forklift {}

    sequences: [
        { name: "dummy", index: 0, startFrame: 0, endFrame: 0, fps: 30, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "drive", index: 1, startFrame: 0, endFrame: 4000, fps: 25, numFrames: 101, linearMovement: Qt.vector3d(420, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "drive2", index: 2, startFrame: 0, endFrame: 6667, fps: 15, numFrames: 101, linearMovement: Qt.vector3d(420, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "jockey", index: 3, startFrame: 0, endFrame: 4167, fps: 12, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "idle2", index: 4, startFrame: 0, endFrame: 4167, fps: 12, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 2 },
        { name: "patha", index: 5, startFrame: 0, endFrame: 8750, fps: 8, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "pathb", index: 6, startFrame: 0, endFrame: 7143, fps: 14, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
