// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

ComboBox {
    id: control

    font: VguiScheme.font
    hoverEnabled: true
    implicitWidth: 180
    implicitHeight: 24
    leftPadding: 4
    rightPadding: 22
    topPadding: 3
    bottomPadding: 3
    spacing: 0

    contentItem: Item {
        implicitHeight: label.implicitHeight

        Rectangle {
            visible: control.enabled && control.activeFocus && label.contentWidth > 0
            x: label.x
            y: label.y + Math.floor((label.height - height) / 2)
            width: Math.min(label.contentWidth, label.width)
            height: label.contentHeight
            color: VguiScheme.selectionBg
        }

        Text {
            id: label
            anchors.fill: parent
            text: control.displayText
            font: control.font
            color: {
                if (!control.enabled)
                    return VguiScheme.disabledText1
                if (control.activeFocus)
                    return VguiScheme.selectedText
                return VguiScheme.controlText
            }
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
    }

    background: Rectangle {
        implicitWidth: 180
        implicitHeight: 24
        color: VguiScheme.windowBg

        VguiBevel {
            anchors.fill: parent
            sunken: true
        }
    }

    indicator: Canvas {
        id: arrow

        x: control.width - width - 4
        y: Math.floor(((control.height - 1) - height) / 2)
        implicitWidth: 14
        implicitHeight: 14
        width: 14
        height: 14
        antialiasing: false

        property color fillColor: {
            if (!control.enabled)
                return VguiScheme.disabledText1
            if (control.down)
                return VguiScheme.brightBaseText
            return VguiScheme.dimBaseText
        }

        onFillColorChanged: requestPaint()
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()

        onPaint: {
            const ctx = getContext("2d")
            ctx.reset()
            ctx.fillStyle = arrow.fillColor
            ctx.beginPath()
            ctx.moveTo(3, 5)
            ctx.lineTo(11, 5)
            ctx.lineTo(7, 10)
            ctx.closePath()
            ctx.fill()
        }
    }

    delegate: ItemDelegate {
        id: comboDelegate
        required property int index

        width: {
            const view = ListView.view
            if (!view)
                return control.width
            const bar = view.ScrollBar.vertical
            return view.width - (bar && bar.size < 1 ? bar.width : 0)
        }
        height: 22
        padding: 0
        leftPadding: 6
        rightPadding: 6
        highlighted: control.highlightedIndex === comboDelegate.index
        hoverEnabled: control.hoverEnabled
        text: control.textAt(comboDelegate.index)

        contentItem: Text {
            text: comboDelegate.text
            font: control.font
            color: {
                if (!comboDelegate.enabled)
                    return VguiScheme.disabledText1
                if (comboDelegate.highlighted)
                    return VguiScheme.brightBaseText
                return VguiScheme.dimBaseText
            }
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }

        background: Rectangle {
            color: comboDelegate.highlighted ? VguiScheme.selectionBg : "transparent"
        }
    }

    popup: Popup {
        y: control.height
        width: control.width
        padding: 1

        contentItem: ListView {
            id: popupList
            clip: true
            implicitHeight: Math.min(contentHeight, 22 * 8)
            model: control.delegateModel
            currentIndex: control.highlightedIndex
            highlightMoveDuration: 0
            boundsBehavior: Flickable.StopAtBounds

            ScrollBar.vertical: VguiScrollBar { }
        }

        background: Rectangle {
            color: VguiScheme.controlBg

            VguiBevel {
                anchors.fill: parent
            }
        }
    }
}
