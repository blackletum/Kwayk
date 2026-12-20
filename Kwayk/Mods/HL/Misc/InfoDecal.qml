// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property real reach: 0.05
    readonly property real depth: 0.08

    property string source: ""

    classname: "infodecal"
    use: infoDecalUse

    Component.onCompleted: {
        if (!source) {
            console.log("Can't find decal")
            subRemove()
            return
        }

        if (targetname)
            return

        th.think = () => {
            project()
            subRemove()
        }
        th.nextthink = time + 0.1
    }

    function infoDecalUse(activator, caller, useType, value) {
        if (removed)
            return
        use = null
        project()
        th.think = subRemove
        th.nextthink = time + 0.1
    }

    function project() {
        if (image.status !== Image.Ready)
            return

        const origin = scenePosition
        const offsets = [Qt.vector3d(reach, 0, 0), Qt.vector3d(0, reach, 0), Qt.vector3d(0, 0, reach),
                         Qt.vector3d(reach, reach, -reach)]
        let best = null
        let bestDist = Infinity
        for (const offset of offsets) {
            for (const sign of [-1, 1]) {
                const direction = offset.times(sign)
                const hit = physicsSystem.castRay(origin.minus(direction), direction.times(2),
                                                  Layers.BP_Solid, Layers.Solid, [])
                if (!hit.body || hit.fraction >= 1)
                    continue

                const distance = hit.position.minus(origin).length()
                if (distance < bestDist) {
                    best = hit
                    bestDist = distance
                }
            }
        }
        if (!best)
            return

        decals.spawnPainted(image.source, best.position, best.normal,
                            Qt.vector3d(image.implicitWidth / 100, image.implicitHeight / 100, depth))
    }

    Image {
        id: image
        visible: false
        source: root.source ? Qt.resolvedUrl("../Assets/" + root.source) : ""

        onStatusChanged: {
            if (status !== Image.Error)
                return
            console.log("Can't find decal", root.source.replace(/^.*\//, "").replace(/\.png$/, ""))
            root.subRemove()
        }
    }
}
