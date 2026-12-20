// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int spriteStartOn: 1
    readonly property int spritePlayOnce: 2

    readonly property int renderGlow: 3
    readonly property int fxNoDissipation: 14

    property string source: ""
    property real spriteScale: 0
    property real framerate: 0

    property alias frameCount: sprite.frameCount
    property alias frameWidth: sprite.frameWidth
    property alias frameHeight: sprite.frameHeight
    property alias depthOffset: sprite.depthOffset
    readonly property alias spriteModel: sprite

    property bool running: true

    property bool on: !targetname || (spawnflags & spriteStartOn)

    readonly property bool glow: rendermode === renderGlow
    readonly property bool dissipates: glow && renderfx !== fxNoDissipation
    readonly property real distance: view.camera ? view.camera.scenePosition.minus(scenePosition).length() : 1
    readonly property real drawScale: (spriteScale > 0 ? spriteScale : 1) * (dissipates ? distance / 2 : 1)
    readonly property real brightness: dissipates ? Math.min(Math.max(1.9 / (distance * distance), 0.05), 1) : 1
    readonly property bool tinted: glow || rendermode === RenderMode.Color || rendermode === RenderMode.Add

    classname: "env_sprite"
    use: spriteUse

    SpriteModel {
        id: sprite

        visible: root.on && root.source !== ""
        source: root.source ? Qt.resolvedUrl("../Assets/" + root.source) : ""
        frameRate: root.framerate
        loops: root.spawnflags & root.spritePlayOnce ? 1 : AnimatedSprite.Infinite
        running: root.on && root.running && root.framerate > 0
        roll: root.eulerRotation.z !== 0 ? root.eulerRotation.z : root.eulerRotation.y

        renderMode: root.glow ? RenderMode.Add : root.rendermode
        color: root.tinted && !Qt.colorEqual(root.rendercolor, "black") ? root.rendercolor : "white"
        alphaFactor: root.rendermode === RenderMode.Normal ? 1 : root.renderamt / 255 * root.brightness

        width: (frameWidth > 0 ? frameWidth : 64) / 100 * root.drawScale
        height: (frameHeight > 0 ? frameHeight : 64) / 100 * root.drawScale

        onFinished: root.on = false
    }

    function saveOwnState() {
        return { on }
    }

    function restoreOwnState(state) {
        if (on !== state.on)
            on = state.on
    }

    function spriteUse(activator, caller, useType, value) {
        if ((on && useType === useOn) || (!on && useType === useOff))
            return
        on = !on
    }
}
