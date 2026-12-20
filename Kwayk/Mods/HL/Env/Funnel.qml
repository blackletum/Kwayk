// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int funnelReverse: 1

    classname: "env_funnel"

    use: funnelUse

    function funnelUse(activator, caller, useType, value) {
        if (removed)
            return

        particles.funnel(scenePosition, spawnflags & funnelReverse)
        subRemove()
    }
}
