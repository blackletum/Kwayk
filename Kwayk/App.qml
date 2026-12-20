// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick3D
import QtQuick3D.Helpers

import Kwayk.Core

Window {
    id: app
    width: 1024
    height: 768
    visible: true
    title: "Kwayk"
    color: "black"

    readonly property alias cmds: cmds
    readonly property alias vars: vars
    readonly property string version: "0.1"

    readonly property alias noneState: main.noneState
    readonly property alias loadingState: main.loadingState
    readonly property alias gameState: main.gameState
    readonly property alias menuState: main.menuState
    readonly property alias view: main.view
    readonly property alias settings: main.settings
    readonly property alias ui: main.ui
    readonly property alias gameConsole: main.gameConsole
    readonly property alias physicsSystem: main.physicsSystem
    readonly property alias navigationSystem: main.navigationSystem
    readonly property alias contactListener: main.contactListener
    readonly property alias playerController: main.playerController
    readonly property alias audioEngine: main.audioEngine
    readonly property alias worldLoader: main.worldLoader
    readonly property alias viewModelRenderer: main.viewModelRenderer
    readonly property alias modSystem: main.modSystem
    readonly property alias game: main.game

    readonly property alias world: main.world
    readonly property alias player: main.player
    readonly property alias time: main.time
    readonly property alias frameTime: main.frameTime
    readonly property alias brightness: main.brightness
    readonly property alias contrast: main.contrast
    readonly property alias saturation: main.saturation
    readonly property alias exposure: main.exposure
    readonly property alias serverflags: main.serverflags
    property alias currentState: main.currentState
    readonly property alias gameRunning: main.gameRunning
    readonly property alias keysDown: main.keysDown
    property alias keyBindings: main.keyBindings

    Main {
        id: main
        anchors.fill: parent
    }

    Cmds { id: cmds }

    Vars { id: vars }
}
