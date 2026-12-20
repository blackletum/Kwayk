// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int globalOff: 0
    readonly property int globalOn: 1
    readonly property int globalToggle: 3

    property string globalstate: ""
    property int triggermode: globalToggle

    classname: "env_global"

    use: globalUse

    Component.onCompleted: {
        if (!globalstate)
            subRemove()
    }

    function globalUse(activator, caller, useType, value) {
        if (triggermode === globalOff)
            game.setGlobalState(globalstate, false)
        else if (triggermode === globalOn)
            game.setGlobalState(globalstate, true)
        else if (triggermode === globalToggle)
            game.setGlobalState(globalstate, game.globalStates[globalstate] !== 1)
    }
}
