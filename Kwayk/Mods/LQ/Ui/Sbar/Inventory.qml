// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.LQ as Game

Item {
    id: root

    property int items: 0

    Image {
        id: key1
        x: 284
        y: 136
        source: Qt.resolvedUrl("../../Assets/images/SB_KEY1.png")
        visible: items & Game.Defs.itKey1
    }

    Image {
        id: key2
        x: 268
        y: 136
        source: Qt.resolvedUrl("../../Assets/images/SB_KEY2.png")
        visible: items & Game.Defs.itKey2
    }

    Image {
        id: sigil1
        x: 256 - (8 * 3)
        y: 136
        source: Qt.resolvedUrl("../../Assets/images/SB_SIGIL1.png")
        visible: items & Game.Defs.itSigil1
    }

    Image {
        id: sigil2
        x: 256 - (8 * 2)
        y: 136
        source: Qt.resolvedUrl("../../Assets/images/SB_SIGIL2.png")
        visible: items & Game.Defs.itSigil2
    }

    Image {
        id: sigil3
        x: 256 - (8 * 1)
        y: 136
        source: Qt.resolvedUrl("../../Assets/images/SB_SIGIL3.png")
        visible: items & Game.Defs.itSigil3
    }

    Image {
        id: sigil4
        x: 256 - (8 * 0)
        y: 136
        source: Qt.resolvedUrl("../../Assets/images/SB_SIGIL4.png")
        visible: items & Game.Defs.itSigil4
    }
}
