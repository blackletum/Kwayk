// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import Kwayk.Mods.LQ as LQ

Item {
    property var warpEffect: null
    property var teleportEffect: null
    property var transitionEffect: null

    Component {
        id: warpComponent
        LQ.WarpEffect {}
    }

    Component {
        id: teleportComponent
        LQ.TeleportEffect {}
    }

    Component {
        id: transitionComponent
        LQ.TransitionEffect {}
    }

    Connections {
        target: vars
        function onValueChanged(name, value) {
            if (name === "r_teleporteffect" || name === "r_transitioneffect")
                updateEffects()
        }
    }

    Component.onCompleted: {
        warpEffect = warpComponent.createObject(view.scene)
        teleportEffect = teleportComponent.createObject(view.scene)
        transitionEffect = transitionComponent.createObject(view.scene)
    }

    function updateEffects() {
        const effects = []
        for (let i = 0; i < view.env.effects.length; ++i) {
            const effect = view.env.effects[i]
            if (effect !== warpEffect && effect !== teleportEffect && effect !== transitionEffect)
                effects.push(effect)
        }
        if (warpEffect)
            effects.push(warpEffect)
        if (teleportEffect && game.r_teleporteffect?.value !== 0)
            effects.push(teleportEffect)
        if (transitionEffect && game.r_transitioneffect?.value !== 0)
            effects.push(transitionEffect)
        view.env.effects = effects
    }
}
