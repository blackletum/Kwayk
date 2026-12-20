// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Fly {
    id: root

    flags: rocket

    bodyComponent: Component {
        Body {
            shape: SphereShape {
                diameter: 0.01
            }

            objectLayer: Layers.Toss
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            gravityFactor: 0

            Alias {
                id: missile
                mdl.source: Qt.resolvedUrl("../Assets/progs/missile.mdl")
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/missile.png")
            }

            Dlight {
                id: rocketLight
                color: Qt.rgba(0.8, 0.6, 0.2, 1.0)
                baseRadius: 2.0
                randomRadius: 0
                lifetime: 0.01

                Connections {
                    target: world
                    function onPhysics() { rocketLight.update() }
                }
            }

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const other = body.userData;
                let damg = 100 + Math.random() * 20;

                if (other.health) {
                    if (other.classname === "monster_shambler")
                        damg *= 0.5; // mostly immune
                    combat.t_damage(other, root, owner, damg);
                }

                combat.t_radiusDamage(root, owner, 120, other);
                position = position.minus(velocity.normalized().times(0.08));
                rocketLight.visible = false;
                removeTimer.nextthink = time + 1;
                combat.becomeExplosion();
                decals.spawnExplosionDecal(position, worldSpaceNormal);
            }
        }
    }

    Component.onCompleted: {
        initFly();
        removeTimer.nextthink = time + 5;
    }
}
