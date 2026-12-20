// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_buckshot"
    componentUrl: Qt.resolvedUrl("BuckshotItem.qml")
    ammoType: "ammoBuckshot"
    ammo: 12
    touch: ammoTouch

    model: Assets.W_shotbox {}
}
