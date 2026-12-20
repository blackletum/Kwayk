// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_mp5"
    componentUrl: Qt.resolvedUrl("Mp5Item.qml")
    weapon: Defs.itMp5
    ammo: 25
    touch: weaponTouch

    model: Assets.W_9mmar {}
}
