// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Cycler {
    modelComponent: Assets.Sat_globe {}

    sequences: [
        { name: "orbit", index: 0, startFrame: 0, endFrame: 6000, fps: 5, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 }
    ]
}
