// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "js/contents.js" as Contents

Node {
    id: root

    required property var ent
    property bool running: true
    property vector3d offset: Qt.vector3d(0, 0, 0)

    readonly property alias inWater: status.inWater
    readonly property alias contents: status.contents

    signal entered
    signal exited

    QtObject {
        id: status

        property bool inWater: false
        property int contents: 0
    }

    Connections {
        target: world
        enabled: root.running && !root.ent.removed
        function onPhysics() {
            const trace = Contents.pointContents(root.ent.position.plus(root.offset))
            const looked = status.contents !== 0
            const changed = trace.inWater !== status.inWater
            status.inWater = trace.inWater
            status.contents = trace.contents

            if (!looked || !changed)
                return
            if (trace.inWater)
                root.entered()
            else
                root.exited()
        }
    }
}
