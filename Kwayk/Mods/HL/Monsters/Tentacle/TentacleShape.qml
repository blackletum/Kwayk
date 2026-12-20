// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    following: monster && monster.solid

    shapes: [
        ModelShape.Box {
            jointName: "Bone01"
            userData: 1
            mins: Qt.vector3d(-0.5112, -0.0159, -0.3)
            maxs: Qt.vector3d(0.4063, 1.2107, 0.3)
        },
        ModelShape.Box {
            jointName: "Bone02"
            userData: 1
            mins: Qt.vector3d(-0.3984, 0, -0.25)
            maxs: Qt.vector3d(0.3132, 1.0889, 0.25)
        },
        ModelShape.Box {
            jointName: "Bone03"
            userData: 1
            mins: Qt.vector3d(-0.4397, 0, -0.2)
            maxs: Qt.vector3d(0.2118, 1.0302, 0.2)
        },
        ModelShape.Box {
            jointName: "Bone04"
            userData: 1
            mins: Qt.vector3d(-0.3424, 0, -0.2)
            maxs: Qt.vector3d(0.1682, 0.7999, 0.2)
        },
        ModelShape.Box {
            jointName: "Bone05"
            userData: 1
            mins: Qt.vector3d(-0.3, -0.0642, -0.2)
            maxs: Qt.vector3d(0.1669, 0.7393, 0.2)
        },
        ModelShape.Box {
            jointName: "Bone06"
            userData: 1
            mins: Qt.vector3d(-0.2865, -0.0472, -0.2)
            maxs: Qt.vector3d(0.1312, 0.7757, 0.2)
        },
        ModelShape.Box {
            jointName: "Bone07"
            userData: 1
            mins: Qt.vector3d(-0.2686, -0.0493, -0.15)
            maxs: Qt.vector3d(0.1781, 0.6866, 0.15)
        },
        ModelShape.Box {
            jointName: "Bone08"
            userData: 1
            mins: Qt.vector3d(-0.2114, 0, -0.1393)
            maxs: Qt.vector3d(0.2022, 0.75, 0.1224)
        },
        ModelShape.Box {
            jointName: "Bone09"
            userData: 1
            mins: Qt.vector3d(-0.25, 0.05, -0.177)
            maxs: Qt.vector3d(0.2, 0.3, 0.1703)
        },
        ModelShape.Box {
            jointName: "Bone09"
            userData: 2
            mins: Qt.vector3d(-0.5, 0.3, -0.177)
            maxs: Qt.vector3d(0.15, 1.05, 0.1703)
        },
        ModelShape.Box {
            jointName: "Bone11"
            userData: 2
            mins: Qt.vector3d(0.0328, -0.0139, -0.0604)
            maxs: Qt.vector3d(0.1672, 0.1162, 0.0369)
        },
        ModelShape.Box {
            jointName: "Bone12"
            userData: 2
            mins: Qt.vector3d(-0.0018, -0.005, -0.0062)
            maxs: Qt.vector3d(0.1202, 0.0747, 0.1428)
        },
        ModelShape.Box {
            jointName: "Bone13"
            userData: 2
            mins: Qt.vector3d(-0.0358, -0.0448, 0.0086)
            maxs: Qt.vector3d(-0.0037, 0.0025, 0.1159)
        },
        ModelShape.Box {
            jointName: "Bone15"
            userData: 2
            mins: Qt.vector3d(-0.1386, -0.0211, -0.0621)
            maxs: Qt.vector3d(0.0079, 0.1091, 0.0353)
        },
        ModelShape.Box {
            jointName: "Bone16"
            userData: 2
            mins: Qt.vector3d(-0.0932, -0.008, -0.0079)
            maxs: Qt.vector3d(0.0288, 0.0716, 0.1286)
        },
        ModelShape.Box {
            jointName: "Bone17"
            userData: 2
            mins: Qt.vector3d(0.0038, -0.036, 0.0211)
            maxs: Qt.vector3d(0.036, 0.0113, 0.1284)
        },
        ModelShape.Box {
            jointName: "Bone09"
            userData: 3
            mins: Qt.vector3d(-0.6, 1.05, -0.1)
            maxs: Qt.vector3d(-0.1, 1.45, 0.1)
        },
        ModelShape.Box {
            jointName: "Bone09"
            userData: 3
            mins: Qt.vector3d(-0.85, 1.45, -0.1)
            maxs: Qt.vector3d(-0.25, 1.65, 0.1)
        },
        ModelShape.Box {
            jointName: "Bone09"
            userData: 3
            mins: Qt.vector3d(-1.1016, 1.65, -0.1)
            maxs: Qt.vector3d(-0.65, 1.785, 0.1)
        }

    ]
}
