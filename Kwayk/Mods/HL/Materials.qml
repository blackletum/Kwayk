// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core

QtObject {
    id: root

    readonly property PhysicsMaterialSimple concrete: PhysicsMaterialSimple { objectName: "concrete" }
    readonly property PhysicsMaterialSimple metal: PhysicsMaterialSimple { objectName: "metal" }
    readonly property PhysicsMaterialSimple vent: PhysicsMaterialSimple { objectName: "vent" }
    readonly property PhysicsMaterialSimple dirt: PhysicsMaterialSimple { objectName: "dirt" }
    readonly property PhysicsMaterialSimple grate: PhysicsMaterialSimple { objectName: "grate" }
    readonly property PhysicsMaterialSimple tile: PhysicsMaterialSimple { objectName: "tile" }
    readonly property PhysicsMaterialSimple slosh: PhysicsMaterialSimple { objectName: "slosh" }
    readonly property PhysicsMaterialSimple wood: PhysicsMaterialSimple { objectName: "wood" }
    readonly property PhysicsMaterialSimple computer: PhysicsMaterialSimple { objectName: "computer" }
    readonly property PhysicsMaterialSimple glass: PhysicsMaterialSimple { objectName: "glass" }

    property var textures: ({})

    readonly property Cmd materialsFile: Cmd {
        source: Qt.resolvedUrl("Assets/sounds/materials.txt")
    }

    Component.onCompleted: {
        const letters = { M: metal, V: vent, D: dirt, G: grate, T: tile, S: slosh, W: wood, P: computer, Y: glass }
        const found = {}
        for (const line of materialsFile.text.split("\n")) {
            const words = line.trim().split(/\s+/)
            const material = letters[words[0]]
            if (material && words.length > 1)
                found[words[1].slice(0, 12).toLowerCase()] = material
        }
        textures = found
    }

    function physicsMaterials(materials) {
        const result = []
        for (const material of materials) {
            const marked = /^[+-]/.test(material.objectName) ? material.objectName.slice(2) : material.objectName
            const name = marked.replace(/^[_!~]+/, "")
            result.push(textures[name.slice(0, 12).toLowerCase()] ?? concrete)
        }
        return result
    }
}
