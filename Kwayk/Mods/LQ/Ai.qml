// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.LQ
import "qrc:/Kwayk/Core/js/math.js" as M

QtObject {
    id: root

    required property var monster

    property real movedist: 0

    function ai_forward(dist) {
        monster.walkmove(monster.angles.y, dist);
    }

    function ai_back(dist) {
        monster.walkmove(monster.angles.y + 180, dist);
    }

    function ai_pain(dist) {
        ai_back(dist);
    }

    function ai_painforward(dist) {
        monster.walkmove(monster.ideal_yaw, dist);
    }

    function ai_walk(dist) {
        movedist = dist;

        if (monster.classname === "monster_dragon") {
            monster.movetogoal(dist);
            return;
        }

        if (findTarget())
            return;

        monster.movetogoal(dist);
    }

    function ai_stand() {
        if (findTarget())
            return;

        if (time > monster.pausetime)
            monster.th_walk();
    }

    function ai_turn() {
        if (findTarget())
            return;

        monster.changeYaw();
    }

    function facingIdeal() {
        const delta = M.anglemod(monster.angles.y - monster.ideal_yaw);
        if (delta > 45 && delta < 315)
            return false;

        return true;
    }

    function ai_run_melee() {
        monster.ideal_yaw = monster.enemy_yaw;
        monster.changeYaw();

        if (facingIdeal()) {
            monster.th_melee();
            monster.attack_state = monster.asStraight;
        }
    }

    function ai_run_missile() {
        monster.ideal_yaw = monster.enemy_yaw;
        monster.changeYaw();

        if (facingIdeal()) {
            monster.th_missile();
            monster.attack_state = monster.asStraight;
        }
    }

    function ai_run_slide() {
        monster.ideal_yaw = monster.enemy_yaw;
        monster.changeYaw();

        const ofs = monster.lefty ? 90 : -90;
        if (monster.walkmove(monster.ideal_yaw + ofs, movedist))
            return;

        monster.lefty = !monster.lefty;

        monster.walkmove(monster.ideal_yaw - ofs, movedist);
    }

    function ai_run(dist) {
        movedist = dist;

        if (monster.enemy.health <= 0) {
            monster.enemy = world;

            if (monster.oldenemy && monster.oldenemy.health > 0) {
                monster.enemy = monster.oldenemy;
                huntTarget();
            } else {
                if (monster.movetarget)
                    monster.th_walk();
                else
                    monster.th_stand();
                return;
            }
        }

        monster.enemy_visible = isVisible(monster.enemy);
        if (monster.enemy_visible)
            monster.search_time = time + 5;

        monster.enemy_infront = infront(monster.enemy);
        monster.enemy_range = range(monster.enemy);
        monster.enemy_yaw = M.vectoyaw(monster.enemy.position.minus(monster.position));

        if (monster.attack_state === monster.asMissile) {
            ai_run_missile();
            return;
        }
        if (monster.attack_state === monster.asMelee) {
            ai_run_melee();
            return;
        }

        if (checkAnyAttack())
            return;

        if (monster.attack_state === monster.asSliding) {
            ai_run_slide();
            return;
        }

        monster.movetogoal(dist);
    }

    function range(targ) {
        const spot1 = monster.position.plus(monster.view_ofs);
        const spot2 = targ.position.plus(targ.view_ofs);

        const r = (spot1.minus(spot2)).length();
        if (r < 1.20)
            return monster.rangeMelee;
        if (r < 5.00)
            return monster.rangeNear;
        if (r < 10.0)
            return monster.rangeMid;
        return monster.rangeFar;
    }

    function isVisible(targ) {
        const spot1 = monster.position.plus(monster.view_ofs);
        const spot2 = targ.position.plus(targ.view_ofs);
        const trace = physicsSystem.castRay(spot1, spot2.minus(spot1), Layers.World, [monster.body]);
        return trace.fraction >= 1.0;
    }

    function infront(targ) {
        const vec = targ.position.minus(monster.position).normalized();
        const dot = vec.dotProduct(monster.forward);
        return dot > 0.3;
    }

    function huntTarget() {
        monster.goalentity = monster.enemy;
        monster.th.think = monster.th_run;
        monster.ideal_yaw = M.vectoyaw(monster.enemy.position.minus(monster.position));
        monster.th.nextthink = time + 0.1;
        monster.attackFinished(1);
    }

    function findTarget() {
        let client;

        if (world.sight_entity_time >= (time - 0.1) && !(monster.spawnflags & 3)) {
            client = world.sight_entity;
            if (client?.enemy === monster.enemy)
                return true;
        } else {
            client = player;
            if (!client || client.health <= 0)
                return false;
        }

        if (!client || client === world)
            return false;

        if (client === monster.enemy)
            return false;

        if (client.noTarget)
            return false;

        if (client.items & Defs.itInvisibility)
            return false;

        const r = range(client);
        if (r === monster.rangeFar)
            return false;

        if (!isVisible(client))
            return false;

        if (r === monster.rangeNear) {
            if (client.show_hostile < time && !infront(client))
                return false;
        } else if (r === monster.rangeMid) {
            if (!infront(client))
                return false;
        }

        monster.enemy = client;
        if (monster.enemy.classname !== "player") {
            monster.enemy = monster.enemy.enemy;
            if (monster.enemy.classname !== "player") {
                monster.enemy = world;
                return false;
            }
        }

        foundTarget();
        return true;
    }

    function foundTarget() {
        if (monster.enemy.classname === "player") {
            world.sight_entity = monster;
            world.sight_entity_time = time;
        }

        monster.sightSound();
        huntTarget();
    }

    function checkAnyAttack() {
        if (!monster.enemy_visible)
            return false;

        if (monster.classname === "monster_army")
            return monster.soldierCheckAttack();
        if (monster.classname === "monster_ogre")
            return monster.ogreCheckAttack();
        if (monster.classname === "monster_shambler")
            return monster.shamCheckAttack();
        if (monster.classname === "monster_demon1")
            return monster.demonCheckAttack();
        if (monster.classname === "monster_dog")
            return monster.dogCheckAttack();
        if (monster.classname === "monster_wizard")
            return monster.wizardCheckAttack();
        return checkAttack();
    }

    function ai_face() {
        monster.ideal_yaw = M.vectoyaw(monster.enemy.position.minus(monster.position));
        monster.changeYaw();
    }

    function ai_charge(d) {
        ai_face();
        monster.movetogoal(d);
    }

    function ai_charge_side() {
        ai_face();

        const dtemp = monster.enemy.position.minus(monster.right.times(0.3));
        const heading = M.vectoyaw(dtemp.minus(monster.position));

        monster.walkmove(heading, 0.2);
    }

    function ai_melee() {
        if (!monster.enemy)
            return;

        const delta = monster.enemy.position.minus(monster.position);
        if (delta.length() > 0.6)
            return;

        const ldmg = (Math.random() + Math.random() + Math.random()) * 3;
        weapons.t_damage(monster.enemy, monster, monster, ldmg);
    }

    function ai_melee_side() {
        if (!monster.enemy)
            return;

        ai_charge_side();

        const delta = monster.enemy.position.minus(monster.position);
        if (delta.length() > 0.6)
            return;

        if (!weapons.canDamage(monster.enemy, monster))
            return;

        const ldmg = (Math.random() + Math.random() + Math.random()) * 3;
        weapons.t_damage(monster.enemy, monster, monster, ldmg);
    }

    function checkAttack() {
        const targ = monster.enemy;

        const spot1 = monster.position.plus(monster.view_ofs);
        const spot2 = targ.position.plus(targ.view_ofs);

        const trace = physicsSystem.castRay(spot1, spot2.minus(spot1), Layers.Normal, [monster.body]);

        if (trace.body?.userData !== targ)
            return false;

        if (monster.enemy_range === monster.rangeMelee) {
            if (monster.th_melee) {
                if (monster.classname === "monster_knight")
                    monster.knight_attack();
                else
                    monster.th_melee();
                return true;
            }
        }

        if (!monster.th_missile)
            return false;

        if (time < monster.attack_finished)
            return false;

        if (monster.enemy_range === monster.rangeFar)
            return false;

        let chance = 0;

        if (monster.enemy_range === monster.rangeMelee) {
            chance = 0.9;
            monster.attack_finished = 0;
        } else if (monster.enemy_range === monster.rangeNear) {
            if (monster.th_melee)
                chance = 0.2;
            else
                chance = 0.4;
        } else if (monster.enemy_range === monster.rangeMid) {
            if (monster.th_melee)
                chance = 0.05;
            else
                chance = 0.1;
        } else {
            chance = 0;
        }

        if (Math.random() < chance) {
            monster.th_missile();
            monster.attackFinished(2 * Math.random());
            return true;
        }

        return false;
    }
}
