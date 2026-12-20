// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int bloodRandomDirection: 1
    readonly property int bloodStream: 2
    readonly property int bloodFromPlayer: 4
    readonly property int bloodDecal: 8

    property int color: 0
    property real amount: 0
    readonly property bool yellow: color === 1
    readonly property int force: Math.floor(amount)

    classname: "env_blood"
    movedir: Qt.vector3d(1, 0, 0)
    use: bloodUse

    function bloodUse(activator, caller, useType, value) {
        const from = origin(activator)
        if (spawnflags & bloodStream)
            particles.bloodStream(from, direction(), yellow, Math.min(force, 255))
        else if (force > 0)
            particles.bloodSpray(from, yellow, Math.min(Math.max(Math.floor(Math.min(force, 255) / 10), 3), 16))

        if (spawnflags & bloodDecal)
            splat(activator)
    }

    function direction() {
        if (spawnflags & bloodRandomDirection)
            return Qt.vector3d(Math.random() * 2 - 1, Math.random(), Math.random() * 2 - 1)
        return movedir
    }

    function origin(activator) {
        if (!(spawnflags & bloodFromPlayer))
            return scenePosition
        const eyes = activator && activator.classname === "player" ? activator : player
        const from = eyes ? eyes.position.plus(eyes.view_ofs) : scenePosition
        return from.plus(Qt.vector3d(Math.random() * 0.2 - 0.1, Math.random() * 0.2 - 0.1, Math.random() * 0.2 - 0.1))
    }

    function splat(activator) {
        const from = origin(activator)
        const hit = physicsSystem.castRay(from, direction().times(force * 2 / 100), Layers.BP_Solid, Layers.Solid, [])
        if (hit.body && hit.fraction < 1)
            decals.spawnBloodDecal(hit.position, hit.normal, yellow)
    }
}
