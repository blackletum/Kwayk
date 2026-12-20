// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Entity {
    id: root

    readonly property alias combat: combat
    readonly property alias removeTimer: removeTimer

    property Component bodyComponent

    Combat {
        id: combat
        ent: root
    }

    Think {
        id: removeTimer
        think: () => subRemove();
        running: !removed
    }

    FlyTrail {
        target: root
    }

    function initFly() {
        const target = position.plus(velocity);
        const angles = Quaternion.lookAt(position, target).toEulerAngles();
        body = bodyComponent.createObject(world, { position: root.position, eulerRotation: angles });
        position = Qt.binding(function() { return body.position });
        eulerRotation = Qt.binding(function() { return body.eulerRotation });
        if (owner?.hitbox)
            contactListener.addRejectedBodyPairs(body.bodyID, [owner.hitbox.bodyID]);
        body.setLinearVelocity(velocity);
    }

    Component.onDestruction: {
        if (owner?.hitbox)
            contactListener.removeRejectedBodyPairs(body.bodyID, [owner.hitbox.bodyID]);
        body.destroy();
    }
}
