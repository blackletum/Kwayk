// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int messageOnce: 1

    property string message: ""

    classname: "env_message"

    use: messageUse

    function messageUse(activator) {
        ui.hud.messages.show(message)
        if (spawnflags & messageOnce)
            subRemove()
    }
}
