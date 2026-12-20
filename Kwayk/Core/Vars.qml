// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    id: root

    property var val: null
    property var command: null

    property var r_brightness
    property var r_contrast
    property var r_exposure
    property var r_saturation
    property var r_fov
    property var r_nearclip
    property var r_farclip
    property var r_hdrbloomtonemap
    property var r_antialiasing
    property var r_antialiasingquality
    property var r_fxaa
    property var r_ambientocclusion
    property var r_depthoffield
    property var r_dithering
    property var r_fog
    property var r_decals
    property var r_dynamicshadows
    property var r_shadowmapquality
    property var r_waterreflections
    property var r_watermarchsteps
    property var r_waterrefinementsteps
    property var r_waterreflectiondistance
    property var r_waterripples
    property var r_enabledebugdraw
    property var sv_cheats
    property var sv_gravity
    property var v_width
    property var v_height
    property var v_fullscreen
    property var volume
    property var showfps

    readonly property var vars: ({})

    readonly property var coreVariables: ({
        "r_brightness": true,
        "r_contrast": true,
        "r_exposure": true,
        "r_saturation": true,
        "r_fov": true,
        "r_nearclip": true,
        "r_farclip": true,
        "r_hdrbloomtonemap": true,
        "r_antialiasing": true,
        "r_antialiasingquality": true,
        "r_fxaa": true,
        "r_ambientocclusion": true,
        "r_depthoffield": true,
        "r_dithering": true,
        "r_fog": true,
        "r_decals": true,
        "r_dynamicshadows": true,
        "r_shadowmapquality": true,
        "r_waterreflections": true,
        "r_watermarchsteps": true,
        "r_waterrefinementsteps": true,
        "r_waterreflectiondistance": true,
        "r_waterripples": true,
        "r_enabledebugdraw": true,
        "sv_cheats": true,
        "sv_gravity": true,
        "v_width": true,
        "v_height": true,
        "v_fullscreen": true,
        "volume": true,
        "showfps": true,
    })

    Component.onCompleted: {
        const wasm = Qt.platform.os === "wasm"

        r_brightness = registerVariable("r_brightness", 10)
        r_contrast = registerVariable("r_contrast", 10)
        r_exposure = registerVariable("r_exposure", 10)
        r_saturation = registerVariable("r_saturation", 10)
        r_fov = registerVariable("r_fov", 90)
        r_nearclip = registerVariable("r_nearclip", 0.04)
        r_farclip = registerVariable("r_farclip", 50)
        r_hdrbloomtonemap = registerVariable("r_hdrbloomtonemap", wasm ? 0 : 1)
        r_antialiasing = registerVariable("r_antialiasing", wasm ? 0 : 1)
        r_antialiasingquality = registerVariable("r_antialiasingquality", 0)
        r_fxaa = registerVariable("r_fxaa", wasm ? 0 : 1)
        r_ambientocclusion = registerVariable("r_ambientocclusion", wasm ? 0 : 1)
        r_depthoffield = registerVariable("r_depthoffield", wasm ? 0 : 1)
        r_dithering = registerVariable("r_dithering", wasm ? 0 : 1)
        r_fog = registerVariable("r_fog", wasm ? 0 : 1)
        r_decals = registerVariable("r_decals", wasm ? 0 : 1)
        r_dynamicshadows = registerVariable("r_dynamicshadows", wasm ? 0 : 1)
        r_shadowmapquality = registerVariable("r_shadowmapquality", wasm ? 0 : 2)
        r_waterreflections = registerVariable("r_waterreflections", wasm ? 0 : 1)
        r_watermarchsteps = registerVariable("r_watermarchsteps", 32)
        r_waterrefinementsteps = registerVariable("r_waterrefinementsteps", 6)
        r_waterreflectiondistance = registerVariable("r_waterreflectiondistance", 20)
        r_waterripples = registerVariable("r_waterripples", 1)
        r_enabledebugdraw = registerVariable("r_enabledebugdraw", 0)
        sv_cheats = registerVariable("sv_cheats", 0)
        sv_gravity = registerVariable("sv_gravity", 800)
        v_width = registerVariable("v_width", wasm ? 640 : 1024)
        v_height = registerVariable("v_height", wasm ? 480 : 768)
        v_fullscreen = registerVariable("v_fullscreen", 0)
        volume = registerVariable("volume", 10)
        showfps = registerVariable("showfps", 0)
    }

    signal valueChanged(string name, var value)

    onValChanged: {
        if (!vars[val.name])
            return;

        const v = vars[val.name];

        if (v.value !== val.value) {
            v.value = val.value;
            valueChanged(val.name, val.value);
        }
    }

    onCommandChanged: {
        const argv = command.argv;
        if (!vars[argv[0]]) {
            gameConsole.conPrint(`Unknown command ${argv[0]}\n`, "warning");
            return;
        }

        const v = vars[argv[0]];

        if (argv.length === 1) {
            gameConsole.conPrint(`"${argv[0]}" is "${v.value}"\n`, "info");
            return;
        }

        if (v.value !== argv[1]) {
            v.value = argv[1];
            valueChanged(argv[0], argv[1]);
        }
    }

    function completeVariable(partial) {
        if (!partial.length)
            return;
        for (let key in vars) {
            if (key.startsWith(partial))
                return key;
        }
        return null;
    }

    function registerVariable(name, value) {
        if (vars[name]) {
            gameConsole.conPrint(`Can't register variable ${name}, allready defined\n`, "warning")
            return;
        }

        vars[name] = { value: value, default: value }

        Qt.callLater(() => valueChanged(name, value));

        return vars[name];
    }

    function unregisterVariable(name) {
        if (!name || !vars[name])
            return;

        delete vars[name];
    }

    function clear() {
        for (const name in vars) {
            if (coreVariables[name])
                continue;
            delete vars[name];
        }
    }
}
