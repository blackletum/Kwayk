// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int platToggle: 1

    property real speed: 0
    property real height: 0
    property var trigger: null
    property int movesnd: 0
    property int stopsnd: 0
    property real volume: 0

    readonly property real loudness: volume > 0 ? Math.min(volume / 10, 1) : 0.85

    classname: "func_plat"
    use: (spawnflags & platToggle) ? toggleUse : targetname ? firstUse : null
    blocked: platBlocked

    Combat {
        id: combat
    }

    Sound {
        id: moveSound
        ent: root
        attenuationType: Defs.attnNorm
        volume: root.loudness
        loops: -1
        preload: true
        source: root.platMoveSound(root.movesnd)
    }

    Sound {
        id: stopSound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: root.loudness
        length: 2.2
        source: root.platStopSound(root.stopsnd)
    }

    Component {
        id: triggerComponent

        Trigger {
            id: trig

            body: sensor

            Body {
                id: sensor
                shape: BoxShape {
                    extents: trig.size
                }
                isSensor: true
                objectLayer: Layers.Sensor
                motionType: Body.Static
                activation: Body.DontActivate
            }
        }
    }

    Component.onCompleted: {
        if (!speed)
            speed = 1.5

        pos1 = root.position
        pos2 = pos1.minus(Qt.vector3d(0, height ? height : size.y - 0.08, 0))

        if (!(spawnflags & platToggle))
            spawnInsideTrigger()

        if (targetname) {
            __state = "POS1"
            return
        }

        root.position = pos2
        __state = "POS2"
    }

    function saveOwnState() {
        return Object.assign(pusherState(), { used: !!targetname && !(spawnflags & platToggle) && !use })
    }

    function resume(state) {
        if (state.used)
            use = null
        if (__state === "TO_POS1") {
            goToPos1()
        } else if (__state === "TO_POS2") {
            goToPos2()
        } else if (__state === "POS1" && state.wait >= 0) {
            th.think = goToPos2
            th.nextthink = ltime + state.wait
        }
    }

    function spawnInsideTrigger() {
        const tmins = absmin.plus(Qt.vector3d(0.25, 0, 0.25))
        const tmaxs = absmax.minus(Qt.vector3d(0.25, -0.08, 0.25))
        tmins.y = tmaxs.y - (pos1.y - pos2.y + 0.08)

        if (size.x <= 0.50) {
            tmins.x = (absmin.x + absmax.x) / 2
            tmaxs.x = tmins.x + 0.01
        }

        if (size.z <= 0.50) {
            tmins.z = (absmin.z + absmax.z) / 2
            tmaxs.z = tmins.z + 0.01
        }

        const pos = tmaxs.plus(tmins).times(0.5)
        trigger = triggerComponent.createObject(world, {
            position: pos,
            mins: tmins.minus(pos),
            maxs: tmaxs.minus(pos)
        })
        trigger.touch = centerTouch
    }

    function centerTouch(other) {
        if (other.classname !== "player")
            return

        if (other.health <= 0)
            return

        if (__state === "POS2") {
            goToPos1()
            return
        }

        if (__state === "POS1" && !use)
            th.nextthink = ltime + 1
    }

    function firstUse(other, caller, useType, value) {
        use = null
        goToPos2()
    }

    function toggleUse(other, caller, useType, value) {
        if (__state === "POS1") {
            if (useType === useOn)
                return
            goToPos2()
            return
        }

        if (__state === "POS2") {
            if (useType === useOff)
                return
            goToPos1()
        }
    }

    function platBlocked(other) {
        if (other)
            combat.t_damage(other, root, root, 1, "crush")
        if (__state === "TO_POS1")
            goToPos2()
        else if (__state === "TO_POS2")
            goToPos1()
    }

    function goToPos1() {
        __state = "TO_POS1"
        moveSound.play()
        moveTo(pos1, hitPos1)
    }

    function goToPos2() {
        __state = "TO_POS2"
        moveSound.play()
        moveTo(pos2, hitPos2)
    }

    function hitPos1() {
        __state = "POS1"
        moveSound.stop()
        stopSound.play()

        if (spawnflags & platToggle)
            return

        th.think = goToPos2
        th.nextthink = ltime + 3
    }

    function hitPos2() {
        __state = "POS2"
        moveSound.stop()
        stopSound.play()
    }

    function moveTo(dest, done) {
        mover.calcMove(dest, speed, done)
    }
}
