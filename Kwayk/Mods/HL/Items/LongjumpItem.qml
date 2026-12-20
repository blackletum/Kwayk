// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "item_longjump"
    componentUrl: Qt.resolvedUrl("LongjumpItem.qml")
    touch: longjumpTouch
    pickupIcon: Qt.rect(176, 96, 44, 44)

    model: Assets.W_longjump {}

    function longjumpTouch(other) {
        if (other.classname !== "player")
            return
        if (other.health <= 0)
            return
        if (!(other.items & Defs.itSuit))
            return
        if (other.longjump.taken)
            return

        other.longjump.taken = true
        other.longjump.powermoveOn()
        pickUp(other)
    }
}
