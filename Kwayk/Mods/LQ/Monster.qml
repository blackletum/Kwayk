// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Mods.LQ
import Kwayk.Core
import "qrc:/Kwayk/Core/js/math.js" as M
import "js/contents.js" as Contents

Actor {
    id: root

    property var movetarget: null
    property real ideal_yaw: 0
    property real yaw_speed: 20
    property var goalentity: null
    property var oldenemy: null
    property real speed: 0
    property bool lefty: false;
    property real search_time: 0
    property int attack_state: 0
    readonly property int asStraight: 1
    readonly property int asSliding: 2
    readonly property int asMelee: 3
    readonly property int asMissile: 4
    property bool enemy_visible: false
    property bool enemy_infront: false
    property real enemy_range: 0
    readonly property int rangeMelee: 0
    readonly property int rangeNear: 1
    readonly property int rangeMid: 2
    readonly property int rangeFar: 3
    property real enemy_yaw: 0

    readonly property alias ai: ai

    property var th_stand: null
    property var th_walk: null
    property var th_run: null
    property var th_missile: null
    property var th_melee: null

    property vector3d move: Qt.vector3d(0, 0, 0)
    property real moveTime: 0
    property real moveLerpStart: 0
    property vector3d currentPosition: position
    property vector3d previousPosition: position

    property vector3d currentAngles: eulerRotation
    property vector3d previousAngles: eulerRotation
    property real anglesLerpStart: 0

    property bool asleep: false
    property bool started: false
    readonly property bool hasEnemy: enemy !== null && enemy !== world

    th.running: visible && !asleep
    modelVisible: probed

    onEnemyChanged: {
        if (enemy && enemy !== world)
            asleep = false;
    }

    onProbedChanged: {
        if (probed)
            asleep = false;
    }

    Component.onCompleted: world.monsters.push(root);

    Component.onDestruction: {
        if (world)
            world.monsters = world.monsters.filter(ent => ent !== root);
    }

    view_ofs: Qt.vector3d(0, 0.25, 0);
    monster: true

    movetype: "step"

    use: monster_use

    Connections {
        target: world
        enabled: visible && !asleep
        function onPhysics() {
            if (movetype === "")
                return;

            if (effects & Defs.efBrightfield)
                particles.entityParticles(position.plus(center));

            if (movetype === "bounce" || movetype === "toss")
                physicsToss();
            else
                physicsStep();
        }
    }

    WaterTransition {
        ent: root
        running: movetype !== ""
    }

    Sound {
        id: dland2Sound
        ent: parent
        source: Qt.resolvedUrl("Assets/sounds/demon/dland2.wav")
        length: 2.2
        attenuationType: attnNorm
    }

    Timer {
        interval: 500
        repeat: true
        running: root.visible && root.started && (root.health <= 0 || !root.hasEnemy)
        onTriggered: root.updateSleep()
    }

    Ai {
        id: ai
        monster: root
    }

    function updateSleep() {
        if (!player || player.health <= 0)
            return;

        if (asleep || probed)
            return;

        if (onGround && (health <= 0 || !movetarget))
            asleep = true;
    }

    function lerpAngle(from, to, t) {
        let diff = to - from;
        if (diff > 180) diff -= 360;
        if (diff < -180) diff += 360;
        return from + diff * t;
    }

    function physicsStep() {
        let hitsound = false;
        if (movetype === "step") {
            hitsound = velocity.y < physicsSystem.gravity.y * 0.1;
            addGravity();
        }
        if (movetype === "step" && !onGround) {
            updatePosition();

            if (onGround && hitsound)
                dland2Sound.play();

            currentPosition = previousPosition = position;
            currentAngles = previousAngles = eulerRotation;
            moveTime = 0;
        } else {
            velocity = velocity.times(Qt.vector3d(0, 1, 0));

            const oldPos = body.position.minus(root.center);
            updatePosition();
            const pos = body.position.minus(root.center);

            let diff = pos.minus(oldPos);
            previousPosition = previousPosition.plus(diff);
            currentPosition = currentPosition.plus(diff);

            let blend = (time - moveLerpStart) / 0.1;
            blend = Math.min(1.0, blend);
            blend = Math.max(0.0, blend);

            diff = currentPosition.minus(previousPosition).times(blend);
            position = previousPosition.plus(diff);

            blend = (time - anglesLerpStart) / 0.1;
            blend = Math.min(1.0, blend);
            blend = Math.max(0.0, blend);

            eulerRotation = Qt.vector3d(
                lerpAngle(previousAngles.x, currentAngles.x, blend),
                lerpAngle(previousAngles.y, currentAngles.y, blend),
                lerpAngle(previousAngles.z, currentAngles.z, blend)
            );

            onGround = true
            moveTime += frameTime;
        }
    }

    function updateMove() {
        const deltaTime = Math.min(moveTime, 0.1);
        const stepTime = deltaTime > 0.01 ? deltaTime : 0.1;
        body.setLinearVelocity(move.times(1 / stepTime));
        body.extendedUpdate(deltaTime, physicsSystem.gravity, updateSettings, objectLayer, [body]);
        const pos = body.position.minus(root.center);
        previousPosition = currentPosition;
        currentPosition = pos;
        moveLerpStart = time;
        moveTime = 0;
    }

    function walkmove(yaw, dist) {
        if (!onGround && movetype === "step")
            return false;

        yaw = yaw * Math.PI / 180.0;
        move = Qt.vector3d(-Math.sin(yaw) * dist, 0, -Math.cos(yaw) * dist);
        const moved = movestep(move);
        if (!moved)
            move = Qt.vector3d(0, 0, 0);
        updateMove();
        return moved;
    }

    function shapeOverlaps(comPosition) {
        let trans = Qt.matrix4x4();
        trans.translate(comPosition);
        const results = physicsSystem.collideShape(root.shape, trans, Qt.vector3d(0, 0, 0),
                                                   Layers.Normal, [body]);
        return results.length !== 0;
    }

    function traceStep(move) {
        if (move.fuzzyEquals(Qt.vector3d(0, 0, 0)))
            return null;

        const org = body ? body.position.minus(root.center) : position
        let com = org.plus(move).plus(root.center);
        com.y += 0.18;

        if (shapeOverlaps(com)) {
            com.y -= 0.18;
            if (shapeOverlaps(com))
                return null;
        }

        let trans = Qt.matrix4x4();
        trans.translate(com.minus(Qt.vector3d(0, root.size.y / 2, 0)));

        const hits = physicsSystem.castShape(root.shape, trans, Qt.vector3d(0, -0.36, 0),
                                             Qt.vector3d(0, 0, 0), Layers.Normal, [body], 1);
        if (!hits.length)
            return null;

        return hits[0].position.minus(root.center);
    }

    function movestep(move) {
        if (movetype !== "step") {
            const org = body ? body.position.minus(root.center) : position
            const pos = org.plus(root.center).plus(move);
            for (let i = 0; i < 2; ++i) {
                const newpos = Qt.vector3d(pos.x, pos.y, pos.z);
                if (i === 0 && enemy !== null) {
                    const dy = position.y - enemy.y;
                    if (dy > 0.4)
                        newpos.y -= 0.08;
                    else if (dy < 0.3)
                        newpos.y += 0.08;
                }
                let trans = Qt.matrix4x4();
                trans.translate(newpos);
                let results = physicsSystem.collideShape(root.shape, trans, Qt.vector3d(0, 0, 0), Layers.Normal, [body]);
                if (results.length === 0) {
                    if (movetype === "swim" && Contents.pointContents(newpos).contents === Defs.contentsEmpty)
                        return false;

                    return true;
                }
                if (!enemy)
                    return false;
            }
            return false;
        }

        const landing = traceStep(move);
        if (!landing)
            return false;

        return checkBottom(landing);
    }

    function checkBottom(origin) {
        const mins = root.mins.plus(origin);
        const maxs = root.maxs.plus(origin);

        let start = Qt.vector3d(0, 0, 0);
        let realcheck = false;

        start.y = mins.y - 0.01;
        for (let x = 0; x < 2 && !realcheck; ++x) {
            for (let z = 0; z < 2 && !realcheck; ++z) {
                start.x = x ? maxs.x : mins.x;
                start.z = z ? maxs.z : mins.z;
                const hits = physicsSystem.collidePoint(start, Layers.BP_Solid, Layers.Solid, []);
                realcheck = hits.length === 0;
            }
        }
        if (!realcheck)
            return true;

        start = Qt.vector3d((mins.x + maxs.x) / 2, mins.y + 0.18, (mins.z + maxs.z) / 2);
        const stop = Qt.vector3d(start.x, mins.y - 0.36, start.z);

        let hit = physicsSystem.castRay(start, stop.minus(start), Layers.Normal, [body]);
        if (hit.fraction >= 1.0)
            return false;

        const mid = Math.min(hit.position.y, mins.y);
        for (let x = 0; x <= 1; ++x) {
            for (let z = 0; z <= 1; ++z) {
                start.x = stop.x = x !== 0 ? maxs.x : mins.x;
                start.z = stop.z = z !== 0 ? maxs.z : mins.z;
                hit = physicsSystem.castRay(start, stop.minus(start), Layers.Normal, [body]);
                if (hit.fraction >= 1.0)
                    return false;
                if (mid - Math.min(hit.position.y, mins.y) > 0.18)
                    return false;
            }
        }

        return true;
    }

    function monster_use(activator) {
        root.activator = activator;
        if (enemy)
            return;

        if (health <= 0)
            return;

        if (activator.items & Defs.itInvisibility)
            return;

        if (activator.noTarget)
            return;

        if (activator.classname !== "player")
            return;

        // delay reaction so if the monster is teleported, its sound is still heard
        enemy = activator;
        th.nextthink = time + 0.1;
        th.think = ai.foundTarget;
    }

    function closeEnough(goal, dist) {
        if (!goal)
            return false;

        if (goal.absmin.x > absmax.x + dist)
            return false;
        if (goal.absmin.y > absmax.y + dist)
            return false;
        if (goal.absmin.z > absmax.z + dist)
            return false;
        if (goal.absmax.x < absmin.x - dist)
            return false;
        if (goal.absmax.y < absmin.y - dist)
            return false;
        if (goal.absmax.z < absmin.z - dist)
            return false;

        return true;
    }

    function movetogoal(dist) {
        if (!onGround && movetype === "step")
            return;

        if (enemy && enemy !== world && closeEnough(goalentity, dist))
            return;

        if (Math.random() < 0.25 || !stepDirection(ideal_yaw, dist))
            newChaseDir(goalentity, dist);
    }

    function walkmonster_start() {
        th.nextthink += Math.random() * 0.5;
        th.think = walkmonster_start_go;

        if (visible)
            total_monsters++;
    }

    function walkmonster_start_go() {
        started = true;
        takedamage = damageAim;

        ideal_yaw = M.anglemod(eulerRotation.y);
        angles = Qt.vector3d(eulerRotation.x, ideal_yaw, eulerRotation.z);

        if (target) {
            const targets = world.find("targetname", target);
            if (!targets.length) {
                console.log("couldn't find target");
                return;
            }

            goalentity = movetarget = targets[0];
            ideal_yaw = M.vectoyaw(goalentity.position.minus(root.position));

            if (movetarget.classname === "path_corner") {
                th_walk();
            } else {
                pausetime = 99999999;
                th_stand();
            }

        } else {
            pausetime = 99999999;
            th_stand();
        }

        th.nextthink += Math.random() * 0.5;
    }

    function flymonster_start() {
        th.nextthink += Math.random() * 0.5;
        th.think = flymonster_start_go;

        if (visible)
            total_monsters++;
    }

    function flymonster_start_go() {
        started = true;
        takedamage = damageAim;

        ideal_yaw = M.anglemod(eulerRotation.y);
        angles = Qt.vector3d(eulerRotation.x, ideal_yaw, eulerRotation.z);

        if (target) {
            const targets = world.find("targetname", target);
            if (!targets.length) {
                console.log("couldn't find target");
                return;
            }

            goalentity = movetarget = targets[0];
            ideal_yaw = M.vectoyaw(goalentity.position.minus(root.position));

            if (movetarget.classname === "path_corner") {
                th_walk();
            } else {
                pausetime = 99999999;
                th_stand();
            }

        } else {
            pausetime = 99999999;
            th_stand();
        }
    }

    function swimmonster_start() {
        th.nextthink += Math.random() * 0.5;
        th.think = walkmonster_start_go;

        if (visible)
            total_monsters++;
    }

    function attackFinished(normal) {
        cnt = 0;
        if (game.skill.value !== 3)
            attack_finished = time + normal;
    }

    function checkRefire(thinkst) {
        if (game.skill.value !== 3)
            return;

        if (cnt === 1)
            return;

        if (!ai.isVisible(enemy))
            return;

        cnt = 1;
        th.think = thinkst;
    }

    function changeYaw() {
        const currentAngle = M.anglemod(angles.y);
        const ideal = ideal_yaw;

        if (currentAngle === ideal)
            return;

        let move = ideal - currentAngle;
        if (ideal > currentAngle) {
            if (move >= 180.0)
                move -= 360.0;
        } else {
            if (move <= -180.0)
                move += 360.0;
        }
        if (move > 0) {
            if (move > yaw_speed)
                move = yaw_speed;
        } else {
            if (move < -yaw_speed)
                move = -yaw_speed;
        }

        previousAngles = currentAngles;
        currentAngles = Qt.vector3d(currentAngles.x, currentAngle + move, currentAngles.z);
        anglesLerpStart = time;

        angles.y = M.anglemod(currentAngles.y);
    }

    function stepDirection(yaw, dist) {
        ideal_yaw = yaw;
        changeYaw();

        yaw = yaw * Math.PI / 180.0;
        move = Qt.vector3d(-Math.sin(yaw) * dist, 0, -Math.cos(yaw) * dist);

        if (movestep(move)) {
            const delta = angles.y - ideal_yaw;
            if (delta > 45 && delta < 315)
                move = Qt.vector3d(0, 0, 0);
            updateMove();
            return true;
        } else {
            move = Qt.vector3d(0, 0, 0)
        }

        updateMove();
        return false;
    }

    function newChaseDir(enemy, dist) {
        const DI_NODIR = -1;

        const olddir = M.anglemod(Math.floor(ideal_yaw / 45) * 45);
        const turnaround = M.anglemod(olddir - 180);

        const deltax = enemy.position.x - position.x;
        const deltaz = enemy.position.z - position.z;

        let d1, d2;

        if (deltax > 0.1)
            d1 = 270;
        else if (deltax < -0.1)
            d1 = 90;
        else
            d1 = DI_NODIR;

        if (deltaz > 0.1)
            d2 = 180;
        else if (deltaz < -0.1)
            d2 = 0;
        else
            d2 = DI_NODIR;

        let tdir;
        if (d1 !== DI_NODIR && d2 !== DI_NODIR) {
            if (d1 === 270)
                tdir = (d2 === 0) ? 315 : 225;
            else
                tdir = (d2 === 0) ? 45 : 135;

            if (tdir !== turnaround && stepDirection(tdir, dist))
                return;
        }

        // try other directions
        if ((Math.random() >= 0.5) || (Math.abs(deltaz) > Math.abs(deltax))) {
            tdir = d1;
            d1 = d2;
            d2 = tdir;
        }

        if (d1 !== DI_NODIR && d1 !== turnaround && stepDirection(d1, dist))
            return;

        if (d2 !== DI_NODIR && d2 !== turnaround && stepDirection(d2, dist))
            return;

        // there is no direct path to the player, so pick another direction
        if (olddir !== DI_NODIR && stepDirection(olddir, dist))
            return;

        if (Math.random() >= 0.5) {
            for (tdir = 0; tdir <= 315; tdir += 45) {
                if (tdir !== turnaround && stepDirection(tdir, dist))
                    return;
            }
        } else {
            for (tdir = 315; tdir >= 0; tdir -= 45) {
                if (tdir !== turnaround && stepDirection(tdir, dist))
                    return;
            }
        }

        if (turnaround !== DI_NODIR && stepDirection(turnaround, dist))
            return;

        ideal_yaw = olddir; // can't move
    }
}
