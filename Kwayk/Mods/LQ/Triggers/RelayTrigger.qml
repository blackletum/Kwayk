// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

Entity {
    id: root

    classname: "trigger_relay"

    use: relay_use

    function relay_use(activator) {
        root.activator = activator;
        useTargets();
    }
}
