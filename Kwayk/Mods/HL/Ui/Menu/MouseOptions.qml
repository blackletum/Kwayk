// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Kwayk.Mods.HL as HL

HL.VguiTab {
    id: root

    property real currentSensitivity: 6
    property bool sensitivityEdited: false
    property bool inversionEdited: false

    title: qsTr("Mouse")

    ColumnLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.margins: 16
        width: Math.max(0, Math.min(360, root.width - 32))
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            HL.VguiLabel {
                id: sensitivityLabel
                text: qsTr("Sensitivity")
            }

            HL.VguiSlider {
                id: sensitivity

                Layout.fillWidth: true
                from: 0.5
                to: 10
                stepSize: 0.5
                snapMode: Slider.SnapAlways
                tickCount: 20
                Accessible.name: sensitivityLabel.text

                onMoved: root.sensitivityEdited = true
            }

            HL.VguiLabel {
                Layout.minimumWidth: 32
                horizontalAlignment: Text.AlignRight
                text: root.sensitivityEdited ? sensitivity.value : root.currentSensitivity
            }
        }

        HL.VguiCheckBox {
            id: invertMouse
            text: qsTr("Invert Mouse")
            onToggled: root.inversionEdited = true
        }
    }

    function reset() {
        currentSensitivity = Number(game.sensitivity.value)
        sensitivity.value = currentSensitivity
        invertMouse.checked = game.m_pitch.value < 0
        sensitivityEdited = false
        inversionEdited = false
    }

    function apply() {
        if (sensitivityEdited)
            vars.val = { name: "sensitivity", value: sensitivity.value }
        if (inversionEdited) {
            const pitch = Math.abs(game.m_pitch.value)
            vars.val = { name: "m_pitch", value: invertMouse.checked ? -pitch : pitch }
        }
        reset()
    }
}
