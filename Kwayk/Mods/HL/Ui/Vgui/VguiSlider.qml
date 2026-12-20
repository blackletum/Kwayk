// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

Slider {
    id: control

    property int tickCount: 11

    implicitWidth: 200
    implicitHeight: 24
    padding: 0
    leftPadding: handle.width / 2
    rightPadding: handle.width / 2
    hoverEnabled: true
    from: 0
    to: 100
    opacity: control.enabled ? 1 : 0.5

    background: Item {
        x: control.leftPadding
        width: control.availableWidth
        implicitWidth: 200
        implicitHeight: 24
        height: control.height

        Repeater {
            model: Math.max(control.tickCount, 0)
            Rectangle {
                required property int index
                width: 1
                height: 5
                color: VguiScheme.sliderTick
                visible: control.tickCount >= 2
                x: index * (parent.width / Math.max(control.tickCount - 1, 1)) - width / 2
                y: parent.height / 2 + 6
            }
        }

        Rectangle {
            width: parent.width
            height: 4
            y: parent.height / 2 - 2
            color: VguiScheme.sliderTrack

            VguiBevel {
                anchors.fill: parent
                sunken: true
            }
        }
    }

    handle: Rectangle {
        x: control.leftPadding + control.visualPosition * control.availableWidth - width / 2
        y: control.topPadding + control.availableHeight / 2 - height / 2
        implicitWidth: 8
        implicitHeight: 16
        color: VguiScheme.controlBg

        VguiBevel {
            anchors.fill: parent
        }

        VguiFocusRect {
            anchors.fill: parent
            anchors.margins: 1
            active: control.visualFocus
        }
    }
}
