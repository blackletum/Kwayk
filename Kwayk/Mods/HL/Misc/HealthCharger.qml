// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Charger {
    classname: "func_healthcharger"
    charge: "health"
    stock: 40
    startRecord: Qt.resolvedUrl("../Assets/sounds/items/medshot4.wav")
    chargeRecord: Qt.resolvedUrl("../Assets/sounds/items/medcharge4.wav")
    refusalRecord: Qt.resolvedUrl("../Assets/sounds/items/medshotno1.wav")
}
