// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int buttonNotSolid: 1
    readonly property int buttonReverse: 2
    readonly property int buttonToggle: 32
    readonly property int buttonRoll: 64
    readonly property int buttonPitch: 128
    readonly property int buttonTouch: 256

    property real speed: 40
    property real distance: 0
    property real wait: 1
    property int sounds: 0
    property real maxHealth: 0

    classname: "func_rot_button"
    solid: !(spawnflags & buttonNotSolid)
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

    Component.onCompleted: {
        if (!speed)
            speed = 40
        if (!wait)
            wait = 1

        if (spawnflags & buttonTouch)
            touch = playerTouch

        if (health) {
            maxHealth = health
            takedamage = damageYes
        }

        axis = (spawnflags & buttonRoll) ? Qt.vector3d(0, 0, -1)
             : (spawnflags & buttonPitch) ? Qt.vector3d(-1, 0, 0)
             : Qt.vector3d(0, 1, 0)
        pos1 = root.eulerRotation
        pos2 = pos1.plus(axis.times((spawnflags & buttonReverse) ? -distance : distance))

        __state = "BOTTOM"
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
        if (!masterOpen(activator))
            return

        if (__state === "BOTTOM")
            goUp()
        else
            goDown()
    }

    function goUp() {
        __state = "UP"
        mover.calcAngle(pos2, speed, hitTop)
    }

    function goDown() {
        __state = "DOWN"
        th.frame = 0
        mover.calcAngle(pos1, speed, hitBottom)
    }

    function hitTop() {
        __state = "TOP"
        th.frame = 1
        if (maxHealth)
            takedamage = damageYes

        useTargets()

        if ((spawnflags & buttonToggle) || wait < 0)
            return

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

        for (const targ of world.find("targetname", target)) {
            if (targ.classname === "multisource" && targ.use)
                targ.use(activator, root, useToggle, 0)
        }
    }
}
