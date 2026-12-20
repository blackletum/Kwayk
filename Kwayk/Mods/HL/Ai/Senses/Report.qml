// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Sense {
    id: root

    property var sides: [monster?.side]

    name: "report"

    Connections {
        target: world
        enabled: root.monster?.health > 0

        function onEnemySpotted(source, position, radius) {
            if (source === root.monster || !root.sides.includes(source.side))
                return
            if (source.position.minus(root.monster.position).length() > radius)
                return
            root.sensed({ source, position })
        }
    }
}
