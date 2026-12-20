// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

import "../js/contents.js" as Contents

Entity {
    id: root

    property var owner: null
    property var ownerBodyIDs: []
    property var launcher: null
    property Component trailComponent: null
    property real ignitionTime: 0
    property bool guided: true
    property var trail: null
    // made in the world's context: outlives the rocket
    readonly property Component explosionComponent: world.createComponent(Qt.resolvedUrl("../Env/Explosion.qml"))

    classname: "rpg_rocket"

    th.think: () => ignite()

    Component {
        id: bodyComponent

        Body {
            shape: SphereShape {
                diameter: 0.01
            }

            objectLayer: Layers.Toss
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            gravityFactor: 0.5

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => root.touched()
        }
    }

    Assets.Rpgrocket {
        id: rocketModel
    }

    Sound {
        id: rocket1Sound
        ent: root
        attenuationType: Defs.attnFar
        loops: -1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/rocket1.wav")
    }

    Dlight {
        id: rocketLight
        color: Qt.rgba(100 / 255, 100 / 255, 100 / 255, 1)
    }

    SpriteModel {
        id: glow
        visible: false
        source: Qt.resolvedUrl("../Assets/sprites/animglow01.png")
        frameCount: 7
        renderMode: RenderMode.Add
        alphaFactor: 200 / 255
        width: 0.64
        height: 0.64
        depthOffset: 0.08
    }

    // the contact may change the body's velocity
    Connections {
        target: world
        enabled: root.solid
        function onPhysics() {
            root.velocity = root.body.getLinearVelocity()
            if (glow.visible)
                glow.currentFrame = Math.floor(Math.random() * 7)
        }
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position: root.position })
        position = Qt.binding(function() { return body.position })
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)

        th.nextthink = time + 0.4
    }

    Component.onDestruction: {
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function ignite() {
        ignitionTime = time
        rocket1Sound.play()
        body.gravityFactor = 0

        rocketLight.radius = 2
        rocketLight.die = time + 1
        glow.visible = true
        trail = trailComponent.createObject(world, { startEntity: root })

        th.think = guide
        th.nextthink = time + 0.1
    }

    function guide() {
        if (time >= ignitionTime + 1)
            glow.visible = false

        const pos = position
        const far = Math.max(Math.abs(pos.x), Math.abs(pos.y), Math.abs(pos.z))
        if (far > 40.96) {
            explode(null)
            return
        }
        const trace = Contents.pointContents(pos)
        if (trace.contents === Defs.contentsSky) {
            explodeInAir()
            return
        }

        let dir = root.forward
        if (launcher?.laserOn && launcher.visible) {
            const delta = launcher.dot.position.minus(pos)
            const line = physicsSystem.castRay(pos, delta, Layers.Normal, [owner.body])
            if (line.fraction >= 0.9 && delta.dotProduct(root.forward) > 0)
                dir = delta.normalized()
        }
        rotation = Quaternion.lookAt(pos, pos.plus(dir))

        // quite wrong a speed-up and turn, but it works well
        let v = body.getLinearVelocity()
        const speed = v.length()
        const water = trace.inWater
        if (time < ignitionTime + 1) {
            v = v.times(0.2).plus(dir.times(0.8 * speed + 4))
            if (v.length() > 20)
                v = v.normalized().times(20)
            if (water) {
                if (v.length() > 3)
                    v = v.normalized().times(3)
                particles.bubbleTrail(pos.minus(v.times(0.1)), pos, 4)
            }
        } else {
            v = v.times(0.2).plus(dir.times(0.798 * speed))
            if (!water && v.length() < 15) {
                explodeInAir()
                return
            }
        }
        body.setLinearVelocity(v)

        if (pos.minus(owner.position).length() > 81.92)
            guided = false
        if (time > ignitionTime + 6)
            guided = false

        th.nextthink = time + 0.1
    }

    function touched() {
        if (!solid)
            return

        const dir = velocity.normalized()
        const start = position.minus(dir.times(0.32))
        explode(physicsSystem.castRay(start, dir.times(0.64), Layers.World, []))
    }

    function explodeInAir() {
        const start = position.plus(Qt.vector3d(0, 0.08, 0))
        explode(physicsSystem.castRay(start, Qt.vector3d(0, -0.40, 0), Layers.World, []))
    }

    function explode(hit) {
        trail?.detach()
        subRemove()

        if (!hit)
            return
        const explosion = explosionComponent.createObject(world, { position: root.position, magnitude: 100 })
        explosion.release.connect(explosion.destroy)
        explosion.explode(hit)
        combat.t_radiusDamage(root, owner, 100, 2.5)
    }

    Combat {
        id: combat
    }
}
