// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

import "qrc:/Kwayk/Core/js/easing.js" as E

Item {
    id: root

    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.56, 0.16)

    classname: "weapon_grenadelauncher"

    touch: weapon_touch

    noise.source: Qt.resolvedUrl("../Assets/sounds/weapons/pkup.wav")

    netname: "Grenade Launcher"

    model: Alias {
        mdl.source: Qt.resolvedUrl("../Assets/progs/g_rock.mdl")
        skin.source: Qt.resolvedUrl("../Assets/progs/skins/g_rock.png")
        active: false
        eulerRotation.y: time * 100
        y: E.inOutQuad((time % 2) < 1 ? time % 1 : 1 - (time % 1)) * 0.1
    }
}
