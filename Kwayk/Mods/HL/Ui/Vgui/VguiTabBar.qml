// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

TabBar {
    id: control

    font: VguiScheme.font
    spacing: 1
    padding: 0
    implicitHeight: 30

    background: Item {
        implicitHeight: 30
    }

    contentItem: ListView {
        model: control.contentModel
        currentIndex: control.currentIndex
        spacing: control.spacing
        orientation: ListView.Horizontal
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.AutoFlickIfNeeded
        snapMode: ListView.SnapToItem
        highlightMoveDuration: 0
        highlightFollowsCurrentItem: false
        interactive: false
    }
}
