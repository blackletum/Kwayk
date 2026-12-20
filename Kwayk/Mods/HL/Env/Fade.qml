// Adapted from Xash3D FWGS, original code Copyright (C) 2008 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    readonly property int fadeFrom: 1
    readonly property int fadeModulate: 2
    readonly property int fadeActivatorOnly: 4

    property real duration: 0
    property real holdtime: 0

    property real fadeSpeed: 0
    property real fadeEnd: 0
    property real fadeReset: 0

    readonly property bool fadeOut: !(spawnflags & fadeFrom)

    classname: "env_fade"
    use: fadeUse

    Connections {
        target: world
        enabled: player && player.activeFade === root

        function onPhysics() {
            root.calc()
        }
    }

    function fadeUse(activator, caller, useType, value) {
        if (player && (!(spawnflags & fadeActivatorOnly) || activator === player))
            start()

        root.activator = activator
        useTargets(useToggle)
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/parse/cl_parse.c, CL_ParseScreenFade.
    function start() {
        fadeSpeed = 0
        fadeEnd = duration
        fadeReset = holdtime

        if (duration > 0) {
            if (fadeOut) {
                fadeSpeed = -renderamt / duration
                fadeEnd += time
                fadeReset += fadeEnd
            } else {
                fadeSpeed = renderamt / duration
                fadeReset += time
                fadeEnd += fadeReset
            }
        }

        player.activeFade = root
        calc()
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/dll_int/cl_game.c, V_FadeAlpha and CL_DrawScreenFade.
    function calc() {
        if (time > fadeReset && time > fadeEnd) {
            view.blendEffect.color = Qt.rgba(0, 0, 0, 0)
            player.activeFade = null
            return
        }

        let alpha = fadeSpeed * (fadeEnd - time)
        if (fadeOut)
            alpha += renderamt
        alpha = M.bound(0, alpha, renderamt)

        view.blendEffect.modulate = spawnflags & fadeModulate
        view.blendEffect.color = Qt.rgba(rendercolor.r, rendercolor.g, rendercolor.b, alpha / 255)
    }
}
