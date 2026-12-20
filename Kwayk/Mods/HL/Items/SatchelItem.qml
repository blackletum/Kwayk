// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_satchel"
    componentUrl: Qt.resolvedUrl("SatchelItem.qml")
    weapon: Defs.itSatchel
    ammo: 1
    touch: weaponTouch

    model: Assets.W_satchel {}
}
