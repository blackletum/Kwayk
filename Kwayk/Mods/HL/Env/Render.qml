// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int renderKeepFx: 1
    readonly property int renderKeepAmt: 2
    readonly property int renderKeepMode: 4
    readonly property int renderKeepColor: 8

    classname: "env_render"

    use: renderUse

    function renderUse(activator, caller, useType, value) {
        if (!target)
            return

        const targets = world.find("targetname", target)
        for (const ent of targets)
            apply(ent)
    }

    function apply(ent) {
        if (!(spawnflags & renderKeepFx))
            ent.renderfx = renderfx
        if (!(spawnflags & renderKeepAmt))
            ent.renderamt = renderamt
        if (!(spawnflags & renderKeepMode))
            ent.rendermode = rendermode
        if (!(spawnflags & renderKeepColor))
            ent.rendercolor = rendercolor
    }
}
