// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Sense {
    id: root

    property real speed: 0

    property var pusher: null

    name: "push"

    Think { id: th }

    Connections {
        target: root.monster

        function onTouched(other) {
            if (other !== player || root.monster.health <= 0)
                return
            if (Math.abs(other.velocity.x) + Math.abs(other.velocity.z) <= root.speed)
                return

            if (!root.pusher)
                root.sensed({ other })
            root.pusher = other
            th.next(() => root.pusher = null)
        }
    }
}
