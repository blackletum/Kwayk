// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.SpatialAudio

import Kwayk.Mods.LQ
import Kwayk.Core

Entity {
    id: root

    Alias {
        mdl.source: Qt.resolvedUrl("../Assets/progs/flame2.mdl")
        skin.source: Qt.resolvedUrl("../Assets/progs/skins/flame2.png")
        interpolate: false
        castsShadows: false
        frame: 1
    }

    Sound {
        ent: parent
        source: Qt.resolvedUrl("../Assets/sounds/ambience/fire1.wav")
        attenuationType: attnStatic
        volume: 0.5
        autoPlay: true
        loops: SpatialSound.Infinite
    }
}
