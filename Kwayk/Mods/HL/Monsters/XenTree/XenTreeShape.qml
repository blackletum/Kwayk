// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    shapes: [
        ModelShape.Box {
            jointName: "Bone02"
            mins: Qt.vector3d(-0.3243, 0, -0.2312)
            maxs: Qt.vector3d(0.216, 0.9594, 0.2305)
        },
        ModelShape.Box {
            jointName: "Bone03"
            mins: Qt.vector3d(-0.2363, -0.0353, -0.1598)
            maxs: Qt.vector3d(0.1413, 0.6446, 0.1592)
        },
        ModelShape.Box {
            jointName: "Bone05"
            mins: Qt.vector3d(-0.2144, -0.1417, -0.1098)
            maxs: Qt.vector3d(0, 0.0143, 0.1091)
        },
        ModelShape.Box {
            jointName: "Bone06"
            mins: Qt.vector3d(-0.2627, -0.2787, -0.065)
            maxs: Qt.vector3d(0.0009, 0.0598, 0.0643)
        },
        ModelShape.Box {
            jointName: "Bone08"
            mins: Qt.vector3d(-0.0046, -0.7951, -0.0555)
            maxs: Qt.vector3d(0.0934, 0, 0.0548)
        }
    ]
}
