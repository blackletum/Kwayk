// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int trainNotSolid: 8

    property int skin: 0
    property color fogColor: "#212910"
    property real fogDensity: 0.1025
    property real speed: 1
    property real wait: 0
    property real dmg: 2
    property real damageFinished: 0

    property var point: null

    property int movesnd: 0
    property int stopsnd: 0
    property real volume: 0

    readonly property real loudness: volume > 0 ? Math.min(volume / 10, 1) : 0.85

    classname: "func_train"
    solid: !(spawnflags & trainNotSolid) && !skin

    use: trainUse
    blocked: trainBlocked

    Combat {
        id: combat
    }

    Sound {
        id: moveSound
        ent: root
        offset: root.center
        attenuationType: Defs.attnNorm
        loops: -1
        volume: root.loudness
        preload: true
        source: root.platMoveSound(root.movesnd)
    }

    Sound {
        id: stopSound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        volume: root.loudness
        length: 2.2
        source: root.platStopSound(root.stopsnd)
    }

    Component.onCompleted: {
        th.think = find
        th.nextthink = ltime + 0.1
    }

    function saveOwnState() {
        return Object.assign(pusherState(), { point: point?.targetname ?? "", target, speed })
    }

    function resume(state) {
        const targets = state.point ? world.find("targetname", state.point) : []
        if (targets.length === 0) {
            th.think = find
            th.nextthink = ltime + 0.1
            return
        }

        point = targets[0]
        target = state.target
        speed = state.speed
        if (__state === "MOVING") {
            moveSound.play()
            mover.calcMove(point.position.minus(center), speed, trainWait)
        } else if (__state === "WAITING") {
            th.think = next
            th.nextthink = ltime + state.wait
        }
    }

    function trainUse(other) {
        activator = other
        find()

        if (__state === "MOVING" || __state === "WAITING") {
            if (__state === "MOVING")
                stopMoving()
            __state = "STOPPED"
            velocity = Qt.vector3d(0, 0, 0)
            th.nextthink = -1
            return
        }

        if (__state !== "STOPPED")
            return

        const dest = point.position.minus(center)
        if (!root.position.fuzzyEquals(dest)) {
            __state = "MOVING"
            moveSound.play()
            mover.calcMove(dest, speed, trainWait)
        } else if (target) {
            next()
        }
    }

    function trainWait() {
        if (__state === "MOVING")
            stopMoving()
        __state = "STOPPED"

        if (point.message) {
            activator = root
            useTarget(point.message)
            if (point.spawnflags & point.cornerFireOnce)
                point.message = ""
        }

        if ((point.spawnflags & point.cornerWaitForUse) || !target)
            return

        // a path_track has no wait
        wait = point.wait ?? 0
        if (wait < 0)
            return

        if (wait === 0) {
            next()
            return
        }

        __state = "WAITING"
        th.think = next
        th.nextthink = ltime + wait
    }

    function next() {
        const targets = world.find("targetname", target)
        if (targets.length === 0) {
            console.log("func_train: no next target", target)
            return
        }

        if (point.speed)
            speed = point.speed

        const targ = targets[0]
        point = targ
        target = targ.target

        if (targ.spawnflags & targ.cornerTeleport) {
            root.position = targ.position.minus(center)
            trainWait()
            return
        }

        __state = "MOVING"
        moveSound.play()
        mover.calcMove(targ.position.minus(center), speed, trainWait)
    }

    function stopMoving() {
        moveSound.stop()
        stopSound.play()
    }

    function find() {
        if (point)
            return

        const targets = world.find("targetname", target)
        if (targets.length === 0) {
            console.log("func_train: no target", target)
            return
        }

        point = targets[0]
        target = point.target
        root.position = point.position.minus(center)
        __state = "STOPPED"

        if (!targetname) {
            // not triggered, so start immediately
            th.think = next
            th.nextthink = ltime + 0.1
        }
    }

    function trainBlocked(other) {
        if (!other || time < damageFinished)
            return
        damageFinished = time + 0.5
        combat.t_damage(other, root, root, dmg, "crush")
    }
}
