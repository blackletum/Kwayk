// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

// Jolt takes no compound of one shape
Node {
    Component {
        id: hullComponent
        ConvexHullShape {}
    }

    Component {
        id: compoundComponent
        StaticCompoundShape {}
    }

    function create(piece, hulls) {
        if (hulls.length === 1)
            return hullComponent.createObject(piece, { source: hulls[0] })

        // the compound scales them all
        const compound = compoundComponent.createObject(piece)
        for (const hull of hulls)
            compound.shapes.push(hullComponent.createObject(compound, { source: hull }))
        return compound
    }
}
