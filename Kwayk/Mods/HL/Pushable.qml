// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M
import "js/contents.js" as Contents
import "js/helpers.js" as Helpers

Entity {
    id: root

    property real mass: 0
    property bool grabbable: true
    property bool grabbed: false
    property real throwScale: 1
    property var thrower: null
    property real buoyancy: 2
    property real waterDrag: 0.5
    property real pushFinished: 0
    property bool pushing: false

    classname: "func_pushable"

    onGrabbedChanged: {
        if (grabbed)
            stopPushing()
    }

    Component.onCompleted: {
        // on every map but the first Jolt has made the body already
        if (targetname === "sample_cart2") {
            body.allowedDOFs = Body.TranslationX | Body.TranslationY | Body.TranslationZ | Body.RotationY
        } else {
            body.allowedDOFs = Body.All
            body.offsetCenterOfMass = Qt.vector3d((Math.random() - 0.5) * 0.2 * size.x,
                                                  (Math.random() - 0.5) * 0.2 * size.y,
                                                  (Math.random() - 0.5) * 0.2 * size.z)
        }
        body.mass = mass > 0 ? mass : 60
        // Jolt moves a made body itself
        body.position = body.position.plus(root.position)
        if (body.bodyID)
            body.setPositionAndRotation(body.position, body.eulerRotation)
        root.position = Qt.binding(function() { return body.position })
    }

    Combat {
        id: combat
    }

    Sound {
        id: pushbox1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 1.2
        source: Qt.resolvedUrl("Assets/sounds/debris/pushbox1.wav")
    }

    Sound {
        id: pushbox2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 1.2
        source: Qt.resolvedUrl("Assets/sounds/debris/pushbox2.wav")
    }

    Sound {
        id: pushbox3Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 1.2
        source: Qt.resolvedUrl("Assets/sounds/debris/pushbox3.wav")
    }

    Connections {
        target: world
        enabled: !grabbed && solid
        function onPhysics() {
            root.push()
        }
    }

    Connections {
        target: root.thrower ? root.body : null
        function onBodyContact(other) {
            const ent = other?.userData
            const by = root.thrower
            root.thrower = null
            if (ent?.classname === "func_breakable")
                combat.t_damage(ent, root, by, 1)
        }
    }

    function push() {
        const velocity = body.getLinearVelocity()
        const along = Qt.vector3d(velocity.x, 0, velocity.z).length()
        if (along <= 0.1 || Math.abs(velocity.y) >= 0.2) {
            stopPushing()
            return
        }

        const depth = size.y / 2 + 0.05
        const floor = physicsSystem.castRay(position, Qt.vector3d(0, -depth, 0), Layers.World, [body])
        if (!floor.body || floor.fraction >= 1) {
            stopPushing()
            return
        }

        if (time < pushFinished)
            return
        pushFinished = time + 0.7
        pushing = true
        Helpers.randomItem([pushbox1Sound, pushbox2Sound, pushbox3Sound]).play()
    }

    function stopPushing() {
        if (!pushing)
            return
        pushing = false
        pushFinished = 0
        pushbox1Sound.stop()
        pushbox2Sound.stop()
        pushbox3Sound.stop()
    }

    function saveOwnState() {
        return {
            position: body.position.times(1),
            rotation: body.rotation.times(1),
            velocity: body.getLinearVelocity(),
            angularVelocity: body.getAngularVelocity()
        }
    }

    function restoreOwnState(state) {
        restoreBody(state, Qt.vector3d(0, 0, 0))
    }

    function saveGlobal() {
        return Object.assign({ removed }, saveOwnState())
    }

    function restoreGlobal(state, shift) {
        if (state.removed)
            subRemove()
        else
            restoreBody(state, shift)
    }

    // Jolt moves a made body itself
    function restoreBody(state, shift) {
        body.position = state.position.plus(shift)
        body.rotation = state.rotation
        if (!body.bodyID)
            return
        body.setPositionAndRotation(body.position, body.eulerRotation)
        body.setLinearVelocity(state.velocity)
        body.setAngularVelocity(state.angularVelocity)
    }

    function copyState() {
        return { classname, brush: brushState(), mins: mins.times(1), maxs: maxs.times(1), state: saveState() }
    }

    function brushState() {
        if (body instanceof PushableBody)
            return body.brush

        let model = null
        for (const child of body.children) {
            if (child instanceof Model)
                model = child
        }
        const hull = body.shape.shape
        const url = source => source ? Qt.resolvedUrl(source.source, source).toString() : ""
        const frames = maps => maps.map(map => ({
            colorMap: url(map.colorMap),
            fullbrightColorMap: url(map.fullbrightColorMap)
        }))
        const materials = []
        for (const material of model.materials) {
            materials.push({
                frameMaps: frames(material.frameMaps),
                alternateFrameMaps: frames(material.alternateFrameMaps),
                frameDuration: material.frameDuration,
                frameCount: material.frameCount,
                alternateFrameCount: material.alternateFrameCount
            })
        }
        return {
            hull: url(hull),
            hullOffset: body.shape.position.times(1),
            mesh: url(model),
            meshOffset: model.position.times(1),
            materials,
            lightmap: url(world.lightmapTexture),
            friction: body.friction,
            restitution: body.restitution
        }
    }

    function throwBody(origin, damage) {
        const up = Qt.vector3d(0, 1, 0)
        const center = body.getCenterOfMassPosition()
        const direction = center.minus(origin.minus(up.times(0.1))).normalized()
        const speed = Math.min(damage * 0.05, 5) * throwScale * M.random(0.8, 1.2)

        const velocity = direction.plus(up.times(1.5)).normalized().times(speed)
        const angularVelocity = direction.crossProduct(up).times(speed * 3)

        body.activate()
        body.setLinearVelocity(body.getLinearVelocity().plus(velocity))
        body.setAngularVelocity(body.getAngularVelocity().plus(angularVelocity))
    }

    Connections {
        target: world
        enabled: !grabbed && solid
        function onPhysics() {
            const trans = Qt.matrix4x4()
            trans.translate(body.position)
            trans.rotate(body.rotation)
            const touched = []
            const hits = physicsSystem.collideShape(body.shape, trans, Qt.vector3d(0, 0, 0),
                                                    Layers.BP_NonSolid, Layers.NonSolid, [body], 8)
            for (let i = 0; i < hits.length; ++i)
                touched.push(hits[i].body2)
            // the world's water has no inside
            const points = physicsSystem.collidePoint(position, Layers.BP_NonSolid, Layers.NonSolid, [])
            for (let i = 0; i < points.length; ++i)
                touched.push(points[i].body)

            let inWater = false
            for (const other of touched) {
                if (other && Contents.isWater(Contents.bodyContents(other)))
                    inWater = true
            }
            if (!inWater)
                return

            const reach = size.length() / 2
            const surface = Contents.waterSurface(position, reach) ?? position.plus(Qt.vector3d(0, reach, 0))

            body.applyBuoyancyImpulse(surface, Qt.vector3d(0, 1, 0), buoyancy, waterDrag, 0.3,
                                      Qt.vector3d(0, 0, 0), physicsSystem.gravity, frameTime)
        }
    }
}
