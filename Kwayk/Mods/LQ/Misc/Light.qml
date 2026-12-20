// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.LQ

Entity {
    id: root

    readonly property int startOff: 1

    property int style: 0

    use: light_use

    Component.onCompleted: {
        if (style >= 32) {
            if (spawnflags & startOff)
                lightstyle(style, "a");
            else
                lightstyle(style, "m");
        }
    }

    function light_use(activator) {
        root.activator = activator;
        if (spawnflags & startOff) {
            lightstyle(style, "m");
            spawnflags = spawnflags - startOff;
        } else {
            lightstyle(style, "a");
            spawnflags = spawnflags + startOff;
        }
    }
}
