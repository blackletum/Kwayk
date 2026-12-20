// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls as QC
import QtQuick.Layouts

RowLayout {
    id: root

    property alias textField: textField
    property alias text: textField.text

    spacing: 0

    QC.Label {
        text: ">"
        color: "white"
        font.weight: 700
        font.pixelSize: 12
    }

    QC.TextField {
        id: textField
        Layout.fillWidth: true
        color: "white"
        font.weight: 700
        background: Item {}
        focus: true
        font.pixelSize: 12

        cursorDelegate: QC.Label {
            text: "_"
            color: "white"
            font.weight: 700
            font.pixelSize: 12

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { from: 0; to: 1; duration: 250 }
                NumberAnimation { from: 1; to: 0; duration: 250 }
            }
        }

        Keys.onPressed: (event) => {
            if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                gameConsole.submit(text);
                text = "";
                event.accepted = true;
                return;
            }

            if (event.key === Qt.Key_Up) {
                const line = gameConsole.historyUp();
                if (line.length > 0 || gameConsole.history.length > 0) {
                    text = line;
                    textField.cursorPosition = text.length;
                }
                event.accepted = true;
                return;
            }

            if (event.key === Qt.Key_Down) {
                text = gameConsole.historyDown();
                textField.cursorPosition = text.length;
                event.accepted = true;
                return;
            }

            if (keyBindings[event.key] === "toggleconsole") {
                event.accepted = true;
                return;
            }
        }
    }
}
