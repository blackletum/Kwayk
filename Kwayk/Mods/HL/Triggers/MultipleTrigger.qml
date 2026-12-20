// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    classname: "trigger_multiple"

    wait: 0.2

    touch: multipleTouch

    function multipleTouch(other) {
        if (!allows(other))
            return

        activator = other
        multi_trigger()
    }
}
