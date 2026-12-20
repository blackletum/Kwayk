// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int lightStartOff: 1

    property int style: 0
    property string pattern: "m"

    classname: "light"
    solid: false

    use: lightUse

    Component.onCompleted: {
        if (style >= 32)
            lightstyle(style, (spawnflags & lightStartOff) ? "a" : pattern)
    }

    function saveOwnState() {
        return { off: !!(spawnflags & lightStartOff) }
    }

    function restoreOwnState(state) {
        if (style >= 32)
            lightstyle(style, state.off ? "a" : pattern)
    }

    function lightUse(other, caller, useType = useToggle) {
        activator = other
        if (style < 32)
            return

        const off = spawnflags & lightStartOff
        if ((useType === useOn && !off) || (useType === useOff && off))
            return
        spawnflags ^= lightStartOff
        lightstyle(style, (spawnflags & lightStartOff) ? "a" : pattern)
    }
}
