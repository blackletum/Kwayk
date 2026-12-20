// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

import "qrc:/Kwayk/Core/js/easing.js" as E

Item {
    id: root

    mins: Qt.vector3d(-0.16, -0.24, -0.16)
    maxs: Qt.vector3d(0.16, 0.32, 0.16)

    classname: "item_artifact_invisibility"
    items: Defs.itInvisibility

    touch: powerup_touch

    noise.source: Qt.resolvedUrl("../Assets/sounds/items/inv1.wav")

    netname: "Ring of Shadows"

    model: Alias {
        mdl.source: Qt.resolvedUrl("../Assets/progs/invisibl.mdl")
        skin.source: Qt.resolvedUrl("../Assets/progs/skins/invisibl.png")
        active: false
        eulerRotation.y: time * 100
        y: E.inOutQuad((time % 2) < 1 ? time % 1 : 1 - (time % 1)) * 0.1
    }
}
