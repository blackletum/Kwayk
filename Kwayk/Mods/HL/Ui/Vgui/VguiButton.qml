// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

Button {
    id: control

    property bool borderEnabled: true
    property bool defaultButton: false

    readonly property bool selected: down || checked
    readonly property alias label: label

    font: VguiScheme.font
    leftPadding: 8
    rightPadding: 8
    topPadding: 4
    bottomPadding: 4
    implicitWidth: Math.max(80, implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: 26

    contentItem: Item {
        implicitWidth: label.implicitWidth
        implicitHeight: label.implicitHeight

        Text {
            id: label
            anchors.fill: parent
            anchors.leftMargin: control.selected ? 1 : 0
            anchors.topMargin: control.selected ? 1 : 0
            text: control.text
            font: control.font
            color: {
                if (!control.enabled)
                    return VguiScheme.disabledText1
                if (control.hovered || control.selected)
                    return VguiScheme.brightControlText
                return VguiScheme.controlText
            }
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
    }

    background: Rectangle {
        implicitWidth: 80
        implicitHeight: 26
        color: VguiScheme.controlBg

        VguiBevel {
            anchors.fill: parent
            sunken: control.selected
            keyFocus: control.defaultButton
            borderEnabled: control.borderEnabled && !control.flat
        }

        VguiFocusRect {
            anchors.fill: parent
            anchors.margins: 3
            active: control.visualFocus
        }
    }
}
