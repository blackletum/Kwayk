// SPDX-License-Identifier: GPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick3D
import QtQuick3D.JoltPhysics
import QtQuick3D.RecastNavigation
import QtQuick3D.SpatialAudio

import Kwayk.Core
import WebSpatialAudio

import "js/keys.js" as Key

Item {
    id: root

    readonly property int maxNumDynamicLights: 32

    readonly property int noneState: 0
    readonly property int loadingState: 1
    readonly property int gameState: 2
    readonly property int menuState: 3

    readonly property alias view: view
    readonly property alias ui: uiLoader.item
    readonly property alias physicsSystem: physicsSystem
    readonly property alias navigationSystem: navigationSystem
    readonly property alias contactListener: contactListener
    readonly property alias playerController: playerControllerLoader.item
    readonly property alias audioEngine: audioEngineLoader.item
    readonly property alias audioRoom: audioRoomLoader.item
    readonly property alias worldLoader: view.worldLoader
    readonly property alias viewModelRenderer: viewModelRenderer
    readonly property alias settings: settings
    readonly property alias modSystem: modSystem

    readonly property alias game: gameLoader.item
    readonly property alias gameConsole: gameConsole

    property Component gameComponent
    property Component playerControllerComponent
    property Component uiComponent
    property Component backtileComponent

    property int explicitTextureWidth: 1024
    property int explicitTextureHeight: 768

    readonly property real aspectRatio: explicitTextureWidth / explicitTextureHeight

    property var world: null
    property var player: null

    property real time: 0
    property real frameTime: 0
    property int settleSteps: 0

    property real brightness: 0.0
    property real contrast: 0.0
    property real saturation: 0.0
    property real exposure: 0.0

    property int serverflags: 0
    property int currentState: noneState
    readonly property bool gameRunning: player !== null
    readonly property bool audioPaused: currentState !== gameState && world !== null

    property var keysDown: ({})
    property var keyBindings: ({})
    property bool showFps: false

    focus: true

    layer.enabled: true
    layer.effect: MultiEffect {
        brightness: root.brightness
        contrast: root.contrast
        saturation: root.saturation
    }

    Component.onCompleted: {
        modSystem.discover()
        modSystem.start("LQ")
    }

    onCurrentStateChanged: {
        if (currentState === gameState) {
            mouseController.grabMouse(app);
            physicsSystem.running = true;
        } else {
            mouseController.releaseMouse(app);
            physicsSystem.running = false;
        }
    }

    Binding {
        target: SoundPool
        property: "paused"
        value: root.audioPaused
    }

    Binding {
        target: Music
        property: "paused"
        value: root.audioPaused
    }

    FrameAnimation {
        running: root.currentState === root.menuState
        onTriggered: {
            mouseController.update();
            ui?.processInput();
        }
    }

    TapHandler {
        enabled: currentState === gameState && !mouseController.grabbed
        onTapped: mouseController.grabMouse(app)
    }

    Loader {
        anchors.fill: parent
        asynchronous: false
        sourceComponent: root.backtileComponent
    }

    View {
        id: view

        anchors.centerIn: parent

        visible: currentState !== loadingState

        width: Math.min(root.width, root.height * root.aspectRatio)
        height: Math.min(root.height, root.width / root.aspectRatio)

        explicitTextureWidth: root.explicitTextureWidth
        explicitTextureHeight: root.explicitTextureHeight

        layer.enabled: currentState === menuState
        layer.effect: MultiEffect {
            brightness: -0.2
            blurMax: 64
            blurEnabled: true
            blur: 1
        }

        extensions: [ ViewModelRenderExtension {
                id: viewModelRenderer
            }
        ]
    }

    Binding {
        target: view.env
        property: "exposure"
        value: root.exposure
    }

    Loader {
        id: uiLoader
        anchors.fill: view
        asynchronous: false
        sourceComponent: root.uiComponent
    }

    Console {
        id: gameConsole
    }

    Settings {
        id: settings
    }

    FpsOverlay {
        fps: view.renderStats.fps
        anchors.left: view.left
        anchors.top: view.top
        anchors.leftMargin: 20
        anchors.topMargin: 20
        z: 100
        visible: root.showFps
    }

    Connections {
        target: vars
        function onValueChanged(name, value) {
            if (name === "showfps")
                showFps = value != 0;
        }
    }

    ModSystem {
        id: modSystem

        onMessage: (text, type) => gameConsole.conPrint(text, type)
        onAboutToStart: {
            if (player || world)
                cmds.command = "disconnect\n"
        }
        onAboutToInitialize: resetForMod()
    }

    Loader {
        id: gameLoader
        asynchronous: false
        sourceComponent: root.gameComponent
    }

    Loader {
        id: playerControllerLoader
        asynchronous: false
        sourceComponent: root.playerControllerComponent
    }

    ObjectLayerPairFilter {
        id: objectLayerPairFilter
    }

    BroadPhaseLayer {
        id: broadPhaseLayer
    }

    ObjectVsBroadPhaseLayerFilter {
        id: objectVsBroadPhaseLayerFilter
    }

    ContactListener {
        id: contactListener
    }

    NavigationSystem {
        id: navigationSystem
        scene: view.scene
    }

    PhysicsSystem {
        id: physicsSystem
        scene: view.scene
        running: false
        gravity: Qt.vector3d(0, -vars.sv_gravity.value / 100, 0)
        contactListener: contactListener
        objectLayerPairFilter: objectLayerPairFilter
        broadPhaseLayer: broadPhaseLayer
        objectVsBroadPhaseLayerFilter: objectVsBroadPhaseLayerFilter
        settings: PhysicsSettings {
            penetrationSlop: 0.005
        }
        onBeforeStep: (deltaTime) => {
            mouseController.update();
            hostFrame(settleSteps > 0 ? 0.1 : deltaTime);
            world?.physics();
        }
        onFrameDone: (deltaTime) => {
            if (--settleSteps === 0)
                hostStarted();
        }
    }

    Component {
        id: audioEngineComponent
        AudioEngine {
            outputMode: AudioEngine.Stereo
        }
    }

    Component {
        id: webAudioEngineComponent
        WebAudioEngine {}
    }

    Loader {
        id: audioEngineLoader
        sourceComponent: Qt.platform.os !== "wasm" ? audioEngineComponent : webAudioEngineComponent
    }

    Component {
        id: audioListenerComponent
        AudioListener {}
    }

    Component {
        id: webAudioListenerComponent
        WebAudioListener {}
    }

    Loader3D {
        position: view.camera.position.times(100); // convert to cm
        eulerRotation: view.camera.eulerRotation
        sourceComponent: Qt.platform.os !== "wasm" ? audioListenerComponent : webAudioListenerComponent
    }

    Component {
        id: audioRoomComponent
        AudioRoom {
            dimensions: Qt.vector3d(20000, 20000, 20000)
            leftMaterial: AudioRoom.Uniform
            rightMaterial: AudioRoom.Uniform
            frontMaterial: AudioRoom.Uniform
            backMaterial: AudioRoom.Uniform
            floorMaterial: AudioRoom.Uniform
            ceilingMaterial: AudioRoom.Uniform
            reflectionGain: 0
            reverbGain: 0
        }
    }

    Component {
        id: webAudioRoomComponent
        WebAudioRoom {
            dimensions: Qt.vector3d(20000, 20000, 20000)
            reflectionGain: 0
            reverbGain: 0
        }
    }

    Loader3D {
        id: audioRoomLoader
        position: view.camera.position.times(100)
        sourceComponent: Qt.platform.os !== "wasm" ? audioRoomComponent : webAudioRoomComponent
    }

    Connections {
        target: worldLoader

        function onStatusChanged() {
            time = 1.0;
            frameTime = 0;
            settleSteps = 0;
            world = null;
            player = null;
            playerController?.reset();
            SoundPool.occlusionIntensity = 0;
            if (worldLoader.status !== Loader3D.Ready)
                viewModelRenderer.model = null;
            view.blendEffect.color = Qt.rgba(0, 0, 0, 0);
            view.blendEffect.modulate = false;
            ui?.menu?.clear();
            ui?.hud?.clear();
            switch (worldLoader.status) {
            case Loader3D.Ready:
                world = worldLoader.item;
                player = world?.player;
                if (!player) {
                    console.log("no player on level");
                    currentState = menuState;
                    worldLoader.source = "";
                    return;
                }
                world.name = game.mapname;
                console.log("map loaded:", game.mapname);
                currentState = loadingState;
                settleSteps = 4;
                physicsSystem.running = true;
                break;
            case Loader3D.Loading:
                console.log("world is loading");
                currentState = loadingState;
                break;
            case Loader3D.Null:
                currentState = menuState;
                break;
            case Loader3D.Error:
                gameConsole.conPrint(`Couldn't load map ${game.mapname}\n`, "warning")
                currentState = menuState;
                break;
            }
        }
    }

    function resetForMod() {
        cmds.clear();
        vars.clear();
        gameConsole.registerCommands();

        currentState = noneState;
        view.env.effects = [];
        uiComponent = null;
        playerControllerComponent = null;
        backtileComponent = null;
        gameComponent = null;
        viewModelRenderer.model = null;
        settings.updateEffects()
    }

    function hostStarted() {
        currentState = gameState;
        gameConsole.conPrint("--------------------------------------------------------------\n", "system")
        gameConsole.conPrint(" \n");
        gameConsole.conPrint(`${world.displayName}\n`, "system")
        console.log("Host started.");
    }

    function hostFrame(timestamp) {
        frameTime = timestamp;
        time += frameTime;

        playerController?.processInput();
        ui?.processInput();
    }

    Connections {
        target: keyController
        function onKeyPressed(key, keyCode, repeat) {
            if (!repeat)
                handleKeyEvent(keyCode, true);
        }
        function onKeyReleased(key, keyCode) {
            handleKeyEvent(keyCode, false);
        }
    }

    Connections {
        target: mouseController
        function onMouseButtonPressed(button) {
            handleKeyEvent(button, true);
        }
        function onMouseButtonReleased(button) {
            handleKeyEvent(button, false);
        }
    }

    function handleKeyEvent(key, down) {
        if (down) {
            if (key !== Qt.Key_Backspace && keysDown[key])
                return;
        }

        keysDown[key] = down;

        if (down && ui?.capturingKey)
            return;

        if (key === Qt.Key_Escape) {
            if (!down)
                return;
            if (!ui)
                return;
            if (currentState === menuState)
                ui.handleKeyEvent({ key: key }, down);
            else
                ui.toggleMenu();
            return;
        }

        let kb;
        if (!down) {
            kb = keyBindings[key];
            if (kb && kb[0] === "+") {
                const cmd = `-${kb.substring(1)} ${key}\n`;
                cmds.command = cmd;
            }
            return;
        }

        if ((currentState === gameState && (!gameConsole.consoleVisible || !Key.consoleKeys.has(key)))
                || (currentState === menuState && !Key.consoleKeys.has(key))) {
            kb = keyBindings[key];
            if (kb) {
                if (kb[0] === "+") {
                    const cmd = `${kb} ${key}\n`;
                    cmds.command = cmd;
                } else {
                    const cmd = `${kb}\n`;
                    cmds.command = cmd;
                }
                return;
            }
        }

        if (!down)
            return;

        if (currentState === menuState && !gameConsole.consoleVisible)
            ui?.handleKeyEvent({ key: key });
    }
}
