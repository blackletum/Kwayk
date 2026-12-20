// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    id: bevel

    property bool sunken: false
    property bool keyFocus: false
    property bool borderEnabled: true
    property bool topEnabled: true
    property bool bottomEnabled: true
    property bool leftEnabled: true
    property bool rightEnabled: true

    readonly property color light: sunken ? VguiScheme.borderDark : VguiScheme.borderBright
    readonly property color shade: sunken ? VguiScheme.borderBright : VguiScheme.borderDark
    readonly property int inner: keyFocus ? 1 : 0

    Rectangle {
        visible: bevel.keyFocus
        anchors.fill: parent
        color: "transparent"
        border.width: 1
        border.color: VguiScheme.borderSelection
    }

    Rectangle {
        visible: bevel.borderEnabled && bevel.topEnabled
        x: bevel.inner
        y: bevel.inner
        width: parent.width - bevel.inner
        height: 1
        color: bevel.light
    }
    Rectangle {
        visible: bevel.borderEnabled && bevel.leftEnabled
        x: bevel.inner
        y: bevel.inner
        width: 1
        height: parent.height - bevel.inner
        color: bevel.light
    }
    Rectangle {
        visible: bevel.borderEnabled && bevel.bottomEnabled
        x: 0
        y: parent.height - 1
        width: parent.width
        height: 1
        color: bevel.shade
    }
    Rectangle {
        visible: bevel.borderEnabled && bevel.rightEnabled
        x: parent.width - 1
        y: 0
        width: 1
        height: parent.height
        color: bevel.shade
    }
}
