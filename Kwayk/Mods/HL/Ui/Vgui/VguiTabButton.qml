// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

TabButton {
    id: control

    font: VguiScheme.font
    hoverEnabled: true
    leftPadding: 6
    rightPadding: 6
    topPadding: control.checked ? 4 : 6
    bottomPadding: 4
    implicitWidth: Math.max(64, implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: 30
    z: control.checked ? 1 : 0

    contentItem: Text {
        text: control.text
        font: control.font
        color: {
            if (!control.enabled)
                return VguiScheme.disabledText1
            if (control.checked)
                return VguiScheme.brightControlText
            return VguiScheme.controlText
        }
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Item {
        anchors.fill: parent
        anchors.topMargin: control.checked ? 2 : 4
        anchors.bottomMargin: 0

        Rectangle {
            anchors.fill: parent
            color: VguiScheme.controlBg
        }

        Rectangle {
            width: parent.width
            height: 1
            color: VguiScheme.borderBright
        }
        Rectangle {
            width: 1
            height: parent.height
            color: VguiScheme.borderBright
        }
        Rectangle {
            anchors.right: parent.right
            width: 1
            height: parent.height
            color: VguiScheme.borderDark
        }
        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 1
            color: VguiScheme.borderBright
            visible: !control.checked
        }

        VguiFocusRect {
            anchors.fill: parent
            anchors.margins: 3
            active: control.visualFocus
        }
    }
}
