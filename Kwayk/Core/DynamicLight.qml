// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

Node {
    id: root

    property color color: Qt.rgba(0, 0, 0, 1)
    property real brightness: 1
    property real radius: 0
    property real minLight: 0

    property var slot: null

    readonly property bool lit: visible && radius > 0

    onColorChanged: sync()
    onBrightnessChanged: sync()
    onRadiusChanged: sync()
    onMinLightChanged: sync()
    onPositionChanged: sync()

    onLitChanged: {
        if (lit)
            sync()
        else
            release()
    }

    Component.onCompleted: if (lit) sync()
    Component.onDestruction: release()

    function release() {
        if (!slot)
            return
        slot.radius = 0
        slot = null
    }

    function sync() {
        if (!lit || !world || !world.dynamicLights)
            return

        if (!slot)
            slot = world.dynamicLights.textureData.alloc(0)

        slot.origin = scenePosition
        slot.color = color
        slot.brightness = brightness
        slot.radius = radius
        slot.minLight = minLight
    }
}
