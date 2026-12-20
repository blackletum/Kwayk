// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_rpgclip"
    componentUrl: Qt.resolvedUrl("RpgclipItem.qml")
    ammoType: "ammoRockets"
    ammo: 1
    touch: ammoTouch

    model: Assets.W_rpgammo {}
}
