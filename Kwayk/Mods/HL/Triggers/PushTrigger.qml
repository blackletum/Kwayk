// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    readonly property int pushOnce: 1
    readonly property int pushStartOff: 2

    property real speed: 1
    property var pushed: []
    property var brush: null

    classname: "trigger_push"

    body: sensor
    movedir: Qt.vector3d(0, 0, -1)

    touch: pushTouch
    untouch: pushUntouch
    use: pushUse

    onBrushChanged: {
        if (brush)
            brush.visible = false
    }

    BoxShape {
        id: box
    }

    Body {
        id: sensor
        position: root.center
        shape: BoxShape {
            extents: root.size.plus(Qt.vector3d(0.08, 0.08, 0.08))
        }
        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
        activation: Body.DontActivate
    }

    Component.onCompleted: {
        if (spawnflags & pushStartOff)
            solid = false
    }

    function pushUse() {
        solid = !solid
    }

    function pushUntouch(other) {
        const index = pushed.indexOf(other)
        if (index !== -1)
            pushed.splice(index, 1)
    }

    function pushTouch(other) {
        if (removed || !other.solid)
            return
        if (other.movetype === "none" || other.movetype === "push" || other.movetype === "follow")
            return
        if (!inBrush(other))
            return

        const push = movedir.times(speed)

        // a monster is pushed across only: the navmesh does not know the zone
        if (other.monster) {
            if (!(spawnflags & pushOnce))
                pushAcross(other, push)
            return
        }

        if (spawnflags & pushOnce) {
            other.velocity = other.velocity.plus(push)
            if (other.velocity.y > 0) {
                other.groundEntity = null
                other.onGround = false
            }
            subRemove()
            return
        }

        const swimming = other === player && other.waterlevel >= 2
        const first = pushed.indexOf(other) === -1
        if (first)
            pushed.push(other)
        if (swimming) {
            if (first)
                other.velocity = other.velocity.plus(push)
            return
        }

        other.velocity = other.velocity.plus(Qt.vector3d(0, push.y * frameTime, 0))
        if (other.velocity.y > 0) {
            other.groundEntity = null
            other.onGround = false
        }
        pushAcross(other, push)
    }

    function inBrush(ent) {
        box.extents = ent.size.minus(Qt.vector3d(0.04, 0.04, 0.04))
        const trans = Qt.matrix4x4()
        trans.translate(ent.position.plus(ent.center))
        const hits = physicsSystem.collideShape(box, trans, Qt.vector3d(0, 0, 0), Layers.BP_Sensor, Layers.Sensor, [],
                                                16)
        for (let i = 0; i < hits.length; ++i) {
            if (hits[i].body2 === brush)
                return true
        }
        return false
    }

    function pushAcross(other, push) {
        const across = Qt.vector3d(push.x, 0, push.z)
        other.baseVelocity = (other.flags & Defs.flBaseVelocity) ? across.plus(other.baseVelocity) : across
        other.flags |= Defs.flBaseVelocity
    }
}
