// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Breakable {
    id: root

    property real hitAt: -1
    readonly property real strikePause: 0.1 + 0.4 * (Math.max(health, 1) - 1) / 99

    brightness: time - hitAt < 0.1 ? 1 : 0.4 + 0.6 * (Math.max(health, 1) - 1) / 99
    onHealthChanged: hitAt = time
}
