// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Trigger {
    id: root

    classname: "trigger_monsterjump"

    touch: jumpTouch
    use: () => solid = !solid

    Component.onCompleted: {
        if (targetname)
            solid = false
    }

    function jumpTouch(other) {
        if (!other.monster || other.dead || other.health <= 0)
            return
        if (other.velocity.length() === 0)
            return
        const push = movedir.times(2).plus(Qt.vector3d(0, 1.5, 0))
        other.toss?.(push, true)
        solid = false
    }
}
