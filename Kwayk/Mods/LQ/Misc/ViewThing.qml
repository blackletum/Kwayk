// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

Entity {
    id: root

    classname: "viewthing"
    solid: false

    property int frame: 0

    Alias {
        mdl.source: Qt.resolvedUrl("../Assets/progs/player.mdl")
        skin.source: Qt.resolvedUrl("../Assets/progs/skins/player.png")
        frame: root.frame
        interpolate: false
    }
}
