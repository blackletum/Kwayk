// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int autoRemoveOnFire: 1

    property int triggerstate: 0
    property string globalstate: ""

    readonly property int triggerType: {
        if (triggerstate === 0) return useOff
        if (triggerstate === 2) return useToggle
        return useOn
    }

    classname: "trigger_auto"

    Component.onCompleted: {
        th.think = autoThink
        th.nextthink = time + 0.1
    }

    function autoThink() {
        if (globalstate && game.globalStates[globalstate] !== 1)
            return

        useTargets(triggerType)
        if (spawnflags & autoRemoveOnFire)
            subRemove()
    }
}
