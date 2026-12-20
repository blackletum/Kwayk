// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Combat {
    id: root

    property var studio: null
    readonly property var model: studio ? studio.model : null

    property alias sequences: animator.sequences
    property alias bodyParts: animator.bodyParts
    property alias weaponanim: animator.sequence
    property alias animTime: animator.animTime
    property real pauseFinished: 0
    property real attackFinished: 0
    property bool canHolster: true
    property int item: 0
    property int priority: 0

    property bool hasAmmo: true
    property string ammoType: ""
    property string ammo2Type: ""
    property string clipName: ""
    readonly property int ammo: ammoType ? player[ammoType] : 0
    property int maxAmmo: 0
    readonly property int ammo2: ammo2Type ? player[ammo2Type] : 0
    property int maxAmmo2: 0
    readonly property int clip: clipName ? player[clipName] : -1
    property int clipSize: 0
    property rect ammoIcon: Qt.rect(0, 0, 0, 0)
    property int ammoIconBottom: 24
    property rect ammo2Icon: Qt.rect(0, 0, 0, 0)
    property int ammo2IconBottom: 24

    property real lastFrame: 0
    property real idleTime: 0
    property real range: 81.92
    property real damage: 8
    property real loudness: 0
    property rect crosshair: Qt.rect(24, 0, 24, 24)
    property rect zoomCrosshair: Qt.rect(0, 0, 0, 0)
    property string weaponSprite: ""
    property string weaponSelectedSprite: ""
    property rect weaponRect: Qt.rect(0, 0, 170, 45)

    property bool emptySoundPlayed: false

    readonly property alias th: th

    Think {
        id: th
        running: root.visible
    }

    StudioAnimator {
        id: animator
        model: root.studio
        running: root.visible
        blendSequences: false
    }

    Binding {
        target: root.model
        property: "castsShadows"
        value: false
    }

    Binding {
        target: root.studio
        property: "visible"
        value: root.visible
    }

    Connections {
        target: world
        enabled: root.visible
        function onPhysics() {
            root.sequenceEvents()
        }
    }

    MuzzleFlash {
        id: muzzleFlash
        parent: world
    }

    Sound {
        id: cock357Sound
        ent: player
        channel: Defs.chanWeapon
        volume: 0.8
        length: 0.2
        source: Qt.resolvedUrl("Assets/sounds/weapons/357_cock1.wav")
    }

    Component {
        id: shellComponent

        Shell {
            hull: Qt.resolvedUrl("Assets/models/shell/meshes/studio_0_mesh.mesh")

            Assets.Shell {}
        }
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return
        if (time >= attackFinished && playerController.button0)
            attack()
    }

    function update() {
    }

    function nextAttack(pause, held = playerController.button0) {
        let due = time
        if (held) {
            if (attackFinished > time - frameTime)
                due = attackFinished
        }

        attackFinished = due + pause
        if (attackFinished < time)
            attackFinished = time + pause
    }

    function playEmptySound() {
        if (emptySoundPlayed)
            return
        emptySoundPlayed = true
        cock357Sound.play()
    }

    function play(anim) {
        animTime = time
        weaponanim = anim
        animator.loop = !!sequences[anim].loop
        animator.play(anim)
        lastFrame = -0.001
    }

    function animationParms() {
        return { anim: weaponanim, elapsed: time - animTime, idleLeft: idleTime - time, own: ownAnimationParms() }
    }

    function ownAnimationParms() {
        return null
    }

    function continueOwnAnimation(parms) {
    }

    function continueAnimation(parms) {
        continueOwnAnimation(parms.own)
        const seq = sequences[parms.anim]
        if (!seq)
            return

        animTime = time - parms.elapsed
        weaponanim = parms.anim
        animator.loop = !!seq.loop
        animator.play(parms.anim)
        lastFrame = parms.elapsed * seq.fps
        idleTime = time + parms.idleLeft
    }

    function sequenceEvents() {
        const seq = sequences[weaponanim]
        if (!seq)
            return

        const frame = (time - animTime) * seq.fps
        for (const ev of seq.events ?? []) {
            if (ev.frame > lastFrame && ev.frame <= frame)
                sequenceEvent(ev.event, ev.options)
        }
        lastFrame = frame
    }

    function sequenceEvent(event, options) {
        if (event === 5001)
            muzzleFlash.show(studio.muzzle.scenePosition, parseInt(options))
    }

    function shoot(spread) {
        clearMultiDamage()
        bullet(spreadDirection(player.forward, player.right, player.up, spread))
        applyMultiDamage(player)
    }

    function bullet(dir) {
        const trace = fireBullet(player.position.plus(player.view_ofs), dir, range, damage, player)
        hitSound(trace, dir)
    }

    function hitSound(trace, dir) {
        materialSound(trace, dir)
    }

    function ejectShell(ahead = 0.2, aside = 0.04, component = shellComponent) {
        const eyes = player.position.plus(player.view_ofs)
        const pos = eyes.plus(player.forward.times(ahead)).plus(player.right.times(aside)).plus(player.up.times(-0.12))

        const right = player.right.times(0.5 + Math.random() * 0.2)
        const up = player.up.times(1 + Math.random() * 0.5)
        const forward = player.forward.times(0.25)
        const velocity = player.velocity.plus(right).plus(up).plus(forward)

        const pitch = (Math.random() * 1024 - 512) * Math.PI / 180
        const yaw = (Math.random() * 510 - 255) * Math.PI / 180
        const roll = (Math.random() * 510 - 255) * Math.PI / 180
        const angularVelocity = player.right.times(pitch).plus(player.up.times(yaw)).plus(player.forward.times(roll))

        const shell = component.createObject(world, {
            position: pos,
            eulerRotation: Qt.vector3d(0, player.eulerRotation.y, 0),
            velocity,
            angularVelocity
        })
        shell.release.connect(() => shell.destroy())
    }

    function draw() {
    }

    function holster() {
    }

    function attack() {
    }
}
