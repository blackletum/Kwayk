// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    readonly property int shooterRepeatable: 1

    property Component shot: null
    property int count: 0
    property real speed: 0
    property real variance: 0
    property real life: 0
    property vector3d extent: Qt.vector3d(0, 0, 0)
    property vector3d angularVelocity: Qt.vector3d(0, 0, 0)

    property int shotsLeft: 0

    property int shootsounds: -1

    readonly property var materialRecords: [
        ["glass1", "glass2", "glass3"],                                        // 0 glass
        ["wood1", "wood2", "wood3"],                                           // 1 wood
        ["metal1", "metal2", "metal3"],                                        // 2 metal
        ["flesh1", "flesh2", "flesh3", "flesh5", "flesh6", "flesh7"],          // 3 flesh
        ["concrete1", "concrete2", "concrete3"]                                // 4 concrete
    ]

    classname: "env_shooter"
    solid: false
    use: shooterUse

    function shooterUse(activator, caller, useType, value) {
        if (shotsLeft <= 0)
            shotsLeft = Math.max(count, 1)
        if (!(spawnflags & shooterRepeatable))
            use = null
        shoot()
    }

    function shoot() {
        fire()
        shotsLeft--
        if (shotsLeft > 0)
            th.next(shoot, delay > 0 ? delay : 0.1)
    }

    function burst() {
        for (let i = 0; i < Math.max(count, 1); ++i)
            fire()
    }

    function hitRecords() {
        const names = materialRecords[shootsounds] ?? []
        return names.map(name => Qt.resolvedUrl("../Assets/sounds/debris/" + name + ".wav"))
    }

    function fire() {
        const spread = Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(variance)
        const dir = movedir.plus(spread).normalized()
        const shotLife = (life > 0 ? life : 25) * (0.95 + Math.random() * 0.1)
        const inside = Qt.vector3d(M.crandom() * extent.x, M.crandom() * extent.y, M.crandom() * extent.z).times(0.5)
        const offset = sceneRotation.times(inside)
        const fling = angularVelocity.crossProduct(offset)
        const properties = {
            position: scenePosition.plus(offset),
            velocity: dir.times(speed).plus(velocity).plus(fling),
            life: shotLife
        }
        if (shootsounds >= 0)
            properties.hitRecords = hitRecords()
        const ent = shot.createObject(world, properties)
        ent.release.connect(() => ent.destroy())
    }
}
