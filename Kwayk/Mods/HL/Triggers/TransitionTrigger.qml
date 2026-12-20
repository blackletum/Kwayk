// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    classname: "trigger_transition"

    BoxShape {
        id: box
    }

    function holds(ent) {
        box.extents = ent.size
        const trans = Qt.matrix4x4()
        trans.translate(ent.position.plus(ent.center))
        const hits = physicsSystem.collideShape(box, trans, Qt.vector3d(0, 0, 0), Layers.BP_Sensor, Layers.Sensor, [],
                                                16)
        for (let i = 0; i < hits.length; ++i) {
            if (hits[i].body2 === body)
                return true
        }
        return false
    }
}
