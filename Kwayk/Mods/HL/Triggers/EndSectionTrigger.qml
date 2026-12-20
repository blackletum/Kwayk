// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Trigger {
    property string section: ""

    classname: "trigger_endsection"

    use: () => {
        subRemove()
        // later: the map is unloaded, this one with it
        Qt.callLater(() => cmds.command = "disconnect\n")
    }
}
