// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Grenade {
    componentUrl: Qt.resolvedUrl("ContactGrenade.qml")
    hull: Qt.resolvedUrl("../Assets/models/grenade/meshes/studio_0_mesh.mesh")

    Assets.Grenade {}

    function hit(other, point, normal) {
        const surface = other.objectLayer === Layers.Solid || other.objectLayer === Layers.Pushable
        explode(surface ? { body: other, fraction: 0, position: point, normal: normal } : null)
    }
}
