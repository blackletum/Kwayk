// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../js/helpers.js" as Helpers

Grenade {
    id: root

    property real fuse: 3
    property real detonateTime: 0
    property real dangerRadius: 4

    componentUrl: Qt.resolvedUrl("TimedGrenade.qml")
    hull: Qt.resolvedUrl("../Assets/models/w_grenade/meshes/studio_0_mesh.mesh")
    restitution: 0.2
    friction: 0.8
    thinkInterval: 0.1

    Assets.W_grenade {}

    Sound {
        id: grenadeHit1Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.25
        length: 0.7
        source: Qt.resolvedUrl("../Assets/sounds/weapons/grenade_hit1.wav")
    }

    Sound {
        id: grenadeHit2Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.25
        length: 1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/grenade_hit2.wav")
    }

    Sound {
        id: grenadeHit3Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.25
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/grenade_hit3.wav")
    }

    function start() {
        detonateTime = time + fuse
        th.next(tick, thinkInterval)
    }

    function saveOwnState() {
        return Object.assign(grenadeState(), { fuseLeft: detonateTime - time })
    }

    function restoreOwnState(state, shift) {
        restoreGrenade(state, shift)
        detonateTime = time + state.fuseLeft
    }

    function think() {
        if (time >= detonateTime) {
            explode(trace())
            return
        }
        if (lying())
            world.danger(root, position, dangerRadius)
        th.next(tick, Math.min(thinkInterval, detonateTime - time))
    }

    function hit(other, point, normal) {
        Helpers.randomItem([grenadeHit1Sound, grenadeHit2Sound, grenadeHit3Sound]).play()
        const ent = other?.userData
        if (ent?.classname === "func_breakable")
            combat.t_damage(ent, root, owner, 1)
    }

    function lying() {
        const floor = trace()
        return body.getLinearVelocity().length() < 1 && floor.body && floor.fraction < 1
    }

    function trace() {
        const start = position.plus(Qt.vector3d(0, 0.08, 0))
        return physicsSystem.castRay(start, Qt.vector3d(0, -0.4, 0), Layers.World, [])
    }
}
