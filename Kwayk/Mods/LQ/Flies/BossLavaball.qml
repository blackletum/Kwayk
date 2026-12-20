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
                id: lavaball
                mdl.source: Qt.resolvedUrl("../Assets/progs/lavaball.mdl")
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/lavaball.png")
                emissiveIntensity: 5
                emissiveColor: "#ff2200"

                PropertyAnimation on eulerRotation.x {
                    from: 0
                    to: 360
                    duration: 1800
                    loops: Animation.Infinite
                }
                PropertyAnimation on eulerRotation.y {
                    from: 0
                    to: 360
                    duration: 3600
                    loops: Animation.Infinite
                }
                PropertyAnimation on eulerRotation.z {
                    from: 0
                    to: 360
                    duration: 1200
                    loops: Animation.Infinite
                }
            }

            Dlight {
                id: lavaballLight
                color: Qt.rgba(1.0, 0.4, 0.4, 1.0)
                baseRadius: 2.0
                randomRadius: 0
                lifetime: 0.01

                Connections {
                    target: world
                    function onPhysics() { lavaballLight.update() }
                }
            }

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const other = body.userData;
                let damg = 40 + Math.random() * 20;

                if (other.health)
                    combat.t_damage(other, root, owner, damg);

                combat.t_radiusDamage(root, owner, 40, other);
                position = position.minus(velocity.normalized().times(0.08));
                lavaballLight.visible = false;
                removeTimer.nextthink = time + 1;
                combat.becomeExplosion();
                decals.spawnExplosionDecal(position, worldSpaceNormal);
            }
        }
    }

    Component.onCompleted: {
        initFly();
        removeTimer.nextthink = time + 6;
    }
}

