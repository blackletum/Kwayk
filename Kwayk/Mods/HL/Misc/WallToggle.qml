// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int wallStartOff: 1

    property var inside: []
    readonly property url meshSource: body ? Qt.resolvedUrl(body.shape.source, body.shape) : ""

    classname: "func_wall_toggle"

    use: wallUse

    Body {
        id: sensor
        shape: MeshShape {
            source: root.meshSource
        }
        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
        activation: Body.DontActivate
    }

    Connections {
        target: sensor
        function onBodyEntered(other) {
            const ent = other.userData ?? null
            if (ent && !root.inside.includes(ent))
                root.inside = root.inside.concat([ent])
        }
        function onBodyExited(other) {
            const ent = other.userData ?? null
            root.inside = root.inside.filter(e => e !== ent)
        }
    }

    Component.onCompleted: {
        if (spawnflags & wallStartOff)
            turnOff()
    }

    function resume(state) {
        if (visible && !solid)
            goSolid()
    }

    function wallUse(activator, caller, useType, value) {
        if (useType === useOn) {
            if (!visible)
                turnOn()
            return
        }
        if (useType === useOff) {
            if (visible)
                turnOff()
            return
        }

        if (visible)
            turnOff()
        else
            turnOn()
    }

    function turnOff() {
        visible = false
        solid = false
        th.nextthink = -1
    }

    function turnOn() {
        visible = true
        goSolid()
    }

    function goSolid() {
        if (anyoneInside()) {
            th.think = goSolid
            th.nextthink = ltime + 0.1
            return
        }
        solid = true
    }

    function anyoneInside() {
        for (const ent of inside) {
            if (ent === player)
                return true
            if (ent instanceof Monster && ent.health > 0)
                return true
        }
        return false
    }
}
