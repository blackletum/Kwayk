// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Sense {
    id: root

    property var source: null
    property vector3d position
    property real radius: 0
    property real dangerFinished: 0

    name: "danger"

    Connections {
        target: world

        function onDanger(source, position, radius) {
            if (!root.monster || root.monster.health <= 0)
                return
            const dist = position.minus(root.monster.position).length()
            if (dist > radius)
                return
            if (root.active() && source !== root.source && position.minus(root.monster.position).length() > root.position.minus(root.monster.position).length())
                return

            root.source = source
            root.position = position
            root.radius = radius
            root.dangerFinished = time + 1
            root.sensed({ source, position, radius })
        }
    }

    function active() {
        return time < dangerFinished && position.minus(monster.position).length() <= radius
    }
}
