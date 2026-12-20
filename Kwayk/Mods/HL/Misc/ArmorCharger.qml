// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Charger {
    classname: "func_recharge"
    charge: "armorvalue"
    stock: 50
    startRecord: Qt.resolvedUrl("../Assets/sounds/items/suitchargeok1.wav")
    chargeRecord: Qt.resolvedUrl("../Assets/sounds/items/suitcharge1.wav")
    refusalRecord: Qt.resolvedUrl("../Assets/sounds/items/suitchargeno1.wav")
    volume: 0.85
}
