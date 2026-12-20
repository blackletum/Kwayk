// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

Trigger {
    id: root

    readonly property int noMessage: 1

    property int count: 2

    classname: "trigger_counter"

    wait: -1

    use: counter_use

    visible: false

    function counter_use(activator) {
        root.activator = activator;
        count--;

        if (count < 0)
            return

        const tell = activator?.classname === "player" && !(spawnflags & noMessage)

        if (count !== 0) {
            if (tell) {
                if (count >= 4)
                    ui.centerprint("There are more to go...")
                else if (count === 3)
                    ui.centerprint("Only 3 more to go...")
                else if (count === 2)
                    ui.centerprint("Only 2 more to go...")
                else
                    ui.centerprint("Only 1 more to go...")
            }
            return
        }

        if (tell)
            ui.centerprint("Sequence completed!")

        enemy = activator
        multi_trigger()
    }
}
