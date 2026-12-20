// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Wall {
    id: root

    readonly property int conveyorVisual: 1
    readonly property int conveyorNotSolid: 2

    property real speed: 1
    property int beltBodyID: 0

    readonly property bool onConveyor: !(spawnflags & conveyorVisual)

    classname: "func_conveyor"
    solid: !(spawnflags & conveyorNotSolid)
    use: () => { speed = -speed }

    onSpeedChanged: bindBelt()
    onMovedirChanged: bindBelt()
    onSolidChanged: bindBelt()
    onOnConveyorChanged: bindBelt()
    onBodyChanged: bindBelt()

    Connections {
        target: body
        function onBodyIDChanged() { root.bindBelt() }
    }

    Component.onCompleted: {
        for (const child of body.children) {
            if (!child.materials)
                continue
            for (const material of child.materials) {
                if (material instanceof BrushMaterial && material.scroll)
                    material.scrollSpeed = Qt.binding(() => root.speed)
            }
        }
        bindBelt()
    }

    Component.onDestruction: {
        if (beltBodyID)
            contactListener.clearBeltVelocity(beltBodyID)
    }

    function bindBelt() {
        if (beltBodyID && beltBodyID !== body?.bodyID) {
            contactListener.clearBeltVelocity(beltBodyID)
            beltBodyID = 0
        }
        if (!body?.bodyID)
            return
        beltBodyID = body.bodyID
        const vel = solid && onConveyor ? movedir.times(speed) : Qt.vector3d(0, 0, 0)
        contactListener.setBeltVelocity(beltBodyID, vel)
        body.activate()
    }
}
