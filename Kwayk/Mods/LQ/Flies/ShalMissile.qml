// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Fly {
    id: root

    property real flytime: 0.1

    flags: tracer3

    Combat { id: combat; ent: root }

    bodyComponent: Component {
        Body {
            shape: SphereShape {
                diameter: 0.01
            }

            objectLayer: Layers.Toss
            motionQuality: Body.LinearCast
            motionType: Body.Dynamic

            gravityFactor: 0

            Alias {
                id: missile
                mdl.source: Qt.resolvedUrl("../Assets/progs/v_spike.mdl")
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/v_spike.png")
            }

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const other = body.userData;

                if (other && other.classname === "monster_zombie")
                    combat.t_damage(other, root, root, 110);

                combat.t_radiusDamage(root, owner, 40, world);
                removeTimer.nextthink = time + 1;
                combat.becomeExplosion();
            }
        }
    }

    Component.onCompleted: {
        initFly();
        th.nextthink = flytime + time;
        th.think = shalHome;
        removeTimer.nextthink = time + 5;
    }

    function shalHome() {
        if (enemy.health < 1) {
            destroy();
            return;
        }

        const vtemp = enemy.position.plus(Qt.vector3d(0, 0.1, 0));
        const dir = vtemp.minus(position).normalized();

        let vel;
        if (game.skill.value === 3)
            vel = dir.times(3.5);
        else
            vel = dir.times(2.5);

        body.setLinearVelocity(vel);

        th.nextthink = time + 0.2;
        th.think = shalHome;
    }

}
