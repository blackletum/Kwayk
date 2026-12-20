// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

Item {
    Connections {
        target: vars
        function onValueChanged(name, value) {
            handleVarsChange(name, value);
        }
    }

    function updateEffects() {
        const effects = [];
        if (vars.r_hdrbloomtonemap.value != 0)
            effects.push(view.hdrBloomTonemap);
        if (vars.r_depthoffield.value != 0)
            effects.push(view.depthOfField);
        effects.push(view.blendEffect);
        for (let i = 0; i < view.env.effects.length; ++i) {
            const effect = view.env.effects[i];
            if (effect !== view.hdrBloomTonemap && effect !== view.depthOfField && effect !== view.blendEffect)
                effects.push(effect);
        }
        view.env.effects = effects;
    }

    function handleVarsChange(name, value) {
        switch (name) {
        case "r_brightness":
            brightness = (Math.max(0, Math.min(20, vars.r_brightness.value)) - 10) / 20;
            break;
        case "r_contrast":
            contrast = (Math.max(0, Math.min(20, vars.r_contrast.value)) - 10) / 20;
            break;
        case "r_saturation":
            saturation = (Math.max(0, Math.min(20, vars.r_saturation.value)) - 10) / 20;
            break;
        case "r_exposure":
            exposure = Math.max(0, Math.min(20, vars.r_exposure.value)) / 20;
            break;
        case "r_fov":
            view.applyFov(vars.r_fov.value);
            break;
        case "r_nearclip":
            view.camera.clipNear = vars.r_nearclip.value;
            break;
        case "r_farclip":
            view.camera.clipFar = vars.r_farclip.value;
            break;
        case "r_hdrbloomtonemap":
        case "r_depthoffield":
            updateEffects();
            break;
        case "r_antialiasing": {
            const mode = Number(value);
            if (mode === 0)
                view.env.antialiasingMode = SceneEnvironment.NoAA;
            else if (mode === 1)
                view.env.antialiasingMode = SceneEnvironment.SSAA;
            else if (mode === 2)
                view.env.antialiasingMode = SceneEnvironment.MSAA;
            else
                view.env.antialiasingMode = SceneEnvironment.ProgressiveAA;
            break;
        }
        case "r_antialiasingquality": {
            const quality = Number(value);
            if (quality === 0)
                view.env.antialiasingQuality = SceneEnvironment.Medium;
            else if (quality === 1)
                view.env.antialiasingQuality = SceneEnvironment.High;
            else
                view.env.antialiasingQuality = SceneEnvironment.VeryHigh;
            break;
        }
        case "r_fxaa":
            view.env.fxaaEnabled = vars.r_fxaa.value != 0;
            break;
        case "r_ambientocclusion":
            view.env.aoEnabled = vars.r_ambientocclusion.value != 0;
            break;
        case "r_dithering":
            view.env.ditheringEnabled = vars.r_dithering.value != 0;
            break;
        case "r_fog":
            view.env.fog.enabled = vars.r_fog.value != 0;
            break;
        case "r_dynamicshadows":
            view.light.castsShadow = vars.r_dynamicshadows.value != 0;
            break;
        case "r_shadowmapquality": {
            const quality = Number(value);
            if (quality === 0)
                view.light.shadowMapQuality = Light.ShadowMapQualityLow;
            else if (quality === 1)
                view.light.shadowMapQuality = Light.ShadowMapQualityMedium;
            else if (quality === 2)
                view.light.shadowMapQuality = Light.ShadowMapQualityHigh;
            else if (quality === 3)
                view.light.shadowMapQuality = Light.ShadowMapQualityVeryHigh;
            else
                view.light.shadowMapQuality = Light.ShadowMapQualityUltra;
            break;
        }
        case "v_width":
            main.explicitTextureWidth = vars.v_width.value;
            view.applyFov(vars.r_fov.value);
            break;
        case "v_height":
            main.explicitTextureHeight = vars.v_height.value;
            view.applyFov(vars.r_fov.value);
            break;
        case "v_fullscreen":
            if (vars.v_fullscreen.value != 0)
                app.showFullScreen();
            else
                app.showNormal();
            break;
        case "volume":
            audioEngine.masterVolume = vars.volume.value / 20;
            Music.volume = vars.volume.value / 20;
            break;
        case "sv_gravity":
            physicsSystem.gravity = Qt.vector3d(0, -vars.sv_gravity.value / 100, 0)
            break;
        case "r_enabledebugdraw":
            physicsSystem.forceDebugDraw = vars.r_enabledebugdraw.value != 0;
            break;
        }
    }
}
