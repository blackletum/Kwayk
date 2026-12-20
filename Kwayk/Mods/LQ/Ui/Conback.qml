// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import "Controls" as C

Image {
    width: 320
    height: 200

    anchors.centerIn: parent

    scale: Math.min(parent.width / 320, parent.height / 200)
    transformOrigin: Item.Center

    source: Qt.resolvedUrl("../Assets/images/conback.png")

    C.Label {
        text: "Kwayk"
        x: 228
        y: 186
    }

    C.Label {
        text: version
        x: 276
        y: 186
    }
}
