// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    readonly property int changeUseOnly: 2

    property string nextMap: ""
    property string landmark: ""
    property string changetarget: ""
    property real changedelay: 0

    classname: "trigger_changelevel"

    touch: (spawnflags & changeUseOnly) ? null : changeTouch
    use: changeUse

    function changeTouch(other) {
        if (other !== player)
            return
        if (player.health <= 0)
            return
        // not in the world yet while the map settles
        if (currentState !== gameState)
            return

        changeLevel(other)
    }

    function changeUse(activator) {
        changeLevel(activator)
    }

    function changeLevel(activator) {
        if (game.changing)
            return
        const volume = world.find("targetname", landmark).find(ent => ent.classname === "trigger_transition")
        if (volume && !volume.holds(player))
            return

        root.activator = activator
        useTargets()
        game.changelevel(nextMap, landmark, changetarget, changedelay, volume ?? null)
    }
}
