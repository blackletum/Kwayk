// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

GenericMonster {
    // held in hands: it must not push its scientist
    solid: false
    modelComponent: Assets.Scigun {}

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 0, fps: 30, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "onguard", index: 1, startFrame: 0, endFrame: 4167, fps: 12, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "seeya", index: 2, startFrame: 0, endFrame: 5606, fps: 33, numFrames: 186, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
