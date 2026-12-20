// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_egon"
    componentUrl: Qt.resolvedUrl("EgonItem.qml")
    weapon: Defs.itEgon
    ammo: 20
    touch: weaponTouch

    model: Assets.W_egon {}
}
