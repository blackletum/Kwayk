// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

MutableCompoundShape {
    id: root

    property var monster: null
    property bool following: monster && monster.solid && !monster.dead

    component Box: BoxShape {
        property string jointName
        property var joint: null
        property vector3d mins
        property vector3d maxs

        extents: maxs.minus(mins)
    }

    Connections {
        target: world
        enabled: root.following
        function onPhysics() {
            root.follow()
        }
    }

    function follow() {
        if (!monster.modelItem)
            return
        const first = !shapes[0].joint
        const back = monster.rotation.inverted()
        for (let i = 0; i < shapes.length; ++i) {
            const box = shapes[i]
            if (!box.joint)
                box.joint = monster.findNode(box.jointName)
            const turn = back.times(box.joint.sceneRotation)
            const offset = back.times(box.joint.scenePosition.minus(monster.position))
            const middle = box.mins.plus(box.maxs).times(0.5)
            box.rotation = turn
            box.position = offset.plus(turn.times(middle))
        }
        modifyShapes(first)
    }
}
