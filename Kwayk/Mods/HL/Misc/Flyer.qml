// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

import "qrc:/Kwayk/Core/js/math.js" as M
import "../js/helpers.js" as Helpers

Entity {
    id: root

    property var leader: null
    property var flock: []
    property int turnSide: 0
    property real lastThinkTime: 0
    property real pathOpenTime: 0
    property real turnFinished: 0
    property real wantedSpeed: 0
    property real cryFinished: 0

    classname: "monster_flyer"
    mins: Qt.vector3d(-0.01, -0.01, -0.01)
    maxs: Qt.vector3d(0.01, 0.01, 0.01)

    Component {
        id: bodyComponent

        Body {
            shape: BoxShape { extents: root.size }
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            objectLayer: Layers.Item
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            gravityFactor: 0
            linearDamping: 0
            allowSleeping: false
        }
    }

    Loader3D {
        id: modelLoader
        sourceComponent: Assets.Boid {}
        onLoaded: animator.play(0)
    }

    // 0: still
    StudioAnimator {
        id: animator
        model: modelLoader.item
        running: root.visible
        loop: true
        frameRate: 0
        sequences: [
            { name: "idle", index: 0, startFrame: 0, endFrame: 1000, fps: 20, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 5, actWeight: 1 }
        ]
    }

    Sound {
        id: boidIdle1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.4
        source: Qt.resolvedUrl("../Assets/sounds/boid/boid_idle1.wav")
    }

    Sound {
        id: boidIdle2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.4
        source: Qt.resolvedUrl("../Assets/sounds/boid/boid_idle2.wav")
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
    }

    Component.onDestruction: body?.destroy()

    function takeOff() {
        lastThinkTime = time
        pathOpenTime = time
        th.next(think, 0.1)
    }

    function think() {
        if (!leader)
            leaderThink()
        else
            followerThink()
        flap()
        th.next(think, 0.1)
    }

    function leaderThink() {
        const dt = time - lastThinkTime
        lastThinkTime = time
        let moveDir = Qt.vector3d(forward.x, 0, forward.z).normalized()
        const rightDir = Qt.vector3d(right.x, 0, right.z).normalized()
        const reach = moveDir.times(1.92)
        const offset = rightDir.times(0.12)
        let pathBlocked = false
        for (const start of [position, position.plus(offset), position.minus(offset)]) {
            const hit = physicsSystem.castRay(start, reach, Layers.World, [body])
            if (hit.fraction < 1) {
                pathBlocked = true
                break
            }
        }
        if (time < turnFinished)
            pathBlocked = true
        if (pathBlocked) {
            pathOpenTime = -1
        } else if (pathOpenTime < 0) {
            pathOpenTime = time
        } else if (time - pathOpenTime > 6) {
            turnFinished = time + 1 + Math.floor(Math.random() * 3)
            pathBlocked = true
            pathOpenTime = -1
        }
        if (!pathBlocked) {
            turnSide = 0
        } else if (turnSide === 0) {
            const side = rightDir.times(1.92)
            const rightHit = physicsSystem.castRay(position, side, Layers.World, [body])
            const leftHit = physicsSystem.castRay(position, side.times(-1), Layers.World, [body])
            if (rightHit.fraction > leftHit.fraction)
                turnSide = -1
            else if (leftHit.fraction > rightHit.fraction)
                turnSide = 1
            else
                turnSide = Math.random() < 0.5 ? -1 : 1
        }
        const angleStep = 75 * dt
        if (turnSide !== 0) {
            eulerRotation.y += turnSide * angleStep
            moveDir = Qt.vector3d(forward.x, 0, forward.z).normalized()
            if (time >= cryFinished) {
                Helpers.randomItem([boidIdle1Sound, boidIdle2Sound]).play()
                cryFinished = time + 1 + Math.random() * 2
            }
        }
        const maxRoll = turnSide * 75
        const rollStep = 75 * dt
        eulerRotation.z += Math.max(-rollStep, Math.min(rollStep, maxRoll - eulerRotation.z))
        wantedSpeed = 1.25
        body.setLinearVelocity(moveDir.times(wantedSpeed))
    }

    function followerThink() {
        const dt = time - lastThinkTime
        lastThinkTime = time
        const movement = body.getLinearVelocity()
        let speed = movement.length()
        const currentDir = (speed > 0 ? movement : Qt.vector3d(forward.x, 0, forward.z)).normalized()
        let moveDir = currentDir
        const toLeader = leader.position.minus(position)
        const distance = toLeader.length()
        const leaderSpeed = leader.body.getLinearVelocity().length()
        if (forward.dotProduct(toLeader.normalized()) < Math.cos(78 * Math.PI / 180))
            wantedSpeed = leaderSpeed * 0.5
        else if (distance > 2.5)
            wantedSpeed = leaderSpeed * 1.5
        else if (distance < 1.00)
            wantedSpeed = leaderSpeed * 0.5
        wantedSpeed = Math.min(wantedSpeed, 2.5)

        for (const flyer of flock) {
            if (flyer === root)
                continue
            const away = position.minus(flyer.position)
            if (away.length() < 1.00)
                moveDir = moveDir.plus(away.normalized())
        }
        if (distance > 2.5)
            moveDir = moveDir.plus(toLeader.normalized()).times(0.5)
        speed += Math.max(-dt, Math.min(dt, wantedSpeed - speed))

        const angleStep = 75 * dt
        if (speed > 0 && moveDir.length() > 0) {
            const from = Quaternion.lookAt(Qt.vector3d(0, 0, 0), currentDir)
            const to = Quaternion.lookAt(Qt.vector3d(0, 0, 0), moveDir)
            const angle = M.quatAngle(from, to)
            const fraction = angle > 0 ? Math.min(1, angleStep / angle) : 1
            moveDir = M.quatSlerp(from, to, fraction).times(Qt.vector3d(0, 0, -1))
        } else {
            moveDir = currentDir
        }
        body.setLinearVelocity(moveDir.times(speed))

        const forwardDir = Qt.vector3d(moveDir.x, 0, moveDir.z)
        let step = 0
        if (speed > 0 && forwardDir.length() > 0.001) {
            const turn = M.angleDistance(M.vectoyaw(forwardDir), eulerRotation.y)
            step = Math.max(-angleStep, Math.min(angleStep, turn))
            eulerRotation.y += step
        }
        const maxRoll = angleStep > 0 ? step / angleStep * 75 : 0
        const rollStep = 75 * dt
        eulerRotation.z += Math.max(-rollStep, Math.min(rollStep, maxRoll - eulerRotation.z))
    }

    function flap() {
        const speed = body.getLinearVelocity().length()
        const rate = Math.max(0.25, Math.min(1.9, Math.abs(wantedSpeed - speed)))
        eulerRotation.x = rate / 1.9 * 10
        if (animator.frameRate === rate)
            return
        animator.animTime = time - (time - animator.animTime) * animator.frameRate / rate
        animator.frameRate = rate
    }
}
