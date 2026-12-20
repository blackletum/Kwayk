// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int sequenceRepeatable: 4
    readonly property int sequenceLeaveCorpse: 8
    readonly property int sequenceNoInterrupt: 32
    readonly property int sequenceOverride: 64
    readonly property int sequenceNoReset: 128

    readonly property int moveToNone: 0
    readonly property int moveToWalk: 1
    readonly property int moveToRun: 2
    readonly property int moveToInstant: 4
    readonly property int moveToTurn: 5

    property string entity: ""
    property string play: ""
    property string idle: ""
    property int moveTo: moveToNone
    property real radius: 0
    property real angle: 0

    property var monster: null
    property var task: null
    property string __state: ""
    property bool triggered: false
    property bool wanted: false
    property bool locked: false
    property bool returning: false
    readonly property bool canLetGo: __state === "MOVING" && !(spawnflags & sequenceNoInterrupt)
    readonly property bool canInterrupt: !(spawnflags & sequenceNoInterrupt) && !locked
    property bool dying: false

    classname: "scripted_sequence"
    solid: false
    use: scriptedSequenceUse

    Connections {
        target: root.task

        function onFinished() {
            if (root.__state === "MOVING")
                root.inPlace()
            else if (root.__state === "PLAYING")
                root.finish()
        }
    }

    Connections {
        target: root.monster
        enabled: root.__state === "HOLDING" || root.__state === "WAITING" || root.__state === "PLAYING"

        function onSequenceEvent(event, options) {
            if (event === 1003) {
                root.useTarget(options)
                return
            }
            if (root.__state !== "PLAYING")
                return
            if (event === 1000)
                root.dying = true
            else if (event === 1010)
                root.dying = false
            else if (event === 1001)
                root.locked = true
            else if (event === 1002)
                root.locked = false
        }
    }

    Component.onCompleted: {
        if (!targetname || idle)
            world.callLater(search)
    }

    function scriptedSequenceUse(activator, caller, useType, value) {
        if (__state === "PLAYING" || __state === "DONE")
            return

        wanted = true
        if (!monster) {
            if (!take() || moveTo === moveToInstant)
                return
        } else if (__state === "HOLDING") {
            approach()
        }

        trigger()
    }

    function search() {
        if (monster || __state === "DONE")
            return
        if (take() && wanted && moveTo !== moveToInstant)
            trigger()
    }

    function scene() {
        if (!targetname)
            return [root]
        return world.find("targetname", targetname).filter(ent => ent.classname === classname)
    }

    function canTake(ent) {
        if (!ent || typeof ent.startAction !== "function" || !(ent.health > 0))
            return false
        if (ent.busy && !(spawnflags & sequenceOverride))
            return false
        return !ent.script || (wanted && ent.script.__state === "HOLDING")
    }

    function find() {
        if (!entity)
            return null

        const named = world.find("targetname", entity)
        for (const ent of named) {
            if (canTake(ent))
                return ent
        }

        const near = world.find("classname", entity)
        for (const ent of near) {
            if (canTake(ent) && ent.scenePosition.minus(scenePosition).length() <= radius)
                return ent
        }
        return null
    }

    function prepare(ent) {
        if (spawnflags & sequenceOverride)
            ent.stopActions()
    }

    function take() {
        const ent = find()
        if (!ent) {
            th.next(search, 1)
            return false
        }

        if (ent.script)
            ent.script.letGo()
        prepare(ent)
        monster = ent
        ent.script = root

        if (wanted || !targetname || moveTo === moveToInstant) {
            approach()
            return true
        }

        __state = "HOLDING"
        wait()
        return true
    }

    function approach() {
        const mode = moveTo === moveToInstant && returning ? moveToWalk : moveTo
        if (mode === moveToWalk || mode === moveToRun || mode === moveToTurn) {
            __state = "MOVING"
            const walk = mode !== moveToTurn
            const params = { yaw: angle }
            if (walk) {
                params.goal = scenePosition
                params.motion = mode === moveToRun ? "RUN" : "WALK"
            }
            task = monster.goTo(params)
            if (task)
                return

            if (walk)
                monster.teleport(scenePosition)
            monster.idealYaw = angle
            inPlace()
            return
        }

        __state = "WAITING"
        if (moveTo === moveToInstant) {
            monster.teleport(scenePosition)
            monster.eulerRotation.y = angle
            monster.idealYaw = angle
            monster.velocity = Qt.vector3d(0, 0, 0)
        }
        wait()

        if (!targetname && moveTo !== moveToInstant)
            begin()
    }

    function free() {
        monster.playing = false
        monster.script = null
        monster = null
        task = null
        locked = false
        dying = false
        __state = ""
    }

    function drop() {
        if (!monster)
            return
        monster.stopActions()
        free()
    }

    function letGo() {
        drop()
        th.next(search, 1)
    }

    function breakOff() {
        if (targetname) {
            interrupt()
            return
        }
        drop()
        returning = true
        th.next(search, 1)
    }

    function inPlace() {
        __state = "WAITING"
        returning = false
        wait()
        if (!targetname && moveTo !== moveToInstant)
            begin()
        else if (triggered)
            sceneReady()
    }

    function wait() {
        if (idle) {
            let mode = ""
            if (idle === play)
                mode = "FIRST_FRAME"
            if (monster.playSequence(idle, mode))
                return
        }
        monster.stand()
    }

    function trigger() {
        triggered = true
        if (__state === "WAITING")
            sceneReady()
    }

    function sceneReady() {
        const members = scene()
        for (const seq of members) {
            if (!seq.monster)
                continue
            if (seq.__state !== "WAITING")
                return
        }
        for (const seq of members) {
            if (seq.triggered && seq.__state === "WAITING")
                seq.th.next(seq.begin, 0.05)
        }
    }

    function begin() {
        __state = "PLAYING"
        monster.playing = true
        task = null
        if (play)
            task = monster.playSequence(play, "ONCE")
        if (!task)
            finish()
    }

    function interrupt() {
        for (const seq of scene()) {
            seq.drop()
            seq.triggered = false
            seq.wanted = false
            seq.th.nextthink = 0
        }
    }

    function finish() {
        const ent = monster
        if (dying)
            ent.dieInScript(!(spawnflags & sequenceLeaveCorpse))
        else
            ent.moveToAnimationEnd()
        free()
        triggered = false
        wanted = false
        if (!(spawnflags & sequenceRepeatable)) {
            __state = "DONE"
            subRemove()
        }
        activator = ent
        useTargets()
        if (ent.health <= 0 && !ent.dead)
            ent.die()
    }
}
