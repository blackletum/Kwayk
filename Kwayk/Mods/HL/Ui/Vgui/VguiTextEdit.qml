// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

TextField {
    id: control

    font: VguiScheme.font
    color: control.enabled ? VguiScheme.controlText : VguiScheme.disabledText1
    placeholderTextColor: VguiScheme.dimBaseText
    selectedTextColor: VguiScheme.selectedText
    selectionColor: VguiScheme.selectionBg
    selectByMouse: true
    leftPadding: 4
    rightPadding: 4
    topPadding: 3
    bottomPadding: 3
    implicitWidth: 160
    implicitHeight: 24
    horizontalAlignment: Text.AlignLeft
    verticalAlignment: Text.AlignVCenter

    background: Rectangle {
        implicitWidth: 160
        implicitHeight: 24
        color: VguiScheme.windowBg

        VguiBevel {
            anchors.fill: parent
            sunken: true
        }

        VguiFocusRect {
            anchors.fill: parent
            anchors.margins: 2
            active: control.activeFocus
        }
    }
}
