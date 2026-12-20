// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    following: monster && monster.solid

    shapes: [
        ModelShape.Box {
            jointName: "Base01"
            mins: Qt.vector3d(-0.4216, -0.4661, -0.1247)
            maxs: Qt.vector3d(-0.1466, -0.1689, 0.1115)
        },
        ModelShape.Box {
            jointName: "Frame01"
            mins: Qt.vector3d(-0.274, -0.1736, -0.069)
            maxs: Qt.vector3d(0, 0.0986, 0.1322)
        }
    ]
}
