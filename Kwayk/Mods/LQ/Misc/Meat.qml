// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Mods.LQ
import Kwayk.Core

Gib {
    id: root

    Alias {
        mdl.source: Qt.resolvedUrl("../Assets/progs/zom_gib.mdl")
        skin.source: Qt.resolvedUrl("../Assets/progs/skins/zom_gib.png")
        active: false
        alpha: root.alpha
    }
}
