// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics
import QtQuick3D.SpatialAudio

import Kwayk.Mods.LQ
import Kwayk.Core

Trigger {
    id: root

    readonly property int playerOnly: 1
    readonly property int silent: 2

    touch: teleport_touch
    use: teleport_use

    Sound {
        id: noise
        ent: parent
        volume: 0.5
        attenuationType: attnStatic
        source: Qt.resolvedUrl("../Assets/sounds/ambience/hum1.wav")
        loops: SpatialSound.Infinite
    }

    Component.onCompleted: {
        if (!(spawnflags & silent))
            noise.play();
    }

    Component {
        id: tfogComponent
        Tfog {}
    }

    Component {
        id: tdeathComponent
        DeathTrigger {}
    }

    function spawn_tfog(org) {
        const tfog = tfogComponent.createObject(world, { position: org });
        tfog.release.connect(() => tfog.destroy());
        particles.teleportSplash(org);
    }

    function spawn_tdeath(org, death_owner) {
        const tdeath = tdeathComponent.createObject(world, { position: org, owner: death_owner });
        tdeath.release.connect(() => tdeath.destroy());
    }

    function teleport_touch(other) {
        if (targetname) {
            if (th.nextthink < time)
                return; // not fired yet
        }

        if (spawnflags & playerOnly) {
            if (other.classname !== "player")
                return;
        }

        // only teleport living creatures
        if (other.health <= 0 || (other.movetype !== "walk" && other.movetype !== "step"))
            return;

        useTargets();

        spawn_tfog(other.position);

        const targets = world.find("targetname", target);
        if (!targets.length) {
            console.log("couldn't find target");
            return;
        }

        const t = targets[0];
        const org = t.position.plus(t.forward.times(0.32));
        spawn_tfog(org);
        spawn_tdeath(t.position, other);

        other.teleport(t.position);
        if (!other.health) {
            other.velocity = forward.times(other.velocity.x).plus(forward.times(other.velocity.z));
            return;
        }

        const angles = Qt.vector3d(t.eulerRotation.x, t.eulerRotation.y, t.eulerRotation.z);
        if (other.classname === "player") {
            // TODO: teleport_time
            playerController.playerRotation = angles;
            other.velocity = t.forward.times(3);
            game.teleportEffect?.start();
        } else {
            other.eulerRotation = angles;
            if (other.asleep !== undefined)
                other.asleep = false;
        }

        other.onGround = false
    }

    function teleport_use(activator) {
        root.activator = activator;
        th.nextthink = time + 0.2;
        th.think = null;
    }
}
