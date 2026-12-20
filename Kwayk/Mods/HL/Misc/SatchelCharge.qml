// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../js/helpers.js" as Helpers

import "../js/contents.js" as Contents

Grenade {
    id: root

    property bool landed: false
    property bool wet: false

    classname: "monster_satchel"
    componentUrl: Qt.resolvedUrl("SatchelCharge.qml")
    mins: Qt.vector3d(-0.04, -0.04, -0.04)
    maxs: Qt.vector3d(0.04, 0.04, 0.04)
    hull: Qt.resolvedUrl("../Assets/models/w_satchel/meshes/studio_0_mesh.mesh")
    restitution: 0.2
    friction: 0.8
    thinkInterval: 0.1
    damage: 150
    radius: 3.75

    Assets.W_satchel {}

    Sound {
        id: gBounce1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/g_bounce1.wav")
    }

    Sound {
        id: gBounce2Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/g_bounce2.wav")
    }

    Sound {
        id: gBounce3Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/g_bounce3.wav")
    }

    function heading() {
        return Qt.quaternion(1, 0, 0, 0)
    }

    function spin() {
        return Qt.vector3d(0, 400 * Math.PI / 180, 0)
    }

    function hit(other, point, normal) {
        const speed = body.getLinearVelocity()
        if (!onGround && Math.hypot(speed.x, speed.z) > 0.1)
            Helpers.randomItem([gBounce1Sound, gBounce2Sound, gBounce3Sound]).play()
        if (landed)
            return
        landed = true
        if (!wet)
            body.gravityFactor = 1
    }

    function waterMove() {
        const center = Contents.pointContents(position).inWater
        const bottom = Contents.pointContents(position.plus(Qt.vector3d(0, mins.y, 0))).inWater
        if (!bottom) {
            wet = false
            body.gravityFactor = landed ? 1 : 0.5
            return
        }

        let velocity = body.getLinearVelocity()
        if (!wet) {
            wet = true
            body.gravityFactor = 0
            velocity = Qt.vector3d(velocity.x, velocity.y * 0.5, velocity.z)
        }
        if (center) {
            velocity = velocity.times(0.8).plus(Qt.vector3d(0, 0.08, 0))
            body.setAngularVelocity(body.getAngularVelocity().times(0.9))
        } else {
            velocity = velocity.minus(Qt.vector3d(0, 0.08, 0))
        }
        body.setLinearVelocity(velocity)
    }

    function saveOwnState() {
        return Object.assign(grenadeState(), { landed, wet })
    }

    function restoreOwnState(state, shift) {
        restoreGrenade(state, shift)
        landed = state.landed
        wet = state.wet
        if (!removed && owner === player)
            player.viewModel.findWeapon(Defs.itSatchel)?.keep(root)
    }

    function trace() {
        const start = position.plus(Qt.vector3d(0, 0.08, 0))
        return physicsSystem.castRay(start, Qt.vector3d(0, -0.4, 0), Layers.World, [])
    }
}
