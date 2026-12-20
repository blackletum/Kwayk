// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_crowbar"
    componentUrl: Qt.resolvedUrl("CrowbarItem.qml")
    weapon: Defs.itCrowbar
    touch: weaponTouch

    model: Assets.W_crowbar {}
}
