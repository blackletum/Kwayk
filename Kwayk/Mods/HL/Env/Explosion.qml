// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "../js/helpers.js" as Helpers

import "../js/contents.js" as Contents

Entity {
    id: root

    readonly property int explosionNoDamage: 1
    readonly property int explosionRepeatable: 2
    readonly property int explosionNoFireball: 4
    readonly property int explosionNoSmoke: 8
    readonly property int explosionNoDecal: 16
    readonly property int explosionNoSparks: 32

    property int magnitude: 0

    classname: "env_explosion"
    solid: false
    use: explosionUse

    Combat {
        id: combat
    }

    Sound {
        id: explode3Sound
        ent: root
        attenuationType: Defs.attnBlast
        length: 1.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/explode3.wav")
    }

    Sound {
        id: explode4Sound
        ent: root
        attenuationType: Defs.attnBlast
        length: 1.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/explode4.wav")
    }

    Sound {
        id: explode5Sound
        ent: root
        attenuationType: Defs.attnBlast
        length: 1.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/explode5.wav")
    }

    Sound {
        id: debris1Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.55
        length: 1.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/debris1.wav")
    }

    Sound {
        id: debris2Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.55
        length: 1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/debris2.wav")
    }

    Sound {
        id: debris3Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.55
        length: 2.8
        source: Qt.resolvedUrl("../Assets/sounds/weapons/debris3.wav")
    }

    function explosionUse(activator, caller, useType, value) {
        if (removed)
            return
        explode(trace())
        if (!(spawnflags & explosionNoDamage))
            combat.t_radiusDamage(root, activator ?? world, magnitude, magnitude * 0.025)
    }

    function trace() {
        const start = scenePosition.plus(Qt.vector3d(0, 0.08, 0))
        return physicsSystem.castRay(start, Qt.vector3d(0, -0.40, 0), Layers.BP_Solid, Layers.Solid, [])
    }

    function explode(hit) {
        if (removed)
            return

        const touched = hit && hit.body && hit.fraction < 1
        const normal = touched ? hit.normal : Qt.vector3d(0, 0, 0)
        const org = touched ? hit.position.plus(normal.times((magnitude - 24) * 0.006)) : scenePosition
        const water = Contents.pointContents(org).contents === Defs.contentsWater

        Helpers.randomItem([explode3Sound, explode4Sound, explode5Sound]).play()
        Helpers.randomItem([debris1Sound, debris2Sound, debris3Sound]).play()

        if (!(spawnflags & explosionNoFireball)) {
            particles.fireball(org, magnitude, water)
            particles.embers(org)
            light("#fafa96", 2, 8, 0.01, org)
            light("#ffbe28", 1.5, 2, 1, org)
        }

        if (touched && !(spawnflags & explosionNoDecal))
            decals.spawnExplosionDecal(hit.position, normal)

        if (!(spawnflags & explosionNoSparks) && !water)
            particles.sparkShowers(org, normal)

        th.next(() => smoke(org, water), 0.3)
        return org
    }

    function light(color, radius, decay, life, org) {
        const dl = lightComponent.createObject(world, {
            position: org,
            color: color,
            radius: radius,
            decay: decay,
            die: time + life
        })
        dl.expired.connect(() => dl.destroy())
    }

    function smoke(org, water) {
        if (water)
            particles.bubbles(org, 0.64, 100)
        else if (!(spawnflags & explosionNoSmoke))
            particles.smoke(org, magnitude)

        if (!(spawnflags & explosionRepeatable))
            th.next(subRemove, 2.5)
    }

    Component {
        id: lightComponent

        Dlight {}
    }
}
