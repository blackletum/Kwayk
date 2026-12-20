// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Node {
    id: root

    property Node target: null
    property Body body: null
    property Think th: null
    property bool solid: true
    property bool enabled: true
    property bool running: true
    property real searchDistance: 0.04
    property real characterPadding: 0.02

    property real ltime: 0
    property vector3d finaldest: Qt.vector3d(0, 0, 0)
    property vector3d finalangle: Qt.vector3d(0, 0, 0)
    property var think1: null
    property var think2: null

    signal blocked(var other)
    signal pushed(var other)
    signal touched(var other)

    Connections {
        target: world
        enabled: root.enabled && root.running
        function onPhysics() {
            root.step()
        }
    }

    Connections {
        target: root.body
        enabled: root.enabled && root.solid
        function onCharacterContact(body) {
            const ent = body?.userData ?? null
            if (ent !== null)
                root.touched(ent)
        }
    }

    function step() {
        const end = ltime + frameTime

        while (true) {
            const oldltime = ltime

            let movetime = end - oldltime
            if (th.nextthink < end) {
                movetime = th.nextthink - oldltime
                if (movetime < 0.0)
                    movetime = 0.0
            }

            if (movetime !== 0.0)
                pushMove(movetime)

            if (th.nextthink <= oldltime || th.nextthink > ltime)
                break

            th.nextthink = 0.0
            if (th.think !== null)
                th.think()
        }
    }

    function calcMove(tdest, tspeed, func) {
        if (!tspeed)
            console.log("No speed is defined!")

        think1 = func
        finaldest = tdest
        th.think = calcMoveDone

        if (tdest.fuzzyEquals(target.position)) {
            target.velocity = Qt.vector3d(0, 0, 0)
            th.nextthink = ltime + 0.1
            return
        }

        const vdestdelta = tdest.minus(target.position)
        const len = vdestdelta.length()
        let traveltime = len / tspeed

        if (traveltime < 0.1)
            traveltime = 0.1

        th.nextthink = ltime + traveltime
        target.velocity = vdestdelta.times(1 / traveltime)
    }

    function calcAngle(tdest, tspeed, func) {
        if (!tspeed) {
            console.log("No speed is defined!")
            return
        }

        think2 = func
        finalangle = tdest
        th.think = calcAngleDone

        if (tdest.fuzzyEquals(target.eulerRotation)) {
            calcAngleDone()
            return
        }

        const vdestdelta = tdest.minus(target.eulerRotation)
        const traveltime = vdestdelta.length() / tspeed

        th.nextthink = ltime + traveltime
        target.avelocity = vdestdelta.times(1 / traveltime)
    }

    function calcMoveDone() {
        target.position = finaldest

        target.velocity = Qt.vector3d(0, 0, 0)
        th.nextthink = -1

        if (think1 !== null)
            think1()
    }

    function calcAngleDone() {
        target.eulerRotation = finalangle

        target.avelocity = Qt.vector3d(0, 0, 0)
        th.nextthink = -1

        if (think2 !== null)
            think2()
    }

    function start() {
        th.running = false
        bindKinematic()
    }

    function bindKinematic() {
        if (body.motionType !== Body.Kinematic) {
            console.warn(body.objectName + " is not Kinematic")
            return
        }

        const layer = body.objectLayer
        body.objectLayer = Qt.binding(function() { return root.solid ? layer : Layers.NonSolid })
        body.simulationEnabled = Qt.binding(function() { return root.enabled })

        if (body.parent === target)
            return

        const org = Qt.vector3d(body.position.x, body.position.y, body.position.z)
        const pos = Qt.vector3d(target.position.x, target.position.y, target.position.z)
        body.kinematicPosition = Qt.binding(function() { return org.plus(root.target.position.minus(pos)) })
        body.kinematicEulerRotation = Qt.binding(function() { return root.target.eulerRotation })
    }

    function pushMove(movetime) {
        const move = target.velocity.times(movetime)
        const turn = target.avelocity.times(movetime)
        if (move.fuzzyEquals(Qt.vector3d(0, 0, 0)) && turn.fuzzyEquals(Qt.vector3d(0, 0, 0))) {
            ltime += movetime
            return
        }

        const moved = []
        const other = solid ? findBlocker(target.parent.mapDirectionToScene(move), turn, moved) : null
        if (other !== null) {
            blocked(other.userData)
            return
        }

        target.position = target.position.plus(move)
        if (!turn.fuzzyEquals(Qt.vector3d(0, 0, 0))) {
            const rot = target.eulerRotation.plus(turn)
            target.eulerRotation = Qt.vector3d(wrapAngle(rot.x), wrapAngle(rot.y), wrapAngle(rot.z))
        }
        ltime += movetime
        for (const one of moved)
            pushed(one.userData)
    }

    function findBlocker(move, turn, moved) {
        const start = Qt.matrix4x4()
        start.translate(body.position)
        start.rotate(body.rotation)
        const end = Qt.matrix4x4()
        end.translate(body.kinematicPosition.plus(move))
        end.rotate(Quaternion.fromEulerAngles(body.kinematicEulerRotation.plus(turn)))
        const forward = end.times(start.inverted())
        const inverse = forward.inverted()

        const nearHits = physicsSystem.collideShape(body.shape, end, Qt.vector3d(0, 0, 0),
                                                    Layers.Push, [body], 64, searchDistance)
        const checked = []
        for (const nearHit of nearHits) {
            const other = nearHit.body2
            if (checked.includes(other))
                continue
            checked.push(other)

            const pose = Qt.matrix4x4()
            pose.translate(other.position)
            pose.rotate(other.rotation)
            const hits = physicsSystem.collideShape(shapeOf(other), inverse.times(pose), Qt.vector3d(0, 0, 0),
                                                   Layers.World, [other], 64, characterPadding)
            for (const hit of hits) {
                if (hit.body2 !== body || hit.penetrationDepth <= 0.001 - characterPadding)
                    continue
                const point = other.motionType === Body.Dynamic ? hit.contactPointOn2 : other.position
                const push = forward.times(point).minus(point)
                if (!canMove(other, push)) {
                    if (other.objectLayer === Layers.Item || other.objectLayer === Layers.Dead)
                        break
                    return other
                }
                moved.push(other)
                break
            }
        }
        return null
    }

    function shapeOf(other) {
        return other instanceof CharacterVirtual ? other.shape.shape : other.shape
    }

    function canMove(other, move) {
        if (move.fuzzyEquals(Qt.vector3d(0, 0, 0)))
            return false

        const transform = Qt.matrix4x4()
        transform.translate(other.position)
        transform.rotate(other.rotation)
        const dir = move.normalized()
        const reach = move.plus(dir.times(characterPadding))
        const hits = physicsSystem.castShape(shapeOf(other), transform, reach, Qt.vector3d(0, 0, 0),
                                            Layers.Normal, [body, other], 64)
        for (const hit of hits) {
            if (hit.body2?.userData === other.userData)
                continue
            const axis = hit.penetrationAxis.normalized()
            if (hit.fraction < 1 && axis.dotProduct(dir) > 0.001)
                return false
        }
        return true
    }

    function wrapAngle(angle) {
        return Math.abs(angle) > 3600 ? angle % 3600 : angle
    }
}
