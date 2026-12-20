// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_glock"
    componentUrl: Qt.resolvedUrl("GlockItem.qml")
    weapon: Defs.itGlock
    ammo: 17
    touch: weaponTouch

    model: Assets.W_9mmhandgun {}
}
