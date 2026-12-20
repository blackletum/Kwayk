// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property var owner: null
    property var target: null
    property int arena: 0
    property var summon: (point, dir) => {}
    property vector3d flight
    property var ownerBodyIDs: []

    classname: "nihilanth_portal_ball"
    mins: Qt.vector3d(-0.02, -0.02, -0.02)
    maxs: Qt.vector3d(0.02, 0.02, 0.02)

    Component {
        id: bodyComponent
        Body {
            shape: BoxShape { extents: root.size }
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            objectLayer: Layers.Toss
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            gravityFactor: 0
            linearDamping: 0

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.touched(body, point)
            }
        }
    }

    SpriteModel {
        source: Qt.resolvedUrl("../../Assets/sprites/exit1.png")
        frameCount: 25
        frameRate: 10
        running: true
        renderMode: RenderMode.Add
        width: 2.4
        height: 2.4
    }

    Sound {
        ent: root
        attenuationType: 0.2
        loops: -1
        autoPlay: true
        source: Qt.resolvedUrl("../../Assets/sounds/x/x_teleattack1.wav")
    }

    Connections {
        target: world
        enabled: !root.removed

        function onPhysics() {
            root.fly(frameTime)
        }
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        th.next(subRemove, 20)
    }

    Component.onDestruction: {
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function fly(dt) {
        if (!target || target.removed || target.health <= 0) {
            subRemove()
            return
        }
        const middle = target.position.plus(target.center)
        const to = middle.minus(position)
        if (to.length() < 1.3) {
            carry()
            return
        }
        const wanted = to.normalized().times(6)
        flight = flight.plus(wanted.minus(flight).times(Math.min(1, 2 * dt)))
        body.setLinearVelocity(flight)
    }

    function touched(other, point) {
        if (removed)
            return
        if (other.userData === target)
            carry()
        else
            summon(point, flight.normalized())
        subRemove()
    }

    function carry() {
        useTarget("n_leaving" + arena, useOn)
        world.find("targetname", "n_teleport" + arena)[0]?.teleportTouch(target)
        subRemove()
    }
}
