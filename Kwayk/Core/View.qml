// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
import QtQuick3D.Effects

import "Effects"

View3D {
    id: root

    camera: camera

    readonly property alias env: env
    readonly property alias light: light
    readonly property alias hdrBloomTonemap: hdrBloomTonemap
    readonly property alias depthOfField: depthOfField
    readonly property alias blendEffect: blendEffect
    readonly property alias worldLoader: worldLoader
    property Texture spotLightCookie: null

    environment: ExtendedSceneEnvironment {
        id: env
        backgroundMode: SceneEnvironment.Transparent
        tonemapMode: SceneEnvironment.TonemapModeAces
        antialiasingMode: SceneEnvironment.MSAA
        antialiasingQuality: SceneEnvironment.High
        fog: theFog

        Fog {
            id: theFog
            enabled: true
            depthEnabled: true
        }

        effects: [ hdrBloomTonemap, depthOfField, blendEffect ]
    }

    HDRBloomTonemap {
        id: hdrBloomTonemap
        blurFalloff: 0.1
        tonemappingLerp: 0.5
    }

    TiltShift {
        id: depthOfField
        blurAmount: 0
        focusPosition: 0.5
        focusWidth: 0.6
        isInverted: true

        Behavior on blurAmount {
            NumberAnimation { duration: 200; easing.type: Easing.InQuad }
        }
    }

    MotionBlur {
        id: moitionBlur
    }

    BlendEffect {
        id: blendEffect
    }

    function calcVerticalFov(fovX) {
        if (fovX < 1 || fovX > 179)
            fovX = 90
        if (explicitTextureWidth <= 0 || explicitTextureHeight <= 0)
            return fovX
        const x = explicitTextureWidth / Math.tan(fovX / 360 * Math.PI)
        return Math.atan(explicitTextureHeight / x) * 360 / Math.PI
    }

    function applyFov(fov) {
        camera.fieldOfView = calcVerticalFov(fov)
    }

    PerspectiveCamera {
        id: camera
        clipNear: 0.04
        clipFar: 50
    }

    DirectionalLight {
        id: light
        eulerRotation: Qt.vector3d(-70, 45, 0)
        ambientColor: Qt.rgba(0.8, 0.8, 0.8, 1.0)
        castsShadow: false
        shadowFactor: 50
        shadowMapFar: 50
        use32BitShadowmap: true
        shadowBias: 0.02
        softShadowQuality: Light.PCF16
        pcfFactor: 0.02
        csmNumSplits: 2
        csmBlendRatio: 0.15
    }

    Loader3D {
        id: worldLoader
    }
}
