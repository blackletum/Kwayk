// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

XenSpore {
    classname: "xen_spore_medium"
    modelComponent: Assets.Fungus {}
    mesh: Qt.resolvedUrl("../../Assets/models/fungus/meshes/body_0_mesh.mesh")
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 1.1, 0.32)
}
