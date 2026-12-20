// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

CustomMaterial {
    shadingMode: CustomMaterial.Unshaded

    property TextureInput skyMap: TextureInput {
        texture: view.env.skyBoxCubeMap
    }

    vertexShader: Qt.resolvedUrl("../shaders/sky.vert")
    fragmentShader: Qt.resolvedUrl("../shaders/sky.frag")
}
