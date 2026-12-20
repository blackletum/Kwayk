// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../js/helpers.js" as Helpers

Weapon {
    id: root

    readonly property int gaussIdle: 0
    readonly property int gaussIdle2: 1
    readonly property int gaussFidget: 2
    readonly property int gaussSpinUp: 3
    readonly property int gaussSpin: 4
    readonly property int gaussFire: 5
    readonly property int gaussFire2: 6
    readonly property int gaussHolster: 7
    readonly property int gaussDraw: 8

    readonly property int chargeNone: 0
    readonly property int chargeSpinUp: 1
    readonly property int chargeOn: 2
    readonly property real chargeLoudness: 2.56

    property int chargeState: chargeNone
    property real chargeStart: 0
    property real nextAmmo: 0

    item: Defs.itGauss
    priority: 4
    loudness: 4.5
    crosshair: Qt.rect(48, 48, 24, 24)
    weaponSprite: "640hud2.png"
    weaponSelectedSprite: "640hud5.png"
    weaponRect: Qt.rect(0, 90, 170, 45)
    hasAmmo: player.egonAmmo > 0
    ammoType: "egonAmmo"
    maxAmmo: 100
    ammoIcon: Qt.rect(0, 96, 24, 24)
    ammoIconBottom: 19

    studio: vGauss

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 4000, fps: 15, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 4000, fps: 15, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget", index: 2, startFrame: 0, endFrame: 3000, fps: 30, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "spinup", index: 3, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "spin", index: 4, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fire", index: 5, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire2", index: 6, startFrame: 0, endFrame: 1333, fps: 30, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster", index: 7, startFrame: 0, endFrame: 667, fps: 45, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw", index: 8, startFrame: 0, endFrame: 583, fps: 60, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0) }
    ]

    Assets.V_gauss {
        id: vGauss
    }

    Sound {
        id: pulsemachineSound
        ent: player
        channel: Defs.chanWeapon
        loops: -1
        source: Qt.resolvedUrl("../Assets/sounds/ambience/pulsemachine.wav")
    }

    Sound {
        id: gauss2Sound
        ent: player
        channel: Defs.chanWeapon
        length: 1.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/gauss2.wav")
    }

    Sound {
        id: electro4Sound
        ent: player
        length: 0.9
        source: Qt.resolvedUrl("../Assets/sounds/weapons/electro4.wav")
    }

    Sound {
        id: electro5Sound
        ent: player
        length: 0.7
        source: Qt.resolvedUrl("../Assets/sounds/weapons/electro5.wav")
    }

    Sound {
        id: electro6Sound
        ent: player
        length: 0.7
        source: Qt.resolvedUrl("../Assets/sounds/weapons/electro6.wav")
    }

    Component {
        id: segmentComponent

        BeamPoints {
            id: segment

            property real die: 0

            sprite: Qt.resolvedUrl("../Assets/sprites/smoke.png")
            frameCount: 5

            Connections {
                target: world
                function onPhysics() {
                    if (time >= segment.die) {
                        segment.destroy()
                        return
                    }
                    if (segment.startNode)
                        segment.rebuild()
                }
            }
        }
    }

    Fade {
        id: overheatFade
        spawnflags: fadeFrom
        rendercolor: Qt.rgba(1, 128 / 255, 0, 1)
        renderamt: 128
        holdtime: 0.5
        duration: 2
    }

    function draw() {
        play(gaussDraw)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1
    }

    function holster() {
        chargeState = chargeNone
        pulsemachineSound.stop()
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return

        if (playerController.button1 && time >= attackFinished) {
            secondaryAttack()
            return
        }

        if (playerController.button0 && time >= attackFinished) {
            primaryAttack()
            return
        }

        if (playerController.button0 || playerController.button1)
            return

        if (chargeState !== chargeNone) {
            if (time < idleTime)
                return
            chargedShot()
            idleTime = time + 2
            return
        }

        idle()
    }

    function primaryAttack() {
        if (player.waterlevel === 3) {
            playEmptySound()
            nextAttack(0.15)
            return
        }
        if (player.egonAmmo < 2) {
            playEmptySound()
            pauseFinished = time + 0.5
            return
        }

        player.egonAmmo -= 2
        chargeState = chargeNone
        fire(20, true)
        pauseFinished = time + 0.2
        idleTime = time + 1
    }

    function secondaryAttack() {
        if (player.waterlevel === 3) {
            if (chargeState !== chargeNone) {
                chargeState = chargeNone
                play(gaussIdle)
                pulsemachineSound.stop()
                electro4Sound.play()
            } else {
                playEmptySound()
            }
            nextAttack(0.5, playerController.button1)
            return
        }

        if (chargeState === chargeNone) {
            if (player.egonAmmo <= 0) {
                playEmptySound()
                pauseFinished = time + 0.5
                return
            }
            player.egonAmmo -= 1
            play(gaussSpinUp)
            pulsemachineSound.play()
            chargeState = chargeSpinUp
            chargeStart = time
            idleTime = time + 0.5
            return
        }

        if (chargeState === chargeSpinUp) {
            if (time < idleTime)
                return
            play(gaussSpin)
            chargeState = chargeOn
            nextAmmo = time
        }

        player.makeNoise(chargeLoudness)

        if (time >= nextAmmo && time - chargeStart < 4) {
            player.egonAmmo -= 1
            nextAmmo += 0.3
        }

        if (player.egonAmmo <= 0) {
            chargedShot()
            pauseFinished = time + 1
            idleTime = time + 1
            return
        }

        if (time - chargeStart > 10) {
            chargeState = chargeNone
            play(gaussIdle)
            pauseFinished = time + 1
            idleTime = time + 1
            overheatFade.start()
            pulsemachineSound.stop()
            electro4Sound.play()
            electro6Sound.play()
        }
    }

    function chargedShot() {
        const energy = Math.min(200 * (time - chargeStart) / 4, 200)
        chargeState = chargeNone
        fire(energy, false)

        const push = player.forward.times(energy * 0.05)
        player.velocity = player.velocity.minus(Qt.vector3d(push.x, 0, push.z))
    }

    function fire(energy, fast) {
        play(gaussFire2)
        gauss2Sound.volume = 0.55 + 0.45 * (energy - 20) / 180
        gauss2Sound.play()
        if (Math.random() < 0.75)
            th.next(crackle, M.random(0.3, 0.8))
        player.punchAxis(0, -2)
        beam(energy, fast)
        player.makeNoise(loudness)
    }

    // made here: they outlive the shot
    function crackle() {
        const sound = Helpers.randomItem([electro4Sound, electro5Sound, electro6Sound])
        sound.volume = M.random(0.7, 0.8)
        sound.play()
    }

    Component {
        id: gaussGlowComponent
        GaussGlow {}
    }

    Component {
        id: gaussBallComponent
        GaussBall {}
    }

    function gaussGlow(pos, scale, brightness, life, body) {
        gaussGlowComponent.createObject(body ?? world, { // TODO: Need check
            position: pos,
            width: 0.64 * scale,
            height: 0.64 * scale,
            brightness,
            life
        })
    }

    function gaussBalls(pos, dir, count, speed, spread, life) {
        for (let i = 0; i < count; ++i) {
            const aside = Qt.vector3d(Math.random() * 2 - 1, Math.random() * 2 - 1, Math.random() * 2 - 1)
            const velocity = dir.times(speed).plus(aside.times(spread))
            const ball = gaussBallComponent.createObject(world, { position: pos, velocity, life })
            ball.release.connect(() => ball.destroy())
        }
    }

    function beam(energy, fast) {
        let start = player.position.plus(player.view_ofs)
        let dir = player.forward
        let passed = []
        let hits = null
        let index = 0
        let lineEnd

        for (let segments = 0; energy > 10 && segments < 10; ++segments) {
            if (!hits) {
                lineEnd = start.plus(dir.times(range))
                hits = physicsSystem.collectRay(start, dir.times(range), Layers.Shot, [player.hitbox], 64, true)
                index = 0
            }
            while (index < hits.length) {
                const hit = hits[index]
                if (!passed.includes(hit.body.userData) && hit.normal.dotProduct(dir) <= 0)
                    break
                ++index
            }
            const trace = hits[index++]
            const end = trace ? trace.position : lineEnd
            drawSegment(start, end, segments === 0, energy, fast)
            if (!trace)
                return

            if (!isWall(trace)) {
                if (trace.body.userData?.takedamage)
                    beamHit(trace, start, dir, energy)
                passed.push(trace.body.userData)
                start = trace.position
                continue
            }

            pushableHit(trace, dir, energy)
            if (trace.body.userData?.takedamage)
                beamHit(trace, start, dir, energy)

            const n = -trace.normal.dotProduct(dir)
            if (n < 0.5) {
                dir = dir.plus(trace.normal.times(2 * n))
                start = trace.position.plus(dir.times(0.08))
                gaussGlow(trace.position, 0.2, energy * n / 255, energy * n * 0.05, trace.body)
                gaussBalls(trace.position, trace.normal, 3, 1, 0.5, 0.1)
                beamBlast(trace.position, energy * n)
                energy *= n > 0 ? 1 - n : 0.9
                hits = null
                passed = []
                continue
            }

            particles.bulletImpact(trace.position)
            decals.spawnShot(trace.position, trace.normal, trace.body.userData)
            gaussGlow(trace.position, 1, energy / 255, 6,  trace.body)
            if (fast) {
                gaussGlow(trace.position, 0.2, 200 / 255, 0.3,  trace.body)
                gaussBalls(trace.position, trace.normal, 8, 2, 0.5, 0.6)
                return
            }

            let out = null
            while (index < hits.length) {
                const hit = hits[index++]
                if (!isWall(hit))
                    continue
                if (hit.normal.dotProduct(dir) <= 0)
                    continue
                out = hit
                break
            }
            if (!out)
                return
            const exit = out.position

            const thickness = exit.minus(trace.position).length()
            if (thickness * 100 >= energy)
                return
            energy -= thickness > 0 ? thickness * 100 : 1

            const backward = dir.times(-1)
            gaussBalls(trace.position, backward, 3, 1, 0.5, 0.1)
            particles.bulletImpact(exit)
            decals.spawnShot(exit, out.normal, out.body.userData)
            gaussGlow(exit, 0.1, energy / 255, 6, out.body)
            gaussBalls(exit, backward, Math.floor(energy * 0.3), 0.4, 0.99, 0.1)
            beamBlast(exit.plus(dir.times(0.08)), energy)
            start = exit
        }
    }

    function isWall(trace) {
        const layer = trace.body.objectLayer
        return layer === Layers.Solid || layer === Layers.Pushable || layer === Layers.Vehicle
    }

    function beamHit(trace, start, dir, energy) {
        const target = trace.body.userData
        if (target.dead) {
            spawnBlood(trace.position, energy, target.yellowBlood, target.bloodScale)
            traceBleed(trace.position, dir, energy, target.yellowBlood)
            target.ragdoll.throwBody(start, energy)
            return
        }

        const taken = hitPart(trace, dir, energy)
        t_damage(target, player, player, taken, "bullet")
        if (target.dead && target.ragdoll?.mapped)
            target.ragdoll.throwBody(start, taken)
    }

    function beamBlast(org, power) {
        t_radiusDamage({ position: org }, player, power, power * 0.025)
    }

    function drawSegment(start, end, first, energy, fast) {
        segmentComponent.createObject(world, {
            startPos: start,
            startNode: first ? vGauss.muzzle : null,
            endPos: end,
            die: time + 0.1,
            beamWidth: fast ? 0.01 : 0.025,
            beamColor: fast ? Qt.rgba(1, 128 / 255, 0, 1) : "white",
            brightness: fast ? 128 / 255 : energy / 255
        })
    }

    function idle() {
        if (time < idleTime)
            return

        const r = Math.random()
        if (r <= 0.5) {
            play(gaussIdle)
            idleTime = time + 10 + Math.random() * 5
        } else if (r <= 0.75) {
            play(gaussIdle2)
            idleTime = time + 10 + Math.random() * 5
        } else {
            play(gaussFidget)
            idleTime = time + 3
        }
    }
}
