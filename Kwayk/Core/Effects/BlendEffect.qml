// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

Effect {
    id: root

    property color color: Qt.rgba(0, 0, 0, 0)
    property bool modulate: false

    Shader {
        id: frag
        stage: Shader.Fragment
        shader: "qrc:/Kwayk/Core/shaders/blend.frag"
    }

    passes: Pass {
        shaders: [ frag ]
    }
}
