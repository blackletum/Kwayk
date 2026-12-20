// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Image {
    id: root

    property string ch: " "

    source: Qt.resolvedUrl("../../Assets/images/CONCHARS_" + (ch.charCodeAt(0) + 128) + ".png")
}
