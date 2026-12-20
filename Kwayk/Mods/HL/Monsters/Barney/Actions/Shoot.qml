// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Attack {
    id: root

    readonly property int eventShot: 3

    property bool firing: false
    property real holdFinished: 0
    property vector3d seenAt
    property real readyFinished: 0

    signal enemyKilled(var enemy)

    name: "shoot"

    onSequenceEvent: (event, options) => {
        if (event === root.eventShot)
            root.fire()
        else if (event === 5001)
            flash.show(root.muzzle(), parseInt(options))
    }

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            if (root.firing)
                root.hold()
        }
    }

    Combat {
        id: combat
    }

    MuzzleFlash {
        id: flash
        parent: world
    }

    Sound {
        id: attackSound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../../Assets/sounds/barney/ba_attack2.wav")
    }

    function playAnimation(params) {
        mode = "LOOP"
        readyFinished = 0
        hold()
    }

    function hold() {
        firing = false
        holdFinished = time + 0.2
        monster.animate("shootgun", "FIRST_FRAME")
    }

    function update(dt) {
        if (!(target?.health > 0)) {
            finish()
            return
        }
        if (!canShoot()) {
            if (time >= readyFinished)
                finish()
            else
                monster.idealYaw = monster.yawTo(seenAt)
            return
        }
        seenAt = target.position.times(1)
        readyFinished = time + 3
        turnToTarget()
        if (firing || time < holdFinished)
            return
        if (Math.abs(M.angleDistance(monster.yawTo(target.position), monster.eulerRotation.y)) > 5)
            return
        firing = true
        monster.animate(pickSequence(), "ONCE")
    }

    function canShoot() {
        if (!(target?.health > 0) || target.position.minus(monster.position).length() >= range)
            return false
        const eyes = monster.position.plus(monster.view_ofs)
        const delta = target.position.plus(target.view_ofs).minus(eyes)
        return physicsSystem.castRay(eyes, delta, Layers.World, [monster.body]).fraction >= 1
    }

    function fire() {
        if (!target)
            return
        const enemy = target
        const alive = enemy.health > 0
        const gun = muzzle()
        const dir = enemy.aimPoint().minus(gun)
        combat.fireBullets(gun, dir, 0.02, 81.92, 5, monster)
        attackSound.play()
        if (alive && enemy.health <= 0)
            enemyKilled(enemy)
    }
}
