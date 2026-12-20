// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "../js/contents.js" as Contents
import "qrc:/Kwayk/Core/js/math.js" as M

SimulatedMonster {
    id: root

    readonly property alias swimTo: swimTo

    property real slowSpeed: 0
    property real turnRate: 0
    property real minYawSpeed: 0
    property real maxYawSpeed: 0
    property real pitchSpeed: 0
    property real maxPitch: 0
    property real maxRoll: 0
    property real maxBend: 0
    property real probeRange: 0
    property real sideRange: 0
    property real jumpSpeed: 0
    property string swimSequence: ""
    property string thrustSequence: ""
    property real thrustSpeed: 0
    property real sequenceSpeed: 0
    property string strandSequence: ""
    property string turnLeft: ""
    property string turnRight: ""
    property var chased: null

    property real swimSpeed: 0
    property real pitch: 0
    property real roll: 0
    property real bend: 0
    property vector3d avoidance: Qt.vector3d(0, 0, 0)
    property real probeFinished: 0

    footing: "water"

    SwimTo {
        id: swimTo
    }

    BoxShape {
        id: probeBox
        extents: root.size.times(0.9)
    }

    function middle() {
        return position.plus(center)
    }

    function inWaterAt(point) {
        return Contents.pointContents(point).inWater
    }

    function swimWay(way, speed) {
        wishVelocity = way.length() > 0 ? way.normalized().times(speed) : Qt.vector3d(0, 0, 0)
    }

    function axes() {
        return M.makevectors(Qt.vector3d(pitch, eulerRotation.y, 0))
    }

    function moveStep() {
        if (!solid)
            return
        if (!inWaterAt(middle())) {
            strand()
            return
        }
        blocked = held()
        if (time >= probeFinished) {
            probeFinished = time + 0.1
            probe()
            turnHard()
        }

        const nose = axes().forward
        const wishSpeed = wishVelocity.length()
        const wanted = wishSpeed > 0 ? wishVelocity.times(1 / wishSpeed) : nose
        const goal = wanted.plus(avoidance).normalized()

        const cosine = nose.dotProduct(goal)
        let most = wishSpeed
        if (cosine < 0)
            most = Math.min(wishSpeed, slowSpeed)
        else if (cosine < 0.5)
            most = wishSpeed / 2
        const step = acceleration * frameTime
        swimSpeed += M.bound(-step, most - swimSpeed, step)

        const level = Qt.vector3d(goal.x, 0, goal.z)
        const goalYaw = level.length() > 0.001 ? M.vectoyaw(level) : eulerRotation.y
        yawSpeed = M.bound(minYawSpeed, swimSpeed * turnRate, maxYawSpeed)
        turn(goalYaw, frameTime)

        const goalPitch = M.bound(-maxPitch, Math.asin(M.bound(-1, goal.y, 1)) * 180 / Math.PI, maxPitch)
        const pitchStep = pitchSpeed * frameTime
        pitch += M.bound(-pitchStep, goalPitch - pitch, pitchStep)

        const turning = M.bound(-1, M.angleDistance(goalYaw, eulerRotation.y) / 45, 1)
        const rollStep = maxRoll * 2 * frameTime
        roll += M.bound(-rollStep, turning * maxRoll - roll, rollStep)
        const bendStep = maxBend * 2 * frameTime
        bend += M.bound(-bendStep, turning * maxBend - bend, bendStep)
        modelItem.eulerRotation = Qt.vector3d(pitch, 0, roll)

        let velocity = axes().forward.times(swimSpeed)
        const top = middle().plus(Qt.vector3d(0, maxs.y + velocity.y * frameTime, 0))
        if (velocity.y > 0 && !inWaterAt(top))
            velocity = Qt.vector3d(velocity.x, 0, velocity.z)
        plannedVelocity = velocity

        drive()
        animateSwim()
    }

    function strand() {
        swimSpeed = 0
        plannedVelocity = Qt.vector3d(0, 0, 0)
        blocked = false
        if (strandSequence && isBodyFree && sequences[sequence]?.name !== strandSequence) {
            frameRate = 1
            animate(strandSequence, "LOOP")
        }
        if (!lying() || body.getLinearVelocity().y > 0.1)
            return
        const aside = M.random(-45, 45)
        const way = M.makevectors(Qt.vector3d(0, eulerRotation.y + aside, 0)).forward
        body.setLinearVelocity(way.times(jumpSpeed).plus(Qt.vector3d(0, jumpSpeed, 0)))
        body.setAngularVelocity(Qt.vector3d(0, aside * Math.PI / 180 / 0.5, 0))
    }

    function lying() {
        const reach = Qt.vector3d(0, -(size.y / 2 + 0.05), 0)
        return physicsSystem.castRay(middle(), reach, Layers.World, [body]).fraction < 1
    }

    function probe() {
        const vectors = axes()
        const nose = vectors.forward
        const ways = [
            { dir: nose, range: probeRange },
            { dir: nose.plus(vectors.right).normalized(), range: sideRange },
            { dir: nose.minus(vectors.right).normalized(), range: sideRange },
            { dir: nose.plus(vectors.up).normalized(), range: sideRange },
            { dir: nose.minus(vectors.up).normalized(), range: sideRange }
        ]
        const from = middle()
        const trans = Qt.matrix4x4()
        trans.translate(from)
        trans.rotate(eulerRotation.y, Qt.vector3d(0, 1, 0))
        const ignored = [body]
        if (chased?.body)
            ignored.push(chased.body)

        let away = Qt.vector3d(0, 0, 0)
        for (const way of ways) {
            const headOn = way.dir.dotProduct(nose)
            const reach = way.dir.times(way.range)
            const hits = physicsSystem.castShape(probeBox, trans, reach, Qt.vector3d(0, 0, 0), Layers.Normal,
                                                 ignored, 1)
            if (hits.length) {
                const normal = hits[0].penetrationAxis.normalized().times(-1)
                away = away.plus(normal.times((1 - hits[0].fraction) * headOn * 2))
                continue
            }
            if (!inWaterAt(from.plus(reach.times(0.5))))
                away = away.plus(Qt.vector3d(0, -headOn * 2, 0))
            else if (!inWaterAt(from.plus(reach)))
                away = away.plus(Qt.vector3d(0, -headOn, 0))
        }
        avoidance = away
    }

    function turnHard() {
        const across = Qt.vector3d(avoidance.x, 0, avoidance.z)
        if (!isBodyFree || across.length() < 1)
            return
        const name = across.dotProduct(right) > 0 ? turnRight : turnLeft
        if (name)
            startAction(play, { name, mode: "ONCE" })
    }

    function animateSwim() {
        if (!isBodyFree)
            return
        const name = swimSpeed < thrustSpeed ? swimSequence : thrustSequence
        if (idling || sequences[sequence]?.name !== name)
            animate(name, "LOOP")
        const rate = Math.max(swimSpeed, 0.2) / sequenceSpeed
        if (Math.abs(rate - frameRate) > 0.01) {
            animTime = time - (time - animTime) * frameRate / rate
            frameRate = rate
        }
    }
}
