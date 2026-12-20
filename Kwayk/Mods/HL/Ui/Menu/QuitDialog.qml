// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

import Kwayk.Mods.HL as HL

HL.VguiDialog {
    id: root

    title: qsTr("Quit")
    icon: Qt.resolvedUrl("../../Assets/gfx/resource/icon_hlicon2.png")
    width: 400
    height: 150
    moveable: false
    sizeable: false
    anchors.centerIn: parent

    contentItem: HL.VguiLabel {
        text: qsTr("Do you wish to stop playing now?")
        wrapMode: Text.WordWrap
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    footer: HL.VguiButtonBox {
        buttonLayout: DialogButtonBox.WinLayout
        alignment: Qt.AlignRight
        rightPadding: root.rightPadding
        bottomPadding: root.bottomPadding

        HL.VguiButton {
            text: qsTr("Quit game")
            DialogButtonBox.buttonRole: DialogButtonBox.AcceptRole
        }

        HL.VguiButton {
            text: qsTr("Cancel")
            DialogButtonBox.buttonRole: DialogButtonBox.RejectRole
        }
    }
}
