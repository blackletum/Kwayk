// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Cycler {
    modelComponent: Assets.Protozoa {}

    sequences: [
        { name: "orbit", index: 0, startFrame: 0, endFrame: 7500, fps: 8, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 }
    ]
}
