// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property NavigationAgentSize agent: null
    property string walk: ""
    property real walkYawSpeed: 0
    property string run: ""
    property real runYawSpeed: 0
    property real standYawSpeed: 0
    property string turnLeft: ""
    property string turnRight: ""

    property vector3d goal: Qt.vector3d(0, 0, 0)
    property string motion: ""
    property string sequence: ""
    property real speed: 0
    property real near: 0
    property real cornerRange: 0.1
    property var corners: []
    property int corner: 0
    property real retryFinished: 0
    property real blockedTime: -1
    property bool hasYaw: false
    property real yaw: 0
    property bool facing: false

    name: "moveTo"
    channels: ["body"]

    Connections {
        target: navigationSystem
        enabled: root.running

        function onStatusChanged() {
            if (navigationSystem.status === NavigationSystem.Ready && !root.facing)
                root.updatePath()
        }
    }

    function sequenceSpeed(name) {
        const seq = monster.sequences[monster.findSequence(name)]
        const duration = (seq.numFrames - 1) / seq.fps
        return seq.linearMovement.length() / 100 / duration
    }

    function findGoal(params) {
        return params.goal
    }

    function snap(pos) {
        const nearest = navigationSystem.findNearestPoly(agent, pos, Qt.vector3d(2, 2, 2), monster.navigationFilter)
        return nearest.ref ? nearest.position : pos
    }

    function updateGoal() {
        return false
    }

    function chooseMotion() {
        return motion
    }

    function enough() {
        return false
    }

    function pace() {
        return 1
    }

    function setPace(rate) {
        if (monster.frameRate === rate || monster.frameRate <= 0)
            return
        const elapsed = time - monster.animTime
        monster.animTime = time - elapsed * monster.frameRate / rate
        monster.frameRate = rate
    }

    function noPath() {
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        monster.playIdle()
        retryFinished = time + 2
    }

    function start(params) {
        motion = params.motion ?? ""
        near = params.near ?? 0
        hasYaw = params.yaw !== undefined
        yaw = params.yaw ?? 0
        facing = false
        if (hasYaw && params.goal === undefined) {
            face()
            return
        }
        setMotion(chooseMotion())
        goal = findGoal(params)
        updatePath()
    }

    function setMotion(name) {
        motion = name
        sequence = name === "RUN" ? run : walk
        speed = sequenceSpeed(sequence)
        yawSpeed = name === "RUN" ? runYawSpeed : walkYawSpeed
    }

    function updatePath() {
        corners = findPath()
        corner = 0
        blockedTime = -1

        if (!corners.length)
            noPath()
    }

    function playClip() {
        const current = monster.sequences[monster.sequence]
        if (current && current.name === sequence && !monster.idling)
            return
        const moving = current && !monster.idling && (current.name === walk || current.name === run)
        monster.animate(sequence, moving ? "CONTINUE" : "")
    }

    function findPath() {
        // its own obstacle cuts a hole in the mesh
        const hole = (monster.navigationObstacle.diameter + agent.diameter) / 2
        const goalDistance = Math.hypot(goal.x - monster.position.x, goal.z - monster.position.z)
        if (goalDistance <= hole)
            return [goal]

        const extents = Qt.vector3d(agent.diameter, agent.height, agent.diameter)
        const filter = monster.navigationFilter
        const toGoal = Qt.vector3d(goal.x - monster.position.x, 0, goal.z - monster.position.z).normalized()
        const nearestStart = findNearestStart(toGoal, hole, filter)
        const nearestEnd = navigationSystem.findNearestPoly(agent, goal, extents, filter)
        if (!nearestStart.ref || !nearestEnd.ref)
            return []
        if (Math.hypot(nearestEnd.position.x - goal.x, nearestEnd.position.z - goal.z) > agent.diameter / 2)
            return []

        const corridor = navigationSystem.findPath(agent, nearestStart.ref, nearestEnd.ref,
                                                   nearestStart.position, nearestEnd.position, 256, filter)
        if (corridor.refs.length === 0)
            return []
        if (corridor.partial)
            return partialPath(nearestStart.position, nearestEnd.position, corridor.refs)

        const straight = navigationSystem.findStraightPath(agent, nearestStart.position, nearestEnd.position, corridor.refs)
        let points = []
        for (let i = 1; i < straight.points.length - 1; ++i)
            points.push(straight.points[i])
        points.push(goal)
        return points
    }
    
    function findNearestStart(toGoal, hole, filter) {
        const around = hole + 0.08
        const extents = Qt.vector3d(around, agent.height, around)
        const lift = Qt.vector3d(0, navigationSystem.agentMaxClimb + 0.02, 0)
        const from = monster.position.plus(lift)
        for (const turn of [0, 45, -45, 90, -90, 135, -135, 180]) {
            const rotation = Quaternion.fromAxisAndAngle(Qt.vector3d(0, 1, 0), turn)
            const dir = rotation.times(toGoal)
            const probe = monster.position.plus(dir.times(hole))
            const nearest = navigationSystem.findNearestPoly(agent, probe, extents, filter)
            if (!nearest.ref)
                continue
            const to = nearest.position.plus(lift)
            const delta = to.minus(from)
            const hit = physicsSystem.castRay(from, delta, Layers.World, [monster.body])
            if (hit.fraction >= 1)
                return nearest
        }
        return { ref: 0 }
    }

    function partialPath(start, end, refs) {
        return []
    }

    function nearestPath(start, end, refs) {
        const straight = navigationSystem.findStraightPath(agent, start, end, refs)
        if (!straight.points.length)
            return []
        const last = straight.points[straight.points.length - 1]
        const lastDistance = last.minus(end).length()
        const ownDistance = monster.position.minus(end).length()
        if (lastDistance > ownDistance - 0.16)
            return []
        return straight.points.slice(1)
    }

    function face() {
        facing = true
        monster.idealYaw = yaw
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        yawSpeed = standYawSpeed

        const delta = monster.yawDelta()
        const name = delta > 45 ? turnLeft : delta < -45 ? turnRight : ""
        if (name && monster.findSequence(name) >= 0)
            monster.animate(name, "ONCE")
        else
            monster.playIdle()
    }

    function update(dt) {
        if (facing) {
            if (monster.facingIdeal()) {
                stop()
                finish()
            }
            return
        }
        if (enough()) {
            stop()
            finish()
            return
        }
        if (updateGoal()) {
            updatePath()
            return
        }
        if (!corners.length) {
            if (time >= retryFinished)
                updatePath()
            return
        }

        const next = chooseMotion()
        if (next !== motion)
            setMotion(next)

        if (checkStuck())
            return

        const point = corners[corner]
        const dist = distanceTo(point)
        const last = corner === corners.length - 1

        if (!last && dist < cornerRange) {
            corner++
            return
        }

        if (last && dist <= Math.max(near, speed * dt)) {
            if (hasYaw) {
                face()
                return
            }
            stop()
            finish()
            return
        }

        head(point, dt)
    }

    function checkStuck() {
        if (!monster.blocked) {
            blockedTime = -1
            return false
        }
        if (blockedTime < 0) {
            blockedTime = time
            monster.playIdle()
        } else if (time - blockedTime >= 2) {
            stuck()
            return true
        }
        return false
    }

    function stuck() {
        updatePath()
    }

    function distanceTo(point) {
        return Math.hypot(point.x - monster.position.x, point.z - monster.position.z)
    }

    function head(point, dt) {
        const dx = point.x - monster.position.x
        const dz = point.z - monster.position.z
        const dist = Math.hypot(dx, dz)
        monster.idealYaw = M.vectoyaw(Qt.vector3d(dx, 0, dz))

        if (blockedTime < 0)
            playClip()

        const rate = pace()
        setPace(rate)
        const step = speed * rate
        monster.wishVelocity = Qt.vector3d(dx / dist * step, 0, dz / dist * step)
    }

    function stop() {
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        setPace(1)
    }
}
