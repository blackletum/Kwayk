// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Attack {
    id: root

    readonly property int eventBirth: 12

    property var babies: []
    property int born: 0

    signal babyDied()

    name: "birth"

    urgent: () => true

    onSequenceEvent: (event, options) => {
        if (event === root.eventBirth)
            root.bear()
    }

    Component {
        id: babyComponent
        Babycrab {}
    }

    BoxShape {
        id: column
        extents: Qt.vector3d(0.64, root.monster?.center.y ?? 0, 0.64)
    }

    function alive() {
        return babies.filter(baby => baby?.health > 0)
    }

    function crowded() {
        const trans = Qt.matrix4x4()
        trans.translate(monster.position.plus(Qt.vector3d(0, monster.center.y / 2, 0)))
        const hits = physicsSystem.collideShape(column, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [monster.body], 8)
        return hits.some(hit => hit.body2?.userData?.monster && hit.body2.userData.health > 0)
    }

    function mayAttack(enemy) {
        return alive().length < 20 && !crowded()
    }

    function bear() {
        const baby = babyComponent.createObject(world, {
            position: monster.position.plus(monster.center),
            eulerRotation: Qt.vector3d(0, monster.eulerRotation.y, 0),
            passes: [monster.body]
        })
        baby.hostile.enemy = target
        baby.died.connect(() => root.babyDied())
        babies = alive().concat([baby])
        monster.passes = babies.map(child => child.body)

        const floor = physicsSystem.castRay(monster.position.plus(Qt.vector3d(0, 0.1, 0)), Qt.vector3d(0, -0.5, 0),
                                            Layers.World, [])
        if (floor.fraction < 1)
            decals.spawnMommaBlob(floor.position, floor.normal)

        ++born
        pauseFinished = time + (born % 2 ? M.random(0.5, 2.5) : M.random(5, 10))
    }
}
