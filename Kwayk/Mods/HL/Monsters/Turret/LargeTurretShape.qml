// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ModelShape {
    following: monster && monster.solid

    shapes: [
        ModelShape.Box {
            jointName: "Trim01"
            userData: 10
            mins: Qt.vector3d(-0.351, -0.304, -0.0218)
            maxs: Qt.vector3d(0.351, 0.304, 0.0218)
        },
        ModelShape.Box {
            jointName: "Pivot01"
            mins: Qt.vector3d(-0.2058, -0.3023, -0.1595)
            maxs: Qt.vector3d(0.2079, 0.1754, 0.099)
        },
        ModelShape.Box {
            jointName: "Top_Lid01"
            userData: 10
            mins: Qt.vector3d(-0.3057, -0.2647, 0.0001)
            maxs: Qt.vector3d(0.3057, 0.2647, 0.1552)
        },
        ModelShape.Box {
            jointName: "Gun_Body01"
            mins: Qt.vector3d(-0.0809, -0.1483, -0.0658)
            maxs: Qt.vector3d(0.0809, 0.1483, 0.0658)
        },
        ModelShape.Box {
            jointName: "Barrels01"
            mins: Qt.vector3d(-0.0613, -0.138, -0.0556)
            maxs: Qt.vector3d(0.0613, 0.138, 0.0529)
        },
        ModelShape.Box {
            jointName: "Brace02"
            mins: Qt.vector3d(-0.0909, -0.2568, -0.0001)
            maxs: Qt.vector3d(0.0887, 0, 0.4101)
        }
    ]
}
