// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_crossbow"
    componentUrl: Qt.resolvedUrl("CrossbowAmmoItem.qml")
    ammoType: "ammoBolts"
    ammo: 5
    touch: ammoTouch

    model: Assets.W_crossbow_clip {}
}
