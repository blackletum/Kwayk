// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Fly {
    id: root

    property int type: 0
    readonly property var spikes: [ "spike", "s_spike", "w_spike", "k_spike" ]

    flags: type < 2 ? 0 : type === 2 ? tracer : tracer2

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
                id: spike
                mdl.source:  Qt.resolvedUrl("../Assets/progs/" + spikes[type] + ".mdl");
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/" + spikes[type] + ".png")
            }

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const other = body.userData;

                if (other.takedamage) {
                    const normal = worldSpaceNormal.times(-1);
                    const spikeDamage = type === 0 ? 9 : 18;
                    const spikeDir = velocity.length() > 1e-6
                                   ? velocity.normalized()
                                   : other.position.minus(owner.position)
                    if (typeof other.applyHit === "function")
                        other.applyHit(spikeDir, spikeDamage, position)
                    combat.spawn_touchblood(position, velocity, normal, spikeDamage);
                    combat.t_damage(other, root, owner, spikeDamage);

                    const dir = velocity.normalized();
                    const bloodTrace = physicsSystem.castRay(position, dir.times(1.2), Layers.BP_Solid, Layers.Solid, []);
                    if (bloodTrace.fraction < 1.0)
                        decals.spawnBloodDecal(bloodTrace.position, bloodTrace.normal);
                } else {
                    switch (type) {
                    case 0:
                        particles.runParticleEffect(position, Qt.vector3d(0, 0, 0), 0, 10);
                        break;
                    case 1:
                        particles.runParticleEffect(position, Qt.vector3d(0, 0, 0), 0, 20);
                        break;
                    case 2:
                        particles.runParticleEffect(position, Qt.vector3d(0, 0, 0), 20, 20);
                        break;
                    }

                    decals.spawnBulletHole(position, worldSpaceNormal);
                }

                root.subRemove();
            }
        }
    }

    Component.onCompleted: {
        initFly();
        removeTimer.nextthink = time + 6;
    }
}
