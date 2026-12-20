// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    property int flockSize: 8
    property real flockRadius: 1.28
    property var flyers: []

    classname: "monster_flyer_flock"

    Component {
        id: flyerComponent
        Flyer {}
    }

    Component.onCompleted: {
        for (let i = 0; i < flockSize; ++i) {
            const spread = Qt.vector3d(M.random(-flockRadius, flockRadius), M.random(0, 0.16), M.random(-flockRadius, flockRadius))
            const flyer = flyerComponent.createObject(world, {
                position: position.plus(spread),
                eulerRotation,
                leader: flyers[0] ?? null
            })
            flyers = flyers.concat([flyer])
        }
        for (const flyer of flyers)
            flyer.flock = flyers
        th.next(watch, 0.1)
    }

    Component.onDestruction: {
        for (const flyer of flyers)
            flyer.destroy()
    }

    function watch() {
        if (player && player.position.minus(position).length() < 32) {
            for (const flyer of flyers)
                flyer.takeOff()
            return
        }
        th.next(watch, 0.1)
    }
}
