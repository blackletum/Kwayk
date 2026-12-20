// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

ScriptedSequence {
    classname: "aiscripted_sequence"

    function canTake(ent) {
        if (!ent || typeof ent.startAction !== "function")
            return false
        if (!(ent.health > 0))
            return false
        return !ent.script
    }

    function prepare(ent) {
        ent.stopActions()
    }

    function sceneReady() {
        begin()
    }
}
