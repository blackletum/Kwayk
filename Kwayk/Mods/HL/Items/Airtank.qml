// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "item_airtank"
    componentUrl: Qt.resolvedUrl("Airtank.qml")

    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.36, 0.16)

    model: Assets.W_oxygen {}
}
