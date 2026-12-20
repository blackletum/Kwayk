// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

import "../js/contents.js" as Contents
import "qrc:/Kwayk/Core/js/math.js" as M

Pushable {
    id: root

    readonly property real fullHealth: 40
    readonly property real burnRate: 10

    property real damage: 100
    readonly property real radius: damage * 0.025
    property bool burning: false
    property var igniter: null
    property var armor: (trace, damage, kind, dir) => root.armorHit(trace, damage, kind === "blast")
    property bool blasted: false
    // made in the world's context: outlives the barrel
    readonly property Component explosionComponent: world.createComponent(Qt.resolvedUrl("../Env/Explosion.qml"))

    health: fullHealth
    throwScale: 2
    takedamage: damageYes

    pain: (attacker, damage) => root.catchFire(attacker)
    die: attacker => root.blowUp(attacker)

    Combat {
        id: combat
    }

    Component {
        id: barrelGibs
        Assets.Mbarrel {}
    }

    Shooter {
        id: gibShooter
        movedir: Qt.vector3d(0, 1, 0)
        extent: root.size
        count: Math.min(Math.floor((root.size.x * root.size.y + root.size.y * root.size.z
                                    + root.size.z * root.size.x) / 0.0432), 100)
        speed: 4
        variance: 2
        life: 3
        shot: Debris {
            model: barrelGibs
            part: Math.floor(Math.random() * 5)
            spin: Math.random() < 200 / 256 ? Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(256)
                                            : Qt.vector3d(0, 0, 0)
            renderamt: 255
        }
    }

    Repeater3D {
        model: [
            { position: Qt.vector3d(0, 0.43, 0), width: 0.32, height: 0.96 },
            { position: Qt.vector3d(0.12, 0.31, 0.12), width: 0.24, height: 0.72 },
            { position: Qt.vector3d(-0.12, 0.31, 0.12), width: 0.24, height: 0.72 },
            { position: Qt.vector3d(-0.12, 0.31, -0.12), width: 0.24, height: 0.72 },
            { position: Qt.vector3d(0.12, 0.31, -0.12), width: 0.24, height: 0.72 }
        ]

        delegate: SpriteModel {
            required property var modelData

            position: modelData.position
            width: modelData.width
            height: modelData.height
            source: Qt.resolvedUrl("../Assets/sprites/fire.png")
            frameCount: 15
            frameRate: 15
            renderMode: RenderMode.Add
            upright: true
            visible: root.burning
            running: visible
            onRunningChanged: {
                if (running)
                    animationStartTime = time - Math.random()
            }
        }
    }

    HurtTrigger {
        body: fireZone
        dmg: 4
        damagetype: 8
        solid: root.burning
    }

    Body {
        id: fireZone
        position: root.center
        shape: BoxShape {
            extents: root.size.plus(Qt.vector3d(1, 1, 1))
        }
        objectLayer: Layers.Sensor
        motionType: Body.Kinematic
    }

    Dlight {
        id: glow
        y: 0.5
        color: "#ff9a3c"
    }

    function underWater() {
        return Contents.pointContents(position).inWater
    }

    function armorHit(trace, damage, blast) {
        if (blast)
            return blastHit(trace, damage)
        if (burning)
            return health
        return null
    }

    function blastHit(trace, damage) {
        blasted = true
        if (damage < health)
            return damage
        const distance = position.minus(trace.position).length() / (1 - trace.fraction)
        let burnTime = M.random(0.1, 0.2)
        if (distance >= 0.32)
            burnTime = Math.max(0.5, 5 * Math.min(distance, 2.56) / 2.56) + M.random(0, 0.5)
        const left = Math.min(health, burnRate * burnTime)
        return health - left
    }

    function catchFire(attacker) {
        const byBlast = blasted
        blasted = false
        if (burning || underWater())
            return
        if (!byBlast && health > fullHealth / 2)
            return
        burning = true
        igniter = attacker
        th.next(burn, 0.1)
    }

    function burn() {
        if (underWater()) {
            putOut()
            return
        }
        th.next(burn, 0.1)
        glow.radius = 2 * (0.9 + Math.random() * 0.2)
        combat.t_damage(root, root, igniter, burnRate * 0.1)
        if (burning)
            world.danger(root, position, radius + 0.5)
    }

    function putOut() {
        burning = false
        glow.radius = 0
    }

    function blowUp(attacker) {
        putOut()
        th.nextthink = -1
        const velocity = body.getLinearVelocity()
        const angularVelocity = body.getAngularVelocity()
        const turn = body.rotation
        subRemove()

        const explosion = explosionComponent.createObject(world, { position, magnitude: damage })
        explosion.release.connect(explosion.destroy)
        explosion.explode(floor())
        gibShooter.velocity = velocity
        gibShooter.angularVelocity = angularVelocity
        gibShooter.rotation = turn
        gibShooter.burst()
        combat.t_radiusDamage(root, attacker, damage, radius, [body])
    }

    function floor() {
        const reach = Qt.vector3d(0, -(size.y / 2 + 0.1), 0)
        return physicsSystem.castRay(position, reach, Layers.World, [body])
    }
}
