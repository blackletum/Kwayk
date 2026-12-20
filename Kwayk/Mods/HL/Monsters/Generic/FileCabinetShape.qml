// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    following: monster && monster.solid

    shapes: [
        ModelShape.Box {
            jointName: "filecabinet"
            mins: Qt.vector3d(-0.2207, 0, 0)
            maxs: Qt.vector3d(0.0054, 0.6241, 0.2876)
        }
    ]
}
