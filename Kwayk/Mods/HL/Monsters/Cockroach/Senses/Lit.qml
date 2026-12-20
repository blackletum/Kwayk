// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Sense {
    id: root

    name: "lit"

    function active() {
        const light = player?.flashlight
        if (!light?.visible)
            return false
        const from = light.scenePosition
        const delta = monster.position.plus(monster.center).minus(from)
        if (delta.length() >= 5)
            return false
        const halfCone = light.coneAngle / 2 * Math.PI / 180
        if (delta.normalized().dotProduct(light.forward) < Math.cos(halfCone))
            return false
        return physicsSystem.castRay(from, delta, Layers.World, []).fraction >= 1
    }
}
