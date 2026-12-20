// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

CheckBox {
    id: control

    font: VguiScheme.font
    hoverEnabled: true
    spacing: 7
    padding: 3
    implicitHeight: Math.max(indicator.height, implicitContentHeight) + topPadding + bottomPadding
    implicitWidth: indicator.width + (text.length ? spacing + implicitContentWidth : 0)
                   + leftPadding + rightPadding

    indicator: Rectangle {
        implicitWidth: 16
        implicitHeight: 16
        x: control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        color: VguiScheme.controlBg
        border.width: 1
        border.color: VguiScheme.checkBoxBorder
        radius: 1

        Canvas {
            id: checkMark
            anchors.fill: parent
            visible: control.checkState === Qt.Checked
            antialiasing: true
            Component.onCompleted: requestPaint()
            onPaint: {
                const ctx = getContext("2d")
                ctx.reset()
                ctx.strokeStyle = control.enabled ? "#ffffff" : VguiScheme.disabledText1
                ctx.lineWidth = 2.25
                ctx.lineCap = "round"
                ctx.lineJoin = "round"
                ctx.beginPath()
                ctx.moveTo(3, 8)
                ctx.lineTo(6.5, 12)
                ctx.lineTo(13, 4)
                ctx.stroke()
            }
        }
    }

    contentItem: Text {
        text: control.text
        font: control.font
        leftPadding: control.indicator.width + control.spacing
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        color: {
            if (!control.enabled)
                return VguiScheme.disabledText1
            if (control.checked)
                return VguiScheme.brightControlText
            return VguiScheme.controlText
        }
    }

    background: VguiFocusRect {
        active: control.visualFocus
    }

    Connections {
        target: control
        function onCheckStateChanged() { checkMark.requestPaint() }
        function onEnabledChanged() { checkMark.requestPaint() }
    }
}
