// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

Control {
    id: control

    property alias model: list.model
    property alias currentIndex: list.currentIndex
    property alias count: list.count
    property alias delegate: list.delegate
    property alias header: list.header
    property alias sectionProperty: list.section.property
    property alias sectionCriteria: list.section.criteria
    property alias sectionDelegate: list.section.delegate
    property string textRole: ""
    property int itemHeight: 18
    property var columns: []
    signal itemDoubleClicked(int index)

    readonly property var currentItem: list.currentItem
    readonly property string currentText: list.currentItem ? list.currentItem.text : ""
    readonly property bool hasColumns: control.columns && control.columns.length > 0

    readonly property int scrollBarWidth: {
        const bar = list.ScrollBar.vertical
        return (bar && bar.size < 1) ? bar.width : 0
    }

    readonly property int bodyWidth: Math.max(0, list.width - scrollBarWidth)

    font: VguiScheme.font
    implicitWidth: 200
    implicitHeight: 120
    padding: 1
    hoverEnabled: true
    focusPolicy: Qt.StrongFocus

    background: Rectangle {
        color: VguiScheme.listBg

        VguiBevel {
            anchors.fill: parent
            sunken: true
        }
    }

    contentItem: ListView {
        id: list

        clip: true
        boundsBehavior: Flickable.StopAtBounds
        highlightMoveDuration: 0
        keyNavigationEnabled: true
        activeFocusOnTab: true
        flickableDirection: Flickable.VerticalFlick

        ScrollBar.vertical: VguiScrollBar { }

        section.criteria: ViewSection.FullString
        section.delegate: VguiSection {
            required property string section
            width: control.bodyWidth
            leftPadding: 4
            text: section
            labels: {
                if (!control.hasColumns)
                    return []
                const out = []
                for (let i = 0; i < control.columns.length; i++) {
                    const title = control.columns[i].title || ""
                    out.push(i === 0 && section.length ? section : title)
                }
                return out
            }
            columnWidths: {
                if (!control.hasColumns)
                    return []
                const w = []
                for (let i = 0; i < control.columns.length; i++)
                    w.push(control.columnWidthAt(i, width))
                return w
            }
        }

        delegate: ItemDelegate {
            id: row

            required property int index
            required property var modelData

            width: control.bodyWidth
            height: control.itemHeight
            padding: 0
            highlighted: ListView.isCurrentItem
            hoverEnabled: control.hoverEnabled

            text: {
                if (control.textRole.length)
                    return control.cellValue(row.modelData, control.textRole)
                if (control.hasColumns)
                    return control.cellValue(row.modelData, control.columns[0].role)
                return control.cellValue(row.modelData, "")
            }

            contentItem: Row {
                spacing: 0

                Repeater {
                    model: control.hasColumns ? control.columns.length : 1

                    Text {
                        id: cell

                        required property int index

                        width: control.columnWidthAt(index, row.width)
                        height: row.height
                        leftPadding: 8
                        text: {
                            if (control.hasColumns)
                                return control.cellValue(row.modelData, control.columns[cell.index].role)
                            return row.text
                        }
                        font: control.font
                        color: {
                            if (!row.enabled)
                                return VguiScheme.disabledText1
                            if (row.highlighted)
                                return VguiScheme.selectedText
                            return VguiScheme.controlText
                        }
                        elide: Text.ElideRight
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }

            background: Rectangle {
                color: row.highlighted ? VguiScheme.selectionBg : "transparent"
            }

            onClicked: {
                list.currentIndex = row.index
                control.forceActiveFocus()
            }
            onDoubleClicked: control.itemDoubleClicked(row.index)
        }
    }

    function columnWidthAt(index, total) {
        const n = control.hasColumns ? control.columns.length : 1
        if (index < 0 || index >= n)
            return 0
        const base = Math.floor(total / n)
        if (index === n - 1)
            return Math.max(0, total - base * (n - 1))
        return base
    }

    function cellValue(data, role) {
        if (data === undefined || data === null)
            return ""
        if (typeof data === "string" || typeof data === "number")
            return String(data)
        if (role && role.length && data[role] !== undefined)
            return String(data[role])
        if (data.display !== undefined)
            return String(data.display)
        return data ? String(data) : ""
    }
}
