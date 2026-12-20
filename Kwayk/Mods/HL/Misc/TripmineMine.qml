// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Entity {
    id: root

    readonly property int mineFastPowerUp: 1

    property var owner: null
    property var support: null
    property real powerUpTime: 0
    property bool armed: false
    property bool exploded: false
    property vector3d beamEnd: Qt.vector3d(0, 0, 0)
    property real beamLength: 0
    // made in the world's context: outlives the mine
    readonly property Component explosionComponent: world.createComponent(Qt.resolvedUrl("../Env/Explosion.qml"))

    classname: "monster_tripmine"
    componentUrl: Qt.resolvedUrl("TripmineMine.qml")
    footing: "air"
    mins: Qt.vector3d(-0.08, -0.08, -0.08)
    maxs: Qt.vector3d(0.08, 0.08, 0.08)
    solid: false
    health: 1
    takedamage: damageYes
    pain: detonate
    die: detonate

    Component {
        id: bodyComponent
        Body {
            userData: world
            shape: BoxShape { extents: root.size }
            objectLayer: Layers.Solid
            motionType: Body.Static
            allowDynamicOrKinematic: true
            motionQuality: Body.LinearCast
            activation: Body.DontActivate
        }
    }

    Combat {
        id: combat
    }

    Assets.V_tripmine {
        id: mineModel
    }

    Sound {
        id: mineDeploySound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/mine_deploy.wav")
    }

    Sound {
        id: mineChargeSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.2
        length: 4.1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/mine_charge.wav")
    }

    Sound {
        id: mineActivateSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/mine_activate.wav")
    }

    StudioAnimator {
        model: mineModel
        sequences: [{ name: "world", index: 7, startFrame: 0, endFrame: 2500, fps: 30, numFrames: 76 }]
        bodyParts: [
            { name: "hands", models: ["hands_0", ""] },
            { name: "mine", models: ["mine_0", "mine_1"] }
        ]
        body: 3
        frameRate: 0
        Component.onCompleted: Qt.callLater(setupBones)
    }

    BeamPoints {
        id: beam
        parent: world
        visible: root.armed && !root.removed
        sprite: Qt.resolvedUrl("../Assets/sprites/laserbeam.png")
        startPos: root.beamEnd
        endPos: root.position
        beamColor: "#00d6c6"
        brightness: 64 / 255
        beamWidth: 0.01
        speed: 25.5
        freq: time * speed
    }

    Connections {
        target: world
        enabled: beam.visible
        function onPhysics() { root.updateBeam() }
    }

    Connections {
        target: root.support?.userData && root.support.userData !== world ? root.support.userData : null
        enabled: !root.exploded && !root.removed
        function onPositionChanged() { root.detach() }
        function onEulerRotationChanged() { root.detach() }
        function onRelease() { root.detach() }
    }

    Component.onCompleted: {
        powerUpTime = time + (spawnflags & mineFastPowerUp ? 1 : 2.5)
        if (owner) {
            mineDeploySound.play()
            mineChargeSound.play()
        }
        body = bodyComponent.createObject(world, { position: root.position })
        body.position = Qt.binding(() => root.position)
        th.next(powerUp, 0.1)
    }

    function saveOwnState() {
        return mineState()
    }

    function restoreOwnState(state, shift) {
        restoreMine(state, shift)
    }

    function mineState() {
        return {
            position: position.times(1),
            angles: eulerRotation.times(1),
            owner: game.entityRef(owner),
            armed,
            powerUpLeft: Math.max(0, powerUpTime - time),
            fallen: body?.motionType === Body.Dynamic,
            exploded
        }
    }

    function restoreMine(state, shift) {
        if (state.exploded) {
            body.destroy()
            body = null
            subRemove()
            return
        }
        owner = game.entityOf(state.owner)
        position = state.position.plus(shift)
        eulerRotation = state.angles
        powerUpTime = time + state.powerUpLeft
        support = state.fallen ? null : findSupport()
        if (!support)
            fall()
    }

    function findSupport() {
        const hit = physicsSystem.castRay(position, forward.times(-0.16), Layers.Normal, [body])
        return hit.body && hit.fraction < 1 ? hit.body : null
    }

    function detach() {
        if (!support || removed || exploded)
            return
        support = null
        fall()
    }

    function fall() {
        body.position = position
        // not in Jolt yet
        if (body.bodyID)
            body.setPositionAndRotation(position, eulerRotation, Body.DontActivate)
        body.objectLayer = Layers.Toss
        body.motionType = Body.Dynamic
        solid = true
        if (body.bodyID)
            body.activate()
        position = Qt.binding(() => body.position)
        rotation = Qt.binding(() => body.rotation)
    }

    function powerUp() {
        if (time <= powerUpTime) {
            th.next(powerUp, 0.1)
            return
        }
        // or the first frame points at the origin
        beamLength = 20.48 * updateBeam().fraction
        solid = true
        armed = true
        mineActivateSound.play()
        th.next(watch, 0.1)
    }

    function traceBeam() {
        return physicsSystem.castRay(position, forward.times(20.48), Layers.Normal, [body])
    }

    function updateBeam() {
        const trace = traceBeam()
        beamEnd = position.plus(forward.times(20.48 * trace.fraction))
        beam.rebuild()
        return trace
    }

    function watch() {
        const length = 20.48 * traceBeam().fraction
        if (Math.abs(length - beamLength) > 0.02048) {
            th.next(explode, 0.1 + Math.random() * 0.2)
            return
        }
        th.next(watch, 0.1)
    }

    function detonate(attacker) {
        owner = attacker
        explode()
    }

    function explode() {
        if (removed || exploded)
            return
        exploded = true
        takedamage = damageNo
        support = null
        solid = false
        armed = false
        visible = false
        const start = position.plus(forward.times(0.08))
        const trace = physicsSystem.castRay(start, forward.times(-0.72), Layers.Normal, [body])
        position = position
        rotation = rotation
        body?.destroy()
        const explosion = explosionComponent.createObject(world, { position: root.position, magnitude: 150 })
        explosion.release.connect(explosion.destroy)
        explosion.explode(trace)
        combat.t_radiusDamage(root, owner ?? root, 150, 3.75)
        subRemove()
    }
}
