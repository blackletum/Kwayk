// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Attack {
    id: root

    property bool armed: true
    property string throwSequence: ""
    property int event: 0
    property Component grenade: null
    property real fuse: 0
    property real speed: 0
    property real flight: 0
    property real scatter: 0
    property real pause: 6
    property real recheck: 0
    property bool standing: false
    property var outlet: () => monster.modelItem.muzzle.scenePosition
    property var aimAt: enemy => enemy.aimPoint()

    property var velocity: null
    property real duration: 0
    property real checkFinished: 0
    property bool throwing: false
    property real gravity: -physicsSystem.gravity.y * 0.5

    signal thrown()

    name: "toss"

    Component.onCompleted: checkFinished = time + recheck

    onSequenceEvent: (event, options) => {
        if (event === root.event && root.throwing)
            root.release()
    }

    function ready(enemy) {
        if (!armed || time < pauseFinished)
            return false
        if (standing && !monster.isBodyFree)
            return false
        if (time < checkFinished)
            return velocity !== null
        checkFinished = time + recheck
        velocity = find(aimAt(enemy))
        return velocity !== null
    }

    function find(point) {
        const start = outlet()
        const across = Math.hypot(point.x - monster.position.x, point.z - monster.position.z)
        if (across < minRange || (range > 0 && across > range))
            return null

        const aside = () => (M.crandom() + M.crandom()) / 2 * scatter
        const end = point.plus(monster.right.times(aside())).plus(monster.forward.times(aside()))
        const way = end.minus(start)
        duration = speed > 0 ? way.length() / speed : flight
        if (duration <= 0)
            return lob(start, end)

        const launch = way.times(1 / duration).plus(Qt.vector3d(0, gravity * duration / 2, 0))
        const rise = M.bound(0, launch.y / gravity, duration)
        const top = start.plus(launch.times(rise)).minus(Qt.vector3d(0, gravity * rise * rise / 2, 0))
        return clear(start, top, end) ? launch : null
    }

    function lob(start, end) {
        if (end.y - start.y > 5)
            return null

        const middle = start.plus(end).times(0.5)
        const ceiling = physicsSystem.castRay(middle, Qt.vector3d(0, 5, 0), Layers.World, [])
        const height = middle.y + 5 * ceiling.fraction - 0.15
        if (height < start.y || height < end.y)
            return null

        const rise = Math.sqrt((height - start.y) / (gravity / 2))
        const fall = Math.sqrt((height - end.y) / (gravity / 2))
        if (rise < 0.1)
            return null
        duration = rise + fall

        const across = end.minus(start).times(1 / (rise + fall))
        const launch = Qt.vector3d(across.x, gravity * rise, across.z)
        const top = Qt.vector3d(start.x + launch.x * rise, height, start.z + launch.z * rise)
        return clear(start, top, end) ? launch : null
    }

    function clear(start, top, end) {
        for (const hit of physicsSystem.collectRay(start, top.minus(start), Layers.Shot, [], 16)) {
            if (hit.body?.userData !== monster)
                return false
        }
        return physicsSystem.castRay(end, top.minus(end), Layers.World, []).fraction >= 1
    }

    function playAnimation(params) {
        throwing = false
        mode = ""
    }

    function update(dt) {
        monster.idealYaw = M.vectoyaw(Qt.vector3d(velocity.x, 0, velocity.z))
        if (throwing || Math.abs(M.angleDistance(monster.idealYaw, monster.eulerRotation.y)) > 5)
            return
        throwing = true
        mode = "ONCE"
        monster.animate(throwSequence, "ONCE")
    }

    function release() {
        const params = { position: outlet(), velocity, owner: monster }
        if (fuse > 0)
            params.fuse = fuse
        const ent = grenade.createObject(world, params)
        ent.release.connect(() => ent.destroy())
        pauseFinished = time + pause
        thrown()
    }
}
