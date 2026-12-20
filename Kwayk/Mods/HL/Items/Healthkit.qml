// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "item_healthkit"
    componentUrl: Qt.resolvedUrl("Healthkit.qml")
    touch: healthkitTouch
    pickupIcon: Qt.rect(176, 48, 44, 44)

    model: Assets.W_medkit {}

    function healthkitTouch(other) {
        if (other.classname !== "player")
            return
        if (other.health <= 0)
            return
        if (other.health >= 100)
            return

        other.health = Math.min(other.health + 15, 100)
        other.healthkitPickup()
        pickUp(other)
    }
}
