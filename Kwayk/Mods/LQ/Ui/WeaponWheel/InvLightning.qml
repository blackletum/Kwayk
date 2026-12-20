// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Image {
    id: root

    width: 48
    height: 16

    property bool highlighted: false

    source: !highlighted ?  Qt.resolvedUrl("../../Assets/images/INV_LIGHTNG.png") : Qt.resolvedUrl("../../Assets/images/INV2_LIGHTNG.png")
}
