// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    component Hull: ModelShape.Box {
        jointName: "Dummy01"
    }

    shapes: [
        Hull { mins: Qt.vector3d(-0.6, -0.45, -0.28); maxs: Qt.vector3d(1.2, 0.6, 0.28) },
        Hull { mins: Qt.vector3d(-1.35, -0.45, -0.28); maxs: Qt.vector3d(-0.6, 0.06, 0.28) },
        Hull { userData: 1; mins: Qt.vector3d(-1.35, 0.06, -0.28); maxs: Qt.vector3d(-0.6, 0.42, 0.28) },
        Hull { mins: Qt.vector3d(-1.42, -0.45, -0.5); maxs: Qt.vector3d(0, -0.15, -0.28) },
        Hull { mins: Qt.vector3d(-1.42, -0.45, 0.28); maxs: Qt.vector3d(0, -0.15, 0.5) },
        Hull { userData: 2; mins: Qt.vector3d(0, 0.1, -0.52); maxs: Qt.vector3d(1.2, 0.45, -0.28) },
        Hull { userData: 2; mins: Qt.vector3d(0, 0.1, 0.28); maxs: Qt.vector3d(1.2, 0.45, 0.52) },
        Hull { mins: Qt.vector3d(1.2, -0.45, -0.18); maxs: Qt.vector3d(1.95, 0.12, 0.18) },
        Hull { mins: Qt.vector3d(1.95, -0.45, -0.14); maxs: Qt.vector3d(3.38, -0.12, 0.14) },
        Hull { mins: Qt.vector3d(-1.9, -0.38, -0.24); maxs: Qt.vector3d(-1.35, 0.18, 0.24) },
        Hull { userData: 3; mins: Qt.vector3d(-0.3, -0.5, -1.14); maxs: Qt.vector3d(0.3, -0.22, -0.5) },
        Hull { userData: 3; mins: Qt.vector3d(-0.3, -0.5, 0.5); maxs: Qt.vector3d(0.3, -0.22, 1.14) },
        ModelShape.Box {
            jointName: "Bone04"
            userData: 4
            mins: Qt.vector3d(-0.0981, -0.3193, -0.1124)
            maxs: Qt.vector3d(0.1122, 0.0119, 0.0927)
        },
        ModelShape.Box {
            jointName: "Bone05"
            userData: 4
            mins: Qt.vector3d(-0.5599, -0.061, -0.0541)
            maxs: Qt.vector3d(0.156, 0.0383, 0.0318)
        },
        ModelShape.Box {
            jointName: "Bone14"
            userData: 5
            mins: Qt.vector3d(-0.1123, -0.1229, -0.1603)
            maxs: Qt.vector3d(0.1053, 0.1208, 0.1461)
        }
    ]
}
