// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Mods.LQ
import Kwayk.Core

Entity {
    id: root

    speed: 10.0
    classname: "fireball"
    property vector3d origin: Qt.vector3d(0, 0, 0)

    flags: rocket

    FlyTrail {
        target: root
    }

    Think {
        id: removeTimer
        think: () => remove();
        running: !removed
    }

    Component {
        id: bodyComponent

        Body {
            shape: SphereShape {
                diameter: 0.01
            }

            objectLayer: Layers.Toss
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            Alias {
                mdl.source: Qt.resolvedUrl("../Assets/progs/lavaball.mdl")
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/lavaball.png")
                emissiveIntensity: 5
                emissiveColor: "#ff2200"
            }

            Dlight {
                id: fireballLight
                color: Qt.rgba(1.0, 0.4, 0.4, 1.0)
                baseRadius: 2.0
                randomRadius: 0
                lifetime: 0.01

                Connections {
                    target: world
                    function onPhysics() { fireballLight.update() }
                }
            }

            onBodyContact: remove();
        }
    }

    Component.onCompleted: {
        origin = Qt.vector3d(position.x, position.y, position.z);
        misc_fireball();
    }

    function remove() {
        body?.destroy();
        position = Qt.vector3d(position.x, position.y, position.z);
        velocity = Qt.vector3d(0, 0, 0);
    }

    function misc_fireball() {
        th.think = fire_fly;
        th.nextthink = time + (Math.random() * 5)
    }

    function fire_fly() {
        remove();
        body = bodyComponent.createObject(world, { position: root.origin });
        removeTimer.nextthink = time + 5;
        position = Qt.binding(function() { return body.position });
        velocity = Qt.vector3d((Math.random() * 1) - 0.5, root.speed + (Math.random() * 2), (Math.random() * 1) - 0.5);
        body.setLinearVelocity(velocity);
        th.nextthink = time + (Math.random() * 5) + 3;
        th.think = fire_fly;
    }
}
