// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

// as in HL of 2023
Weapon {
    id: root

    readonly property int satchelIdle: 0
    readonly property int satchelFidget: 1
    readonly property int satchelDraw: 2
    readonly property int satchelDrop: 3

    readonly property int radioIdle: 0
    readonly property int radioFidget: 1
    readonly property int radioDraw: 2
    readonly property int radioFire: 3
    readonly property int radioHolster: 4

    property var satchels: []
    readonly property bool hasSatchels: satchels.length > 0 || game.satchels > 0
    property bool radio: false
    property bool detonating: false
    property real detonateFinished: 0
    property real secondaryFinished: 0

    readonly property var satchelSequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 5000, fps: 20, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget1", index: 1, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw", index: 2, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "drop", index: 3, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) }
    ]

    readonly property var radioSequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2667, fps: 30, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget1", index: 1, startFrame: 0, endFrame: 3667, fps: 30, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw", index: 2, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire", index: 3, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster", index: 4, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) }
    ]

    item: Defs.itSatchel
    priority: -1
    weaponSprite: "640hud3.png"
    weaponSelectedSprite: "640hud6.png"
    weaponRect: Qt.rect(0, 45, 170, 45)
    hasAmmo: player.satchelAmmo > 0 || hasSatchels
    ammoType: "satchelAmmo"
    maxAmmo: 5
    ammoIcon: Qt.rect(72, 96, 24, 24)
    ammoIconBottom: 23

    studio: radio ? vRadio : vSatchel

    sequences: radio ? radioSequences : satchelSequences

    Assets.V_satchel {
        id: vSatchel
        visible: !root.radio
    }

    Assets.V_satchel_radio {
        id: vRadio
        visible: root.radio
    }

    Component {
        id: satchelComponent
        SatchelCharge {}
    }

    function draw() {
        radio = hasSatchels
        play(radio ? radioDraw : satchelDraw)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        secondaryFinished = pauseFinished
        idleTime = time + 2
        detonating = false
    }

    function ownAnimationParms() {
        return { radio }
    }

    function continueOwnAnimation(parms) {
        radio = parms?.radio ?? false
    }

    function holster() {
        play(radio ? radioHolster : satchelDrop)
        detonating = false
        if (!hasAmmo)
            player.items &= ~Defs.itSatchel
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return

        const primary = playerController.button0
        const secondary = playerController.button1
        if (detonating) {
            if (time < detonateFinished || primary || secondary)
                return
            detonating = false
            idleTime = time + 10 + Math.random() * 5
            if (!hasSatchels)
                takeSatchel()
            return
        }

        if (radio && !hasSatchels) {
            takeSatchel()
            return
        }

        if (secondary) {
            if (radio && time >= secondaryFinished)
                detonate()
            return
        }
        if (primary) {
            if (time >= attackFinished && player.satchelAmmo > 0)
                attack()
            return
        }
        idle()
    }

    function takeSatchel() {
        if (player.satchelAmmo === 0) {
            player.changeSpentWeapon()
            return
        }
        radio = false
        play(satchelDraw)
        attackFinished = time + 0.5
        secondaryFinished = attackFinished
    }

    function attack() {
        const satchel = satchelComponent.createObject(world, {
            position: player.position.plus(player.center),
            velocity: player.forward.times(2.74).plus(player.velocity),
            owner: player
        })
        keep(satchel)
        --player.satchelAmmo

        radio = true
        play(radioDraw)
        nextAttack(1)
        secondaryFinished = time + 0.5
        idleTime = time + 10 + Math.random() * 5
    }

    function detonate() {
        play(radioFire)
        const center = player.position.plus(player.center)
        for (const satchel of satchels) {
            if (satchel.position.minus(center).length() < 40.96)
                satchel.explode(satchel.trace())
        }
        satchels = satchels.filter(satchel => !satchel.exploded)
        game.detonateSatchels()
        detonating = true
        detonateFinished = time + 0.5
    }

    function keep(satchel) {
        satchel.release.connect(() => {
            forget(satchel)
            satchel.destroy()
        })
        satchels = satchels.concat([satchel])
    }

    function forget(satchel) {
        satchels = satchels.filter(next => next !== satchel)
    }

    function removeSatchels() {
        for (const satchel of satchels)
            satchel.subRemove()
        satchels = []
        game.detonateSatchels()
    }

    function idle() {
        if (time < idleTime)
            return
        play(radio ? radioFidget : satchelFidget)
        idleTime = time + 10 + Math.random() * 5
    }
}
