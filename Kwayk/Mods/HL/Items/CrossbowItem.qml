// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_crossbow"
    componentUrl: Qt.resolvedUrl("CrossbowItem.qml")
    weapon: Defs.itCrossbow
    ammo: 5
    touch: weaponTouch

    model: Assets.W_crossbow {}
}
