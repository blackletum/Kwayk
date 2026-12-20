// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property string mode: ""
    property var facing: null
    signal sequenceEvent(int event, string options)

    name: "play"
    channels: ["body"]

    onRunningChanged: {
        if (!running)
            facing = null
    }

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            if (root.mode === "ONCE" || root.mode === "BACKWARD")
                root.finish()
        }

        function onSequenceEvent(event, options) {
            root.sequenceEvent(event, options)
        }
    }

    function start(params) {
        mode = params.mode ?? "ONCE"
        facing = params.facing ?? null
        yawSpeed = facing ? params.yawSpeed : 0
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        const name = monster.findSequence(params.name) < 0 ? monster.sequences[0].name : params.name
        monster.animate(name, mode)
    }

    function update(dt) {
        if (facing)
            monster.idealYaw = monster.yawTo(facing.position)
    }
}
