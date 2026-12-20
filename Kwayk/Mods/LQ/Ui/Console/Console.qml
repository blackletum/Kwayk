// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QC

Rectangle {
    id: root

    width: parent.width
    height: parent.height * (2 / 3)
    visible: gameConsole.consoleVisible

    color: "black"
    opacity: 0.85

    Connections {
        target: gameConsole
        function onSubmitted() {
            Qt.callLater(() => {
                logView.forceLayout()
                logView.positionViewAtBeginning()
            })
        }
    }

    onVisibleChanged: {
        if (visible)
            editLine.textField.forceActiveFocus();
        else
            main.forceActiveFocus();
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 8

        spacing: 4

        ListView {
            id: logView
            Layout.fillHeight: true
            Layout.fillWidth: true

            contentWidth: width - 8

            model: gameConsole.log
            clip: true

            verticalLayoutDirection: ListView.BottomToTop

            delegate: QC.Label {
                required property var model
                width: logView.contentWidth
                wrapMode: Text.Wrap
                color: model.textColor || "white"
                text: model.text
                font.weight: 600
                font.pixelSize: 12
            }

            QC.ScrollBar.vertical: QC.ScrollBar {}
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: "white"
        }

        EditLine {
            id: editLine
            Layout.fillWidth: true
        }
    }
}
