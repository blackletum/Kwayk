// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Node {
    id: root

    property var owner: null
    property real angle: 0
    readonly property real radius: M.random(2.4, 4.8)
    readonly property real height: M.random(1.2, 3.6)
    readonly property real turn: (Math.random() < 0.5 ? -1 : 1) * M.random(1.2, 2.8) / radius
    readonly property real phase: M.random(0, 2 * Math.PI)
    readonly property real bobRate: M.random(0.5, 1.5)
    property vector3d velocity: Qt.vector3d(0, 0, 0)
    property bool placed: false
    property var from: null
    property real bornAt: 0
    property real drawnAt: -1
    property var beam: null

    readonly property real drawnFor: drawnAt >= 0 ? time - drawnAt : 0

    SpriteModel {
        source: Qt.resolvedUrl("../../Assets/sprites/muzzleflash3.png")
        renderMode: RenderMode.Add
        color: Qt.rgba(1, 224 / 255, 192 / 255, 1)
        alphaFactor: Math.max(0, 1 - root.drawnFor / 3)
        width: 1.28 * (1 + root.drawnFor)
        height: width
    }

    Component {
        id: beamComponent
        BeamPoints {
            sprite: Qt.resolvedUrl("../../Assets/sprites/lgtning.png")
            frameCount: 3
            beamColor: Qt.rgba(1, 0.5, 0, 1)
            beamWidth: 0.1
            amplitude: 0.3
        }
    }

    Connections {
        target: world

        function onPhysics() {
            if (root.drawnAt < 0)
                root.circle(frameTime)
            else
                root.floatUp(frameTime)
        }
    }

    Component.onCompleted: bornAt = time
    Component.onDestruction: beam?.destroy()

    function circle(dt) {
        angle += turn * dt
        const bob = 0.5 * Math.sin(time * bobRate + phase)
        const goal = owner.position.plus(Qt.vector3d(Math.cos(angle) * radius, height + bob, Math.sin(angle) * radius))
        const flown = time - bornAt
        if (from && flown < 1) {
            position = from.times(1 - flown).plus(goal.times(flown))
            return
        }
        if (!placed) {
            position = goal
            placed = true
            return
        }
        velocity = velocity.plus(goal.minus(position).times(2 * dt)).times(1 - 0.8 * dt)
        const step = velocity.times(dt)
        const hit = physicsSystem.castRay(position, step, Layers.World, [])
        if (hit.fraction < 1) {
            velocity = velocity.minus(hit.normal.times(2 * velocity.dotProduct(hit.normal)))
            position = hit.position.plus(hit.normal.times(0.04))
            return
        }
        position = position.plus(step)
    }

    function draw() {
        drawnAt = time
        beam = beamComponent.createObject(world, { startNode: root, endNode: owner })
    }

    function floatUp(dt) {
        position = position.plus(Qt.vector3d(0, 0.5 * dt, 0))
        beam.rebuild()
        if (drawnFor > 5)
            destroy()
    }
}
