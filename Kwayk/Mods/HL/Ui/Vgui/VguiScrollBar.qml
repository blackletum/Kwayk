// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

ScrollBar {
    id: control

    readonly property int barWide: 18

    implicitWidth: control.vertical ? barWide : 80
    implicitHeight: control.vertical ? 80 : barWide
    padding: 0
    topPadding: control.vertical ? barWide : 0
    bottomPadding: control.vertical ? barWide : 0
    leftPadding: control.vertical ? 0 : barWide
    rightPadding: control.vertical ? 0 : barWide
    interactive: true
    hoverEnabled: true

    contentItem: Rectangle {
        implicitWidth: control.barWide
        implicitHeight: control.barWide
        visible: control.size > 0 && control.size < 1
        color: VguiScheme.controlBg

        VguiBevel {
            anchors.fill: parent
        }
    }

    background: Rectangle {
        visible: control.size > 0 && control.size < 1
        color: VguiScheme.controlDarkBg

        ArrowButton {
            width: control.vertical ? parent.width : control.barWide
            height: control.vertical ? control.barWide : parent.height
            heading: control.vertical ? 0 : 2
            onPressed: control.decrease()
        }

        ArrowButton {
            x: control.vertical ? 0 : parent.width - width
            y: control.vertical ? parent.height - height : 0
            width: control.vertical ? parent.width : control.barWide
            height: control.vertical ? control.barWide : parent.height
            heading: control.vertical ? 1 : 3
            onPressed: control.increase()
        }
    }

    component ArrowButton: AbstractButton {
        id: btn

        required property int heading

        focusPolicy: Qt.NoFocus
        hoverEnabled: true
        autoRepeat: true
        autoRepeatDelay: 400
        autoRepeatInterval: 50

        background: Rectangle {
            color: VguiScheme.controlBg

            VguiBevel {
                anchors.fill: parent
                sunken: btn.down
            }
        }

        contentItem: Canvas {
            id: arrow

            antialiasing: false

            property color fillColor: {
                if (!btn.enabled)
                    return VguiScheme.disabledText1
                if (btn.hovered || btn.down)
                    return VguiScheme.baseText
                return VguiScheme.dimBaseText
            }

            onFillColorChanged: requestPaint()
            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
            Connections {
                target: btn
                function onDownChanged() { arrow.requestPaint() }
            }

            onPaint: {
                const ctx = getContext("2d")
                ctx.reset()
                ctx.fillStyle = arrow.fillColor
                const dx = btn.down ? 1 : 0
                const dy = btn.down ? 1 : 0
                ctx.beginPath()
                if (btn.heading === 0) {
                    ctx.moveTo(9 + dx, 5 + dy)
                    ctx.lineTo(5 + dx, 11 + dy)
                    ctx.lineTo(13 + dx, 11 + dy)
                } else if (btn.heading === 1) {
                    ctx.moveTo(5 + dx, 6 + dy)
                    ctx.lineTo(13 + dx, 6 + dy)
                    ctx.lineTo(9 + dx, 12 + dy)
                } else if (btn.heading === 2) {
                    ctx.moveTo(6 + dx, 8 + dy)
                    ctx.lineTo(12 + dx, 4 + dy)
                    ctx.lineTo(12 + dx, 12 + dy)
                } else {
                    ctx.moveTo(13 + dx, 8 + dy)
                    ctx.lineTo(7 + dx, 4 + dy)
                    ctx.lineTo(7 + dx, 12 + dy)
                }
                ctx.closePath()
                ctx.fill()
            }
        }
    }
}
