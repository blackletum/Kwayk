// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Node {
    id: root

    property Node model: null
    property Component bodyComponent: null
    property int objectLayer: 0
    // a Node, not a var: a var turns null
    property Node body: null
    property bool loose: false
    readonly property alias mapped: mapper.initialized
    property vector3d madePosition
    property quaternion madeRotation
    property var restPose: []

    signal started()
    signal poseTaken()

    Component.onCompleted: {
        madePosition = model.scenePosition
        madeRotation = model.sceneRotation
        restPose = bones().map(bone => boneState(bone))
        body = bodyComponent.createObject(world, {
            position: madePosition,
            rotation: madeRotation,
            objectLayer: objectLayer
        })
    }

    SkeletonPose {
        id: neutralPose
    }

    SkeletonPose {
        id: currentPose
    }

    SkeletonMapper {
        id: mapper
        ragdoll: root.body
        skin: root.model?.skin ?? null
        modelNode: root.model
        neutralPose: neutralPose
        lockTranslations: true
    }

    Connections {
        target: world
        enabled: root.body !== null
        function onPhysics() {
            if (root.loose)
                root.followRagdoll()
            else
                root.followSkeleton()
        }
    }

    // a script may have moved the monster since
    function start() {
        body.getPose(neutralPose)
        if (neutralPose.jointCount() === 0)
            return
        moveToModel()
        body.getPose(currentPose)
        if (!initializeMapper()) {
            console.warn("RagdollRig: the ragdoll does not match the skeleton")
            destroyBody()
        }
        started()
    }

    function moveToModel() {
        const turn = model.sceneRotation.times(madeRotation.inverted())
        const pelvis = neutralPose.rootOffset.plus(neutralPose.getJointTranslation(0))
        const offset = turn.times(pelvis.minus(madePosition))
        neutralPose.rootOffset = model.scenePosition.plus(offset)
        neutralPose.setJointTranslation(0, Qt.vector3d(0, 0, 0))
        neutralPose.setJointRotation(0, turn.times(neutralPose.getJointRotation(0)))
        body.setPose(neutralPose)
        body.getPose(neutralPose)
    }

    function initializeMapper() {
        const animated = restPose.map(rest => boneState(rest.bone))
        restPose.forEach(setBone)
        const done = mapper.initialize()
        animated.forEach(setBone)
        return done
    }

    function bones() {
        const found = []
        const joints = model.skin.joints
        for (let i = 0; i < joints.length; ++i) {
            for (let node = joints[i]; node && node !== model; node = node.parent) {
                if (!found.includes(node))
                    found.push(node)
            }
        }
        return found
    }

    function boneState(bone) {
        const position = bone.position
        const rotation = bone.rotation
        const scale = bone.scale
        return {
            bone,
            position: Qt.vector3d(position.x, position.y, position.z),
            rotation: Qt.quaternion(rotation.scalar, rotation.x, rotation.y, rotation.z),
            scale: Qt.vector3d(scale.x, scale.y, scale.z)
        }
    }

    function setBone(state) {
        state.bone.position = state.position
        state.bone.rotation = state.rotation
        state.bone.scale = state.scale
    }

    function followSkeleton() {
        if (!mapper.initialized) {
            start()
            return
        }
        mapper.mapReverse(currentPose)
        body.driveToPoseUsingKinematics(currentPose, frameTime)
    }

    function followRagdoll() {
        body.getPose(currentPose)
        poseTaken()
        mapper.map(currentPose)
    }

    function destroyBody() {
        if (!body)
            return
        body.destroy()
        body = null
    }

    function letGo() {
        loose = true
        body.motionType = Body.Dynamic
        body.activate()
    }
}
