// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int cornerWaitForUse: 1
    readonly property int cornerTeleport: 2
    readonly property int cornerFireOnce: 4

    property real wait: 0
    property real speed: 0
    property string message: ""

    classname: "path_corner"
    solid: false
}
