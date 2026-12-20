// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2007-2010 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    property bool monster: false
    property bool bleeds: false
    property real bulletScale: 1
    property var armor: null
    property var hitDamage: null
    property var hurtBy: []
    property vector3d groundVelocity: Qt.vector3d(0, 0, 0)
    property real mass: 80
    property bool yellowBlood: false
    property real bloodScale: 1
    property vector3d angles: Qt.vector3d(0, 0, 0)
    property var navigationObstacle: null
    property bool gibbed: false
    property bool canOpenDoors: false

    property int objectLayer: solid ? Layers.Actor : Layers.Item
    property var passes: []
    property real friction: 1
    property bool bounced: false

    property real characterPadding: 0.02

    property alias modelComponent: modelLoader.sourceComponent
    property alias modelVisible: modelLoader.visible
    readonly property alias modelItem: modelLoader.item

    readonly property alias shape: shape
    readonly property alias updateSettings: updateSettings
    readonly property alias characterContactListener: characterContactListener

    movetype: "walk"

    Component.onCompleted: createBody()

    function createBody() {
        body = characterComponent.createObject(world, {
            position: position.plus(center),
            eulerRotation,
            innerBodyShapeLayer: objectLayer,
            supportingVolume: Qt.vector4d(0, 1, 0, -root.size.x / 2),
            mass
        })
        createObstacle()
    }

    function createObstacle() {
        const pos = Qt.vector3d(position.x, position.y + mins.y, position.z)
        navigationObstacle = obstacleComponent.createObject(world, { position: pos })
    }

    ExtendedUpdateSettings {
        id: updateSettings
        walkStairsStepUp: Qt.vector3d(0, 0.18, 0)
        stickToFloorStepDown: Qt.vector3d(0, -0.05, 0)
        walkStairsMinStepForward: 0.04
        walkStairsStepForwardTest: 0.20
        walkStairsCosAngleForwardContact: Math.cos(80 * Math.PI / 180)
    }

    RotatedTranslatedShape {
        id: shape
        shape: CapsuleShape {
            height: Math.max(0, root.size.y - root.size.x)
            diameter: root.size.x - 2 * root.characterPadding
        }
        y: Math.max(root.size.x, root.size.y) / 2
    }

    CharacterContactListener {
        id: characterContactListener
        passes: root.passes
    }

    Loader3D {
        id: modelLoader
    }

    Component {
        id: obstacleComponent

        NavigationCylinderObstacle {
            diameter: root.size.x + 0.08
            height: root.size.y
        }
    }

    Component {
        id: characterComponent

        CharacterVirtual {
            userData: root
            maxStrength: 500
            characterContactListener: root.characterContactListener
            shape: root.shape
            innerBodyShape: solid ? root.shape : null
            characterPadding: root.characterPadding
            predictiveContactDistance: 0.1
            penetrationRecoverySpeed: 1
        }
    }

    function updatePosition() {
        if (!body)
            return

        if (groundEntity) {
            body.updateGroundVelocity()
            groundVelocity = body.getGroundVelocity()
        }

        // Adapted from xash3d-fwgs (GPLv3): engine/server/sv_phys.c, base velocity added to the move.
        body.setLinearVelocity(velocity.plus(groundVelocity).plus(baseVelocity))
        body.extendedUpdate(frameTime, physicsSystem.gravity, updateSettings, objectLayer, [body].concat(passes))
        position = body.position.minus(center)
        onGround = body.isSupported()

        if (body.getGroundState() === CharacterVirtual.OnGround
                && !body.isSlopeTooSteep(body.getGroundNormal())) {
            groundVelocity = body.getGroundVelocity()
            const ground = body.getGroundBody()
            groundEntity = ground?.userData ?? null
            if (movetype === "walk")
                velocity.y = 0
        } else {
            groundVelocity = Qt.vector3d(0, 0, 0)
            groundEntity = null
        }

        const pos = Qt.vector3d(position.x, position.y + mins.y, position.z)
        if (navigationObstacle && navigationObstacle.position.minus(pos).length() > 0.16)
            navigationObstacle.position = pos
    }

    function teleport(pos) {
        position = pos
        const bottom = pos.plus(Qt.vector3d(0, mins.y - 0.02, 0))
        // right after spawn the character is not made yet
        body.position = bottom
        body.teleport(bottom, objectLayer, [body].concat(passes))
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/server/sv_pmove.c, base velocity momentum.
    function updateBaseVelocity() {
        if (onGround && groundEntity?.onConveyor && groundEntity.solid) {
            const belt = groundEntity.movedir.times(groundEntity.speed)
            baseVelocity = flags & Defs.flBaseVelocity ? baseVelocity.plus(belt) : belt
            flags |= Defs.flBaseVelocity
        }

        if (!(flags & Defs.flBaseVelocity)) {
            velocity = velocity.plus(baseVelocity.times(1 + frameTime * 0.5))
            baseVelocity = Qt.vector3d(0, 0, 0)
        }

        flags &= ~Defs.flBaseVelocity
    }

    Component {
        id: gibComponent
        Gib {}
    }

    Component {
        id: hgibsComponent
        Assets.Hgibs {}
    }

    Component {
        id: agibsComponent
        Assets.Agibs {}
    }

    function velocityForDamage(health) {
        const center = absmin.plus(absmax).times(0.5)
        const from = player.position.plus(player.center).minus(Qt.vector3d(0, 0.1, 0))
        const aside = Qt.vector3d(M.random(-0.25, 0.25), M.random(-0.25, 0.25), M.random(-0.25, 0.25))
        let v = center.minus(from).normalized().plus(aside).times(M.random(6, 8))

        if (health > -50)
            v = v.times(0.7)
        else if (health > -200)
            v = v.times(2)
        else
            v = v.times(4)

        return v.length() > 15 ? v.normalized().times(15) : v
    }

    function randomGib() {
        return yellowBlood ? Math.floor(Math.random() * 4) : 1 + Math.floor(Math.random() * 5)
    }

    function throwGib(part, health) {
        const spot = Qt.vector3d(Math.random(), Math.random(), Math.random())
        const size = absmax.minus(absmin)
        const position = absmin.plus(Qt.vector3d(size.x * spot.x, size.y * spot.y + 0.01, size.z * spot.z))
        return makeGib(part, yellowBlood, position, velocityForDamage(health))
    }

    function makeGib(part, yellow, position, velocity) {
        const avelocity = Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(10)
        const gib = gibComponent.createObject(world, {
            position,
            velocity,
            avelocity,
            model: yellow ? agibsComponent : hgibsComponent,
            part,
            yellow
        })
        gib.release.connect(() => gib.destroy())
        return gib
    }

    function gib() {
        for (let i = 0; i < 4; ++i)
            throwGib(randomGib(), health)
        throwHead(health)
    }

    function throwHead(health) {
        th.nextthink = -1
        movetype = "none"
        takedamage = damageNo
        root.ragdoll?.destroyBody()
        solid = false
        view_ofs = Qt.vector3d(0, 0, 0)
        modelItem.visible = false
        const head = throwGib(yellowBlood ? randomGib() : 0, health)
        head.lie = Infinity
        position = Qt.binding(() => head.position)
        gibbed = true
    }

    function hitBodyIDs() {
        const ids = root.hitbox ? [root.hitbox.bodyID] : []
        for (const part of root.ragdoll?.body?.parts ?? [])
            ids.push(part.body.bodyID)
        return ids
    }

    function bounceOff(normal) {
        if (normal.y > 0.1)
            return
        const into = velocity.dotProduct(normal)
        if (into >= 0)
            return

        // Jolt slides along a ceiling but keeps the velocity
        if (normal.y < 0) {
            velocity = velocity.minus(normal.times(into))
            return
        }

        if (friction === 1 || bounced)
            return
        bounced = true
        velocity = velocity.minus(normal.times(into * (2 - friction)))
    }

    function addGravity() {
        velocity.y += physicsSystem.gravity.y * gravity * frameTime
    }
}
