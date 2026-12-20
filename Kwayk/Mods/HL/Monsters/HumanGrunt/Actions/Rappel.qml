// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property var gun: null
    property var target: () => null

    property real speed: 0
    property bool landed: false
    property bool shooting: false

    name: "rappel"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running && root.landed

        function onSequenceFinished(name) {
            root.finish()
        }
    }

    Connections {
        target: root.monster
        enabled: root.running && !root.landed && root.shooting

        function onSequenceEvent(event, options) {
            const enemy = root.target()
            if (!root.canShoot(enemy))
                return
            if (event === 5001)
                root.gun.flashMuzzle(options)
            else if (root.gun.isShot(event))
                root.gun.shoot(enemy)
        }
    }

    function start(params) {
        speed = params.speed
        landed = false
        shooting = false
        yawSpeed = 0
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        monster.movetype = "rappel"
        monster.animate("repel_repel")
    }

    function update(dt) {
        if (landed)
            return
        aim(target())
        monster.velocity = Qt.vector3d(0, -speed, 0)
        monster.updatePosition()
        // brushing an edge it slides on
        if (monster.body.getGroundState() !== CharacterVirtual.OnGround)
            return
        landed = true
        shooting = false
        yawSpeed = 0
        monster.velocity = Qt.vector3d(0, 0, 0)
        monster.movetype = "walk"
        monster.animate("repel_land", "ONCE")
    }

    function aim(enemy) {
        if (!enemy) {
            yawSpeed = 0
            if (shooting)
                monster.animate("repel_repel")
            shooting = false
            return
        }
        yawSpeed = 30
        monster.idealYaw = monster.yawTo(enemy.position)
        const eyes = monster.position.plus(monster.view_ofs)
        monster.setBlending(0, M.vectoangles(enemy.aimPoint().minus(eyes)).x)
        if (!shooting)
            monster.animate("repel_shoot")
        shooting = true
    }

    function canShoot(enemy) {
        if (!enemy || gun.ammo <= 0 || !gun.lineOfFire(enemy))
            return false
        const delta = enemy.position.minus(monster.position)
        const dir = Qt.vector3d(delta.x, 0, delta.z).normalized()
        return dir.dotProduct(monster.forward) >= Math.cos(gun.angle * Math.PI / 180)
    }

    function stop() {
        monster.movetype = "walk"
    }
}
