// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
import QtQuick3D.Particles3D

import Kwayk.Core
import Kwayk.Mods.LQ

import "qrc:/Kwayk/Core/js/math.js" as M

Combat {
    id: root

    property var trace: null
    property var multiDamage: ({})

    Component {
        id: spikeComponent
        Spike {}
    }

    Component {
        id: meatComponent
        Meat {}
    }

    Component {
        id: laserComponent
        Laser {}
    }

    function spawnMeatSpray(org, vel) {
        const velocity = Qt.vector3d(vel.x, vel.y, vel.z);
        velocity.y += (250 + 50 * Math.random()) / 100;
        const avelocity = Qt.vector3d(30, 10, 20);
        const meat = meatComponent.createObject(world, { position: org, velocity, avelocity });
        meat.release.connect(() => meat.destroy());
    }

    function clearMultiDamage() {
        multiDamage = {}
    }

    function applyMultiDamage() {
        for (const key in multiDamage) {
            const hit = multiDamage[key][0];
            const damage = multiDamage[key][1];
            t_damage(hit, ent, ent, damage);
        }
    }

    function addMultiDamage(hit, damage) {
        if (!hit)
            return;

        if (!multiDamage[hit])
            multiDamage[hit] = [hit, damage];
        else
            multiDamage[hit][1] += damage;
    }

    function traceAttack(damage, dir) {
        let vel = ent.up.times(M.crandom()).plus(ent.right.times(M.crandom())).plus(dir);
        vel = vel.plus(trace.normal.times(2));
        vel = vel.times(2);

        const org = trace.position.minus(dir.times(0.04));

        if (trace?.body && trace.body.userData && trace.body.userData.takedamage) {
            const hit = trace.body.userData
            if (typeof hit.applyHit === "function")
                hit.applyHit(dir, damage, org)
            spawnBlood(org, vel.times(0.2), damage)
            addMultiDamage(hit, damage);

            const bloodTrace = physicsSystem.castRay(org, dir.times(1.2), Layers.BP_Solid, Layers.Solid, []);
            if (bloodTrace.fraction < 1.0)
                decals.spawnBloodDecal(bloodTrace.position, bloodTrace.normal);

        } else {
            particles.runParticleEffect(org, Qt.vector3d(0, 0, 0), 0, 20);
        }
    }

    function fireBullets(shotcount, dir, spread) {
        const src = ent.position.plus(ent.forward.times(0.1));
        src.y = ent.absmin.y + ent.size.y * 0.7;

        clearMultiDamage();
        for (let i = 0; i < shotcount; ++i) {
            const direction = dir.plus(ent.right.times(M.crandom() * spread.x)).plus(ent.up.times(M.crandom() * spread.y));
            trace = physicsSystem.castRay(src, direction.times(20.48), Layers.Normal, [ent.body]);
            if (trace.fraction < 1.0) {
                traceAttack(4, direction);
                decals.spawnBulletHole(trace.position, trace.normal);
            }
        }
        applyMultiDamage();
    }

    function launch_spike(org, dir, vel, type) {
        const settings = {
            position: org,
            eulerRotation: M.vectoangles(dir),
            velocity: vel,
            type: type,
            owner: ent,
        }

        const spike = spikeComponent.createObject(world, settings);
        spike.release.connect(() => spike.destroy());
        return spike;
    }

    function launchLaser(org, dir) {
        const settings = {
            position: org,
            eulerRotation: M.vectoangles(dir),
            velocity: dir.times(6),
            owner: ent,
        }

        const laser = laserComponent.createObject(world, settings);
        laser.release.connect(() => laser.destroy());
        return laser;
    }

    function lightningDamage(p1, p2, from, damage) {
        let f = p2.minus(p1).normalized();

        f.x = -f.y;
        f.y = f.x;
        f.z = 0;
        f = f.times(0.16);

        let e1, e2 = world;

        trace = physicsSystem.castRay(p1, p2.minus(p1), Layers.Normal, [ent.body]);
        if (trace?.body && trace.body.userData.takedamage) {
            const endpos = trace.fraction >= 1.0 ? p2 : trace.position;
            particles.particle(endpos, Qt.vector3d(0, 0.1, 0), 73, damage * 4);
            t_damage(trace.body.userData, from, from, damage);
        }
        if (trace?.body)
            e1 = trace.body.userData;

        let p1_ = p1.plus(f);
        let p2_ = p2.plus(f);

        trace = physicsSystem.castRay(p1_, p2_.minus(p1_), Layers.Normal, [ent.body]);
        if (trace?.body && trace.body.userData !== e1 && trace.body.userData.takedamage) {
            const endpos = trace.fraction >= 1.0 ? p2_ : trace.position;
            particles.particle(endpos, Qt.vector3d(0, 0.1, 0), 73, damage * 4);
            t_damage(trace.body.userData, from, from, damage);
        }
        if (trace?.body)
            e2 = trace.body.userData;

        p1_ = p1.minus(f);
        p2_ = p2.minus(f);

        trace = physicsSystem.castRay(p1_, p2_.minus(p1_), Layers.Normal, [ent.body]);
        if (trace?.body && trace.body.userData !== e1 && trace.body.userData !== e2 && trace.body.userData.takedamage) {
            const endpos = trace.fraction >= 1.0 ? p2_ : trace.position;
            particles.particle(endpos, Qt.vector3d(0, 0.1, 0), 73, damage * 4);
            t_damage(trace.body.userData, from, from, damage);
        }
    }
}
