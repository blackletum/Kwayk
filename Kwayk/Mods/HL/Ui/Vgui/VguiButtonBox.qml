// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

DialogButtonBox {
    id: control

    spacing: 8
    padding: 0
    alignment: Qt.AlignLeft
    font: VguiScheme.font

    delegate: VguiButton {
        defaultButton: DialogButtonBox.buttonRole === DialogButtonBox.AcceptRole
    }

    contentItem: ListView {
        implicitWidth: contentWidth
        implicitHeight: contentHeight
        width: contentWidth
        height: contentHeight
        model: control.contentModel
        spacing: control.spacing
        orientation: ListView.Horizontal
        boundsBehavior: Flickable.StopAtBounds
        snapMode: ListView.SnapToItem
        highlightMoveDuration: 0
        interactive: false
    }

    background: Item {}
}
