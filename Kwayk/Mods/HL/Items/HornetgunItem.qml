// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_hornetgun"
    componentUrl: Qt.resolvedUrl("HornetgunItem.qml")
    weapon: Defs.itHgun
    ammo: 8
    touch: weaponTouch

    model: Assets.W_hgun {}
}
