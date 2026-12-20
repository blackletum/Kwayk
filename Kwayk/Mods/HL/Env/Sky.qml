// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

Node {
    id: root

    property string folder: "qrc:/Kwayk/Mods/HL/Assets/gfx/env/"
    property string name: ""

    readonly property string cubeSource: {
        if (!name)
            return ""
        const path = folder + name
        return path + "bk.png;" + path + "ft.png;" + path + "up.png;" + path + "dn.png;" + path + "lf.png;" + path + "rt.png"
    }

    CubeMapTexture {
        id: cube
        source: root.cubeSource
        tilingModeHorizontal: Texture.ClampToEdge
        tilingModeVertical: Texture.ClampToEdge
        generateMipmaps: false
    }

    Binding {
        target: view.env
        property: "skyBoxCubeMap"
        value: root.name ? cube : null
    }

    Binding {
        target: view.env
        property: "backgroundMode"
        value: root.name ? SceneEnvironment.SkyBoxCubeMap : SceneEnvironment.Transparent
    }
}
