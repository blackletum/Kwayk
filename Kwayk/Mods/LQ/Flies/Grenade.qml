// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Fly {
    id: root

    avelocity: Qt.vector3d(3, 3, 3)

    flags: grenade

    property real damage: 120

    WaterTransition {
        ent: root
    }

    Sound {
        id: bounceSound
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/weapons/bounce.wav")
    }

    bodyComponent: Component {
        Body {
            shape: BoxShape {
                extents: Qt.vector3d(0.06, 0.06, 0.16)
            }

            objectLayer: Layers.Toss
            motionQuality: Body.LinearCast
            motionType: Body.Dynamic

            restitution: 0.6
            friction: 0.8

            Alias {
                id: grenade
                mdl.source: Qt.resolvedUrl("../Assets/progs/grenade.mdl")
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/grenade.png")
            }

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const other = body.userData;

                if (other.takedamage === damageAim) {
                    explode();
                    return;
                }

                bounceSound.play();

                const velocity = root.body.getLinearVelocity();
                if (velocity === Qt.vector3d(0, 0, 0))
                    root.body.setAngularVelocity(Qt.vector3d(0, 0, 0));
            }
        }
    }

    Component {
        id: sphereComponent
        SphereShape { diameter: 0.2 }
    }

    Think {
        think: explode
        Component.onCompleted: nextthink = time + 2.5
    }

    Component.onCompleted: {
        initFly();
        body.setAngularVelocity(avelocity);
    }

    function explode() {
        weapons.t_radiusDamage(root, owner, damage, world);
        removeTimer.nextthink = time + 1;
        combat.becomeExplosion();

        const shape = sphereComponent.createObject(null);
        const trans = Qt.matrix4x4();

        trans.translate(position);
        const results = physicsSystem.collideShape(shape,
                                                   trans,
                                                   Qt.vector3d(0, 0, 0),
                                                   Layers.BP_Solid,
                                                   Layers.Solid,
                                                   []);

        shape.destroy();

        if (results.length) {
            const result = results[0];
            decals.spawnExplosionDecal(position, result.surfaceNormal);
        }
    }
}
