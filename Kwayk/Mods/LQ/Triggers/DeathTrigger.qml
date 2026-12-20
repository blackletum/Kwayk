// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Trigger {
    id: root

    classname: "teledeath"

    touch: tdeath_touch

    body: sensor

    Body {
        id: sensor
        shape: BoxShape {
            extents: owner.size.plus(Qt.vector3d(0.02, 0.02, 0.02))
        }
        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
        activation: Body.DontActivate
    }

    Combat {
        id: combat
        ent: root
    }

    function tdeath_touch(other) {
        if (other === owner)
            return;

        // frag anyone who teleports in on top of an invincible player
        if (other.classname === "player") {
            if (other.invincible_finished > time)
                classname = "teledeath2";
            if (owner.classname !== "player") {
                combat.t_damage(owner, root, root, 50000);
                return;
            }
        }

        if (other.health)
            combat.t_damage(other, root, root, 50000);
    }

    Component.onCompleted: {
        th.nextthink = time + 0.2;
        th.think = () => subRemove();
    }
}
