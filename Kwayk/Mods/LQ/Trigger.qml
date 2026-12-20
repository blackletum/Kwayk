// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Entity {
    id: root

    readonly property alias noise: noise
    property var others: []
    
    property var untouch: null

    visible: false

    onSolidChanged: {
        if (solid)
            return;
        const left = others;
        others = [];
        if (!untouch)
            return;
        for (const ent of left)
            untouch(ent);
    }

    onBodyChanged: {
        if (!body)
            return
        
        body.isSensor = true
    }

    Connections {
        target: body
        enabled: solid
        function onBodyEntered(body) {
            const ent = body.userData ? body.userData : null;
            if (ent && others.indexOf(ent) === -1)
                others.push(ent);
        }

        function onBodyExited(body) {
            const ent = body.userData ? body.userData : null;
            const index = others.indexOf(ent);
            if (index === -1)
                return;
            others.splice(index, 1);
            if (untouch)
                untouch(ent);
        }
    }

    Sound {
        id: noise
        ent: parent
        attenuationType: attnNorm
    }

    Connections {
        target: world
        enabled: root.touch && root.solid
        function onPhysics() {
            const next = []
            for (const ent of others) {
                if (ent.removed) {
                    if (untouch)
                        untouch(ent)
                    continue
                }
                next.push(ent)
                if (touch)
                    touch(ent)
            }
            others = next
        }
    }

    Component.onCompleted: {
        if (body) {
            body.objectLayer = Qt.binding(function() {
                return health ? Layers.Actor : Layers.Sensor
            })
            body.isSensor = Qt.binding(function() {
                return health <= 0;
            })
        }
    }

    function multi_wait() {
        if (max_health) {
            health = max_health;
            takedamage = damageYes;
        }
    }

    function multi_trigger() {
        if (th.nextthink > time)
            return;

        if (classname === "trigger_secret") {
            if (enemy.classname !== "player")
                return;

            found_secrets++;
        }

        noise.play();

        takedamage = damageNo;

        activator = enemy;

        useTargets();

        if (wait > 0) {
            th.think = multi_wait;
            th.nextthink = time + wait;
        } else {
            touch = null;
            solid = false;
        }
    }
}
