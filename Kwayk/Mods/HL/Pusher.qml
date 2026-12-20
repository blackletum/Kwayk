// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property vector3d pos1: Qt.vector3d(0, 0, 0)
    property vector3d pos2: Qt.vector3d(0, 0, 0)
    property string __state: ""
    property var blocked: null

    property vector3d axis: Qt.vector3d(0, 1, 0)
    readonly property real axisAngle: root.eulerRotation.dotProduct(axis)

    readonly property alias mover: mover
    readonly property alias ltime: mover.ltime

    movetype: "push"

    Component.onCompleted: mover.start()

    function saveOwnState() {
        return pusherState()
    }

    function restoreOwnState(state) {
        restorePusher(state, Qt.vector3d(0, 0, 0))
        resume(state)
    }

    function saveGlobal() {
        return Object.assign({ center: center.times(1) }, saveOwnState())
    }

    function restoreGlobal(state, landmarkShift) {
        const shift = landmarkShift.minus(center).plus(state.center)
        restorePusher(state, shift)
        resume(state)
    }

    function pusherState() {
        return {
            position: root.position.times(1),
            angles: root.eulerRotation.times(1),
            velocity: velocity.times(1),
            avelocity: avelocity.times(1),
            state: __state,
            dest: mover.finaldest.times(1),
            destAngle: mover.finalangle.times(1),
            wait: th.nextthink > ltime ? th.nextthink - ltime : -1
        }
    }

    function restorePusher(state, shift) {
        root.position = state.position.plus(shift)
        root.eulerRotation = state.angles
        velocity = state.velocity
        avelocity = state.avelocity
        __state = state.state
        th.nextthink = -1
    }

    function resume(state) {
    }

    function buttonSound(number) {
        if (number === 0)
            return ""
        return Qt.resolvedUrl("Assets/sounds/buttons/" + buttonRecord(number) + ".wav")
    }

    function buttonRecord(number) {
        if (number >= 1 && number <= 11)
            return "button" + number
        if (number >= 21 && number <= 25)
            return "lever" + (number - 20)
        const latches = { 12: "latchlocked1", 13: "latchunlocked1", 14: "lightswitch2" }
        return latches[number] ?? "button9"
    }

    function platMoveSound(number) {
        const records = ["bigmove1", "bigmove2", "elevmove1", "elevmove2", "elevmove3", "freightmove1", "freightmove2",
                         "heavymove1", "rackmove1", "railmove1", "squeekmove1", "talkmove1", "talkmove2"]
        return platRecord(records, number)
    }

    function platStopSound(number) {
        const records = ["bigstop1", "bigstop2", "freightstop1", "heavystop2", "rackstop1", "railstop1", "squeekstop1",
                         "talkstop1"]
        return platRecord(records, number)
    }

    function platRecord(records, number) {
        if (number < 1 || number > records.length)
            return ""
        return Qt.resolvedUrl("Assets/sounds/plats/" + records[number - 1] + ".wav")
    }

    Mover {
        id: mover
        target: root
        body: root.body
        th: root.th
        solid: root.solid
        enabled: !root.removed
        running: currentState === gameState
        onBlocked: (other) => root.blocked?.(other)
        onTouched: (other) => root.touch?.(other)
    }
}
