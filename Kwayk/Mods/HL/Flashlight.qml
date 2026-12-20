// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

SpotLight {
    id: root

    property var player: null
    property real battery: 100

    parent: view.camera
    position: Qt.vector3d(0.06, -0.08, 0)
    visible: false
    color: Qt.rgba(255 / 255, 250 / 255, 235 / 255, 1)
    brightness: 8
    constantFade: 1
    linearFade: 100
    quadraticFade: 1000
    coneAngle: 60
    innerConeAngle: 60
    castsShadow: view.light.castsShadow
    shadowMapFar: 10
    shadowMapQuality: view.light.shadowMapQuality
    use32BitShadowmap: true
    shadowFactor: 100
    shadowBias: 0.02
    softShadowQuality: Light.PCF16
    pcfFactor: 0.01

    Sound {
        id: flashlight1Sound
        ent: root.player
        channel: Defs.chanWeapon
        length: 0.1
        source: Qt.resolvedUrl("Assets/sounds/items/flashlight1.wav")
    }

    function turnOn() {
        visible = true
        flashlight1Sound.play()
    }

    function turnOff() {
        visible = false
        flashlight1Sound.play()
    }

    function updateBattery() {
        if (visible) {
            battery = Math.max(0, battery - frameTime / 1.2)
            if (battery === 0)
                turnOff()
        } else {
            battery = Math.min(100, battery + frameTime / 0.2)
        }
    }

    Texture {
        id: cookie
        source: Qt.resolvedUrl("Assets/gfx/flashlight.png")
        minFilter: Texture.Linear
        magFilter: Texture.Linear
        tilingModeHorizontal: Texture.ClampToEdge
        tilingModeVertical: Texture.ClampToEdge
    }

    Binding {
        target: view
        property: "spotLightCookie"
        value: cookie
    }
}
