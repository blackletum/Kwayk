// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Core

Pusher {
    id: root

    speed: 0.4
    wait: 1
    lip: 0.04

    use: button_use

    Sound {
        id: noise
        ent: parent
        attenuationType: attnNorm
    }

    Component.onCompleted: {
        switch (sounds) {
        case 0:
            noise.source = Qt.resolvedUrl("../Assets/sounds/buttons/airbut1.wav");
            break;
        case 1:
            noise.source = Qt.resolvedUrl("../Assets/sounds/buttons/switch21.wav");
            break;
        case 2:
            noise.source = Qt.resolvedUrl("../Assets/sounds/buttons/switch02.wav");
            break;
        case 3:
            noise.source = Qt.resolvedUrl("../Assets/sounds/buttons/switch04.wav");
            break;
        }

        if (health) {
            max_health = health;
            th_die = button_killed;
            takedamage = damageYes;
        } else {
            touch = button_touch;
        }

        __state = "BOTTOM";

        pos1 = root.position;
        const movedirFabs = Qt.vector3d(Math.abs(movedir.x), Math.abs(movedir.y), Math.abs(movedir.z));
        pos2 = pos1.plus(movedir.times(movedirFabs.dotProduct(size) - lip));
        root.eulerRotation = Qt.vector3d(0, 0, 0);
    }

    function button_touch(other) {
        if (other.classname !== "player")
            return;

        enemy = other;
        button_fire();
    }

    function button_wait() {
        __state = "TOP";
        th.nextthink = ltime + wait;
        th.think = button_return;
        activator = enemy;
        useTargets();
        th.frame = 1;
    }

    function button_done() {
        __state = "BOTTOM";
    }

    function button_return() {
        __state = "DOWN";
        mover.calcMove(pos1, speed, button_done);
        th.frame = 0;
        if (health)
            takedamage = damageYes;
    }

    function button_fire() {
        if (__state === "UP" || __state === "TOP")
            return;

        noise.play();

        __state = "UP";
        mover.calcMove(pos2, speed, button_wait);
    }

    function button_use(activator) {
        root.activator = activator;
        enemy = activator;
        button_fire();
    }

    function button_killed() {
        enemy = damage_attacker;
        health = max_health;
        takedamage = damageNo;
        button_fire();
    }
}
