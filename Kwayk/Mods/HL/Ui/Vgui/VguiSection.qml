// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    id: root

    property alias text: label.text
    property var labels: []
    property var columnWidths: []
    property int leftPadding: 0
    property int rightPadding: 0

    readonly property bool multi: root.labels && root.labels.length > 0

    implicitWidth: {
        if (root.multi)
            return row.implicitWidth
        return label.implicitWidth + leftPadding + rightPadding
    }
    implicitHeight: (root.multi ? sectionLabel.implicitHeight : label.implicitHeight) + 8

    VguiLabel {
        id: sectionLabel
        visible: false
        text: root.multi ? String(root.labels[0]) : root.text
    }

    VguiLabel {
        id: label
        visible: !root.multi
        x: root.leftPadding
        width: Math.max(0, root.width - root.leftPadding - root.rightPadding)
        height: Math.max(0, root.height - 1)
        highlighted: true
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignBottom
    }

    Rectangle {
        x: root.leftPadding
        width: Math.max(0, root.width - root.leftPadding - root.rightPadding)
        height: 1
        y: parent.height - 1
        color: VguiScheme.borderSelection
    }

    Row {
        id: row
        visible: root.multi
        anchors.fill: parent
        spacing: 0

        Repeater {
            model: root.multi ? root.labels : []

            Item {
                id: cell

                required property int index
                required property var modelData

                width: {
                    if (root.columnWidths && cell.index < root.columnWidths.length)
                        return Number(root.columnWidths[cell.index])
                    return root.labels.length ? root.width / root.labels.length : 0
                }
                height: root.height

                VguiLabel {
                    x: cell.index === 0 ? root.leftPadding : 8
                    width: Math.max(0, cell.width - x - (cell.index === root.labels.length - 1 ? root.rightPadding : 0))
                    height: Math.max(0, cell.height - 1)
                    text: String(cell.modelData)
                    highlighted: true
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignBottom
                }
            }
        }
    }
}
