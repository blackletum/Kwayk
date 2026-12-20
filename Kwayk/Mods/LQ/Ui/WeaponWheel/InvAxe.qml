// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.LQ as Game

Game.Label {
    id: root

    text: "axe"

    property bool highlighted: false

    light: highlighted
}
