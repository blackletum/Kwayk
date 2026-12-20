// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

Texture {
    id: root

    objectName: "maps/lightmap.png"
    generateMipmaps: true
    mipFilter: Texture.Linear
    textureData: LightmapTexture {
    }
}
