// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_mp5clip"
    componentUrl: Qt.resolvedUrl("Mp5clipItem.qml")
    ammoType: "ammo9mm"
    ammo: 50
    touch: ammoTouch

    model: Assets.W_9mmarclip {}
}
