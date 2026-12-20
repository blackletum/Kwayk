// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_egonclip"
    componentUrl: Qt.resolvedUrl("EgonclipItem.qml")
    ammoType: "egonAmmo"
    ammo: 20
    touch: ammoTouch

    model: Assets.W_chainammo {}
}
