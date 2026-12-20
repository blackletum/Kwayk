// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Kwayk.Mods.HL as HL

HL.VguiTab {
    id: root

    property real currentVolume: 10
    property bool volumeEdited: false

    title: qsTr("Sound")

    RowLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.margins: 16
        width: Math.max(0, Math.min(360, root.width - 32))
        spacing: 10

        HL.VguiLabel {
            id: volumeLabel
            text: qsTr("Volume")
        }

        HL.VguiSlider {
            id: volume

            Layout.fillWidth: true
            from: 0
            to: 20
            stepSize: 1
            snapMode: Slider.SnapAlways
            tickCount: 21
            Accessible.name: volumeLabel.text

            onMoved: root.volumeEdited = true
        }

        HL.VguiLabel {
            Layout.minimumWidth: 32
            horizontalAlignment: Text.AlignRight
            text: qsTr("%1%").arg(Math.round(5 * (root.volumeEdited ? volume.value : root.currentVolume)))
        }
    }

    function reset() {
        currentVolume = Number(vars.volume.value)
        volume.value = currentVolume
        volumeEdited = false
    }

    function apply() {
        if (volumeEdited)
            vars.val = { name: "volume", value: volume.value }
        reset()
    }
}
