// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Fly {
    id: root

    avelocity: Qt.vector3d(30, 10, 20)

    flags: zomgib

    Combat { id: combat; ent: root }

    Sound {
        id: hitSound
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/zombie/z_hit.wav")
    }

    Sound {
        id: missSound
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/zombie/z_miss.wav")
    }

    bodyComponent: Component {
        Body {
            shape: SphereShape {
                diameter: 0.01
            }

            objectLayer: Layers.Toss
            motionQuality: Body.LinearCast
            motionType: Body.Dynamic

            Alias {
                id: grenade
                mdl.source: Qt.resolvedUrl("../Assets/progs/zom_gib.mdl")
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/zom_gib.png")
            }

            Think {
                think: () => root.subRemove();
                Component.onCompleted: nextthink = time + 2.5;
            }

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const other = body.userData;

                if (other.takedamage === damageAim) {
                    combat.t_damage(other, root, owner, 10);
                    hitSound.play();
                    root.subRemove();
                    return;
                }

                missSound.play();

                root.body.setLinearVelocity(Qt.vector3d(0, 0, 0));
                root.body.setAngularVelocity(Qt.vector3d(0, 0, 0));

                root.subRemove();
            }
        }
    }

    Component.onCompleted: {
        initFly();
        body.setAngularVelocity(avelocity);
    }
}
