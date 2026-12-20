// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Door {
    id: root

    property int skin: 0
    property color fogColor: "#212910"
    property real fogDensity: 0.1025

    classname: "func_water"
    touch: skin || targetname ? null : playerTouch

    Component.onCompleted: {
        if (skin)
            body.objectLayer = Layers.NonSolid
    }
}
