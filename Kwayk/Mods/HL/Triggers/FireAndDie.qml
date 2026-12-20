// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    classname: "fireanddie"
    caps: capMaster

    Component.onCompleted: Qt.callLater(fire)

    function fire() {
        useTargets(useToggle)
        subRemove()
    }
}
