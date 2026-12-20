// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

BaseDoor {
    id: root

    property real speed: 1
    property real lip: 0
    property real wait: 0
    property real dmg: 0
    property real damageFinished: 0
    property string netname: ""
    property int movesnd: 0
    property int stopsnd: 0
    property int lockedSound: 0
    property int unlockedSound: 0

    classname: "func_door"
    solid: !(spawnflags & doorNotSolid)
    caps: (spawnflags & doorNoTouch) ? capPress : 0

    touch: targetname ? lockedTouch : doorTouch
    use: doorUse
    blocked: doorBlocked

    Component.onCompleted: {
        const movedirAbs = Qt.vector3d(Math.abs(movedir.x), Math.abs(movedir.y), Math.abs(movedir.z))
        pos1 = root.position
        pos2 = pos1.plus(movedir.times(movedirAbs.dotProduct(size) - lip))

        if (spawnflags & doorStartOpen) {
            root.position = pos2
            pos2 = pos1
            pos1 = root.position
        }

        __state = "BOTTOM"
    }

    Combat {
        id: combat
    }

    DoorSounds {
        id: doorSounds
        door: root
    }

    function doorTouch(other) {
        if (!other.canOpenDoors || (spawnflags & doorNoTouch))
            return
        if (other.classname !== "player" && (spawnflags & doorNoMonsters))
            return

        press(other)
    }

    function lockedTouch(other) {
        if (other.classname === "player")
            doorSounds.locked()
    }

    function doorUse(other) {
        if (press(other))
            doorSounds.unlocked()
    }

    function press(other) {
        activator = other

        if (__state === "BOTTOM" && !masterOpen(activator)) {
            doorSounds.locked()
            return false
        }
        if (__state === "BOTTOM") {
            goUp()
            return true
        }
        if (__state === "TOP" && (spawnflags & doorToggle))
            goDown()
        return false
    }

    function doorBlocked(other) {
        if (dmg > 0 && other && time >= damageFinished) {
            combat.t_damage(other, root, root, dmg, "crush")
            if (wait < 0)
                damageFinished = time + 0.1
        }

        if (wait >= 0) {
            if (__state === "DOWN")
                goUp()
            else
                goDown()
        }

        if (!targetname)
            return

        for (const door of world.find("targetname", targetname)) {
            if (door === root)
                continue
            if (!(door instanceof Door) && !(door instanceof RotatingDoor))
                continue
            if (door.wait < 0)
                continue

            if (door.velocity.fuzzyEquals(velocity, 0) && door.avelocity.fuzzyEquals(velocity, 0)) {
                if (door instanceof RotatingDoor) {
                    door.eulerRotation = root.eulerRotation
                    door.avelocity = Qt.vector3d(0, 0, 0)
                } else {
                    door.position = root.position
                    door.velocity = Qt.vector3d(0, 0, 0)
                }
            }
            if (door.__state === "DOWN")
                door.goUp()
            else
                door.goDown()
        }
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
        doorSounds.move()
        mover.calcMove(pos2, speed, hitTop)
    }

    function goDown() {
        __state = "DOWN"
        doorSounds.move()
        mover.calcMove(pos1, speed, hitBottom)
    }

    function hitTop() {
        __state = "TOP"
        doorSounds.stop()

        useTargets()
        if (netname && (spawnflags & doorStartOpen))
            useTarget(netname)

        if ((spawnflags & doorToggle) || wait <= 0)
            return

        th.think = goDown
        th.nextthink = ltime + wait
    }

    function hitBottom() {
        __state = "BOTTOM"
        doorSounds.stop()

        useTargets()
        if (netname && !(spawnflags & doorStartOpen))
            useTarget(netname)
    }
}
