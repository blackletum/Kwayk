// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../../js/helpers.js" as Helpers

Attack {
    id: root

    property real yaw: 0
    property real pitch: 0
    property real aimYaw: 0
    property real aimPitch: 0
    property real burnFinished: 0
    property real hitFinished: 0

    name: "flames"

    Component.onCompleted: pauseFinished = time + 2

    onRunningChanged: {
        if (!running) {
            yaw = 0
            pitch = 0
            garFlameoff1Sound.play()
        }
    }

    Combat {
        id: combat
    }

    BeamPoints {
        id: leftWide
        parent: world
        visible: root.running
        sprite: Qt.resolvedUrl("../../../Assets/sprites/xbeam3.png")
        beamColor: Qt.rgba(255 / 255, 130 / 255, 90 / 255, 1)
        beamWidth: 0.24
        speed: 5
        freq: time * speed
    }

    BeamPoints {
        id: leftNarrow
        parent: world
        visible: root.running
        sprite: Qt.resolvedUrl("../../../Assets/sprites/xbeam3.png")
        beamColor: Qt.rgba(0, 120 / 255, 255 / 255, 1)
        beamWidth: 0.1
        speed: 5
        freq: time * speed
    }

    BeamPoints {
        id: rightWide
        parent: world
        visible: root.running
        sprite: Qt.resolvedUrl("../../../Assets/sprites/xbeam3.png")
        beamColor: Qt.rgba(255 / 255, 130 / 255, 90 / 255, 1)
        beamWidth: 0.24
        speed: 5
        freq: time * speed
    }

    BeamPoints {
        id: rightNarrow
        parent: world
        visible: root.running
        sprite: Qt.resolvedUrl("../../../Assets/sprites/xbeam3.png")
        beamColor: Qt.rgba(0, 120 / 255, 255 / 255, 1)
        beamWidth: 0.1
        speed: 5
        freq: time * speed
    }

    Dlight {
        id: leftLight
        parent: world
        visible: root.running
        color: "white"
    }

    Dlight {
        id: rightLight
        parent: world
        visible: root.running
        color: "white"
    }

    Sound {
        id: garAttack1Sound
        ent: monster
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 4
        source: Qt.resolvedUrl("../../../Assets/sounds/garg/gar_attack1.wav")
    }

    Sound {
        id: garAttack2Sound
        ent: monster
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.9
        source: Qt.resolvedUrl("../../../Assets/sounds/garg/gar_attack2.wav")
    }

    Sound {
        id: garAttack3Sound
        ent: monster
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.3
        source: Qt.resolvedUrl("../../../Assets/sounds/garg/gar_attack3.wav")
    }

    Sound {
        id: garFlameon1Sound
        ent: monster
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../../Assets/sounds/garg/gar_flameon1.wav")
    }

    Sound {
        id: garFlamerun1Sound
        ent: monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        loops: -1
        length: 1.3
        source: Qt.resolvedUrl("../../../Assets/sounds/garg/gar_flamerun1.wav")
    }

    // on the fire's channel, so it cuts it
    Sound {
        id: garFlameoff1Sound
        ent: monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.8
        source: Qt.resolvedUrl("../../../Assets/sounds/garg/gar_flameoff1.wav")
    }

    function playAnimation(params) {
        mode = "LOOP"
        burnFinished = time + 4.5
        pauseFinished = time + 6
        aimYaw = 0
        aimPitch = 0
        monster.idealYaw = monster.yawTo(target.position)
        monster.animate(pickSequence(), "LOOP")
        placeStreams()

        if (Math.random() < 0.3)
            Helpers.randomItem([garAttack1Sound, garAttack2Sound, garAttack3Sound]).play()
        garFlameon1Sound.play()
        garFlamerun1Sound.play()
    }

    function update(dt) {
        if (!(target?.health > 0)) {
            finish()
            return
        }
        if (time >= burnFinished) {
            finish()
            return
        }
        if (distanceTo(target) > 4) {
            finish()
            return
        }
        const targetYaw = monster.yawTo(target.position)
        const off = Math.abs(M.angleDistance(targetYaw, monster.eulerRotation.y))
        if (off > 60) {
            finish()
            return
        }

        if (off > 45 || !monster.facingIdeal())
            monster.idealYaw = targetYaw

        const left = monster.modelItem.leftHand.scenePosition
        const right = monster.modelItem.rightHand.scenePosition
        const hands = left.plus(right).times(0.5)
        const angles = M.vectoangles(center(target).minus(hands))
        const goalYaw = M.bound(-45, M.angleDistance(angles.y, monster.eulerRotation.y), 45)
        const goalPitch = M.bound(-35, angles.x, 35)
        aimYaw += M.bound(-80 * dt, goalYaw - aimYaw, 80 * dt)
        aimPitch += M.bound(-40 * dt, goalPitch - aimPitch, 40 * dt)

        const phase = time * 2 * Math.PI / 0.75
        yaw = aimYaw + 5 * Math.sin(phase)
        pitch = aimPitch + 2 * Math.cos(phase)

        placeStreams()
    }

    function placeStreams() {
        const hitting = time >= hitFinished
        const dir = M.makevectors(Qt.vector3d(pitch, monster.eulerRotation.y + yaw, 0)).forward
        const streams = [
            { hand: monster.modelItem.leftHand, wide: leftWide, narrow: leftNarrow, light: leftLight },
            { hand: monster.modelItem.rightHand, wide: rightWide, narrow: rightNarrow, light: rightLight }
        ]
        for (const stream of streams) {
            const start = stream.hand.scenePosition
            const trace = combat.firstHit(start, dir.times(3.3), monster)
            const end = trace.position
            stream.wide.startPos = start
            stream.wide.endPos = end
            stream.wide.rebuild()
            stream.narrow.startPos = start
            stream.narrow.endPos = start.plus(end.minus(start).times(0.4))
            stream.narrow.rebuild()
            stream.light.position = start
            stream.light.radius = 0.32 + Math.random() * 0.16

            if (hitting)
                combat.t_lineDamage(monster, start, end, 0.7, 5, "fire", monster.side)
            if (hitting && trace.body) {
                particles.sparkEffect(end)
                const layer = trace.body.objectLayer
                if (layer === Layers.Solid || layer === Layers.Pushable)
                    decals.spawnSmallScorch(end, trace.normal)
            }
        }
        if (hitting) {
            hitFinished = time + 0.1
            world.addNoise(monster.position, 3.84, 0.3)
        }
    }
}
