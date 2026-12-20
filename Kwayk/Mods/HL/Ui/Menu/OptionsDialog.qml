// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

import Kwayk.Mods.HL as HL

HL.VguiDialog {
    id: root

    readonly property bool capturingKey: visible && (keyboard.capturing || resetDialog.visible || display.choosing)

    title: qsTr("Options")
    icon: Qt.resolvedUrl("../../Assets/gfx/resource/icon_hlicon2.png")
    width: 600
    height: 480
    closePolicy: capturingKey ? Popup.NoAutoClose : Popup.CloseOnEscape

    contentItem: HL.VguiTabPanel {
        HL.KeyboardOptions {
            id: keyboard
            onDefaultsRequested: resetDialog.open()
        }
        HL.MouseOptions { id: mouse }
        HL.SoundOptions { id: sound }
        HL.DisplayOptions { id: display }
    }

    footer: HL.VguiButtonBox {
        buttonLayout: DialogButtonBox.WinLayout
        alignment: Qt.AlignRight
        rightPadding: root.rightPadding
        bottomPadding: root.bottomPadding
        onApplied: root.applyChanges()

        HL.VguiButton {
            text: qsTr("OK")
            defaultButton: true
            DialogButtonBox.buttonRole: DialogButtonBox.AcceptRole
        }

        HL.VguiButton {
            text: qsTr("Cancel")
            DialogButtonBox.buttonRole: DialogButtonBox.RejectRole
        }

        HL.VguiButton {
            text: qsTr("Accept")
            DialogButtonBox.buttonRole: DialogButtonBox.ApplyRole
        }
    }

    onAboutToShow: {
        x = Math.round((parent.width - width) / 2)
        y = Math.round((parent.height - height) / 2)
        resetChanges()
    }

    onOpened: {
        if (keyboard.visible)
            keyboard.focusBindings()
    }

    onAccepted: applyChanges()

    onRejected: resetChanges()

    function resetChanges() {
        keyboard.reset()
        mouse.reset()
        sound.reset()
        display.reset()
    }

    function applyChanges() {
        keyboard.apply()
        mouse.apply()
        sound.apply()
        display.apply()
    }

    HL.VguiDialog {
        id: resetDialog

        title: qsTr("Use Default")
        icon: root.icon
        width: 400
        height: 150
        moveable: false
        sizeable: false
        anchors.centerIn: parent
        onAccepted: keyboard.restoreDefaults()

        contentItem: HL.VguiLabel {
            text: qsTr("Reset all actions to use their default keys?")
            wrapMode: Text.WordWrap
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        footer: HL.VguiButtonBox {
            buttonLayout: DialogButtonBox.WinLayout
            alignment: Qt.AlignRight
            rightPadding: resetDialog.rightPadding
            bottomPadding: resetDialog.bottomPadding

            HL.VguiButton {
                text: qsTr("Yes")
                DialogButtonBox.buttonRole: DialogButtonBox.AcceptRole
            }

            HL.VguiButton {
                text: qsTr("No")
                DialogButtonBox.buttonRole: DialogButtonBox.RejectRole
            }
        }
    }
}
