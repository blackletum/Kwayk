// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Play {
    id: root

    property int activity: 0
    property real range: 0
    property real minRange: 0
    property string measure: "middle"
    property real angle: 0
    property var ignored: []
    property var sees: () => true
    property bool needsLineOfFire: false
    property real pauseFinished: 0
    property bool turns: true
    property var urgent: enemy => false

    property var target: null

    name: "attack"

    function center(ent) {
        return ent.position.plus(Qt.vector3d(0, (ent.mins.y + ent.maxs.y) / 2, 0))
    }

    function distanceTo(enemy) {
        if (measure === "feet")
            return enemy.position.minus(monster.position).length()
        if (measure === "across")
            return Math.hypot(enemy.position.x - monster.position.x, enemy.position.z - monster.position.z)
        return center(enemy).minus(center(monster)).length()
    }

    function tooNear(enemy) {
        return distanceTo(enemy) <= minRange
    }

    function inReach(enemy) {
        if (distanceTo(enemy) > range || tooNear(enemy))
            return false
        const delta = enemy.position.minus(monster.position)
        const dir = Qt.vector3d(delta.x, 0, delta.z).normalized()
        return dir.dotProduct(monster.forward) >= Math.cos(angle * Math.PI / 180)
    }

    function muzzle() {
        return monster.modelItem.muzzle.scenePosition
    }

    function isGlass(ent) {
        return ent?.classname === "func_breakable"
                && (ent.material === Defs.materialGlass || ent.material === Defs.materialUnbreakableGlass)
    }

    function lineOfFire(enemy) {
        const gun = muzzle()
        const dir = enemy.aimPoint().minus(gun)
        for (const hit of physicsSystem.collectRay(gun, dir, Layers.World, [], 16)) {
            if (!isGlass(hit.body.userData))
                return false
        }
        for (const hit of physicsSystem.collectRay(gun, dir, Layers.Agent, [monster.body], 16)) {
            const ent = hit.body.userData
            if (ent && Relations.of(monster, ent) === "ally")
                return false
        }
        return true
    }

    function mayAttack(enemy) {
        return true
    }

    function ready(enemy) {
        if (time < pauseFinished || ignored.includes(enemy.classname) || !sees())
            return false
        if (!urgent(enemy) && !inReach(enemy))
            return false
        if (needsLineOfFire && !lineOfFire(enemy))
            return false
        return mayAttack(enemy)
    }

    function start(params) {
        target = params.target
        mode = "ONCE"
        if (turns)
            monster.wishVelocity = Qt.vector3d(0, 0, 0)
        playAnimation(params)
    }

    function playAnimation(params) {
        monster.animate(pickSequence(), "ONCE")
    }

    function pickSequence(activity = root.activity) {
        return monster.pickSequence(activity)?.name
    }

    function update(dt) {
        if (turns)
            turnToTarget()
    }

    function turnToTarget() {
        monster.idealYaw = monster.yawTo(target.position)
        const eyes = monster.position.plus(monster.view_ofs)
        monster.setBlending(0, M.vectoangles(target.aimPoint().minus(eyes)).x)
    }
}
