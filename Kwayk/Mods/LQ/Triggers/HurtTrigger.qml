// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.LQ

Trigger {
    id: root

    classname: "trigger_hurt"

    dmg: 5

    Combat {
        id: combat
        ent: root
    }

    Component.onCompleted: {
        touch = hurt_touch;
    }

    function hurt_touch(other) {
        if (!other.takedamage)
            return;

        if (!solid)
            return;

        solid = false;
        combat.t_damage(other, root, root, dmg);
        th.think = hurt_on;
        th.nextthink = time + 1;
    }

    function hurt_on() {
        solid = true;
    }
}
