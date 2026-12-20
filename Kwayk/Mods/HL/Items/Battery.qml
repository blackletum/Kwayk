// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "item_battery"
    componentUrl: Qt.resolvedUrl("Battery.qml")
    touch: batteryTouch
    pickupIcon: Qt.rect(176, 0, 44, 44)

    model: Assets.W_battery {}

    function batteryTouch(other) {
        if (other.classname !== "player")
            return
        if (other.health <= 0)
            return
        if (!(other.items & Defs.itSuit))
            return
        if (other.armorvalue >= 100)
            return

        other.armorvalue = Math.min(other.armorvalue + 15, 100)
        other.gunpickup()
        pickUp(other)
    }
}
