// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.SpatialAudio

import Kwayk.Core
import Kwayk.Mods.LQ

Pusher {
    id: root

    classname: "func_train"

    speed: 1.0
    dmg: 2

    readonly property vector3d corner: Qt.vector3d(mins.x, mins.y, maxs.z)

    use: train_use
    blocked: train_blocked

    Sound {
        id: noise
        ent: parent
        attenuationType: attnNorm
    }

    Sound {
        id: noise1
        ent: parent
        attenuationType: attnNorm
        loops: SpatialSound.Infinite
    }

    Component.onCompleted: {
        if (sounds === 0) {
            // no sound
        } else if (sounds === 1) {
            noise.source = Qt.resolvedUrl("../Assets/sounds/plats/train2.wav");
            noise1.source = Qt.resolvedUrl("../Assets/sounds/plats/train1.wav");
        }

        th.think = func_train_find;
        th.nextthink = ltime + 0.1;
    }

    function train_blocked(other) {
        if (time < attack_finished)
            return;

        attack_finished = time + 0.5;
        combat.t_damage(other, root, root, dmg);
    }

    function train_use(activator) {
        root.activator = activator;
        if (th.think !== func_train_find)
            return; // already activated

        train_next();
    }

    function train_wait() {
        if (wait) {
            th.nextthink = ltime + wait;
            noise.play();
            noise1.stop();
        } else {
            th.nextthink = ltime + 0.1;
        }

        th.think = train_next;
    }

    function train_next() {
        const targets = world.find("targetname", target);
        if (targets.length === 0) {
            console.log("train_next: no next target", target);
            return;
        }

        const targ = targets[0];
        target = targ.target;

        if (!target) {
            console.log("train_next: no next target");
            return;
        }

        if (targ.wait)
            wait = targ.wait;
        else
            wait = 0;

        noise1.play();
        mover.calcMove(targ.position.minus(corner), speed, train_wait);
    }

    function func_train_find() {
        const targets = world.find("targetname", target);
        if (targets.length === 0) {
            console.log("func_train_find: no target", target);
            return;
        }

        const targ = targets[0];
        target = targ.target;
        root.position = targ.position.minus(corner);

        if (!targetname) {
            // not triggered, so start immediately
            th.nextthink = ltime + 0.1;
            th.think = train_next;
        }
    }
}

