// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    following: monster && monster.solid

    shapes: [
        ModelShape.Box {
            jointName: "Base01"
            userData: 10
            mins: Qt.vector3d(-0.1349, -0.1526, -0.0234)
            maxs: Qt.vector3d(0.1349, 0.1526, 0.0234)
        },
        ModelShape.Box {
            jointName: "Top01"
            userData: 10
            mins: Qt.vector3d(-0.1143, -0.1299, 0.06)
            maxs: Qt.vector3d(0.1143, 0.1273, 0.1247)
        },
        ModelShape.Box {
            jointName: "Gun01"
            mins: Qt.vector3d(-0.036, -0.2074, -0.0965)
            maxs: Qt.vector3d(0.036, 0.0373, 0.0378)
        },
        ModelShape.Box {
            jointName: "Bottom01"
            mins: Qt.vector3d(-0.0944, -0.0572, -0.0272)
            maxs: Qt.vector3d(0.0946, 0.0616, 0.2574)
        }
    ]
}
