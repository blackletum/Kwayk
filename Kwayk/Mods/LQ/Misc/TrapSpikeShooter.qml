// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Core

Entity {
    id: root

    readonly property int superSpike: 1
    readonly property int laser: 2

    use: spikeshooter_use

    Weapons {
        id: weapons
        ent: root
    }

    Sound {
        id: enfireSound
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/enforcer/enfire.wav")
        length: 1.9
    }

    Sound {
        id: spike2Sound
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/weapons/spike2.wav")
    }

    function spikeshooter_use(activator) {
        root.activator = activator;
        if (spawnflags & laser) {
            enfireSound.play();
            weapons.launchLaser(root.position, movedir);
        } else {
            spike2Sound.play();
            weapons.launch_spike(root.position, movedir, movedir.times(5), 1);
        }
    }
}
