// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Entity {
    id: root

    property real alpha: 1.0

    flags: gib

    WaterTransition {
        ent: root
    }

    FlyTrail {
        target: root
    }

    Component {
        id: bodyComponent

        Body {
            shape: BoxShape {
                extents: Qt.vector3d(0.1, 0.1, 0.1)
            }

            objectLayer: Layers.Gib
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            restitution: 0.6
            friction: 0.8

            allowSleeping: false

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                if (contactPoints.length) {
                    const org = baseOffset.plus(contactPoints[0]);
                    decals.spawnBloodDecal(org, worldSpaceNormal);
                }
            }

            Think {
                think: () => hide.running = true;
                Component.onCompleted: nextthink = time + (10 + Math.random() * 10);
            }

            Think {
                id: hide
                running: false
                property real startTime: 0
                think: () => {
                    const t = (time - startTime) / 1.0;
                    alpha = 1.0 - t;
                    if (t >= 1.0)
                        root.subRemove()
                    else
                        nextthink = time + 0.016;
                }
                onRunningChanged: {
                    startTime = time;
                    nextthink = time + 0.016;
                }
            }
        }
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position: root.position, eulerRotation: root.eulerRotation });
        position = Qt.binding(function() { return body.position });
        eulerRotation = Qt.binding(function() { return body.eulerRotation });
        body.setLinearVelocity(velocity);
        body.setAngularVelocity(avelocity);
    }

    Component.onDestruction: {
        body?.destroy();
    }
}
