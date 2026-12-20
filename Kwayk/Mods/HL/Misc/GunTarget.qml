// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int gunTargetStartOn: 1

    property real speed: 1
    property string message: ""
    property var point: null

    classname: "func_guntarget"

    use: gunTargetUse
    die: attacker => root.score(attacker)

    Component.onCompleted: {
        th.think = initialize
        th.nextthink = ltime + 0.1
    }

    function saveOwnState() {
        return Object.assign(pusherState(), { point: point?.targetname ?? "" })
    }

    function resume(state) {
        if (!__state) {
            th.think = initialize
            th.nextthink = ltime + 0.1
            return
        }

        point = findTrack(state.point)
        takedamage = __state === "ACTIVE" ? damageYes : damageNo
        if (__state === "ACTIVE" && point && state.wait > 0)
            mover.calcMove(point.position.minus(center), speed || 1, next)
    }

    function findTrack(name) {
        if (!name)
            return null

        const targets = world.find("targetname", name)
        return targets.find(entity => entity.classname === "path_track") ?? null
    }

    function initialize() {
        place()
        if (spawnflags & gunTargetStartOn)
            gunTargetUse()
    }

    function place() {
        point = findTrack(target)
        if (!point)
            return

        position = point.position.minus(center)
        __state = "READY"
        th.nextthink = -1
    }

    function gunTargetUse() {
        if (!__state)
            place()
        if (__state !== "READY")
            return

        __state = "ACTIVE"
        takedamage = damageYes
        next()
    }

    function next() {
        const destination = findTrack(point.target)
        if (!destination)
            return

        point = destination
        mover.calcMove(destination.position.minus(center), speed || 1, next)
    }

    function score(attacker) {
        if (__state !== "ACTIVE")
            return

        __state = "HIT"
        velocity = Qt.vector3d(0, 0, 0)
        th.nextthink = -1

        if (message) {
            activator = attacker
            useTarget(message)
        }
    }
}
