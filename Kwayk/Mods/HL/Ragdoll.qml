// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "js/contents.js" as Contents

RagdollRig {
    id: root

    property var monster: null
    property var flinches: ({})
    property var lastHits: []
    property real buoyancy: 0.9
    property real linearDrag: 2.5
    property real angularDrag: 1
    property Node deadBody: null
    property bool deadBodyNeeded: true
    property bool lying: false
    property var restingPose: null

    model: monster?.modelItem ?? null
    objectLayer: Layers.Hitbox

    onStarted: {
        if (!body) {
            if (restingPose)
                monster.standDead()
            return
        }
        for (const part of body.parts)
            part.body.userData = monster
        if (restingPose) {
            fall()
            lieAs(restingPose)
            restingPose = null
        }
    }

    SkeletonPose {
        id: pose
    }

    // stands on the pelvis: the light is taken under the origin
    onPoseTaken: monster.position = pelvisPosition()

    onBodyChanged: {
        if (!body)
            dropDeadBody()
    }

    Connections {
        target: world
        enabled: root.loose && root.body !== null
        function onPhysics() {
            root.floatInWater()
            root.followDeadBody()
            root.lieDown()
        }
    }

    Component {
        id: deadBodyComponent

        Body {
            shape: CapsuleShape {
                diameter: root.monster.size.x
                height: Math.max(root.monster.size.y - root.monster.size.x, 0.01)
            }
            objectLayer: Layers.Dead
            motionType: Body.Kinematic
            userData: root.monster
        }
    }

    function poseState() {
        if (!loose || !body)
            return null
        body.getPose(pose)
        const joints = []
        for (let i = 0; i < pose.jointCount(); ++i) {
            const rotation = pose.getJointRotation(i)
            joints.push({
                translation: pose.getJointTranslation(i).times(1),
                rotation: Qt.quaternion(rotation.scalar, rotation.x, rotation.y, rotation.z)
            })
        }
        return { rootOffset: pose.rootOffset.times(1), joints }
    }

    function lieAs(state) {
        body.getPose(pose)
        pose.rootOffset = state.rootOffset
        for (let i = 0; i < state.joints.length; ++i) {
            pose.setJointTranslation(i, state.joints[i].translation)
            pose.setJointRotation(i, state.joints[i].rotation)
        }
        body.setPose(pose)
        body.setLinearAndAngularVelocity(Qt.vector3d(0, 0, 0), Qt.vector3d(0, 0, 0))
        followDeadBody()
    }

    function lieDown() {
        if (lying || body.isActive())
            return
        lying = true
        world.addFood(root, pelvisPosition())
    }

    function dropDeadBody() {
        deadBody?.destroy()
        deadBody = null
    }

    function followDeadBody() {
        if (!deadBody)
            return
        const pelvis = pelvisPosition()
        deadBody.kinematicPosition = pelvis
        if (!body.headJoint)
            return
        const head = body.body(body.headJoint).getCenterOfMassPosition()
        const along = head.minus(pelvis)
        const up = Qt.vector3d(0, 1, 0)
        if (along.length() < 0.001)
            return
        const dir = along.normalized()
        const axis = up.crossProduct(dir)
        if (axis.length() < 0.001)
            return
        const angle = Math.acos(Math.max(-1, Math.min(1, up.dotProduct(dir)))) * 180 / Math.PI
        deadBody.kinematicRotation = Quaternion.fromAxisAndAngle(axis.normalized(), angle)
    }

    function floatInWater() {
        if (!body.isActive())
            return
        for (const part of body.parts) {
            const surface = Contents.waterSurface(part.body.getCenterOfMassPosition(), 0.5)
            if (surface)
                part.body.applyBuoyancyImpulse(surface, Qt.vector3d(0, 1, 0), buoyancy, linearDrag, angularDrag,
                                               Qt.vector3d(0, 0, 0), physicsSystem.gravity, frameTime)
        }
    }

    function partOf(partBody) {
        for (const part of body.parts) {
            if (part.body === partBody)
                return part
        }
        return null
    }

    function applyHit(dir, damage, trace, kind = "") {
        const part = partOf(trace.body)
        if (!part)
            return damage

        const unit = kind === "laser" ? Qt.vector3d(0, 0, 0) : dir.normalized()
        if (monster.dead) {
            if (!loose)
                monster.fallAtHit?.()
            body.addImpulse(part.jointName, unit.times(damage * 0.5), trace.position)
            return damage
        }

        const taken = part.jointName === body.headJoint ? damage * 3 : damage
        monster.flinchActivity = flinches[part.jointName] ?? monster.activitySmallFlinch
        lastHits = lastHits.filter(hit => hit.time === time)
        lastHits.push({ joint: part.jointName, impulse: unit.times(taken * 0.5), point: trace.position, time })
        return taken
    }

    function pelvisPosition() {
        return body.body(body.pelvisJoint).getCenterOfMassPosition()
    }

    function throwBody(origin, damage) {
        if (!loose)
            monster.fallAtHit?.()
        if (!loose)
            return
        const up = Qt.vector3d(0, 1, 0)
        const center = pelvisPosition()
        const direction = center.minus(origin.minus(up.times(0.1))).normalized()
        const speed = Math.min(damage * 0.05, 5)

        const velocity = direction.plus(up.times(1.5)).normalized().times(speed)
        const angularVelocity = direction.crossProduct(up).times(speed * 3)

        body.activate()

        for (const part of body.parts) {
            const offset = part.body.getCenterOfMassPosition().minus(center)
            const falloff = Math.max(0, 1 - offset.length())

            part.body.setLinearVelocity(velocity.times(falloff).plus(angularVelocity.crossProduct(offset)))
            part.body.setAngularVelocity(angularVelocity)
        }
    }

    function fall() {
        if (!mapped) {
            monster.standDead()
            return
        }

        monster.becomeDead()
        monster.solid = false
        monster.posed = true
        monster.takedamage = monster.damageYes
        body.objectLayer = Layers.Parts
        if (deadBodyNeeded)
            deadBody = deadBodyComponent.createObject(world, { position: pelvisPosition() })
        followDeadBody()
        letGo()
        for (const hit of lastHits.filter(hit => hit.time === time))
            body.addImpulse(hit.joint, hit.impulse, hit.point)
    }
}
