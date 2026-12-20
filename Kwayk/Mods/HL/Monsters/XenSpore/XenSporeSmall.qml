// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

XenSpore {
    classname: "xen_spore_small"
    modelComponent: Assets.Fungus_small_ {}
    mesh: Qt.resolvedUrl("../../Assets/models/fungus_small_/meshes/body_0_mesh.mesh")
    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.55, 0.16)
}
