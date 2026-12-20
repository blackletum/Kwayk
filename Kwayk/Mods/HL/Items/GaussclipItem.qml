// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_gaussclip"
    componentUrl: Qt.resolvedUrl("GaussclipItem.qml")
    ammoType: "egonAmmo"
    ammo: 20
    touch: ammoTouch

    model: Assets.W_gaussammo {}
}
