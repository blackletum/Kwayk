// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.LQ
import Kwayk.Core

Entity {
    id: root

    readonly property var teles: [tele1, tele2, tele3, tele4, tele5]

    Sound {
        id: tele1
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/misc/r_tele1.wav")
        length: 1.2
    }

    Sound {
        id: tele2
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/misc/r_tele2.wav")
        length: 1.6
    }

    Sound {
        id: tele3
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/misc/r_tele3.wav")
        length: 1.7
    }

    Sound {
        id: tele4
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/misc/r_tele4.wav")
        length: 1.7
    }

    Sound {
        id: tele5
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/misc/r_tele5.wav")
        length: 1.9
    }

    function play_teleport() {
        const v = Math.floor(Math.random() * 5);
        teles[v].play();
        th.nextthink = time + 0.5;
        th.think = () => subRemove();
    }

    Component.onCompleted: {
        th.nextthink = time + 0.2;
        th.think = play_teleport;
    }
}
