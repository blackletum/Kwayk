// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Sense {
    id: root

    property var source: null

    name: "hurt"

    onSourceChanged: {
        if (source)
            th.next(watch)
    }

    Think {
        id: th
        running: root.source !== null && root.monster?.health > 0
    }

    Connections {
        target: root.monster

        function onHurt(attacker) {
            if (attacker)
                root.source = attacker
        }
    }

    function saveState() {
        return { source: game.entityRef(source) }
    }

    function restoreState(state) {
        source = game.entityOf(state.source)
    }

    function watch() {
        if (!(source?.health > 0)) {
            source = null
            return
        }
        th.next(watch)
        if (source.position.minus(monster.position).length() < 8)
            sensed({ source })
    }
}
