// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Image {
    id: root

    width: 24
    height: 16

    property bool highlighted: false

    source: !highlighted ?  Qt.resolvedUrl("../../Assets/images/INV_SRLAUNCH.png") : Qt.resolvedUrl("../../Assets/images/INV2_SRLAUNCH.png")
}
