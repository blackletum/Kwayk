// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Tank {
    id: root

    classname: "func_tankrocket"

    Component {
        id: rocketComponent
        RpgRocket {}
    }

    Component {
        id: trailComponent
        TrailFollow {
            sprite: Qt.resolvedUrl("../Assets/sprites/smoke.png")
            frameCount: 5
            frameWidth: 32
            frameHeight: 64
            frameRate: 10
        }
    }

    function fire(count = 1) {
        const angles = eulerRotation
        const dir = Quaternion.fromEulerAngles(angles.x + 30, angles.y, angles.z).times(Qt.vector3d(0, 0, -1))
        for (let i = 0; i < count; ++i) {
            const rocket = rocketComponent.createObject(world, {
                position: muzzle,
                eulerRotation: angles,
                velocity: dir.times(2.5),
                owner: root,
                trailComponent: trailComponent
            })
            rocket.release.connect(() => rocket.destroy())
        }
    }
}
