// Adapted from Xash3D FWGS, original code Copyright (C) 2010 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick.Timeline

import "qrc:/Kwayk/Core/js/math.js" as M

Item {
    id: root

    readonly property int studioX: 0x0001
    readonly property int studioY: 0x0002
    readonly property int studioZ: 0x0004
    readonly property int studioXr: 0x0008
    readonly property int studioYr: 0x0010
    readonly property int studioZr: 0x0020
    readonly property int studioTypes: 0x7FFF
    readonly property int studioRloop: 0x8000
    readonly property int studioMouth: 4

    property var model: null
    property var sequences: []
    property var bodyParts: []
    property int body: 0
    property var controllers: []
    property int sequence: 0
    property real frame: 0
    property real animTime: 0
    property real frameRate: 1
    property bool loop: false
    property bool blendSequences: true
    property bool running: false
    property list<real> controllerValues: [0, 0, 0, 0]
    property list<real> blending: [0, 0]
    property real mouthOpen: 0

    property var timeline: null
    property var sequenceTimelines: []
    property var previousPose: null
    property real sequenceTime: 0
    property int playedSequence: -1
    property var studioBones: []
    property var currentControllerValues: []
    property var previousControllerValues: []
    property real controllerValuesTime: 0
    property var currentBlending: []
    property var previousBlending: []
    property real blendingTime: 0

    onModelChanged: {
        resetModel()
        setBody()
    }

    onBodyChanged: setBody()

    onBodyPartsChanged: setBody()

    onControllerValuesChanged: {
        previousControllerValues = currentControllerValues
        currentControllerValues = controllerValues
        controllerValuesTime = time
    }

    onBlendingChanged: {
        previousBlending = currentBlending
        currentBlending = blending
        blendingTime = time
    }

    FrameAnimation {
        running: root.running && root.model
        onTriggered: setupBones()
    }

    Component {
        id: timelineComponent
        Timeline {}
    }

    Component {
        id: keyframeGroupComponent
        KeyframeGroup {}
    }

    function resetLatch() {
        playedSequence = -1
        sequenceTime = 0
        previousPose = null
    }

    function resetModel() {
        if (timeline)
            timeline.enabled = false
        timeline = null
        sequenceTimelines = []
        studioBones = []
        resetLatch()
    }

    function setBody() {
        if (!model)
            return

        let rest = body
        for (const part of bodyParts) {
            const count = part.models.length
            const chosen = rest % count
            rest = Math.floor(rest / count)
            for (let i = 0; i < count; ++i) {
                const node = part.models[i] ? findNamedNode(model, part.models[i]) : null
                if (node)
                    node.visible = i === chosen
            }
        }
    }

    function estimateFrame(seq) {
        if (!seq)
            return 0
        let dfdt = 0
        if (time >= animTime)
            dfdt = (time - animTime) * frameRate * seq.fps
        let f
        if (seq.numFrames <= 1)
            f = 0
        else
            f = (frame * (seq.numFrames - 1)) / 256
        f += dfdt
        if (loop) {
            if (seq.numFrames > 1)
                f -= Math.trunc(f / (seq.numFrames - 1)) * (seq.numFrames - 1)
            if (f < 0)
                f += seq.numFrames - 1
        } else {
            f = M.bound(0, f, seq.numFrames - 1.001)
        }
        return f
    }

    function calcRotationsFrame(seq, f) {
        if (f > seq.numFrames - 1)
            return 0
        if (f < -0.01)
            return -0.01
        return f
    }

    function latchOutgoingSequence(newIndex) {
        if (!blendSequences)
            return
        if (newIndex === playedSequence || playedSequence < 0)
            return
        if (sequenceTime === time)
            return
        previousPose = snapshotBones()
        sequenceTime = time
    }

    function play(index) {
        if (index < 0 || index >= sequences.length)
            return
        latchOutgoingSequence(index)
        playedSequence = index
        setupBones()
    }

    function findNamedNode(node, name) {
        if (!node)
            return null
        if (node.objectName === name)
            return node
        const children = node.children
        if (!children)
            return null
        for (let i = 0; i < children.length; ++i) {
            const found = findNamedNode(children[i], name)
            if (found)
                return found
        }
        return null
    }

    function collectChildNodes(node, out) {
        const children = node.children
        if (!children)
            return
        for (let i = 0; i < children.length; ++i) {
            const child = children[i]
            out.push(child)
            collectChildNodes(child, out)
        }
    }

    function boneNodes() {
        if (studioBones && studioBones.length)
            return studioBones
        const bones = []
        const armature = findNamedNode(model, "Armature")
        if (armature)
            collectChildNodes(armature, bones)
        studioBones = bones
        return bones
    }

    function timelineFrame(seq, studioF) {
        return M.bound(seq.startFrame, seq.startFrame + studioF / seq.fps * 1000, seq.endFrame)
    }

    function evalTimeline(seq, studioF) {
        const tf = timelineFrame(seq, studioF)
        if (timeline.currentFrame === tf)
            timeline.currentFrame = tf === 0 ? 0.0001 : tf - 0.0001
        timeline.currentFrame = tf
    }

    function snapshotBones() {
        const bones = boneNodes()
        const positions = []
        const rotations = []
        for (let i = 0; i < bones.length; ++i) {
            const b = bones[i]
            positions.push(b.position.times(1))
            rotations.push(b.rotation.times(1))
        }
        return { positions, rotations }
    }

    function slerpBones(current, prev, s) {
        s = M.bound(0, s, 1)
        const bones = boneNodes()
        if (current.positions.length !== bones.length || prev.positions.length !== bones.length)
            return
        for (let i = 0; i < bones.length; ++i) {
            const b = bones[i]
            b.rotation = M.quatSlerp(current.rotations[i], prev.rotations[i], s)
            b.position = M.vecLerp(current.positions[i], prev.positions[i], s)
        }
    }

    function setupBones() {
        if (!sequences.length)
            return
        let seqIndex = sequence
        if (seqIndex >= sequences.length)
            seqIndex = 0
        if (seqIndex < 0)
            return
        const seq = sequences[seqIndex]
        if (!seq)
            return
        const sequenceTimeline = timelineFor(seq)
        if (!sequenceTimeline)
            return
        if (timeline !== sequenceTimeline) {
            if (timeline)
                timeline.enabled = false
            timeline = sequenceTimeline
            timeline.enabled = true
        }
        const f = calcRotationsFrame(seq, estimateFrame(seq))
        evalTimeline(seq, f)
        if (seq.blends && seq.blends.length)
            blendBones(seq, f)
        addBoneAdj(calcBoneAdj())
        if (blendSequences && previousPose && sequenceTime + 0.2 > time)
            slerpBones(snapshotBones(), previousPose, 1.0 - (time - sequenceTime) / 0.2)
    }

    function timelineFor(seq) {
        const index = seq.index
        if (sequenceTimelines[index])
            return sequenceTimelines[index]

        const template = model.timelineList[0]
        let created = template
        if (index > 0) {
            created = timelineComponent.createObject(model)
            const groups = []
            for (let i = 0; i < template.keyframeGroups.length; ++i) {
                const group = template.keyframeGroups[i]
                const source = group.keyframeSource.toString().replace(/_0\.qad$/, `_${index}.qad`)
                groups.push(keyframeGroupComponent.createObject(created, {
                    target: group.target,
                    property: group.property,
                    keyframeSource: Qt.resolvedUrl(source, group)
                }))
            }
            created.keyframeGroups = groups
        }
        sequenceTimelines[index] = created
        return created
    }

    function blendValue(index) {
        const interpolant = M.bound(0, (time - blendingTime) / 0.1, 1)
        const current = currentBlending[index] ?? 0
        const previous = previousBlending[index] ?? current
        return (previous + (current - previous) * interpolant) / 255
    }

    function blendBones(seq, f) {
        const s = blendValue(0)
        const pose = snapshotBones()
        evalTimeline({ startFrame: seq.blends[0].startFrame, endFrame: seq.blends[0].endFrame, fps: seq.fps }, f)
        if (seq.blends.length < 3) {
            slerpBones(pose, snapshotBones(), s)
            return
        }

        const pose2 = snapshotBones()
        evalTimeline({ startFrame: seq.blends[1].startFrame, endFrame: seq.blends[1].endFrame, fps: seq.fps }, f)
        const pose3 = snapshotBones()
        evalTimeline({ startFrame: seq.blends[2].startFrame, endFrame: seq.blends[2].endFrame, fps: seq.fps }, f)
        slerpBones(pose3, snapshotBones(), s)
        const pose34 = snapshotBones()
        slerpBones(pose, pose2, s)
        slerpBones(snapshotBones(), pose34, blendValue(1))
    }

    function calcBoneAdj() {
        const interpolant = M.bound(0, (time - controllerValuesTime) / 0.1, 1)
        const adj = []
        for (let j = 0; j < controllers.length; ++j) {
            const bc = controllers[j]
            const i = bc.index
            let value = 0
            if (i === studioMouth) {
                value = M.bound(0, mouthOpen, 1)
                value = (1.0 - value) * bc.start + value * bc.end
            } else if (i < 4) {
                const current = currentControllerValues[i] ?? 0
                const previous = previousControllerValues[i] ?? 0
                if (bc.type & studioRloop) {
                    let diff = current - previous
                    if (diff > 180) 
                        diff -= 360
                    if (diff < -180) 
                        diff += 360
                    value = previous + diff * interpolant
                } else {
                    value = previous + (current - previous) * interpolant
                    value = M.bound(Math.min(bc.start, bc.end), value, Math.max(bc.start, bc.end))
                }
            }
            const types = bc.type & studioTypes
            if (types === studioXr || types === studioYr || types === studioZr)
                adj[j] = value * Math.PI / 180
            else if (types === studioX || types === studioY || types === studioZ)
                adj[j] = value
            else
                adj[j] = 0
        }
        return adj
    }

    function addBoneAdj(adj) {
        if (!controllers.length)
            return
        for (let j = 0; j < controllers.length; ++j) {
            const node = model[controllers[j].bone]
            const fadj = adj[j]
            if (!node || !fadj)
                continue
            const types = controllers[j].type & studioTypes
            if (types === studioXr || types === studioYr || types === studioZr) {
                const turn = Quaternion.fromAxisAndAngle(controllers[j].axis, fadj * 180 / Math.PI)
                node.rotation = node.rotation.times(turn)
            } else if (types === studioX) {
                node.position = node.position.plus(Qt.vector3d(fadj / 100, 0, 0))
            } else if (types === studioY) {
                node.position = node.position.plus(Qt.vector3d(0, 0, -fadj / 100))
            } else if (types === studioZ) {
                node.position = node.position.plus(Qt.vector3d(0, fadj / 100, 0))
            }
        }
    }
}
