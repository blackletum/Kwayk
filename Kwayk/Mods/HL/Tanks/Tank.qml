// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Pusher {
    id: root

    readonly property int tankActive: 1
    readonly property int tankLineOfSight: 16
    readonly property int tankControllable: 32

    property real yawrate: 0
    property real yawrange: 0
    property real pitchrate: 0
    property real pitchrange: 0
    property real firerate: 1
    property real barrel: 0
    property real barrely: 0
    property real barrelz: 0
    property real minRange: 0
    property real maxRange: 0
    property real persistence: 0
    property real yawtolerance: 0
    property real pitchtolerance: 0
    property int firespread: 0
    property int bullet: 0
    property real bullet_damage: 0
    property string spriteflash: ""
    property string spritesmoke: ""
    property real spritescale: 0
    property int flashFrames: 1
    property int smokeFrames: 1
    property string rotatesound: ""

    property bool active: spawnflags & tankActive
    property var controller: null
    property vector3d controlOrigin: Qt.vector3d(0, 0, 0)
    property int controlWeapon: 0
    property vector3d centerAngles: Qt.vector3d(0, 0, 0)
    property real fireTime: 0
    property vector3d targetPoint: Qt.vector3d(0, 0, 0)
    property real seenTime: -Infinity
    property bool armed: false
    property real shotTime: 0

    readonly property vector3d muzzle: position.plus(forward.times(barrel))
        .plus(right.times(barrely)).plus(up.times(barrelz))
    readonly property real spread: [0, 0.025, 0.05, 0.10, 0.25][firespread] ?? 0
    readonly property real bulletDamage: bullet_damage > 0 ? bullet_damage : [0, 5, 4, 10][bullet] ?? 0
    readonly property var attacker: controller ?? root
    readonly property alias combat: combat
    readonly property bool turning: !removed && (Math.abs(avelocity.x) > 1 || Math.abs(avelocity.y) > 1)

    classname: "func_tank"
    use: tankUse

    Component.onCompleted: {
        centerAngles = Qt.vector3d(eulerRotation.x, eulerRotation.y, eulerRotation.z)
        if (firerate <= 0)
            firerate = 1
        targetPoint = muzzle
        th.nextthink = Infinity
        if (active)
            startTracking(1)
    }

    Component.onDestruction: stop()

    onTurningChanged: {
        if (!rotatesound)
            return
        if (turning)
            rotateSound.play()
        else
            rotateSound.stop()
    }

    Combat {
        id: combat
    }

    Sound {
        id: rotateSound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.85
        loops: -1
        source: root.rotatesound ? Qt.resolvedUrl("../Assets/sounds/" + root.rotatesound) : ""
    }

    Connections {
        target: root.controller
        function onRelease() { root.stop() }
    }

    function tankUse(other, caller, useType, value) {
        if (!(spawnflags & tankControllable)) {
            if (useType === useOn)
                active = true
            else if (useType === useOff)
                active = false
            else
                active = !active

            if (active)
                startTracking(0.1)
            else
                stopTracking()
            return
        }
        if (controller) {
            stop()
            return
        }
        if (other?.classname !== "player" || other.health <= 0 || other.tank || !masterOpen(other))
            return
        if (!other.onGround || other.groundEntity !== world)
            return

        const dir = position.minus(other.position.plus(other.view_ofs))
        if (dir.fuzzyEquals(Qt.vector3d(0, 0, 0)))
            return
        if (other.forward.dotProduct(dir.normalized()) <= 0.7)
            return

        stopTracking()
        controller = other
        controlOrigin = Qt.vector3d(other.position.x, other.position.y, other.position.z)
        controlWeapon = other.weapon
        other.tank = root
        other.viewModel.current?.holster()
        other.viewModel.visible = false
    }

    function stop() {
        endFire()
        if (!controller)
            return
        avelocity = Qt.vector3d(0, 0, 0)
        const other = controller
        controller = null
        other.tank = null
        if (active)
            startTracking(1)
        if (other.removed || other.health <= 0 || other.movetype !== "walk")
            return
        if (!other.viewModel || other.grabber.ent || other.ladder.holstered)
            return
        other.viewModel.visible = other.items & other.weapon
        if (other.viewModel.visible)
            other.viewModel.current?.draw()
    }

    function endFire() {}

    function control() {
        const other = controller
        if (!other)
            return
        if (removed || other.removed || other.health <= 0 || other.movetype !== "walk"
                || other.weapon !== controlWeapon
                || other.position.minus(controlOrigin).length() >= 0.30) {
            stop()
            return
        }

        turnTo(other.eulerRotation)

        if (!playerController.button0 || time < fireTime)
            return
        fireTime = time + 1 / firerate
        fire()
        effects()
        activator = other
        useTargets()
    }

    function turnTo(angles) {
        const yaw = inSector(angles.y, centerAngles.y, yawrange)
        const pitch = inSector(angles.x, centerAngles.x, pitchrange)
        const yawSpeed = turnSpeed(yaw, eulerRotation.y, yawrate)
        const pitchSpeed = turnSpeed(pitch, eulerRotation.x, pitchrate)
        avelocity = Qt.vector3d(pitchSpeed, yawSpeed, 0)
    }

    function inSector(angle, center, range) {
        return center + M.bound(-range, M.angleDistance(angle, center), range)
    }

    function turnSpeed(goal, angle, rate) {
        return M.bound(-rate, M.angleDistance(goal, angle) * 10, rate)
    }

    function startTracking(delay) {
        th.think = track
        th.nextthink = ltime + delay
    }

    function stopTracking() {
        th.nextthink = Infinity
        avelocity = Qt.vector3d(0, 0, 0)
        armed = false
    }

    function track() {
        th.nextthink = ltime + 0.1

        const eyes = player.position.plus(player.view_ofs)
        const delta = eyes.minus(muzzle)
        const range = delta.length()
        if (range < minRange || (maxRange > 0 && range > maxRange)) {
            avelocity = Qt.vector3d(0, 0, 0)
            armed = false
            return
        }

        const trace = physicsSystem.castRay(muzzle, delta, Layers.Normal, [body])
        let seen = trace.body?.userData === player && player.health > 0
        if (seen)
            targetPoint = player.position.plus(player.view_ofs.times(0.7 + Math.random() * 0.2))

        const dir = targetPoint.minus(position)
        const distance = dir.length()
        if (distance < 0.001) {
            avelocity = Qt.vector3d(0, 0, 0)
            armed = false
            return
        }

        const angles = barrelAngles(M.vectoangles(dir), distance)
        const yaw = inSector(angles.y, centerAngles.y, yawrange)
        const pitch = inSector(angles.x, centerAngles.x, pitchrange)
        if (Math.abs(M.angleDistance(yaw, angles.y)) > 0.001)
            seen = false
        if (seen)
            seenTime = time

        let aimed = false
        if (spawnflags & tankLineOfSight) {
            const line = physicsSystem.castRay(muzzle, forward.times(distance), Layers.Normal, [body])
            aimed = line.body?.userData === player
        } else {
            const pitchDiff = Math.abs(M.angleDistance(pitch, eulerRotation.x))
            const yawDiff = Math.abs(M.angleDistance(yaw, eulerRotation.y))
            aimed = pitchDiff < pitchtolerance && yawDiff < yawtolerance
        }

        turnTo(angles)
        autoFire(aimed)
    }

    function autoFire(aimed) {
        const remembers = (time - seenTime) < persistence
        if (!remembers || !aimed) {
            armed = false
            return
        }
        if (!armed) {
            armed = true
            shotTime = time
            return
        }

        const count = Math.floor((time - shotTime) * firerate)
        if (count < 1)
            return
        shotTime = time
        fire(count)
        effects()
        activator = null
        useTargets()
    }

    function barrelAngles(angles, distance) {
        let yaw = angles.y
        let pitch = angles.x
        if (Math.abs(barrely) < distance)
            yaw += Math.asin(barrely / distance) * 180 / Math.PI
        if (Math.abs(barrelz) < distance)
            pitch -= Math.asin(barrelz / distance) * 180 / Math.PI
        return Qt.vector3d(pitch, yaw, 0)
    }

    function traceShot() {
        const dir = combat.spreadDirection(forward, right, up, spread)
        return combat.firstHit(muzzle, dir.times(40.96), root)
    }

    function fire(count = 1) {
        if (bullet < 1 || bullet > 3)
            return
        combat.fireBullets(muzzle, forward, spread, 40.96, bulletDamage, root, count, 0.3, attacker)
        controller?.makeNoise(6)
    }

    function effects() {
        for (const effect of [{ source: spriteflash, frames: flashFrames },
                              { source: spritesmoke, frames: smokeFrames }]) {
            if (!effect.source)
                continue
            const sprite = effectComponent.createObject(world, {
                position: muzzle,
                source: effect.source,
                frameCount: effect.frames,
                spriteScale: spritescale
            })
            sprite.release.connect(() => sprite.destroy())
        }
    }

    Component {
        id: effectComponent
        Sprite {
            rendermode: RenderMode.Add
            renderamt: 255
            framerate: 10
            spawnflags: spritePlayOnce
            Component.onCompleted: th.next(subRemove, frameCount / framerate)
        }
    }
}
