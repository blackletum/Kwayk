// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_snark"
    componentUrl: Qt.resolvedUrl("SnarkItem.qml")
    weapon: Defs.itSnark
    ammo: 5
    touch: weaponTouch

    model: Assets.W_sqknest {}
}
