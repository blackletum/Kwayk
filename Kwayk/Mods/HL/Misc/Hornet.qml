// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../js/helpers.js" as Helpers

import "../js/contents.js" as Contents

Entity {
    id: root

    property var owner: null
    property var ownerBodyIDs: []
    property bool fast: false
    readonly property bool red: Math.random() < 0.4
    readonly property real speed: red ? 6 : 8
    property real born: 0
    property var enemy: null
    property var trail: null
    property real spread: 0
    property var spared: []
    property real damage: 7
    // made in a context that lives on
    property Component trailComponent: null
    property Component flashComponent: null

    classname: "hornet"
    mins: Qt.vector3d(-0.04, -0.04, -0.04)
    maxs: Qt.vector3d(0.04, 0.04, 0.04)

    Component {
        id: bodyComponent
        Body {
            shape: BoxShape { extents: root.size }
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            objectLayer: Layers.Toss
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            gravityFactor: 0
            linearDamping: 0

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.touchBody(body, point, worldSpaceNormal.times(-1))
            }
        }
    }

    BoxShape {
        id: searchBox
        extents: Qt.vector3d(10.24, 10.24, 10.24)
    }

    Assets.Hornet { id: hornetModel }

    Sound {
        id: agBuzz1Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.8
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/hornet/ag_buzz1.wav")
    }

    Sound {
        id: agBuzz2Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.8
        length: 0.2
        source: Qt.resolvedUrl("../Assets/sounds/hornet/ag_buzz2.wav")
    }

    Sound {
        id: agBuzz3Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.8
        length: 0.2
        source: Qt.resolvedUrl("../Assets/sounds/hornet/ag_buzz3.wav")
    }

    Sound {
        id: agHornethit1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/hornet/ag_hornethit1.wav")
    }

    Sound {
        id: agHornethit2Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/hornet/ag_hornethit2.wav")
    }

    Sound {
        id: agHornethit3Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/hornet/ag_hornethit3.wav")
    }

    Combat {
        id: combat
    }

    StudioAnimator {
        model: hornetModel
        sequences: [{ name: "idle", index: 0, startFrame: 0, endFrame: 100, fps: 30, numFrames: 4 }]
        loop: true
        running: !root.removed
        animTime: root.born
    }

    Component.onCompleted: {
        born = time
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)
        rotation = Quaternion.lookAt(position, position.plus(velocity))
        th.next(startFlight, 0.1)
    }

    Component.onDestruction: {
        trail?.detach()
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function startFlight() {
        trail = trailComponent.createObject(world, {
            startEntity: root,
            color: red ? "#b3270e" : "#ff8000"
        })
        if (fast) {
            th.next(finish, 4)
            return
        }
        th.next(guide, 0.1)
    }

    function guide() {
        if (time > born + 5) {
            finish()
            return
        }

        if (!enemy || enemy.health <= 0)
            enemy = findEnemy()
        const seen = enemy && sees(enemy)
        const current = velocity.normalized()
        const point = seen ? targetPoint(enemy) : position.plus(current)
        const wanted = point.minus(position).normalized()
        const dot = current.dotProduct(wanted)
        const dir = swerve(current.plus(wanted).normalized())
        velocity = dir.times(red ? speed * (dot > 0 ? dot : 0.25) : speed)

        const dash = seen && point.minus(position).length() <= 3 && dot >= 0.4
        if (dash) {
            velocity = velocity.times(2)
            flashComponent.createObject(world, { position })
        }
        if (dash || dot < 0.5)
            buzz()
        body.setLinearVelocity(velocity)
        rotation = Quaternion.lookAt(position, position.plus(velocity))
        if (dash)
            th.next(finish, 1)
        else
            th.next(guide, red ? 0.1 + Math.random() * 0.2 : 0.1)
    }

    function hostile(ent) {
        if (spared.includes(ent?.classname))
            return false
        return ent?.side && !["machines", "vermin", "playerBioweapons"].includes(ent.side)
    }

    function swerve(dir) {
        if (!spread)
            return dir
        const random = Qt.vector3d(Math.random() - 0.5, Math.random() - 0.5, Math.random() - 0.5)
        const across = random.minus(dir.times(random.dotProduct(dir)))
        if (across.length() < 0.001)
            return dir
        const angle = Math.random() * spread * Math.PI / 180
        return dir.times(Math.cos(angle)).plus(across.normalized().times(Math.sin(angle)))
    }

    function targetPoint(ent) {
        if (ent.aimOffset)
            return ent.position.plus(ent.aimOffset)
        return ent.position.plus(ent.center.times(0.75)).plus(ent.view_ofs.times(0.25))
    }

    function findEnemy() {
        const up = Qt.vector3d(0, 1, 0)
        const forward = velocity.normalized()
        const ahead = forward.minus(up.times(forward.dotProduct(up)))
        const trans = Qt.matrix4x4()
        trans.translate(position)

        let best = null
        let bestDist = Infinity
        for (const hit of physicsSystem.collideShape(searchBox, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [], 64)) {
            const ent = hit.body2?.userData
            if (!hostile(ent) || ent.health <= 0 || ent === owner)
                continue
            if (ent.monster && ent.spawnflags & ent.monsterPrisoner)
                continue
            const delta = ent.position.plus(ent.center).minus(position)
            if (Math.max(Math.abs(delta.x), Math.abs(delta.y), Math.abs(delta.z)) > 5.12)
                continue
            const across = delta.minus(up.times(delta.dotProduct(up))).normalized()
            if (across.dotProduct(ahead) <= 0.9)
                continue
            const distance = delta.length()
            if (distance >= bestDist || !sees(ent))
                continue
            best = ent
            bestDist = distance
        }
        return best
    }

    function sees(ent) {
        const eyes = ent.position.plus(ent.view_ofs)
        const feet = ent.position.plus(Qt.vector3d(0, ent.mins.y + 0.01, 0))
        const inWater = Contents.pointContents(position).inWater
        if (!inWater && Contents.pointContents(eyes).inWater)
            return false
        if (inWater && !Contents.pointContents(feet).inWater)
            return false
        const delta = eyes.minus(position)
        return physicsSystem.castRay(position, delta, Layers.World, []).fraction >= 1
    }

    function touchBody(other, point, normal) {
        if (removed)
            return
        if (fast || time < born + 0.1) {
            stingAndGo(other, point)
            return
        }
        if (hostile(other.userData)) {
            stingAndGo(other, point)
            return
        }

        const dir = velocity.normalized()
        const into = dir.dotProduct(normal)
        // a second contact of the same hit
        if (into >= 0)
            return
        const away = dir.minus(normal.times(2 * into))
        body.position = point.plus(normal.times(0.04))
        velocity = away.times(speed)
        body.setLinearVelocity(velocity)
        rotation = Quaternion.lookAt(position, position.plus(velocity))
    }

    function sting(other, point) {
        const target = other.userData
        if (!target?.takedamage)
            return
        if (target.ragdoll?.mapped)
            target.ragdoll.applyHit(velocity, damage, { body: other, position: point })
        if (target.monster)
            target.flinchActivity = target.activitySmallFlinch
        if (target.bleeds)
            particles.bloodSpray(point, target.yellowBlood, 3, target.bloodScale)
        combat.t_damage(target, root, owner, damage, "bullet")
    }

    function finish() {
        trail?.detach()
        subRemove()
    }

    function stingAndGo(other, point) {
        trail?.detach()
        if (!other.userData?.takedamage) {
            subRemove()
            return
        }
        sting(other, point)
        Helpers.randomItem([agHornethit1Sound, agHornethit2Sound, agHornethit3Sound]).play()
        solid = false
        visible = false
        th.next(subRemove, 1)
    }

    function buzz() {
        Helpers.randomItem([agBuzz1Sound, agBuzz2Sound, agBuzz3Sound]).play()
    }
}
