// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

Cycler {
    classname: "xen_hair"
    modelComponent: Assets.Hair {}
    animationSpeed: M.random(0.7, 1.4)

    sequences: [
        { name: "spin", index: 0, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 }
    ]
}
