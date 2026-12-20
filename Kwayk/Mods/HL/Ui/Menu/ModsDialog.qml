// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls

import Kwayk.Mods.HL as HL

HL.VguiDialog {
    id: root

    readonly property var currentMod: {
        if (modList.currentIndex < 0 || modList.currentIndex >= modSystem.mods.length)
            return null
        return modSystem.mods[modList.currentIndex]
    }

    readonly property bool canActivate: currentMod !== null && !currentMod.running

    title: qsTr("Mods")
    icon: Qt.resolvedUrl("../../Assets/gfx/resource/icon_hlicon2.png")
    width: 560
    height: 340
    minimumWidth: 400
    minimumHeight: 240

    contentItem: HL.VguiListPanel {
        id: modList

        model: modSystem.mods
        columns: [
            { role: "name", title: qsTr("Name") },
            { role: "description", title: qsTr("Description") }
        ]

        header: HL.VguiSection {
            width: modList.bodyWidth
            leftPadding: 8
            labels: modList.columns.map(column => column.title)
            columnWidths: modList.columns.map((column, index) => modList.columnWidthAt(index, width))
        }

        onItemDoubleClicked: {
            if (root.canActivate)
                root.accept()
        }

        Keys.onPressed: event => {
            if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                event.accepted = true
                if (!event.isAutoRepeat && root.canActivate)
                    root.accept()
                return
            } else if (event.key === Qt.Key_Up || event.key === Qt.Key_Down) {
                if (count > 0) {
                    const step = event.key === Qt.Key_Up ? -1 : 1
                    currentIndex = Math.max(0, Math.min(count - 1, currentIndex + step))
                }
            } else {
                return
            }
            event.accepted = true
        }

        HL.VguiLabel {
            anchors.centerIn: parent
            visible: modList.count === 0
            text: qsTr("No mods")
        }
    }

    footer: HL.VguiButtonBox {
        buttonLayout: DialogButtonBox.WinLayout
        alignment: Qt.AlignRight
        rightPadding: root.rightPadding
        bottomPadding: root.bottomPadding

        HL.VguiButton {
            text: qsTr("Activate")
            enabled: root.canActivate
            defaultButton: true
            DialogButtonBox.buttonRole: DialogButtonBox.AcceptRole
        }

        HL.VguiButton {
            text: qsTr("Cancel")
            DialogButtonBox.buttonRole: DialogButtonBox.RejectRole
        }
    }

    onAboutToShow: {
        x = Math.round((parent.width - width) / 2)
        y = Math.round((parent.height - height) / 2)
        modList.currentIndex = modSystem.mods.findIndex(mod => mod.running)
        if (modList.currentIndex < 0 && modList.count > 0)
            modList.currentIndex = 0
    }

    onOpened: modList.forceActiveFocus()

    onAccepted: {
        if (canActivate)
            modSystem.start(currentMod.id)
    }
}
