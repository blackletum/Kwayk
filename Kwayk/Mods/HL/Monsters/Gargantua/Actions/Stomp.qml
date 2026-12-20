// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    readonly property int eventStomp: 5

    property var seenFor: () => 0

    name: "stomp"

    onSequenceEvent: (event, options) => {
        if (event === root.eventStomp)
            root.stomp()
    }

    Shake {
        id: shake
        parent: world
        amplitude: 12
        frequency: 100
        duration: 2
        radius: 10
    }

    Sound {
        id: garStomp1Sound
        ent: monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.9
        source: Qt.resolvedUrl("../../../Assets/sounds/garg/gar_stomp1.wav")
    }

    Component {
        id: fireComponent
        StompFire {}
    }

    function mayAttack(enemy) {
        return seenFor() >= 5
    }

    function playAnimation(params) {
        pauseFinished = time + 12
        monster.animate(pickSequence(), "ONCE")
    }

    function stomp() {
        shake.position = monster.position
        shake.use(monster, monster, shake.useOn, 0)
        garStomp1Sound.play()

        const feet = monster.position.plus(Qt.vector3d(0, 0.1, 0))
        const floor = physicsSystem.castRay(feet, Qt.vector3d(0, -0.5, 0), Layers.World, [])
        if (floor.fraction < 1)
            decals.spawnStompDecal(floor.position, floor.normal)

        if (!target)
            return
        const start = monster.position.plus(Qt.vector3d(0, 0.6, 0)).plus(monster.forward.times(0.35))
        const way = center(target).minus(start).normalized().times(10)
        const wall = physicsSystem.castRay(start, way, Layers.World, [])
        const end = wall.fraction < 1 ? wall.position : start.plus(way)
        fireComponent.createObject(world, { owner: monster, start, end })
    }
}
