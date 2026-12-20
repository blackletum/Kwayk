// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.SpatialAudio

import Kwayk.Mods.LQ
import Kwayk.Core

Entity {
    id: root

    Sound {
        ent: parent
        volume: 0.5
        attenuationType: attnStatic
        source: Qt.resolvedUrl("../Assets/sounds/ambience/thunder1.wav")
        loops: SpatialSound.Infinite
        autoPlay: true
    }
}
