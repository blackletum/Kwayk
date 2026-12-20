// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    readonly property int eventShot: 3

    property var aliens: []

    name: "portal"
    range: Infinity
    angle: 90
    turns: false

    Component {
        id: portalComponent
        NihilanthPortal {}
    }

    Component {
        id: slaveComponent
        AlienSlave {}
    }

    Component {
        id: controllerComponent
        AlienController {}
    }

    Component {
        id: beamstart7Component

        Sound {
            channel: Defs.chanWeapon
            attenuationType: Defs.attnNorm
            length: 1.8
            autoPlay: true
            source: Qt.resolvedUrl("../../../Assets/sounds/debris/beamstart7.wav")
        }
    }

    BoxShape {
        id: slaveRoom
        extents: Qt.vector3d(0.32, 0.72, 0.32)
    }

    BoxShape {
        id: controllerRoom
        extents: Qt.vector3d(0.64, 0.64, 0.64)
    }

    onSequenceEvent: (event, options) => {
        if (event === root.eventShot)
            root.throwPortal()
    }

    function arena() {
        for (let i = 1; i <= 4; ++i) {
            if (world.find("targetname", "n_teleport" + i).length || world.find("targetname", "n_leaving" + i).length)
                return i
        }
        return 0
    }

    function mayAttack(enemy) {
        return arena() > 0
    }

    function playAnimation(params) {
        monster.animate("attack2", "ONCE")
    }

    function throwPortal() {
        if (!target)
            return
        const start = monster.modelItem.leftHand.mapPositionToScene(Qt.vector3d(0.5, 0, 0))
        const portal = portalComponent.createObject(world, {
            position: start,
            owner: monster,
            target,
            arena: arena(),
            flight: center(target).minus(start).normalized().times(3),
            summon: (point, dir) => root.summon(point, dir)
        })
        portal.release.connect(() => portal.destroy())
    }

    function summon(point, dir) {
        aliens = aliens.filter(alien => alien?.health > 0)
        if (aliens.length >= 3)
            return
        const back = point.minus(dir.times(0.5))
        const alien = Math.random() < 0.5 ? slave(back) : controller(back)
        if (!alien)
            return
        alien.hostile.enemy = target
        aliens = aliens.concat([alien])
        beamstart7Component.createObject(alien, { ent: alien })
    }

    function slave(near) {
        const floor = navigationSystem.findNearestPoly(world.humanAgent, near, Qt.vector3d(1, 2, 1))
        if (!floor.ref || !fits(slaveRoom, floor.position))
            return null
        return slaveComponent.createObject(world, { position: floor.position })
    }

    function controller(near) {
        const feet = near.minus(Qt.vector3d(0, 0.32, 0))
        if (!fits(controllerRoom, feet))
            return null
        return controllerComponent.createObject(world, { position: feet })
    }

    function fits(room, feet) {
        const trans = Qt.matrix4x4()
        trans.translate(feet.plus(Qt.vector3d(0, room.extents.y / 2 + 0.01, 0)))
        return physicsSystem.collideShape(room, trans, Qt.vector3d(0, 0, 0), Layers.Normal, [], 1).length === 0
    }
}
