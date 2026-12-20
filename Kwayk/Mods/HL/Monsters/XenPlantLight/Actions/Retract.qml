// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Action {
    id: root

    property vector3d zoneSize: Qt.vector3d(1.6, 0.32, 1.6)
    property bool hidden: false
    property var inside: []
    property var zone: null

    name: "retract"
    channels: ["body"]

    Component {
        id: zoneComponent

        Body {
            shape: BoxShape {
                extents: root.zoneSize
            }
            isSensor: true
            objectLayer: Layers.Sensor
            motionType: Body.Static
            activation: Body.DontActivate

            onBodyEntered: other => {
                if (!root.inside.includes(other))
                    root.inside = root.inside.concat([other])
            }
            onBodyExited: other => root.inside = root.inside.filter(body => body !== other)
        }
    }

    onMonsterChanged: {
        zone?.destroy()
        zone = monster ? zoneComponent.createObject(world, {
            position: monster.position.plus(Qt.vector3d(0, zoneSize.y / 2, 0))
        }) : null
    }

    Component.onDestruction: zone?.destroy()

    onRunningChanged: {
        if (!running)
            hidden = false
    }

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            if (name !== "retract")
                return
            root.hidden = true
            root.monster.shine(false)
            root.monster.animate("hide")
        }
    }

    function start(params) {
        hidden = false
        monster.animate("retract", "ONCE")
    }

    function stirred() {
        inside = inside.filter(body => body)
        return inside.length > 0
    }
}
