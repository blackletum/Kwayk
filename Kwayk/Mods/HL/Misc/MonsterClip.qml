// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property bool floor: false

    classname: "func_monsterclip"
    visible: false

    Component.onCompleted: body.objectLayer = Layers.Clip

    NavigationMeshObstacle {
        source: !root.floor && root.body ? Qt.resolvedUrl(root.body.shape.source, root.body.shape) : ""
        flags: Defs.navigationMonsterClip
        enabled: !root.removed
    }

    NavigationMesh {
        source: root.floor && root.body ? Qt.resolvedUrl(root.body.shape.source, root.body.shape) : ""
    }
}
