// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

Item {
    id: root

    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0, 0.56, 0)

    touch: ammo_touch

    noise.source: Qt.resolvedUrl("../Assets/sounds/weapons/lock4.wav")

    netname: "cells"

    model: Loader3D {
        source: (root.spawnflags & weaponBig2) ? Qt.resolvedUrl("../Assets/maps/b_batt1/B_batt1_map.qml")
                                               : Qt.resolvedUrl("../Assets/maps/b_batt0/B_batt0_map.qml")
    }

    weapon: 4
    aflag: (root.spawnflags & weaponBig2) ? 12 : 6
}
