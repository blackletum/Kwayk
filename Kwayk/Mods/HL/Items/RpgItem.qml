// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_rpg"
    componentUrl: Qt.resolvedUrl("RpgItem.qml")
    weapon: Defs.itRpg
    ammo: 1
    touch: weaponTouch

    model: Assets.W_rpg {}
}
