// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    readonly property int hurtFireOnce: 1
    readonly property int hurtStartOff: 2
    readonly property int hurtNoPlayer: 8
    readonly property int hurtFirePlayerOnly: 16
    readonly property int damagePlayerOnly: 32
    readonly property int damageRadiation: 262144

    readonly property var kinds: ({
        1: "crush",
        4: "slash",
        8: "fire",
        16: "freeze",
        32: "fall",
        64: "blast",
        256: "shock",
        1024: "energybeam",
        131072: "poison",
        262144: "radiation",
        1048576: "acid",
        2097152: "fire"
    })

    property real dmg: 0
    property int damagetype: 0
    property var victims: []
    property bool fired: false

    classname: "trigger_hurt"

    touch: hurtTouch
    use: hurtUse

    Component.onCompleted: {
        if (spawnflags & hurtStartOff)
            solid = false
        if (damagetype & damageRadiation)
            radiationThink.next(radiate, 0.25)
    }

    Combat {
        id: combat
    }

    Think {
        id: radiationThink
    }

    function radiate() {
        radiationThink.next(radiate, 0.25)
        const middle = position.plus(center)
        const distance = middle.minus(player.position.plus(player.center)).length()
        if (distance < 8)
            player.geiger.report(distance)
    }

    function hurtUse() {
        solid = !solid
    }

    function hurtTouch(other) {
        if (!other.takedamage || !(other.health > 0))
            return
        victims = victims.filter(item => time < item.hurtFinished)
        if (victims.some(item => item.ent === other))
            return

        const isPlayer = other === player
        if (isPlayer && (spawnflags & hurtNoPlayer))
            return
        if (!isPlayer && (spawnflags & damagePlayerOnly))
            return

        victims.push({ ent: other, hurtFinished: time + 0.5 })

        const amount = dmg * 0.5
        if (amount < 0)
            heal(other, -amount)
        else
            combat.t_damage(other, world, world, amount, kinds[damagetype] ?? "")

        fireTarget(other, isPlayer)
    }

    function heal(other, amount) {
        const most = other === player ? 100 : other.maxHealth ?? 0
        if (other.health < most)
            other.health = Math.min(other.health + amount, most)
    }

    function fireTarget(other, isPlayer) {
        if (!target || fired || (!isPlayer && (spawnflags & hurtFirePlayerOnly)))
            return
        fired = (spawnflags & hurtFireOnce) !== 0
        activator = other
        useTargets(useToggle)
    }

    function saveOwnState() {
        return { fired }
    }

    function restoreOwnState(state) {
        fired = state.fired
    }
}
