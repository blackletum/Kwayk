// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    property string crouchShot: ""
    property string standShot: ""
    property int clip: 0
    property int ammo: clip
    property int pellets: 1
    property real spread: 0
    property real bulletRange: 0
    property real damage: 0
    property real tracerChance: 0
    property Component shell: null
    property bool crouch: true
    property bool keepFiring: false
    property int cyclesLeft: 0
    property int shotsLeft: 0

    signal shotFired(int event)

    name: "burst"
    needsLineOfFire: true

    onSequenceEvent: (event, options) => {
        if (event === 5001) {
            flashMuzzle(options)
        } else if (isShot(event) && ammo > 0 && shotsLeft > 0) {
            volley()
            shotFired(event)
        }
    }

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            root.cyclesLeft -= 1
            if (root.cyclesLeft <= 0 || root.ammo <= 0)
                root.finish()
        }
    }

    Combat {
        id: combat
    }

    MuzzleFlash {
        id: flash
        parent: world
    }

    function isShot(event) {
        return event >= 4 && event <= 6
    }

    function tooNear(enemy) {
        return enemy !== player && distanceTo(enemy) < minRange
    }

    function mayAttack(enemy) {
        return ammo > 0
    }

    function playAnimation(params) {
        keepFiring = params.keepFiring ?? false
        cyclesLeft = params.cycles ?? 4
        if (!keepFiring && Math.random() < 0.1)
            crouch = Math.random() < 0.5
        mode = "LOOP"
        const name = crouch ? crouchShot : standShot
        const seq = monster.sequences[monster.findSequence(name)]
        shotsLeft = cyclesLeft * (seq.events ?? []).filter(ev => isShot(ev.event)).length
        monster.animate(name, "LOOP")
        turnToTarget()
    }

    function update(dt) {
        if (!(target?.health > 0)) {
            finish()
            return
        }
        turnToTarget()
        if (!keepFiring && !lineOfFire(target))
            finish()
    }

    function volley() {
        shotsLeft -= 1
        shoot(target)
    }

    function shoot(target) {
        ammo -= 1
        const gun = muzzle()
        const dir = target.aimPoint().minus(gun)
        combat.fireBullets(gun, dir, spread, bulletRange, damage, monster, pellets, tracerChance)
        combat.ejectShell(monster, gun, shell)
    }

    // empty options are 0, as atoi makes them in HL
    function flashMuzzle(options) {
        flash.show(muzzle(), parseInt(options) || 0)
    }
}
