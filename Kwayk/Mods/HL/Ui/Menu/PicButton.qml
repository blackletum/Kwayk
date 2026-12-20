// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Effects

Item {
    id: root

    readonly property int fontTall: 14

    property string text
    property real brightness: 0.0
    property real saturation: 0.0
    property real glowOpacity: 0.0

    signal clicked()

    implicitWidth: Math.max(250, label.implicitWidth)
    implicitHeight: Math.max(32, label.implicitHeight)

    Text {
        id: glowSrc
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        text: root.text
        font.family: "Trebuchet MS"
        font.pixelSize: root.fontTall
        font.weight: 1000
        font.capitalization: Font.AllUppercase
        color: "#F0B418"
        visible: false
    }

    MultiEffect {
        source: glowSrc
        anchors.fill: glowSrc
        brightness: root.brightness
        saturation: root.saturation
        opacity: root.glowOpacity
        blurEnabled: true
        blurMax: 32
        blur: 0.8
        autoPaddingEnabled: true
    }

    Text {
        id: label
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        text: root.text
        font.family: "Trebuchet MS"
        font.pixelSize: root.fontTall
        font.weight: 1000
        font.capitalization: Font.AllUppercase
        color: pressArea.pressed ? "#000000" : "#FFFFFFFF"
        visible: false
    }

    MultiEffect {
        source: label
        anchors.fill: label
        brightness: root.brightness
        saturation: root.saturation
        autoPaddingEnabled: false
    }

    states: [
        State {
            name: "hovered"
            when: pressArea.containsMouse || pressArea.pressed
            PropertyChanges { root.glowOpacity: 1.0; root.brightness: 0.8; root.saturation: 0.4 }
        },
        State {
            name: "normal"
            when: !pressArea.containsMouse && !pressArea.pressed
            PropertyChanges { root.glowOpacity: 0.0; root.brightness: 0.0; root.saturation: 0.0 }
        }
    ]

    transitions: [
        Transition {
            from: "*"
            to: "normal"
            NumberAnimation { properties: "glowOpacity, brightness, saturation"; duration: 512 }
        }
    ]

    MouseArea {
        id: pressArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.clicked()
    }
}
