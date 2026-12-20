// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Core

import "qrc:/Kwayk/Core/js/easing.js" as E

Item {
    id: root

    property int ammo_shells: 0
    property int ammo_nails: 0
    property int ammo_rockets: 0
    property int ammo_cells: 0

    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.56, 0.16)

    touch: backpackTouch

    model: Alias {
        id: als
        mdl.source: Qt.resolvedUrl("../Assets/progs/backpack.mdl")
        skin.source: Qt.resolvedUrl("../Assets/progs/skins/backpack.png")
        active: false
        eulerRotation.y: time * 100
        y: (E.inOutQuad((time % 2) < 1 ? time % 1 : 1 - (time % 1))) * 0.1
    }

    Sound {
        id: lock4Sound
        ent: parent
        source: Qt.resolvedUrl("../Assets/sounds/weapons/lock4.wav")
        attenuationType: attnNorm
    }

    Think {
        id: removeTimer
        think: () => subRemove()
        running: !removed
    }

    Component.onCompleted: {
        th.nextthink = time + 10;
    }

    th.think: () => hide.running = true;

    Think {
        id: hide
        running: false
        property real startTime: 0
        think: () => {
            const t = (time - startTime) / 1.0;
            als.alpha = 1.0 - t;
            if (t >= 1.0)
                root.subRemove()
            else
                nextthink = time + 0.016;
        }
        onRunningChanged: {
            startTime = time;
            nextthink = time + 0.016;
        }
    }

    function backpackTouch(other) {
        if (other.classname !== "player")
            return;
        if (other.health <= 0)
            return;

        let acount = false;
        gameConsole.conPrint("You get ");

        if (items) {
            if ((other.items & items) === 0) {
                acount = true;
                gameConsole.conPrint("the ");
            }
        }

        const best = other.bestWeapon();

        // change weapons
        other.ammo_shells += ammo_shells;
        other.ammo_nails += ammo_nails;
        other.ammo_rockets += ammo_rockets;
        other.ammo_cells += ammo_cells;

        let new_ = items;
        if (!new_)
            new_ = other.weapon;
        const old = other.items;
        other.items = other.items | new_;

        bound_other_ammo(other);
        if (ammo_shells) {
            if (acount)
                gameConsole.conPrint(", ");
            acount = true;
            gameConsole.conPrint(ammo_shells.toString());
            gameConsole.conPrint(" shells");
        }
        if (ammo_nails) {
            if (acount)
                gameConsole.conPrint(", ");
            acount = true;
            gameConsole.conPrint(ammo_nails.toString());
            gameConsole.conPrint(" nails");
        }
        if (ammo_rockets) {
            if (acount)
                gameConsole.conPrint(", ");
            acount = true;
            gameConsole.conPrint(ammo_rockets.toString());
            gameConsole.conPrint(" rockets");
        }
        if (ammo_cells) {
            if (acount)
                gameConsole.conPrint(", ");
            acount = true;
            gameConsole.conPrint(ammo_cells.toString());
            gameConsole.conPrint(" cells");
        }

        gameConsole.conPrint("\n");

        lock4Sound.play();
        game.stuffcmd("bf\n");

        solid = false;
        visible = false;
        removeItem();
        removeTimer.nextthink = time + 1;

        other.weapon = new_;

        if (other.weapon === best)
            other.weapon = other.bestWeapon();

        other.setCurrentAmmo();
    }
}
