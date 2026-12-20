// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls as QC
import QtQuick.Layouts

RowLayout {
    id: root

    property int fps: 0

    spacing: 4

    QC.Label {
        text: "fps:"
        color: "white"
        font.pixelSize: 14
        font.bold: true
        Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
    }

    QC.Label {
        text: root.fps
        color: "white"
        font.pixelSize: 14
        font.bold: true
        horizontalAlignment: Text.AlignRight
        Layout.preferredWidth: 20
        Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
    }
}
