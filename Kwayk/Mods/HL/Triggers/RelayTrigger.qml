// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int relayRemoveOnFire: 1

    property int triggerstate: 0

    readonly property int triggerType: {
        if (triggerstate === 0) return useOff
        if (triggerstate === 2) return useToggle
        return useOn
    }

    classname: "trigger_relay"

    use: relayUse

    function relayUse(activator) {
        root.activator = activator
        useTargets(triggerType)
        if (spawnflags & relayRemoveOnFire)
            subRemove()
    }
}
