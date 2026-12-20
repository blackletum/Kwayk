// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    classname: "trigger_gravity"

    touch: gravityTouch

    function gravityTouch(other) {
        if (other.classname !== "player")
            return

        other.gravity = gravity
    }
}
