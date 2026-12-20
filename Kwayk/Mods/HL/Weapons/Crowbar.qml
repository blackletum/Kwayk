// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../js/helpers.js" as Helpers

Weapon {
    id: root

    readonly property int crowbarIdle: 0
    readonly property int crowbarDraw: 1
    readonly property int crowbarHolster: 2
    readonly property int crowbarSwing: 3
    readonly property int crowbarMiss1: 4
    readonly property int crowbarMiss2: 5
    readonly property int crowbarHit2: 6
    readonly property int crowbarMiss3: 7
    readonly property int crowbarHit3: 8
    readonly property real fleshLoudness: 1.28

    property int swingCount: 0
    property int hitCount: 0

    item: Defs.itCrowbar
    priority: 0
    loudness: 5.12
    weaponSprite: "640hud1.png"
    weaponSelectedSprite: "640hud4.png"

    studio: vCrowbar

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2692, fps: 13, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw", index: 1, startFrame: 0, endFrame: 500, fps: 24, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster", index: 2, startFrame: 0, endFrame: 500, fps: 24, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "attack1", index: 3, startFrame: 0, endFrame: 455, fps: 22, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "attack1miss", index: 4, startFrame: 0, endFrame: 455, fps: 22, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "attack2", index: 5, startFrame: 0, endFrame: 591, fps: 22, numFrames: 14, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "attack2hit", index: 6, startFrame: 0, endFrame: 591, fps: 22, numFrames: 14, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "attack3", index: 7, startFrame: 0, endFrame: 750, fps: 24, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "attack3hit", index: 8, startFrame: 0, endFrame: 750, fps: 24, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "idle2", index: 9, startFrame: 0, endFrame: 5333, fps: 15, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "idle3", index: 10, startFrame: 0, endFrame: 5333, fps: 15, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), loop: true }
    ]

    Assets.V_crowbar {
        id: vCrowbar
    }

    Sound {
        id: cbarMiss1Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/cbar_miss1.wav")
    }

    Sound {
        id: cbarHitbod1Sound
        ent: player
        channel: Defs.chanItem
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/cbar_hitbod1.wav")
    }

    Sound {
        id: cbarHitbod2Sound
        ent: player
        channel: Defs.chanItem
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/cbar_hitbod2.wav")
    }

    Sound {
        id: cbarHitbod3Sound
        ent: player
        channel: Defs.chanItem
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/cbar_hitbod3.wav")
    }

    Sound {
        id: cbarHit1Sound
        ent: player
        channel: Defs.chanItem
        length: 0.7
        source: Qt.resolvedUrl("../Assets/sounds/weapons/cbar_hit1.wav")
    }

    Sound {
        id: cbarHit2Sound
        ent: player
        channel: Defs.chanItem
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/cbar_hit2.wav")
    }

    BoxShape {
        id: swingShape
        extents: Qt.vector3d(0.32, 0.36, 0.32)
    }

    function draw() {
        play(crowbarDraw)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
    }

    function holster() {
        th.think = null
        th.nextthink = 0
    }

    function attack() {
        const misses = [crowbarMiss1, crowbarMiss2, crowbarMiss3]
        play(misses[swingCount % misses.length])
        swingCount += 1
        cbarMiss1Sound.play()

        const hit = trace()
        if (hit) {
            blow(hit)
            return
        }

        nextAttack(0.5)
        th.think = () => {
            const hit = trace()
            if (hit)
                blow(hit)
        }
        th.nextthink = time + 0.1
    }

    function blow(hit) {
        play(hitCount % 2 === 0 ? crowbarHit2 : crowbarHit3)
        hitCount += 1
        const damage = time - attackFinished >= 1 ? 10 : 5
        nextAttack(0.25)

        pushableHit(hit, player.forward, damage)
        const target = hit.body.userData
        player.makeNoise(target?.bleeds ? fleshLoudness : loudness)
        if (target?.bleeds) {
            Helpers.randomItem([cbarHitbod1Sound, cbarHitbod2Sound, cbarHitbod3Sound]).play()
        } else {
            const material = materialSounds.materialAt(hit, player.forward)
            const volume = materialSounds.crowbarVolume(material)
            const sound = Helpers.randomItem([cbarHit1Sound, cbarHit2Sound])
            sound.volume = volume
            if (volume > 0)
                sound.play()
            materialSounds.play(material, hit.position)
        }
        if (target?.takedamage) {
            let taken = hitPart(hit, player.forward, damage)
            if (target.classname === "monster_barnacle")
                taken = target.health
            const breakable = target.classname === "func_breakable"
            if (breakable)
                taken *= 2
            if (breakable && (target.spawnflags & target.breakCrowbar))
                taken = target.health
            t_damage(target, player, player, taken)
            if (!breakable)
                return
            if (target.removed)
                return
        }

        const layer = hit.body.objectLayer
        if (layer !== Layers.Solid && layer !== Layers.Pushable)
            return
        th.think = () => {
            particles.bulletImpact(hit.position)
            decals.spawnBlow(hit.position, hit.normal, hit.body.userData)
        }
        th.nextthink = time + 0.2
    }

    function trace() {
        const eyes = player.position.plus(player.view_ofs)
        const reach = player.forward.times(0.32)

        const line = physicsSystem.castRay(eyes, reach, Layers.Shot, [player.hitbox])
        if (line.body)
            return line

        const trans = Qt.matrix4x4()
        trans.translate(eyes)
        const results = physicsSystem.castShape(swingShape, trans, reach, Qt.vector3d(0, 0, 0), Layers.Shot, [player.hitbox], 1)
        if (results.length === 0)
            return null

        const box = results[0]
        return { body: box.body2, position: box.contactPointOn2, normal: box.surfaceNormal, material: box.material }
    }
}
