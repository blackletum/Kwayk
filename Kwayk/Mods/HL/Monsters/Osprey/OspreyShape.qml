// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    component Hull: ModelShape.Box {
        jointName: "Osprey"
    }

    shapes: [
        Hull { mins: Qt.vector3d(-3.2, 0.32, 0); maxs: Qt.vector3d(3.2, 1.72, 0.24) },
        Hull { mins: Qt.vector3d(-0.5, -1.5, -1.06); maxs: Qt.vector3d(0.5, 0.32, 0) },
        Hull { mins: Qt.vector3d(-0.5, 1.3, -1.06); maxs: Qt.vector3d(0.5, 2.5, 0) },
        Hull { mins: Qt.vector3d(-0.5, 0.32, -0.16); maxs: Qt.vector3d(0.5, 1.3, 0) },
        Hull { mins: Qt.vector3d(-0.5, 0.32, -1.06); maxs: Qt.vector3d(0.5, 1.3, -0.98) },
        Hull { mins: Qt.vector3d(-0.4, 3, -1.06); maxs: Qt.vector3d(0.4, 3.5, -0.5) },
        Hull { mins: Qt.vector3d(-0.5, 2.5, -1.06); maxs: Qt.vector3d(0.5, 3, -0.5) },
        Hull { mins: Qt.vector3d(-0.5, -2, -0.6); maxs: Qt.vector3d(0.5, -1.5, -0.05) },
        Hull { mins: Qt.vector3d(-0.5, -3.6, -0.16); maxs: Qt.vector3d(0.5, -2, 0) },
        Hull { mins: Qt.vector3d(-1, -3.6, -0.3); maxs: Qt.vector3d(-0.9, -3, 1.06) },
        Hull { mins: Qt.vector3d(0.9, -3.6, -0.3); maxs: Qt.vector3d(1, -3, 1.06) },
        Hull { userData: 1; mins: Qt.vector3d(-0.5, 2.5, -0.5); maxs: Qt.vector3d(0.5, 3, 0) },
        ModelShape.Box {
            jointName: "EngineR"
            userData: 2
            mins: Qt.vector3d(-0.2477, -0.4262, -0.894)
            maxs: Qt.vector3d(0.2477, 0.4262, 0.894)
        },
        ModelShape.Box {
            jointName: "EngineL"
            userData: 3
            mins: Qt.vector3d(-0.2477, -0.4262, -0.894)
            maxs: Qt.vector3d(0.2477, 0.4262, 0.894)
        }
    ]
}
