// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Pusher {
    id: root

    readonly property int trainFixedPitch: 1
    readonly property int trainRailSpeed: 2
    readonly property int trainForwardOnly: 4
    readonly property int trainNotSolid: 8
    readonly property vector3d lift: Qt.vector3d(0, height, 0)

    property real speed: 1
    property real startspeed: 0
    property real height: 0
    property real wheels: 0
    property real bank: 0
    property real dmg: 0
    property real damageFinished: 0

    property vector3d oldorigin: Qt.vector3d(0, 0, 0)
    property var track: null
    property real currentSpeed: 0
    property var carrier: null
    property var controls: null
    property int sounds: 0
    property real volume: 0
    readonly property real loudness: volume > 0 ? Math.min(volume / 10, 1) : 1
    readonly property bool moving: currentSpeed !== 0

    classname: "func_tracktrain"
    solid: !(spawnflags & trainNotSolid)
    caps: capDirected

    use: trackTrainUse
    blocked: trackTrainBlocked

    onMovingChanged: {
        if (!sounds)
            return
        if (moving) {
            startSound.play()
            humSound.play()
        } else {
            humSound.stop()
            brakeSound.play()
        }
    }

    Connections {
        target: root.mover
        function onPushed(other) {
            root.trackTrainPushed(other)
        }
    }

    Combat {
        id: combat
    }

    Sound {
        id: startSound
        ent: root
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        volume: root.loudness
        length: 2.7
        source: Qt.resolvedUrl("../Assets/sounds/plats/ttrain_start1.wav")
    }

    Sound {
        id: humSound
        ent: root
        attenuationType: Defs.attnNorm
        loops: -1
        volume: root.loudness * (0.5 + 0.5 * Math.min(Math.abs(root.currentSpeed) / root.speed, 1))
        source: root.humRecord()
    }

    Sound {
        id: brakeSound
        ent: root
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        volume: root.loudness
        length: 3.6
        source: Qt.resolvedUrl("../Assets/sounds/plats/ttrain_brake1.wav")
    }

    Component.onCompleted: {
        oldorigin = Qt.vector3d(position.x, position.y, position.z)
        if (!target)
            return

        th.think = findTrack
        th.nextthink = ltime + 0.1
    }

    function humRecord() {
        const names = { 1: "ttrain1", 2: "ttrain2", 3: "ttrain3", 4: "ttrain4", 5: "ttrain6", 6: "ttrain7" }
        return names[sounds] ? Qt.resolvedUrl("../Assets/sounds/plats/" + names[sounds] + ".wav") : ""
    }

    function trackTrainUse(activator, caller, useType, value) {
        if (!track)
            return
        if ((currentSpeed && useType === useOn) || (!currentSpeed && useType === useOff))
            return

        if (currentSpeed) {
            currentSpeed = 0
            velocity = Qt.vector3d(0, 0, 0)
            avelocity = Qt.vector3d(0, 0, 0)
            th.nextthink = -1
            return
        }

        start()
    }

    function findTrack() {
        const targets = world.find("targetname", target)
        if (targets.length === 0 || targets[0].classname !== "path_track") {
            console.log("findTrack: no path_track", target)
            return
        }

        track = targets[0]
        root.position = track.position.plus(lift)

        const rot = root.eulerRotation
        const ang = trackAngles(track.position)
        const yaw = ang ? ang.y : rot.y
        const pitch = !(spawnflags & trainFixedPitch) ? (ang ? ang.x : rot.x) : 0
        root.eulerRotation = Qt.vector3d(pitch, yaw, rot.z)

        currentSpeed = startspeed
        th.think = next
        th.nextthink = ltime + 0.1
    }

    function saveOwnState() {
        return saveGlobal()
    }

    function restoreOwnState(state) {
        restoreGlobal(state, Qt.vector3d(0, 0, 0))
    }

    function saveGlobal() {
        if (removed || !track)
            return null
        return {
            position: root.position.times(1),
            rotation: root.eulerRotation.times(1),
            speed: currentSpeed,
            spawnflags
        }
    }

    function restoreGlobal(state, shift) {
        track = null
        root.position = state.position.plus(shift)
        root.eulerRotation = state.rotation
        currentSpeed = state.speed
        spawnflags = state.spawnflags
        velocity = Qt.vector3d(0, 0, 0)
        avelocity = Qt.vector3d(0, 0, 0)
        th.think = nearestPath
        // frameTime is 0 as the map is loaded
        th.nextthink = ltime + 0.001
    }

    function nearestPath() {
        let best = null
        let bestDist = 10.24
        for (const point of world.find("classname", "path_track")) {
            const dist = point.position.minus(root.position).length()
            if (dist < bestDist) {
                best = point
                bestDist = dist
            }
        }
        if (!best) {
            console.log("No track near", targetname)
            return
        }

        const back = trackStep(best, true)
        const passed = root.position.minus(lift).minus(best.position)
        if (back && passed.dotProduct(best.position.minus(back.position)) < 0)
            best = back
        track = best
        next()
    }

    function start() {
        currentSpeed = speed
        th.think = next
        th.nextthink = ltime + 0.1
    }

    function leaveTrack() {
        track = null
        currentSpeed = 0
        velocity = Qt.vector3d(0, 0, 0)
        avelocity = Qt.vector3d(0, 0, 0)
        th.nextthink = -1
    }

    function next() {
        if (!currentSpeed || !track)
            return

        const move = trackPosition(root.position.minus(lift), currentSpeed * 0.1, true)
        const dest = move.origin.plus(lift)

        if (!move.track) {
            stop(dest, move.end)
            return
        }

        velocity = dest.minus(root.position).times(10)

        if (move.track !== track) {
            const targ = currentSpeed >= 0 ? move.track : track
            track = move.track
            if (targ.spawnflags & targ.trackSetSpeed)
                spawnflags |= trainRailSpeed
            if ((spawnflags & trainRailSpeed) && targ.speed)
                currentSpeed = targ.speed
            pass(targ)
        }

        turn(move.origin)

        th.think = next
        th.nextthink = ltime + frameTime
    }

    function shiftSpeed(delta) {
        if (!track && !carrier)
            return

        const lowest = spawnflags & trainForwardOnly ? 0 : -4
        const steps = currentSpeed / speed * 4
        const current = Math.trunc(steps + Math.sign(steps) * 0.001)
        const step = M.bound(lowest, current + delta, 4)
        currentSpeed = speed * step / 4
        if (carrier)
            return

        if (!currentSpeed) {
            velocity = Qt.vector3d(0, 0, 0)
            avelocity = Qt.vector3d(0, 0, 0)
            th.nextthink = -1
            return
        }

        next()
    }

    function pass(point) {
        if (!point.message)
            return

        activator = root
        useTarget(point.message)
        if (point.spawnflags & point.trackFireOnce)
            point.message = ""
    }

    function stop(dest, end) {
        const oldSpeed = Math.abs(currentSpeed)
        currentSpeed = 0
        avelocity = Qt.vector3d(0, 0, 0)

        if (dest.fuzzyEquals(root.position)) {
            velocity = Qt.vector3d(0, 0, 0)
            th.nextthink = -1
            reachEnd(end)
            return
        }

        mover.calcMove(dest, oldSpeed, () => reachEnd(end))
    }

    function reachEnd(point) {
        if (!point.netname)
            return

        activator = root
        useTarget(point.netname, useToggle)
    }

    function turn(from) {
        const rot = root.eulerRotation
        const ang = trackAngles(from)
        const fixedPitch = spawnflags & trainFixedPitch

        let yawSpeed = 0
        let pitchSpeed = fixedPitch ? avelocity.x : 0
        if (ang) {
            yawSpeed = M.angleDistance(ang.y, rot.y) * 10
            if (!fixedPitch)
                pitchSpeed = M.angleDistance(ang.x, rot.x) * 10
        }

        const rollSpeed = bank ? bankSpeed(yawSpeed, rot.z) : avelocity.z
        avelocity = Qt.vector3d(pitchSpeed, yawSpeed, rollSpeed)
    }

    function bankSpeed(yawSpeed, roll) {
        let goal = 0
        let step = bank * 4
        if (yawSpeed > 5) {
            goal = bank
            step = bank * 2
        } else if (yawSpeed < -5) {
            goal = -bank
            step = bank * 2
        }

        step = Math.abs(step)
        const delta = M.bound(-step, M.angleDistance(goal, roll), step)
        return goal === 0 ? delta * 4 : delta
    }

    function trackAngles(from) {
        const dir = trackPosition(from, wheels > 0 ? wheels : 1, false).origin.minus(from)
        if (Math.hypot(dir.x, dir.z) < 0.001)
            return null

        const angles = M.vectoangles(dir.times(-1))
        return Qt.vector3d(angles.x, angles.y, 0)
    }

    function trackPosition(origin, dist, drive) {
        const backward = dist < 0
        let current = track
        let currentPos = origin
        dist = Math.abs(dist)

        while (dist > 0) {
            let step = trackStep(current, backward)
            if (drive && step && (step.spawnflags & step.trackDisabled))
                step = null
            const end = backward ? current : step

            if (end) {
                const dir = end.position.minus(currentPos)
                const length = dir.length()
                if (length > dist)
                    return { track: current, origin: currentPos.plus(dir.times(dist / length)) }

                dist -= length
                currentPos = end.position
            }

            if (!step) {
                const from = trackStep(current, !backward)
                if (!drive && from) {
                    const dir = current.position.minus(from.position).normalized()
                    currentPos = current.position.plus(dir.times(dist))
                }
                return { track: null, origin: currentPos, end: current }
            }

            current = step
        }

        return { track: current, origin: currentPos }
    }

    function trackStep(point, backward) {
        const alt = point.spawnflags & point.trackAltRoute
        const altBack = point.spawnflags & point.trackAltBack
        if (backward)
            return alt && altBack ? point.altTrack : point.prevTrack
        return alt && !altBack ? point.altTrack : point.nextTrack
    }

    function trackTrainBlocked(other) {
        if (!other || time < damageFinished)
            return
        if (other.groundEntity === root) {
            damageFinished = time + 0.1
            combat.t_damage(other, root, root, 1, "crush")
            return
        }
        if (!dmg)
            return
        damageFinished = time + 0.1
        if (other.velocity !== undefined) {
            const dir = other.position.minus(root.position).normalized()
            other.velocity = dir.times(dmg / 100)
            if (other.velocity.y > 0) {
                other.groundEntity = null
                other.onGround = false
            }
        }
        combat.t_damage(other, root, root, dmg, "crush")
    }

    function trackTrainPushed(other) {
        if (!other?.monster || other.dead)
            return
        if (other.groundEntity === root)
            return
        if (!dmg || time < damageFinished)
            return
        damageFinished = time + 0.1
        combat.t_damage(other, root, root, dmg, "crush")
    }
}
