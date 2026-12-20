// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Mods.LQ
import Kwayk.Core

Entity {
    id: root

    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: !small ? Qt.vector3d(0, 0.64, 0) : Qt.vector3d(0, 0.32, 0)

    takedamage: damageAim
    health: 20

    th_die: barrel_explode

    classname: "misc_explobox"

    property bool small: false

    Combat {
        id: combat
        ent: root
    }

    Component {
        id: bodyComponent

        Body {
            userData: world
            shape: BoxShape {
                extents: root.size
            }

            objectLayer: Layers.Pushable
            motionQuality: Body.LinearCast
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            mass: root.small ? 20 : 40
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            activation: Body.Activate

            restitution: 0
            friction: 1
        }
    }

    Loader3D {
        source: !root.small ? Qt.resolvedUrl("../Assets/maps/b_explob/B_explob_map.qml")
                           : Qt.resolvedUrl("../Assets/maps/b_exbox2/B_exbox2_map.qml")
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, {
            position: root.position.plus(root.rotation.times(root.center)),
            eulerRotation: root.eulerRotation
        });
        position = Qt.binding(() => body.position.minus(body.rotation.times(root.center)));
        eulerRotation = Qt.binding(() => body.eulerRotation);
    }

    Component.onDestruction: body?.destroy()

    function barrel_explode() {
        position = Qt.vector3d(body.position.x, body.position.y, body.position.z);
        eulerRotation = Qt.vector3d(eulerRotation.x, eulerRotation.y, eulerRotation.z);
        combat.barrel_explode();
        body.destroy();
        body = null;
    }
}
