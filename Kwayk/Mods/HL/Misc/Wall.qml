// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.RecastNavigation

import Kwayk.Mods.HL

Pusher {
    id: root

    property url navigationSource: body?.shape?.source ? Qt.resolvedUrl(body.shape.source, body.shape) : ""

    classname: "func_wall"

    use: wallUse

    NavigationMesh {
        source: root.navigationSource
    }

    function wallUse() {
        th.frame = 1 - th.frame
    }
}
