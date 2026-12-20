// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.LQ as Game

Image {
    id: root

    property int items: 0

    onItemsChanged: {
        if (items & Game.Defs.itShells)
            source = Qt.resolvedUrl("../../Assets/images/SB_SHELLS.png");
        else if (items & Game.Defs.itNails)
            source = Qt.resolvedUrl("../../Assets/images/SB_NAILS.png");
        else if (items & Game.Defs.itRockets)
            source = Qt.resolvedUrl("../../Assets/images/SB_ROCKET.png");
        else if (items & Game.Defs.itCells)
            source = Qt.resolvedUrl("../../Assets/images/SB_CELLS.png");
        else
            source = "";
    }
}
