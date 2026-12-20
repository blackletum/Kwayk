// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

Entity {
    id: root

    classname: "info_notnull"
    visible: false

    property string useFunction: ""

    Combat { id: combat; ent: root }

    Component.onCompleted: {
        if (useFunction === "barrel_explode")
            use = barrel_explode;
    }

    function barrel_explode(activator) {
        root.activator = activator;
        combat.barrel_explode();
    }
}
