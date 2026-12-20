// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers

import Kwayk.Mods.LQ

Alias {
    mdl.source: Qt.resolvedUrl("../Assets/progs/v_shot2.mdl")
    skin.source: Qt.resolvedUrl("../Assets/progs/skins/v_shot2.png")
    castsShadows: false
}
