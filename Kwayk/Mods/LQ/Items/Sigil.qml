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

    classname: "item_sigil"

    touch: sigil_touch

    noise.source: Qt.resolvedUrl("../Assets/sounds/misc/runekey.wav")

    model: Alias {
        id: mod
        mdl.source: Qt.resolvedUrl("../Assets/progs/end1.mdl")
        skin.source: Qt.resolvedUrl("../Assets/progs/skins/end1.png")
        active: false
        eulerRotation.y: time * 100
        y: E.inOutQuad((time % 2) < 1 ? time % 1 : 1 - (time % 1)) * 0.1
    }

    function sigil_touch(other) {
        if (other.classname !== "player")
            return;
        if (other.health <= 0)
            return;

        ui.centerprint("You got the rune!");

        noise.play();
        game.stuffcmd("bf\n");
        serverflags = serverflags | (spawnflags & 15);
        classname = "";

        activator = other;
        subRemove();
        removeItem();
        useTargets();
    }

    Component.onCompleted: {
        if (spawnflags & 1) {
            mod.mdl.source = Qt.resolvedUrl("../Assets/progs/end1.mdl");
            mod.skin.source = Qt.resolvedUrl("../Assets/progs/skins/end1.png");
        }
        if (spawnflags & 2) {
            mod.mdl.source = Qt.resolvedUrl("../Assets/progs/end2.mdl");
            mod.skin.source = Qt.resolvedUrl("../Assets/progs/skins/end2.png");
        }
        if (spawnflags & 4) {
            mod.mdl.source = Qt.resolvedUrl("../Assets/progs/end3.mdl");
            mod.skin.source = Qt.resolvedUrl("../Assets/progs/skins/end3.png");
        }
        if (spawnflags & 8) {
            mod.mdl.source = Qt.resolvedUrl("../Assets/progs/end4.mdl");
            mod.skin.source = Qt.resolvedUrl("../Assets/progs/skins/end4.png");
        }
    }
}
