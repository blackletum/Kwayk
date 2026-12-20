// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    following: monster && monster.solid

    shapes: [
        ModelShape.Box {
            jointName: "Bip01 Pelvis"
            mins: Qt.vector3d(0, -0.2052, -0.5458)
            maxs: Qt.vector3d(0.0582, 0, 0.5458)
        },
        ModelShape.Box {
            jointName: "Bip01 L Leg"
            mins: Qt.vector3d(-0.0656, -0.1786, -0.1985)
            maxs: Qt.vector3d(0.4207, 0.1588, 0.2849)
        },
        ModelShape.Box {
            jointName: "Bip01 L Leg1"
            mins: Qt.vector3d(-0.0759, -0.1057, -0.1043)
            maxs: Qt.vector3d(1.1417, 0.1683, 0.1326)
        },
        ModelShape.Box {
            jointName: "Bip01 R Leg"
            mins: Qt.vector3d(-0.0502, -0.159, -0.1856)
            maxs: Qt.vector3d(0.4294, 0.17, 0.1883)
        },
        ModelShape.Box {
            jointName: "Bip01 R Leg1"
            mins: Qt.vector3d(-0.0714, -0.0887, -0.1177)
            maxs: Qt.vector3d(1.1463, 0.1956, 0.1251)
        },
        ModelShape.Box {
            jointName: "Bip01 Spine"
            mins: Qt.vector3d(-0.0783, -0.3805, -0.8159)
            maxs: Qt.vector3d(1.4843, 0.2827, 0.8444)
        },
        ModelShape.Box {
            jointName: "Bip01 L Arm1"
            mins: Qt.vector3d(-0.0324, -0.1444, -0.2025)
            maxs: Qt.vector3d(0.4902, 0.1674, 0.1742)
        },
        ModelShape.Box {
            jointName: "Bip01 L Arm2"
            mins: Qt.vector3d(-0.1634, -0.1227, -0.1384)
            maxs: Qt.vector3d(1.0509, 0.1643, 0.1053)
        },
        ModelShape.Box {
            jointName: "Bip01 R Arm1"
            mins: Qt.vector3d(-0.115, -0.2029, -0.2335)
            maxs: Qt.vector3d(0.4902, 0.1107, 0.143)
        },
        ModelShape.Box {
            jointName: "Bip01 R Arm2"
            mins: Qt.vector3d(-0.189, -0.1892, -0.1528)
            maxs: Qt.vector3d(1.0257, 0.0971, 0.0905)
        },
        ModelShape.Box {
            jointName: "Bone01"
            mins: Qt.vector3d(-0.3331, -0.4165, -0.3378)
            maxs: Qt.vector3d(0.3321, 0, 0.2793)
        },
        ModelShape.Box {
            jointName: "Bone02"
            userData: 1
            mins: Qt.vector3d(-0.3822, -0.3578, -0.3964)
            maxs: Qt.vector3d(0.4045, 0, 0.3388)
        },
        ModelShape.Box {
            jointName: "Bone03"
            userData: 1
            mins: Qt.vector3d(-0.3656, -0.293, -0.3609)
            maxs: Qt.vector3d(0.3778, 0, 0.3027)
        },
        ModelShape.Box {
            jointName: "Bone04"
            userData: 1
            mins: Qt.vector3d(-0.2732, -0.2099, -0.2859)
            maxs: Qt.vector3d(0.2209, 0.0302, 0.2168)
        },
        ModelShape.Box {
            jointName: "Bone23"
            userData: 1
            mins: Qt.vector3d(0, -0.1384, -0.0892)
            maxs: Qt.vector3d(0.1877, 0, 0.1124)
        },
        ModelShape.Box {
            jointName: "Bone29"
            userData: 1
            mins: Qt.vector3d(-0.2383, 0, -0.0896)
            maxs: Qt.vector3d(0, 0.0239, 0.0658)
        },
        ModelShape.Box {
            jointName: "Bone20"
            userData: 1
            mins: Qt.vector3d(-0.3265, 0, -0.0608)
            maxs: Qt.vector3d(0, 0.0312, 0.1515)
        },
        ModelShape.Box {
            jointName: "Bone26"
            userData: 1
            mins: Qt.vector3d(0, 0, -0.15)
            maxs: Qt.vector3d(0.3073, 0.0306, 0.0747)
        },
        ModelShape.Box {
            jointName: "Bone32"
            userData: 1
            mins: Qt.vector3d(-0.2507, 0, -0.1795)
            maxs: Qt.vector3d(0, 0.0616, 0.0842)
        },
        ModelShape.Box {
            jointName: "Bone08"
            userData: 1
            mins: Qt.vector3d(-0.3467, 0, -0.15)
            maxs: Qt.vector3d(0, 0.0293, 0.0875)
        },
        ModelShape.Box {
            jointName: "Bone35"
            userData: 1
            mins: Qt.vector3d(0, 0, -0.0756)
            maxs: Qt.vector3d(0.348, 0.0631, 0.1726)
        },
        ModelShape.Box {
            jointName: "Bone11"
            userData: 1
            mins: Qt.vector3d(0, 0, -0.0825)
            maxs: Qt.vector3d(0.349, 0.039, 0.0813)
        }
    ]
}
