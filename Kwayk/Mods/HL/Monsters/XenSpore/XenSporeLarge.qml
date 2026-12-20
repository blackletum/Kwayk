// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

XenSpore {
    classname: "xen_spore_large"
    modelComponent: Assets.Fungus_large_ {}
    mesh: Qt.resolvedUrl("../../Assets/models/fungus_large_/meshes/body_0_mesh.mesh")
    mins: Qt.vector3d(-0.64, 0, -0.64)
    maxs: Qt.vector3d(0.64, 2.2, 0.64)
}
