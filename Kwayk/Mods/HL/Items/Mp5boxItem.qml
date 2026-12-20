// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_9mmbox"
    componentUrl: Qt.resolvedUrl("Mp5boxItem.qml")
    ammoType: "ammo9mm"
    ammo: 200
    touch: ammoTouch

    model: Assets.W_chainammo {}
}
