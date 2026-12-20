// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

Effect {
    id: root

    property real time: warped ? main.time : 0
    property bool warped: false

    Shader {
        id: frag
        stage: Shader.Fragment
        shader: Qt.resolvedUrl("../shaders/warp.frag")
    }

    passes: Pass {
        shaders: [ frag ]
    }
}
