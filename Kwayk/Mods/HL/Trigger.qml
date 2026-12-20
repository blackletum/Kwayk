// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int triggerMonsters: 1
    readonly property int triggerNoPlayer: 2
    readonly property int triggerPushables: 4

    property real wait: 0
    property var others: []

    property var untouch: null

    visible: false

    onSolidChanged: {
        if (solid)
            return
        const left = others
        others = []
        if (!untouch)
            return
        for (const ent of left)
            untouch(ent)
    }

    onBodyChanged: {
        if (!body)
            return
        
        body.isSensor = true
    }

    Connections {
        target: body
        enabled: solid
        function onBodyEntered(body) {
            const ent = body.userData ?? null
            if (ent && ent !== world && others.indexOf(ent) === -1)
                others.push(ent)
        }

        function onBodyExited(body) {
            const ent = body.userData ?? null
            const index = others.indexOf(ent)
            if (index === -1)
                return
            others.splice(index, 1)
            if (untouch)
                untouch(ent)
        }
    }

    Connections {
        target: world
        enabled: solid && touch
        function onPhysics() {
            const next = []
            for (const ent of others) {
                if (ent.removed) {
                    if (untouch)
                        untouch(ent)
                    continue
                }
                next.push(ent)
                if (touch)
                    touch(ent)
            }
            others = next
        }
    }

    function allows(other) {
        if (other.classname === "player")
            return !(spawnflags & triggerNoPlayer)
        if (other.classname.startsWith("monster_"))
            return spawnflags & triggerMonsters
        if (other.classname === "func_pushable")
            return spawnflags & triggerPushables
        return false
    }

    function multi_trigger() {
        if (th.nextthink > time || !masterOpen(activator))
            return

        useTargets()

        if (wait > 0) {
            th.think = null
            th.nextthink = time + wait
        } else {
            touch = null
            solid = false
        }
    }
}
