// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Effects

import Kwayk.Mods.LQ as Game

Item {
    id: root

    width: 320
    height: 200

    anchors.centerIn: parent

    scale: Math.min(parent.width / 320, parent.height / 200) * scaleFactor
    transformOrigin: Item.Center

    opacity: 0

    state: "hidden"

    states: [
        State {
            name: "shown"
            PropertyChanges { target: root; opacity: 1.0 }
        },
        State {
            name: "hidden"
            PropertyChanges { target: root; opacity: 0.0 }
        }
    ]

    transitions: [
        Transition {
            from: "*"; to: "shown"
            NumberAnimation {
                properties: "opacity"
                duration: 300
                easing.type: Easing.OutQuad
            }
        },
        Transition {
            from: "shown"; to: "*"
            NumberAnimation {
                properties: "opacity"
                duration: 300
                easing.type: Easing.InQuad
            }
        }
    ]

    property string text: ""
    property color color: "white"

    Game.Label {
        id: label
        text: root.text
        light: true
        x: 160 - 4
        y: 100 - 4
    }

    layer.enabled: true
    layer.effect: MultiEffect {
        colorization: 1.0
        colorizationColor: root.color
        brightness: 0.5
    }

    function updateCrosshairStyle() {
        if (game.crosshair_style.value !== "Off")
            root.text = game.crosshair_style.value;
        else
            root.text = "";
    }

    function updateCrosshairColor() {
        root.color = Qt.rgba(game.crosshair_red.value,
                             game.crosshair_green.value,
                             game.crosshair_blue.value,
                             1.0);
    }

    function show() {
        state = "shown";
    }

    function hide() {
        state = "hidden";
    }

    Connections {
        target: vars
        function onValueChanged(name, value) {
            if (name === "crosshair_style")
                root.updateCrosshairStyle();
            else if (name === "crosshair_red" || name === "crosshair_green" || name === "crosshair_blue")
                root.updateCrosshairColor();
        }
    }
}
