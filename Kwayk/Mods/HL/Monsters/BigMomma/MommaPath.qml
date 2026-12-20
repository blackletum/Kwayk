// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.RecastNavigation

import Kwayk.Mods.HL

Trait {
    id: root

    readonly property int eventJump: 13
    readonly property int eventBreakWall: 50

    property var node: null
    property string phase: ""
    property bool started: false
    property real waitFinished: 0
    property real retryFinished: 0
    property bool fired: false

    readonly property bool walking: node !== null && phase !== "fight" && phase !== "lost"

    Connections {
        target: root.monster
        enabled: root.phase === "reach"

        function onSequenceEvent(event, options) {
            if (event === root.eventBreakWall)
                root.fireReachTarget()
            else if (event === root.eventJump)
                root.jump()
        }
    }

    function saveState() {
        const name = started ? (node?.targetname ?? "") : monster.netname
        return { node: name }
    }

    function restoreState(state) {
        monster.netname = state.node
        started = false
        node = null
        phase = ""
    }

    function actionFinished(action) {
        if (action.name === "moveTo" && phase === "go")
            arrive()
    }

    function find(name) {
        return name ? world.find("targetname", name)[0] ?? null : null
    }

    function decide() {
        if (!started) {
            started = true
            enter(find(monster.netname))
        }
        if (!node)
            return false

        switch (phase) {
        case "pre":
            if (!action("play").running)
                go()
            return true
        case "go":
            if (!action("moveTo").running)
                go()
            else if (noWay())
                lose()
            return phase === "go"
        case "wait":
            if (node.spawnflags & node.nodeWait)
                return true
            if (time >= waitFinished)
                reach()
            return true
        case "reach":
            if (!action("play").running)
                leave()
            return true
        case "fight":
            if (monster.health <= monster.minHealth)
                next()
            return phase !== "fight"
        case "lost":
            if (time >= retryFinished)
                go()
            return phase === "go"
        }
        return false
    }

    function enter(point) {
        node = point
        fired = false
        if (!node) {
            phase = ""
            return
        }
        phase = "pre"
        if (node.presequence)
            monster.startAction(action("play"), { name: node.presequence, mode: "ONCE" })
        else
            go()
    }

    function go() {
        phase = "go"
        const params = {
            goal: node.position,
            motion: node.spawnflags & node.nodeRun ? "RUN" : "WALK",
            near: node.radius
        }
        if (node.angle)
            params.yaw = node.angle
        monster.startAction(action("moveTo"), params)
    }

    function noWay() {
        const moveTo = action("moveTo")
        return navigationSystem.status === NavigationSystem.Ready && !moveTo.facing && !moveTo.corners.length
    }

    function lose() {
        monster.stopAction(action("moveTo"))
        phase = "lost"
        retryFinished = time + 10
    }

    function arrive() {
        phase = "wait"
        waitFinished = time + node.reachdelay
        monster.startAction(action("idle"))
    }

    function reach() {
        phase = "reach"
        if (node.reachsequence)
            monster.startAction(action("play"), { name: node.reachsequence, mode: "ONCE" })
        else
            leave()
    }

    function leave() {
        fireReachTarget()
        if (node.health) {
            monster.health = node.health * 1.5
            phase = "fight"
            return
        }
        next()
    }

    function next() {
        enter(find(node.target))
    }

    function fireReachTarget() {
        if (fired || !node.reachtarget)
            return
        fired = true
        monster.useTarget(node.reachtarget)
    }

    function jump() {
        monster.toss(monster.forward.times(2).plus(Qt.vector3d(0, 5, 0)))
    }
}
