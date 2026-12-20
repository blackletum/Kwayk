// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_357"
    componentUrl: Qt.resolvedUrl("PythonAmmoItem.qml")
    ammoType: "ammo357"
    ammo: 6
    touch: ammoTouch

    model: Assets.W_357ammobox {}
}
