// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_shotgun"
    componentUrl: Qt.resolvedUrl("ShotgunItem.qml")
    weapon: Defs.itShotgun
    ammo: 12
    touch: weaponTouch

    model: Assets.W_shotgun {}
}
