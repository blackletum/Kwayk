// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_handgrenade"
    componentUrl: Qt.resolvedUrl("HandgrenadeItem.qml")
    weapon: Defs.itHandGrenade
    ammo: 5
    touch: weaponTouch

    model: Assets.W_grenade {}
}
