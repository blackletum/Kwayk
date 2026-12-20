// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int buttonDontMove: 1
    readonly property int buttonToggle: 32
    readonly property int buttonTouch: 256

    property real speed: 0.4
    property real lip: 0.04
    property real wait: 1
    property int sounds: 0
    property int lockedSound: 0
    property int unlockedSound: 0
    property real maxHealth: 0

    classname: "func_button"
    caps: health ? 0 : capPress

    use: buttonUse
    die: buttonKilled

    Sound {
        id: pressSound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.5
        source: root.buttonSound(root.sounds)
    }

    Sound {
        id: lockSound
        ent: root
        offset: root.center
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        source: root.buttonSound(root.lockedSound)
    }

    Sound {
        id: unlockSound
        ent: root
        offset: root.center
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        source: root.buttonSound(root.unlockedSound)
    }

    Component.onCompleted: {
        if (spawnflags & buttonTouch)
            touch = playerTouch

        if (health) {
            maxHealth = health
            takedamage = damageYes
        }

        __state = "BOTTOM"

        pos1 = root.position
        const movedirAbs = Qt.vector3d(Math.abs(movedir.x), Math.abs(movedir.y), Math.abs(movedir.z))
        pos2 = pos1.plus(movedir.times(movedirAbs.dotProduct(size) - lip))

        if ((spawnflags & buttonDontMove) || pos2.minus(pos1).length() < 0.005)
            pos2 = pos1
    }

    function playerTouch(other) {
        if (other.classname !== "player")
            return

        activator = other
        fire()
    }

    function buttonUse(activator, caller, useType, value) {
        root.activator = activator
        fire()
    }

    function buttonKilled(attacker) {
        activator = attacker
        health = maxHealth
        takedamage = damageNo
        fire()
    }

    function fire() {
        if (__state === "UP" || __state === "DOWN")
            return
        if (__state === "TOP" && !((spawnflags & buttonToggle) && wait >= 0))
            return

        pressSound.play()
        if (!masterOpen(activator)) {
            lockSound.play()
            return
        }
        unlockSound.play()

        if (__state === "BOTTOM")
            goUp()
        else
            goDown()
    }

    function moveTo(dest, func) {
        if (dest.fuzzyEquals(root.position)) {
            func()
            return
        }

        mover.calcMove(dest, speed, func)
    }

    function resume(state) {
        if (__state === "UP") {
            goUp()
        } else if (__state === "DOWN") {
            goDown()
        } else if (__state === "TOP" && state.wait >= 0) {
            th.think = goDown
            th.nextthink = ltime + state.wait
        }
    }

    function goUp() {
        __state = "UP"
        moveTo(pos2, hitTop)
    }

    function goDown() {
        __state = "DOWN"
        th.frame = 0
        moveTo(pos1, hitBottom)
    }

    function hitTop() {
        __state = "TOP"
        th.frame = 1
        if (maxHealth)
            takedamage = damageYes

        useTargets()

        if ((spawnflags & buttonToggle) || wait < 0)
            return

        if (wait === 0) {
            goDown()
            return
        }

        th.think = goDown
        th.nextthink = ltime + wait
    }

    function hitBottom() {
        __state = "BOTTOM"
        if (maxHealth)
            takedamage = damageYes

        if (spawnflags & buttonToggle)
            useTargets()
        else
            useMultisources()
    }

    function useMultisources() {
        if (!target)
            return

        const targets = world.find("targetname", target)
        for (let i = 0; i < targets.length; ++i) {
            const targ = targets[i]
            if (targ.classname === "multisource" && targ.use)
                targ.use(activator, root, useToggle, 0)
        }
    }
}
