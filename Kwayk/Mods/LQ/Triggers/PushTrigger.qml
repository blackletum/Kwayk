// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics
import QtQuick3D.SpatialAudio

import Kwayk.Core
import Kwayk.Mods.LQ

Trigger {
    id: root

    classname: "trigger_push"

    property int pushOnce: 1
    property real fly_sound: 0
    speed: 10

    touch: trigger_push_touch

    Body {
        id: sensor
        position: root.center
        shape: BoxShape {
            extents: root.size.plus(Qt.vector3d(0.08, 0.08, 0.08))
        }
        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
        activation: Body.DontActivate
    }

    Component.onCompleted: body = sensor;

    function trigger_push_touch(other) {
        let targetVel = movedir.times(speed * 10);
        
        let newVel = Qt.vector3d(
            targetVel.x || other.velocity.x,
            targetVel.y || other.velocity.y,
            targetVel.z || other.velocity.z
        );

        if (other.classname === "grenade" || other.health > 0) {
            other.velocity = newVel;
            
            if (other.classname === "player" && fly_sound < time) {
                fly_sound = time + 1.5;
                windflySound.play();
            }
        }

        if (spawnflags & pushOnce) {
            subRemove();
        }
    }

    Sound {
        id: windflySound
        source: Qt.resolvedUrl("../Assets/sounds/ambience/windfly.wav")
        length: 2.1
        ent: root
    }
}
