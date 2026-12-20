// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL

Entity {
    id: root

    property int skin: 0

    property var can: null
    property real spillSpeed: 2
    property real spillVariance: 0.15
    property int spillSounds: -1

    classname: "env_beverage"
    solid: false

    health: 10
    use: beverageUse

    Component {
        id: canComponent

        Sodacan {}
    }

    Shooter {
        id: spillShooter

        position: root.mapDirectionFromScene(Qt.vector3d(0, -0.25, 0).minus(root.movedir.times(0.16)))
        movedir: root.movedir
        speed: root.spillSpeed
        variance: root.spillVariance
        shootsounds: root.spillSounds
        shot: LooseCan {}
    }

    function beverageUse(activator, caller, useType, value) {
        if (health <= 0)
            return

        if (useType === useOff) {
            spillShooter.shotsLeft = Math.ceil(health)
            health = 0
            spillShooter.shoot()
            return
        }

        if (can && !can.removed)
            return

        can = canComponent.createObject(world, {
            position: scenePosition,
            eulerRotation: eulerRotation,
            beverage: root,
            skin: skin === 6 ? Math.floor(Math.random() * 6) : skin
        })
        health -= 1
    }

    function saveOwnState() {
        if (spillShooter.shotsLeft <= 0)
            return null

        return { shotsLeft: spillShooter.shotsLeft, wait: spillShooter.th.nextthink - time }
    }

    function restoreOwnState(state) {
        spillShooter.shotsLeft = state.shotsLeft
        spillShooter.th.next(spillShooter.shoot, Math.max(state.wait, 0.001))
    }
}
