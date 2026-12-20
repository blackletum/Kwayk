// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "item_antidote"
    componentUrl: Qt.resolvedUrl("Antidote.qml")

    model: Assets.W_antidote {}
}
