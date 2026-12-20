// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "ammo_glockclip"
    componentUrl: Qt.resolvedUrl("GlockclipItem.qml")
    ammoType: "ammo9mm"
    ammo: 17
    touch: ammoTouch

    model: Assets.W_9mmclip {}
}
