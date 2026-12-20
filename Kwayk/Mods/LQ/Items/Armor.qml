// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Core

import "qrc:/Kwayk/Core/js/easing.js" as E

Item {
    id: root

    property int skin: 0
    property real armorvalue: 100

    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.56, 0.16)

    touch: armor_touch

    classname: "item_armor" + (root.skin <= 1 ? root.skin + 1 : "Inv");

    model: Alias {
        mdl.source: Qt.resolvedUrl("../Assets/progs/armor.mdl")
        skin.source: !root.skin ? Qt.resolvedUrl("../Assets/progs/skins/armor.png") : Qt.resolvedUrl("../Assets/progs/skins/armor_" + root.skin + ".png")
        active: false
        eulerRotation.y: time * 100
        y: E.inOutQuad((time % 2) < 1 ? time % 1 : 1 - (time % 1)) * 0.1
    }

    Sound {
        id: armorSound
        ent: parent
        source: Qt.resolvedUrl("../Assets/sounds/items/armor1.wav")
        attenuationType: attnNorm
    }

    function armor_touch(other) {
        if (other.health <= 0)
            return;
        if (other.classname !== "player")
            return;
        let type;
        let value;
        let bit;
        if (classname === "item_armor1") {
            type = 0.3;
            value = 100;
            bit = Defs.itArmor1;
        } else if (classname === "item_armor2") {
            type = 0.6;
            value = 150;
            bit = Defs.itArmor2;
        } else if (classname === "item_armorInv") {
            type = 0.8;
            value = 200;
            bit = Defs.itArmor3;
        } else {
            console.log("armor_touch: unknown classname");
        }

        if ((other.armortype * other.armorvalue) >= (type * value))
            return;

        other.armortype = type;
        other.armorvalue = value;
        other.items = other.items - (other.items & (Defs.itArmor1 | Defs.itArmor2 | Defs.itArmor3)) + bit;

        gameConsole.conPrint("You got armor\n");

        armorSound.play();
        game.stuffcmd("bf\n");

        activator = other;
        subRemove();
        removeItem();
        useTargets();
    }
}
