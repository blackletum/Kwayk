// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_mp5grenades"
    componentUrl: Qt.resolvedUrl("Mp5grenadesItem.qml")
    ammoType: "mp5Grenades"
    ammo: 2
    touch: ammoTouch

    model: Assets.W_argrenade {}
}
