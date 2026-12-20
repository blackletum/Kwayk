// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    readonly property int counterNoMessage: 1

    property int count: 2

    classname: "trigger_counter"

    wait: -1

    use: counterUse

    function counterUse(activator, caller, useType, value) {
        root.activator = activator

        count--

        if (count < 0)
            return

        const tell = activator?.classname === "player" && !(spawnflags & counterNoMessage)

        if (count !== 0) {
            if (tell) {
                if (count >= 4)
                    console.log("There are more to go...")
                else if (count === 3)
                    console.log("Only 3 more to go...")
                else if (count === 2)
                    console.log("Only 2 more to go...")
                else
                    console.log("Only 1 more to go...")
            }
            return
        }

        if (tell)
            console.log("Sequence completed!")

        multi_trigger()
    }
}
