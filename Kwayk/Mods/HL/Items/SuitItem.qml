// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "item_suit"
    componentUrl: Qt.resolvedUrl("SuitItem.qml")
    touch: suitTouch

    model: Assets.W_suit {}

    function suitTouch(other) {
        if (other.classname !== "player")
            return
        if (other.health <= 0)
            return
        if (other.items & Defs.itSuit)
            return

        other.items |= Defs.itSuit
        other.suit.hevLogon()
        pickUp(other)
    }
}
