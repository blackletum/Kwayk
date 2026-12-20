// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.LQ as Game

Image {
    id: root

    property int items: 0

    onItemsChanged: {
        if (items & Game.Defs.itArmor3)
            source = Qt.resolvedUrl("../../Assets/images/SB_ARMOR3.png");
        else if (items & Game.Defs.itArmor2)
            source = Qt.resolvedUrl("../../Assets/images/SB_ARMOR2.png");
        else if (items & Game.Defs.itArmor1)
            source = Qt.resolvedUrl("../../Assets/images/SB_ARMOR1.png");
    }
}
