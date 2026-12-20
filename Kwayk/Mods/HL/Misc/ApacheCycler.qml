// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

SolidCycler {
    modelComponent: Assets.Apache {}

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 353, fps: 17, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 }
    ]
}
