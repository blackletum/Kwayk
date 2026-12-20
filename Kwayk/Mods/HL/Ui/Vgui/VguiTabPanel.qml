// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Container {
    id: control

    font: VguiScheme.font
    implicitWidth: 320
    implicitHeight: 248
    padding: 0
    currentIndex: 0

    contentItem: Item {
        implicitWidth: 320
        implicitHeight: 248

        VguiTabBar {
            id: tabBar
            z: 1
            width: parent.width
            currentIndex: control.currentIndex
            onCurrentIndexChanged: control.currentIndex = currentIndex

            Repeater {
                model: control.count
                VguiTabButton {
                    required property int index
                    text: {
                        const page = control.itemAt(index)
                        return page && page.title !== undefined ? page.title : ""
                    }
                    enabled: {
                        const page = control.itemAt(index)
                        return page ? page.enabled : true
                    }
                }
            }
        }

        Rectangle {
            id: pageFrame
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: tabBar.bottom
            anchors.topMargin: -1
            anchors.bottom: parent.bottom
            color: VguiScheme.controlBg

            VguiBevel {
                anchors.fill: parent
            }

            StackLayout {
                id: stack
                anchors.fill: parent
                anchors.margins: 1
                currentIndex: control.currentIndex
            }

            Rectangle {
                id: seamCover
                z: 2
                height: 2
                y: 0
                color: VguiScheme.controlBg
                visible: false
            }
        }
    }

    onCountChanged: Qt.callLater(placePages)
    onCurrentIndexChanged: Qt.callLater(updateSeam)
    onWidthChanged: Qt.callLater(updateSeam)
    Component.onCompleted: {
        placePages()
        Qt.callLater(updateSeam)
    }

    function placePages() {
        for (let i = 0; i < control.count; i++) {
            const page = control.itemAt(i)
            if (page && page.parent !== stack)
                page.parent = stack
        }
        tabBar.currentIndex = control.currentIndex
        Qt.callLater(updateSeam)
    }

    function updateSeam() {
        const btn = tabBar.itemAt(tabBar.currentIndex)
        if (!btn) {
            seamCover.visible = false
            return
        }
        const p = btn.mapToItem(pageFrame, 0, 0)
        seamCover.visible = true
        seamCover.x = p.x + 1
        seamCover.width = Math.max(0, btn.width - 2)
        seamCover.y = 0
        seamCover.height = 2
    }
}
