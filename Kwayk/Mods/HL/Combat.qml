// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M
import "js/contents.js" as Contents

Node {
    property var multiDamage: ({})
    property var multiShots: []

    signal lightningHit(vector3d position)

    Component {
        id: blastComponent
        SphereShape {}
    }

    Component {
        id: streamComponent
        CapsuleShape {}
    }

    Component {
        id: tracerComponent
        Tracer {}
    }

    function spawnBlood(org, damage, yellow = false, scale = 1) {
        particles.bloodSpray(org, yellow, M.bound(3, Math.floor(damage / 10), 16), scale)
    }

    function traceBleed(org, dir, damage, yellow = false) {
        let count = 1
        let noise = 0.1
        if (damage >= 25) {
            count = 4
            noise = 0.3
        } else if (damage >= 10) {
            count = 2
            noise = 0.2
        }

        const unit = dir.normalized()
        for (let i = 0; i < count; ++i) {
            const spread = Qt.vector3d(M.random(-noise, noise), M.random(-noise, noise), M.random(-noise, noise))
            const trace = physicsSystem.castRay(org, unit.plus(spread).times(1.72), Layers.World, [])
            if (trace.body && trace.fraction < 1)
                decals.spawnBloodDecal(trace.position, trace.normal, yellow)
        }
    }

    // "", "bullet", "blast", "beam", "laser", "crush", "fire", "acid"

    function hitPart(trace, dir, damage, kind = "") {
        const target = trace.body.userData
        const stopped = target.armor ? target.armor(trace, damage, kind, dir) : null
        if (stopped !== null)
            return stopped
        let taken = target.ragdoll?.mapped ? target.ragdoll.applyHit(dir, damage, trace, kind) : damage
        if (target.hitDamage)
            taken = target.hitDamage(trace, taken)
        if (target.bleeds) {
            spawnBlood(trace.position, taken, target.yellowBlood, target.bloodScale)
            traceBleed(trace.position, dir, taken, target.yellowBlood)
        }
        return taken
    }

    function pushableHit(trace, dir, damage) {
        const body = trace.body
        if (body?.objectLayer !== Layers.Pushable)
            return
        const speed = Math.min(damage * 0.1, 5)
        body.addImpulse(dir.normalized().times(body.mass * speed), trace.position)
    }

    function canDamage(target, org, point, ignore = []) {
        for (const hit of physicsSystem.collectRay(org, point.minus(org), Layers.Shot, ignore, 16)) {
            const ent = hit.body.userData
            if (ent?.dead)
                continue
            return ent === target ? hit : null
        }
        return { body: null, fraction: 1, position: point }
    }

    function gibMonster(target) {
        target.gib()
    }

    function killed(target, attacker) {
        target.takedamage = target.damageNo
        target.touch = null
        target.monsterDeathUse?.(attacker)
        target.died?.(attacker)
        target.die(attacker)
    }

    function t_damage(target, inflictor, attacker, damage, kind = "") {
        if (!target.takedamage)
            return
        if (target.hurtBy?.length && !target.hurtBy.includes(kind))
            return

        if (kind === "bullet")
            damage *= target.bulletScale ?? 1

        // god
        if (target.godMode)
            return

        if (target === player)
            damage = damagePlayer(inflictor, damage, kind)

        // do the damage
        target.health = Math.max(target.health - damage, target.minHealth ?? -Infinity)
        if (target === player && damage > 0)
            player.painSound(kind)

        if (target.dead)
            return

        if (target.script && !target.breakScript()) {
            if (damage > 0)
                target.monsterHalfHealthUse?.()
            return
        }

        if (damage > 0)
            target.monsterHurtUse?.()

        if (target.health <= 0) {
            killed(target, attacker)
            if (damage > 300 && target.monster && target.bleeds && !target.removed)
                gibMonster(target)
            return
        }

        if (target.pain)
            target.pain(attacker !== world ? attacker : null, damage)
    }

    function damagePlayer(inflictor, damage, kind) {
        let taken = damage
        if (player.armorvalue > 0 && kind !== "fall" && kind !== "drown") {
            const save = Math.min(damage * 0.4, player.armorvalue)
            player.armorvalue -= save
            taken = damage - save * 2
        }

        const source = inflictor !== world ? inflictor : null
        const middle = source ? source.position.plus(source.center ?? Qt.vector3d(0, 0, 0)) : null
        if (taken > 0)
            player.damaged(middle, kind)

        if (source) {
            const from = middle.minus(Qt.vector3d(0, 0.1, 0))
            const away = player.position.plus(player.center).minus(from).normalized()
            const force = Math.min(taken * 0.05, 10)
            const push = away.times(force)
            player.velocity = player.velocity.plus(Qt.vector3d(push.x, push.y * 0.5, push.z))
            if (away.y > 0)
                player.onGround = false
        }

        if (kind !== "fall")
            player.punchAxis(0, -2)
        return taken
    }

    function fireLightning(start, dir, range, damage, shooter, spared) {
        const path = dir.times(range)
        const trace = firstHit(start, path, shooter)
        if (!trace.body)
            return trace.position

        lightningHit(trace.position)
        const target = trace.body.userData
        if (!target?.takedamage || spared.includes(target.classname))
            return trace.position

        const taken = target.ragdoll?.mapped ? target.ragdoll.applyHit(dir, damage, trace) : damage
        if (target.bleeds)
            spawnBlood(trace.position, taken, target.yellowBlood, target.bloodScale)
        t_damage(target, shooter, shooter, taken)
        return trace.position
    }

    function clearMultiDamage() {
        multiDamage = {}
        multiShots = []
    }

    function applyMultiDamage(attacker) {
        for (const key in multiDamage) {
            const hit = multiDamage[key][0]
            const damage = multiDamage[key][1]
            t_damage(hit, attacker, attacker, damage)
        }
        for (const shot of multiShots)
            world.shot(shot.start, shot.end, attacker)
        if (attacker !== player && multiShots.length)
            world.addNoise(multiShots[0].start, 3.84, 0.3, true)
    }

    function addMultiDamage(hit, damage) {
        if (!hit)
            return

        if (!multiDamage[hit])
            multiDamage[hit] = [hit, damage]
        else
            multiDamage[hit][1] += damage
    }

    function traceAttack(trace, damage, dir) {
        if (!trace.body)
            return

        pushableHit(trace, dir, damage)

        const hit = trace.body.userData
        const breakable = hit?.classname === "func_breakable"
        if (hit?.takedamage)
            addMultiDamage(hit, hitPart(trace, dir, damage))
        if (hit?.takedamage && !breakable) {
            if (!hit.bleeds)
                particles.bulletImpact(trace.position)
            return
        }

        const layer = trace.body.objectLayer
        if (layer !== Layers.Solid && layer !== Layers.Pushable)
            return

        particles.bulletImpact(trace.position)
        decals.spawnShot(trace.position, trace.normal, hit)
    }

    function fireBullet(start, dir, range, damage, shooter) {
        const trace = firstHit(start, dir.times(range), shooter)
        traceAttack(trace, damage, dir)
        const end = trace.position
        particles.bulletBubbles(start, end)
        waterRipple(start, end)
        multiShots.push({ start, end })
        return trace
    }

    function fireBullets(start, dir, spread, range, damage, shooter, count = 1, tracerChance = 0.3, attacker = shooter) {
        const aim = dir.normalized()
        const across = aim.crossProduct(Qt.vector3d(0, 1, 0))
        const right = across.length() > 0.001 ? across.normalized() : Qt.vector3d(1, 0, 0)
        const up = right.crossProduct(aim)
        clearMultiDamage()
        for (let i = 0; i < count; ++i) {
            const direction = spreadDirection(aim, right, up, spread)
            const trace = fireBullet(start, direction, range, damage, shooter)
            materialSound(trace, direction)
            if (Math.random() < tracerChance)
                tracerComponent.createObject(world, { startPos: start, endPos: trace.position })
        }
        applyMultiDamage(attacker)
    }

    function materialSound(trace, dir) {
        if (!trace.body)
            return
        if (trace.body.userData?.bleeds) {
            materialSounds.bulletHit(trace.position)
            return
        }
        materialSounds.play(materialSounds.materialAt(trace, dir), trace.position)
        ricochet(trace)
    }

    function ricochet(trace) {
        const layer = trace.body?.objectLayer
        if (layer !== Layers.Solid && layer !== Layers.Pushable)
            return
        if (Math.random() < 0.5)
            materialSounds.ric(trace.position)

        const hit = trace.body.userData
        const glass = hit?.classname === "func_breakable" && hit.material === Defs.materialUnbreakableGlass
        if (glass && Math.random() < 0.5) {
            materialSounds.ric(trace.position)
            particles.sparkEffect(trace.position)
        }
    }

    function waterRipple(start, end) {
        const surface = waterSurface(start, end.minus(start)) ?? waterSurface(end, start.minus(end))
        if (surface)
            decals.spawnRipple(surface)
    }

    function waterSurface(from, path) {
        const up = Qt.vector3d(0, 1, 0)
        for (const trace of physicsSystem.collectRay(from, path, Layers.Water, [], 4)) {
            if (!trace.body || trace.fraction <= 0 || trace.normal.dotProduct(up) <= 0.7)
                continue
            if (Contents.bodyContents(trace.body) === Defs.contentsWater)
                return trace.position
        }
        return null
    }

    function firstHit(start, path, shooter) {
        for (const trace of physicsSystem.collectRay(start, path, Layers.Shot, [], 16)) {
            if (trace.body?.userData !== shooter)
                return trace
        }
        return { body: null, fraction: 1, position: start.plus(path) }
    }

    function ejectShell(monster, gun, shell) {
        const right = monster.right.times(0.5 + Math.random() * 0.2)
        const up = monster.up.times(1 + Math.random() * 0.5)
        const forward = monster.forward.times(0.25)
        const velocity = monster.velocity.plus(right).plus(up).plus(forward)

        const pitch = (Math.random() * 1024 - 512) * Math.PI / 180
        const yaw = (Math.random() * 510 - 255) * Math.PI / 180
        const roll = (Math.random() * 510 - 255) * Math.PI / 180
        const angularVelocity = monster.right.times(pitch).plus(monster.up.times(yaw)).plus(monster.forward.times(roll))

        const ent = shell.createObject(world, {
            position: gun,
            eulerRotation: Qt.vector3d(0, monster.eulerRotation.y, 0),
            velocity,
            angularVelocity
        })
        ent.release.connect(() => ent.destroy())
    }

    function spreadDirection(dir, right, up, spread) {
        const x = Math.random() - 0.5 + Math.random() - 0.5
        const y = Math.random() - 0.5 + Math.random() - 0.5
        return dir.plus(right.times(x * spread)).plus(up.times(y * spread))
    }

    function t_radiusDamage(inflictor, attacker, damage, radius, ignore = [], kind = "blast", spared = []) {
        const org = inflictor.position.plus(Qt.vector3d(0, 0.01, 0))
        if (kind === "blast")
            world.addNoise(org, 10, 3, true)
        const shape = blastComponent.createObject(null, { diameter: radius * 2 })
        const trans = Qt.matrix4x4()
        trans.translate(org)
        // Jolt meets a body once for each of its parts
        const hits = physicsSystem.collideShape(shape, trans, Qt.vector3d(0, 0, 0), Layers.Normal, ignore, 1024)
        shape.destroy()

        const met = []
        for (const hit of hits) {
            const target = hit.body2.userData
            if (!target || target.removed || met.includes(target))
                continue
            met.push(target)
            if (spared.includes(target.classname))
                continue

            const throws = kind === "blast"
            const pushable = hit.body2.objectLayer === Layers.Pushable
            if (!pushable && !target.takedamage)
                continue

            const fallen = target.ragdoll?.loose
            const point = fallen ? target.ragdoll.pelvisPosition() : target.aimPoint()
            const reach = canDamage(target, org, point, ignore)
            if (!reach)
                continue

            const line = point.minus(org)
            const points = damage - damage / radius * reach.fraction * line.length()
            if (points <= 0)
                continue

            if (pushable && throws)
                target.throwBody(org, points)
            if (!target.takedamage)
                continue

            const dir = line.normalized()
            if (target.dead) {
                spawnBlood(point, points, target.yellowBlood, target.bloodScale)
                traceBleed(point, dir, points, target.yellowBlood)
                if (throws)
                    target.ragdoll.throwBody(org, points)
                continue
            }

            let taken = points
            if (reach.body)
                taken = hitPart(reach, dir, points, kind)
            else if (target.monster)
                target.flinchActivity = target.activitySmallFlinch

            t_damage(target, inflictor, attacker, taken, kind)
            if (throws && target.dead && target.ragdoll?.mapped)
                target.ragdoll.throwBody(org, taken)
        }
    }

    function t_lineDamage(attacker, start, end, radius, damage, kind, spared) {
        const line = end.minus(start)
        const length = line.length()
        if (length <= 0)
            return
        const dir = line.times(1 / length)

        const shape = streamComponent.createObject(null, { diameter: radius * 2, height: length })
        const trans = Qt.matrix4x4()
        trans.translate(start.plus(line.times(0.5)))
        const up = Qt.vector3d(0, 1, 0)
        const axis = up.crossProduct(dir)
        if (axis.length() > 0.0001) {
            const angle = Math.acos(M.bound(-1, up.dotProduct(dir), 1)) * 180 / Math.PI
            trans.rotate(angle, axis.normalized())
        }
        const hits = physicsSystem.collideShape(shape, trans, Qt.vector3d(0, 0, 0), Layers.Normal, [], 1024)
        shape.destroy()

        const met = []
        for (const hit of hits) {
            const target = hit.body2.userData
            if (!target || target.removed || met.includes(target))
                continue
            met.push(target)

            if (!target.takedamage || target.dead || target.side === spared)
                continue

            const point = target.aimPoint()
            const along = M.bound(0, point.minus(start).dotProduct(dir), length)
            const nearest = start.plus(dir.times(along))
            if (physicsSystem.castRay(nearest, point.minus(nearest), Layers.World, []).fraction < 1)
                continue
            t_damage(target, attacker, attacker, damage, kind)
        }
    }

    function t_waveDamage(inflictor, damage, radius, spared) {
        const org = inflictor.position
        const shape = blastComponent.createObject(null, { diameter: radius * 2 })
        const trans = Qt.matrix4x4()
        trans.translate(org)
        const hits = physicsSystem.collideShape(shape, trans, Qt.vector3d(0, 0, 0), Layers.Normal, [], 1024)
        shape.destroy()

        const met = []
        for (const hit of hits) {
            const target = hit.body2.userData
            if (!target || target.removed || met.includes(target))
                continue
            met.push(target)

            if (!target.takedamage || spared.includes(target.classname))
                continue

            const fallen = target.ragdoll?.loose
            const middle = fallen ? target.ragdoll.pelvisPosition() : target.position.plus(target.center)
            const points = damage * (1 - middle.minus(org).length() / radius)
            if (points <= 0)
                continue

            if (fallen) {
                target.ragdoll.throwBody(org, points)
                continue
            }
            if (target.monster)
                target.flinchActivity = target.activitySmallFlinch
            t_damage(target, inflictor, inflictor, points)
        }
    }
}
