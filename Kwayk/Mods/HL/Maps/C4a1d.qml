import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Interloper"
    skyname: "xen8"
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a1d/maps/lightmap.png")
    }

    Assets.C4a1d_map {
        id: map
    }

    Assets.C4a1d_map_hull0 {
        id: hull
    }

    Assets.C4a1d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a1d/meshes/solid_0_hull0_mesh.mesh")
    }

    Conveyor {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 80
    }

    Train {
        body: map.model_2
        targetname: "pis_1"
        target: "pis2_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        dmg: 20
        mins: Qt.vector3d(23.84, -8.48, -6.56)
        maxs: Qt.vector3d(24.8, -4.48, -5.6)
    }

    Train {
        body: map.model_3
        targetname: "pis_1"
        target: "pis1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        dmg: 20
        mins: Qt.vector3d(22.96, -9.12, -5.84)
        maxs: Qt.vector3d(23.92, -5.12, -4.88)
    }

    Door {
        body: map.model_4
        targetname: "plat_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.16
        wait: 4
        spawnflags: 1
        mins: Qt.vector3d(25.36, -10.24, -2.08)
        maxs: Qt.vector3d(26.4, -8, -1.28)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_8
        target: "plat_1"
        wait: 4
    }

    Conveyor {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 80
    }

    Train {
        body: map.model_10
        targetname: "sack3"
        target: "sack3_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 20
        mins: Qt.vector3d(25.12, -7.68, -25.27)
        maxs: Qt.vector3d(26.24, -6.56, -24.15)
    }

    Train {
        body: map.model_11
        targetname: "sack3"
        target: "sack3_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 20
        mins: Qt.vector3d(25.12, -7.68, -25.27)
        maxs: Qt.vector3d(26.24, -6.56, -24.15)
    }

    Train {
        body: map.model_12
        targetname: "sack3"
        target: "sack3_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 20
        mins: Qt.vector3d(25.12, -7.68, -25.28)
        maxs: Qt.vector3d(26.24, -6.56, -24.16)
    }

    Train {
        body: map.model_13
        targetname: "sack3"
        target: "sack3_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 20
        mins: Qt.vector3d(25.12, -7.68, -25.28)
        maxs: Qt.vector3d(26.24, -6.56, -24.16)
    }

    AutoTrigger {
        target: "sack3"
        position: Qt.vector3d(29.76, -4, -2.48)
        triggerstate: 1
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c4a1e"
        position: Qt.vector3d(11.92, -4.4, -6.64)
    }

    ChangeLevelTrigger {
        body: map.model_14
        nextMap: "c4a1e"
        landmark: "c4a1e"
    }

    AlienSlave {
        position: Qt.vector3d(21.44, -6.72, -5.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
        triggerCondition: 4
        triggerTarget: "tele_spawner8"
        spawnflags: 512
    }

    AlienSlave {
        position: Qt.vector3d(14.72, -7.68, -9.92)
        eulerRotation: Qt.vector3d(0, -18, 0)
        spawnflags: 512
    }

    HevDead {
        position: Qt.vector3d(21.6, -9.76, -10.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
        pose: 2
    }

    AlienSlave {
        position: Qt.vector3d(25.6, -10.24, -8.96)
        eulerRotation: Qt.vector3d(0, 171, 0)
        triggerCondition: 4
        triggerTarget: "tele_spawner10"
        spawnflags: 512
    }

    Battery {
        position: Qt.vector3d(30.4, -10, -2.16)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Battery {
        position: Qt.vector3d(30.72, -10, -2.08)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    AlienSlave {
        position: Qt.vector3d(17.84, -7.68, -9.44)
        eulerRotation: Qt.vector3d(0, 30, 0)
        spawnflags: 512
    }

    AmbientGeneric {
        position: Qt.vector3d(19.68, -6.72, -10)
        message: "ambience/alien_creeper.wav"
        looped: true
        health: 8
        fadein: 30
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "bubs"
        position: Qt.vector3d(24.16, -7.04, -1.6)
        message: "ambience/alien_blipper.wav"
        looped: true
        health: 5
        spawnflags: 18
    }

    HurtTrigger {
        body: map.model_15
        dmg: 5
    }

    InfoTarget {
        targetname: "sin_a"
        position: Qt.vector3d(24.64, -8.32, -2.4)
    }

    InfoTarget {
        targetname: "sin_b"
        position: Qt.vector3d(24.64, -6.56, -2.4)
    }

    Beam {
        position: Qt.vector3d(24.64, -7.2, -3.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "sin_b"
        lightningEnd: "sin_a"
        life: 0
        strikeTime: 1
        boltWidth: 160
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#acae55"
        spawnflags: 129
    }

    Sprite {
        targetname: "splash_1"
        position: Qt.vector3d(24.32, -7.84, -2.08)
        source: "sprites/wsplash3.png"
        frameCount: 14
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#e1e474"
        spawnflags: 2
    }

    Breakable {
        body: map.model_16
        target: "aspawn8_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 8
        mins: Qt.vector3d(18.72, -10.24, -4.16)
        maxs: Qt.vector3d(19.84, -9.12, -3.04)
    }

    Sprite {
        targetname: "aspawn8_2s"
        position: Qt.vector3d(19.28, -9.6, -3.6)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn8_2l"
        position: Qt.vector3d(19.28, -10, -3.6)
        style: 32
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn8_2"
        position: Qt.vector3d(19.64, -9.04, -3.6)
        targets: [{ name: "aspawn8_2s", delay: 0 }, { name: "aspawn8_2l#1", delay: 0.5 }, { name: "aspawn8_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn8_2s"
        position: Qt.vector3d(19.28, -9.68, -3.6)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn8_2"
        position: Qt.vector3d(19.28, -9.68, -3.6)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_17
        target: "aspawn10_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 8
        mins: Qt.vector3d(26.57, -10.24, -8.16)
        maxs: Qt.vector3d(27.69, -9.12, -7.04)
    }

    Sprite {
        targetname: "aspawn10_2s"
        position: Qt.vector3d(27.13, -9.6, -7.6)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn10_2l"
        position: Qt.vector3d(27.13, -10, -7.6)
        style: 33
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn10_2"
        position: Qt.vector3d(27.45, -9.04, -7.6)
        targets: [{ name: "aspawn10_2s", delay: 0 }, { name: "aspawn10_2l#1", delay: 0.5 }, { name: "aspawn10_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn10_2s"
        position: Qt.vector3d(27.13, -9.68, -7.6)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn10_2"
        position: Qt.vector3d(27.13, -9.68, -7.6)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_18
        target: "bubs"
    }

    AutoTrigger {
        target: "pis_1"
        position: Qt.vector3d(20.16, -6.56, -5.44)
        triggerstate: 1
        delay: 2
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "pis_2"
        position: Qt.vector3d(24.32, -7.04, -5.28)
        message: "ambience/alienvalve2.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 52
    }

    Beam {
        position: Qt.vector3d(19.36, -5.92, -16.8)
        source: "sprites/xbeam3.png"
        lightningStart: "yl3_b"
        lightningEnd: "yl3_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(24.24, -5.93, -8.56)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl1_a"
        position: Qt.vector3d(24.24, -5.93, -8.56)
    }

    InfoTarget {
        targetname: "bl1_c"
        position: Qt.vector3d(24.24, -6.93, -8.56)
    }

    Beam {
        position: Qt.vector3d(24.48, -5.85, -8.72)
        source: "sprites/xbeam3.png"
        lightningStart: "bl1_c"
        lightningEnd: "bl1_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(27.35, -5.44, -2.96)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl2_a"
        position: Qt.vector3d(27.35, -5.44, -2.96)
    }

    InfoTarget {
        targetname: "bl2_c"
        position: Qt.vector3d(27.35, -6.44, -2.96)
    }

    Beam {
        position: Qt.vector3d(26.87, -5.28, -3.12)
        source: "sprites/xbeam3.png"
        lightningStart: "bl2_c"
        lightningEnd: "bl2_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "pl1_2"
        position: Qt.vector3d(30.48, -9.56, -1.76)
    }

    InfoTarget {
        targetname: "pl1_1"
        position: Qt.vector3d(30.48, -8.84, -1.76)
    }

    InfoTarget {
        targetname: "pl1_3"
        position: Qt.vector3d(30.48, -9.96, -1.76)
    }

    Beam {
        position: Qt.vector3d(29.44, -9.16, -3.04)
        source: "sprites/xbeam3.png"
        lightningStart: "pl1_2"
        lightningEnd: "pl1_3"
        life: 0
        strikeTime: 1
        boltWidth: 140
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 180
        radius: 2.56
        rendercolor: "#1eac2c"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(29.44, -9.16, -2.72)
        source: "sprites/xbeam3.png"
        lightningStart: "pl1_1"
        lightningEnd: "pl1_3"
        life: 0
        strikeTime: 1
        boltWidth: 140
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 180
        radius: 2.56
        rendercolor: "#431da9"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(27.68, -4.81, -8.32)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl3_a"
        position: Qt.vector3d(27.68, -4.81, -8.32)
    }

    InfoTarget {
        targetname: "bl3_c"
        position: Qt.vector3d(27.68, -5.81, -8.32)
    }

    Beam {
        position: Qt.vector3d(27.92, -4.81, -8.48)
        source: "sprites/xbeam3.png"
        lightningStart: "bl3_c"
        lightningEnd: "bl3_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(17.4, -5.28, -4.32)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl4_a"
        position: Qt.vector3d(17.4, -5.28, -4.32)
    }

    InfoTarget {
        targetname: "bl4_c"
        position: Qt.vector3d(17.4, -6.28, -4.32)
    }

    InfoTarget {
        targetname: "bl4_b"
        position: Qt.vector3d(17.4, -5.64, -4.32)
    }

    Beam {
        position: Qt.vector3d(19.2, -5.28, -1.44)
        source: "sprites/xbeam3.png"
        lightningStart: "bl4_c"
        lightningEnd: "bl4_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(19.2, -5.12, -1.76)
        source: "sprites/xbeam3.png"
        lightningStart: "bl4_b"
        lightningEnd: "bl4_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4ee7b5"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(20.24, -5.28, -5.44)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl5_a"
        position: Qt.vector3d(20.24, -5.28, -5.44)
    }

    InfoTarget {
        targetname: "bl5_c"
        position: Qt.vector3d(20.24, -6.28, -5.44)
    }

    Beam {
        position: Qt.vector3d(20.48, -5.36, -5.6)
        source: "sprites/xbeam3.png"
        lightningStart: "bl5_c"
        lightningEnd: "bl5_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(26.56, -2.48, -7.76)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl6_a"
        position: Qt.vector3d(26.56, -2.48, -7.76)
    }

    InfoTarget {
        targetname: "bl6_c"
        position: Qt.vector3d(26.56, -3.48, -7.76)
    }

    Beam {
        position: Qt.vector3d(26.8, -2.32, -7.92)
        source: "sprites/xbeam3.png"
        lightningStart: "bl6_c"
        lightningEnd: "bl6_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Beam {
        targetname: "saclite"
        position: Qt.vector3d(22.88, -5.92, -12.72)
        source: "sprites/xbeam3.png"
        lightningStart: "g1_c"
        lightningEnd: "g1_a"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0fff0f"
        spawnflags: 130
    }

    Beam {
        position: Qt.vector3d(22.88, -5.92, -12.4)
        source: "sprites/xbeam3.png"
        lightningStart: "g1_b"
        lightningEnd: "g1_a"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3a"
        spawnflags: 129
    }

    Sprite {
        targetname: "saclite"
        position: Qt.vector3d(22.56, -5.92, -12.56)
        source: "sprites/flare1.png"
        spriteScale: 0.6
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#82f760"
        renderfx: 14
    }

    InfoTarget {
        targetname: "g1_a"
        position: Qt.vector3d(22.56, -5.92, -12.56)
    }

    InfoTarget {
        targetname: "g1_c"
        position: Qt.vector3d(22.56, -6.92, -12.56)
    }

    InfoTarget {
        targetname: "g1_b"
        position: Qt.vector3d(22.56, -6.12, -12.56)
    }

    MultiManager {
        targetname: "tmm_1"
        position: Qt.vector3d(23.44, -7.28, -13.2)
        targets: [{ name: "saclite_1", delay: 0 }, { name: "saclite#1", delay: 2 }, { name: "saclite", delay: 0 }]
    }

    Conveyor {
        body: map.model_19
        targetname: "con_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.956305, 0, -0.292372)
        speed: 1.2
    }

    Conveyor {
        body: map.model_20
        targetname: "con_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.470242, 0, -0.882538)
        speed: 1.2
    }

    Conveyor {
        body: map.model_21
        targetname: "con_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.632705, 0, -0.774393)
        speed: 1.2
    }

    Conveyor {
        body: map.model_22
        targetname: "con_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.771625, 0, -0.636078)
        speed: 1.2
    }

    Conveyor {
        body: map.model_23
        targetname: "con_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.880891, 0, -0.47332)
        speed: 1.2
    }

    Conveyor {
        body: map.model_24
        targetname: "con_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.956305, 0, -0.292372)
        speed: 1.2
    }

    Conveyor {
        body: map.model_25
        targetname: "con_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.994969, 0, -0.100188)
        speed: 1.2
    }

    Light {
        targetname: "saclite"
        position: Qt.vector3d(22.56, -6, -12.56)
        style: 34
        pattern: "rmrmmmrmrmmmm"
        spawnflags: 1
    }

    Shooter {
        targetname: "saclite_1"
        position: Qt.vector3d(22.56, -5.92, -12.56)
        movedir: Qt.vector3d(0, -1, 0)
        spawnflags: 1
        count: 4
        speed: 1.5
        variance: 0.15
        life: 0.1
        shot: Drip {
            source: "sprites/flare3.png"
            rendermode: 5
            renderamt: 200
            rendercolor: "#2fb823"
        }
    }

    AlienSlave {
        position: Qt.vector3d(23.28, -7.68, -14.16)
        eulerRotation: Qt.vector3d(0, 45, 0)
        spawnflags: 512
    }

    Sprite {
        position: Qt.vector3d(15.55, -5.64, -10.68)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "yl1_a"
        position: Qt.vector3d(15.55, -5.64, -10.68)
    }

    InfoTarget {
        targetname: "yl1_c"
        position: Qt.vector3d(15.55, -6.64, -10.68)
    }

    Beam {
        position: Qt.vector3d(14.48, -5.36, -10.16)
        source: "sprites/xbeam3.png"
        lightningStart: "yl1_c"
        lightningEnd: "yl1_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(18.96, -5.76, -10.56)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "yl2_a"
        position: Qt.vector3d(18.96, -5.76, -10.56)
    }

    InfoTarget {
        targetname: "yl2_c"
        position: Qt.vector3d(18.96, -6.76, -10.56)
    }

    Beam {
        position: Qt.vector3d(19.2, -4.96, -7.28)
        source: "sprites/xbeam3.png"
        lightningStart: "yl2_c"
        lightningEnd: "yl2_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Conveyor {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
    }

    OnceTrigger {
        body: map.model_27
        targetname: "gfield2"
        target: "sirens"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "siren_1so"
        position: Qt.vector3d(24.16, -6, -1.72)
        message: "ambience/alien_frantic.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    Light {
        targetname: "siren_1l"
        position: Qt.vector3d(24.16, -5.68, -1.44)
        style: 35
        spawnflags: 1
    }

    MultiManager {
        targetname: "siren_2"
        position: Qt.vector3d(22.56, -4.4, -1.64)
        targets: [{ name: "tele_spawner7", delay: 0 }, { name: "siren_1l#1", delay: 4.5 }, { name: "siren_1l#2", delay: 0.5 }, { name: "siren_1l#4", delay: 1.5 }, { name: "siren_1l#6", delay: 2.5 }, { name: "siren_1l#8", delay: 3.5 }, { name: "siren_1l#9", delay: 4 }, { name: "siren_1l#7", delay: 3 }, { name: "siren_1l#5", delay: 2 }, { name: "siren_1l#3", delay: 1 }, { name: "siren_1l", delay: 0 }]
    }

    Player {
        id: player
        position: Qt.vector3d(24.16, -3.52, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AutoTrigger {
        target: "con_1"
        position: Qt.vector3d(22.16, -4.32, -1.36)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "sirens"
        position: Qt.vector3d(22.56, -4.4, -1.4)
        targets: [{ name: "siren_3", delay: 0.02 }, { name: "hfield_x", delay: 0 }, { name: "siren_1so#1", delay: 6 }, { name: "siren_1so", delay: 0 }, { name: "siren_2", delay: 0.01 }, { name: "gfield_xa", delay: 0 }]
    }

    Sprite {
        targetname: "siren_1s"
        position: Qt.vector3d(24.16, -5.68, -1.38)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#c00f05"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "siren_3"
        position: Qt.vector3d(22.56, -4.4, -1.92)
        targets: [{ name: "siren_1s#9", delay: 4.5 }, { name: "siren_1s#8", delay: 4 }, { name: "siren_1s#7", delay: 3.5 }, { name: "siren_1s#6", delay: 3 }, { name: "siren_1s#5", delay: 2.5 }, { name: "siren_1s#4", delay: 2 }, { name: "siren_1s#3", delay: 1.5 }, { name: "siren_1s#2", delay: 1 }, { name: "siren_1s#1", delay: 0.5 }, { name: "siren_1s", delay: 0 }]
    }

    MonsterMaker {
        targetname: "aspawn8_2"
        position: Qt.vector3d(19.28, -10.08, -3.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "aspawn10_2"
        position: Qt.vector3d(27.13, -10.08, -7.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "aspawn11_2"
        position: Qt.vector3d(24.02, -10.08, -9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "tele_spawner8"
        position: Qt.vector3d(26.4, -7.68, -4.64)
        eulerRotation: Qt.vector3d(0, 135, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        position: Qt.vector3d(22.16, -7.68, -9.92)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl8_a"
        position: Qt.vector3d(22.16, -7.68, -9.92)
    }

    InfoTarget {
        targetname: "bl8_c"
        position: Qt.vector3d(22.16, -8.68, -9.92)
    }

    InfoTarget {
        targetname: "bl8_b"
        position: Qt.vector3d(22.16, -8.04, -9.92)
    }

    Beam {
        position: Qt.vector3d(22.4, -7.52, -10.08)
        source: "sprites/xbeam3.png"
        lightningStart: "bl8_c"
        lightningEnd: "bl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(22.4, -7.52, -9.76)
        source: "sprites/xbeam3.png"
        lightningStart: "bl8_b"
        lightningEnd: "bl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4ee7b5"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(21.92, -4.96, -9.6)
        source: "sprites/xbeam3.png"
        lightningStart: "zl2_c"
        lightningEnd: "zl2_a"
        life: 0
        boltWidth: 100
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "zl2_a"
        position: Qt.vector3d(20.88, -5.12, -8.3)
    }

    InfoTarget {
        targetname: "zl2_b"
        position: Qt.vector3d(20.88, -5.48, -8.3)
    }

    InfoTarget {
        targetname: "zl2_c"
        position: Qt.vector3d(20.88, -6.12, -8.3)
    }

    WeaponBox {
        position: Qt.vector3d(22.08, -9.76, -10.56)
        contents: ({ egonAmmo: 10, mp5Grenades: 4 })
    }

    InfoTarget {
        targetname: "al6_a"
        position: Qt.vector3d(19.58, -2.48, -4.52)
    }

    InfoTarget {
        targetname: "al6_c"
        position: Qt.vector3d(19.58, -3.48, -4.52)
    }

    Beam {
        position: Qt.vector3d(19.48, -2.32, -4.25)
        source: "sprites/xbeam3.png"
        lightningStart: "al6_c"
        lightningEnd: "al6_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c4a1d"
        position: Qt.vector3d(23.44, -2.64, -2.64)
    }

    ChangeLevelTrigger {
        body: map.model_30
        nextMap: "c4a1c"
        landmark: "c4a1d"
    }

    Train {
        body: map.model_31
        targetname: "sack4"
        target: "sack1_2"
        globalname: "c4a3a_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        mins: Qt.vector3d(24.96, -4.16, -20)
        maxs: Qt.vector3d(26.24, -2.88, -18.72)
    }

    Train {
        body: map.model_32
        targetname: "sack2"
        target: "sack2_3"
        globalname: "c4a3a_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        mins: Qt.vector3d(24.96, -4.16, -20)
        maxs: Qt.vector3d(26.24, -2.88, -18.72)
    }

    Train {
        body: map.model_33
        targetname: "sack2"
        target: "sack2_1"
        globalname: "c4a3a_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        mins: Qt.vector3d(24.96, -4.16, -20)
        maxs: Qt.vector3d(26.24, -2.88, -18.72)
    }

    AutoTrigger {
        target: "sack4"
        position: Qt.vector3d(22, -4.32, -1.36)
        triggerstate: 1
        spawnflags: 1
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(20.48, -6.72, -2.24)
        eulerRotation: Qt.vector3d(0, -35, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_34
        target: "spawner1"
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(26.48, -7.84, -4.16)
        eulerRotation: Qt.vector3d(0, 45, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(26.16, -4.32, -5.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "spawn2"
        position: Qt.vector3d(19.92, -4.31, -3.2)
        eulerRotation: Qt.vector3d(0, -70, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_35
        target: "spawner1"
    }

    MonsterMaker {
        targetname: "spawn1"
        position: Qt.vector3d(20.88, -6.88, -6.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn11_2s"
        position: Qt.vector3d(24.02, -9.6, -9.44)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn11_2l"
        position: Qt.vector3d(24.02, -9.84, -9.44)
        style: 36
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn11_2"
        position: Qt.vector3d(24.38, -9.04, -9.44)
        targets: [{ name: "aspawn11_2s", delay: 0 }, { name: "aspawn11_2l#1", delay: 0.5 }, { name: "aspawn11_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn11_2s"
        position: Qt.vector3d(24.02, -9.68, -9.44)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn11_2"
        position: Qt.vector3d(24.02, -9.68, -9.44)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_36
        target: "aspawn11_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(23.46, -10.24, -10)
        maxs: Qt.vector3d(24.58, -9.12, -8.88)
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(23.6, -4.32, -10.16)
        eulerRotation: Qt.vector3d(0, -35, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(19.68, -4.32, -15.44)
        eulerRotation: Qt.vector3d(0, -35, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        position: Qt.vector3d(15.16, -1.44, -10.92)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "yl7_a"
        position: Qt.vector3d(15.16, -1.44, -10.92)
    }

    InfoTarget {
        targetname: "yl7_c"
        position: Qt.vector3d(15.16, -2.44, -10.92)
    }

    InfoTarget {
        targetname: "yl7_b"
        position: Qt.vector3d(15.16, -1.8, -10.92)
    }

    Beam {
        position: Qt.vector3d(14.72, -1.28, -11.2)
        source: "sprites/xbeam3.png"
        lightningStart: "yl7_c"
        lightningEnd: "yl7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(14.72, -1.28, -10.88)
        source: "sprites/xbeam3.png"
        lightningStart: "yl7_b"
        lightningEnd: "yl7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(17.76, -1.44, -9.96)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "yl8_a"
        position: Qt.vector3d(17.76, -1.44, -9.96)
    }

    InfoTarget {
        targetname: "yl8_c"
        position: Qt.vector3d(17.76, -2.44, -9.96)
    }

    InfoTarget {
        targetname: "yl8_b"
        position: Qt.vector3d(17.76, -1.8, -9.96)
    }

    Beam {
        position: Qt.vector3d(18.32, -1.28, -10.08)
        source: "sprites/xbeam3.png"
        lightningStart: "yl8_c"
        lightningEnd: "yl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(18.32, -1.28, -9.76)
        source: "sprites/xbeam3.png"
        lightningStart: "yl8_b"
        lightningEnd: "yl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "al7_a"
        position: Qt.vector3d(16.8, -1.44, -11.81)
    }

    InfoTarget {
        targetname: "al7_b"
        position: Qt.vector3d(16.8, -1.8, -11.81)
    }

    InfoTarget {
        targetname: "al7_c"
        position: Qt.vector3d(16.8, -2.44, -11.81)
    }

    Beam {
        position: Qt.vector3d(16.41, -1.28, -12.01)
        source: "sprites/xbeam3.png"
        lightningStart: "al7_b"
        lightningEnd: "al7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(16.29, -1.28, -11.71)
        source: "sprites/xbeam3.png"
        lightningStart: "al7_c"
        lightningEnd: "al7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(19.29, -1.28, -10.55)
        source: "sprites/xbeam3.png"
        lightningStart: "b7_c"
        lightningEnd: "b7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(19.48, -1.28, -10.51)
        source: "sprites/xbeam3.png"
        lightningStart: "b7_b"
        lightningEnd: "b7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "b7_a"
        position: Qt.vector3d(19.87, -1.44, -10.31)
    }

    InfoTarget {
        targetname: "b7_b"
        position: Qt.vector3d(19.87, -1.8, -10.31)
    }

    InfoTarget {
        targetname: "b7_c"
        position: Qt.vector3d(19.87, -2.44, -10.31)
    }

    Beam {
        position: Qt.vector3d(17.05, -1.28, -13.85)
        source: "sprites/xbeam3.png"
        lightningStart: "d7_b"
        lightningEnd: "d7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(16.94, -1.28, -13.55)
        source: "sprites/xbeam3.png"
        lightningStart: "d7_c"
        lightningEnd: "d7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "d7_a"
        position: Qt.vector3d(17.45, -1.44, -13.65)
    }

    InfoTarget {
        targetname: "d7_b"
        position: Qt.vector3d(17.45, -1.8, -13.65)
    }

    InfoTarget {
        targetname: "d7_c"
        position: Qt.vector3d(17.45, -2.44, -13.65)
    }

    Beam {
        position: Qt.vector3d(22.22, -1.28, -13.34)
        source: "sprites/xbeam3.png"
        lightningStart: "c7_b"
        lightningEnd: "c7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(22.2, -1.28, -13.05)
        source: "sprites/xbeam3.png"
        lightningStart: "c7_c"
        lightningEnd: "c7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "c7_a"
        position: Qt.vector3d(21.82, -1.44, -13.54)
    }

    InfoTarget {
        targetname: "c7_b"
        position: Qt.vector3d(21.82, -1.8, -13.54)
    }

    InfoTarget {
        targetname: "c7_c"
        position: Qt.vector3d(21.82, -2.44, -13.54)
    }

    MonsterMaker {
        targetname: "aspawn16_2"
        position: Qt.vector3d(16.64, -4.32, -15.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Breakable {
        body: map.model_37
        target: "aspawn16_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(16.08, -4.48, -15.76)
        maxs: Qt.vector3d(17.2, -3.36, -14.64)
    }

    Sprite {
        targetname: "aspawn16_2s"
        position: Qt.vector3d(16.64, -3.84, -15.2)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn16_2l"
        position: Qt.vector3d(16.64, -4.08, -15.2)
        style: 37
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn16_2"
        position: Qt.vector3d(17, -3.28, -15.2)
        targets: [{ name: "aspawn16_2s", delay: 0 }, { name: "aspawn16_2l#1", delay: 0.5 }, { name: "aspawn16_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn16_2s"
        position: Qt.vector3d(16.64, -3.92, -15.2)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn16_2"
        position: Qt.vector3d(16.64, -3.92, -15.2)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "aspawn19_2"
        position: Qt.vector3d(18.96, -4.32, -13.35)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn19_2s"
        position: Qt.vector3d(18.96, -3.84, -13.35)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn19_2l"
        position: Qt.vector3d(18.96, -4.08, -13.35)
        style: 38
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn19_2"
        position: Qt.vector3d(19.32, -3.28, -13.35)
        targets: [{ name: "aspawn19_2s", delay: 0 }, { name: "aspawn19_2l#1", delay: 0.5 }, { name: "aspawn19_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn19_2s"
        position: Qt.vector3d(18.96, -3.92, -13.35)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn19_2"
        position: Qt.vector3d(18.96, -3.92, -13.35)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_38
        target: "aspawn19_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(18.4, -4.48, -13.91)
        maxs: Qt.vector3d(19.52, -3.36, -12.79)
    }

    MonsterMaker {
        targetname: "aspawn18_2"
        position: Qt.vector3d(20.48, -4.32, -14.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Breakable {
        body: map.model_39
        target: "aspawn18_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(19.92, -4.48, -15.51)
        maxs: Qt.vector3d(21.04, -3.36, -14.39)
    }

    Sprite {
        targetname: "aspawn18_2s"
        position: Qt.vector3d(20.48, -3.84, -14.95)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn18_2l"
        position: Qt.vector3d(20.48, -4.08, -14.95)
        style: 39
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn18_2"
        position: Qt.vector3d(20.84, -3.28, -14.95)
        targets: [{ name: "aspawn18_2s", delay: 0 }, { name: "aspawn18_2l#1", delay: 0.5 }, { name: "aspawn18_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn18_2s"
        position: Qt.vector3d(20.48, -3.92, -14.95)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn18_2"
        position: Qt.vector3d(20.48, -3.92, -14.95)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "aspawn17_2"
        position: Qt.vector3d(24.01, -4.32, -12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn17_2s"
        position: Qt.vector3d(24.01, -3.84, -12.16)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn17_2l"
        position: Qt.vector3d(24.01, -4.08, -12.16)
        style: 40
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn17_2"
        position: Qt.vector3d(24.37, -3.28, -12.16)
        targets: [{ name: "aspawn17_2s", delay: 0 }, { name: "aspawn17_2l#1", delay: 0.5 }, { name: "aspawn17_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn17_2s"
        position: Qt.vector3d(24.01, -3.92, -12.16)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn17_2"
        position: Qt.vector3d(24.01, -3.92, -12.16)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_40
        target: "aspawn17_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(23.45, -4.48, -12.72)
        maxs: Qt.vector3d(24.57, -3.36, -11.6)
    }

    MonsterMaker {
        targetname: "aspawn13_2"
        position: Qt.vector3d(24.24, -4.32, -9.19)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn13_2s"
        position: Qt.vector3d(24.24, -3.84, -9.19)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn13_2l"
        position: Qt.vector3d(24.24, -4.08, -9.19)
        style: 41
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn13_2"
        position: Qt.vector3d(24.6, -3.28, -9.19)
        targets: [{ name: "aspawn13_2s", delay: 0 }, { name: "aspawn13_2l#1", delay: 0.5 }, { name: "aspawn13_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn13_2s"
        position: Qt.vector3d(24.24, -3.92, -9.19)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn13_2"
        position: Qt.vector3d(24.24, -3.92, -9.19)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_41
        target: "aspawn13_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(23.68, -4.48, -9.75)
        maxs: Qt.vector3d(24.8, -3.36, -8.63)
    }

    InfoTarget {
        targetname: "e7_a"
        position: Qt.vector3d(23.34, -1.44, -9.83)
    }

    InfoTarget {
        targetname: "e7_b"
        position: Qt.vector3d(23.34, -1.8, -9.83)
    }

    InfoTarget {
        targetname: "e7_c"
        position: Qt.vector3d(23.34, -2.44, -9.83)
    }

    Beam {
        position: Qt.vector3d(23.09, -1.28, -10.2)
        source: "sprites/xbeam3.png"
        lightningStart: "e7_b"
        lightningEnd: "e7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(22.85, -1.28, -10)
        source: "sprites/xbeam3.png"
        lightningStart: "e7_c"
        lightningEnd: "e7_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    MonsterMaker {
        targetname: "aspawn14_2"
        position: Qt.vector3d(17.04, -4.32, -8.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Breakable {
        body: map.model_42
        target: "aspawn14_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(16.48, -4.48, -9.44)
        maxs: Qt.vector3d(17.6, -3.36, -8.32)
    }

    Sprite {
        targetname: "aspawn14_2s"
        position: Qt.vector3d(17.04, -3.84, -8.88)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn14_2l"
        position: Qt.vector3d(17.04, -4.08, -8.88)
        style: 42
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn14_2"
        position: Qt.vector3d(17.4, -3.28, -8.88)
        targets: [{ name: "aspawn14_2s", delay: 0 }, { name: "aspawn14_2l#1", delay: 0.5 }, { name: "aspawn14_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn14_2s"
        position: Qt.vector3d(17.04, -3.92, -8.88)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn14_2"
        position: Qt.vector3d(17.04, -3.92, -8.88)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "aspawn15_2"
        position: Qt.vector3d(14.48, -4.32, -10.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn15_2s"
        position: Qt.vector3d(14.48, -3.84, -10.24)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn15_2l"
        position: Qt.vector3d(14.48, -4.08, -10.24)
        style: 43
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn15_2"
        position: Qt.vector3d(14.84, -3.28, -10.24)
        targets: [{ name: "aspawn15_2s", delay: 0 }, { name: "aspawn15_2l#1", delay: 0.5 }, { name: "aspawn15_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn15_2s"
        position: Qt.vector3d(14.48, -3.92, -10.24)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn15_2"
        position: Qt.vector3d(14.48, -3.92, -10.24)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_43
        target: "aspawn15_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(13.92, -4.48, -10.8)
        maxs: Qt.vector3d(15.04, -3.36, -9.68)
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(15.76, -4.32, -15.52)
        eulerRotation: Qt.vector3d(0, -35, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(24.32, -4.32, -13.12)
        eulerRotation: Qt.vector3d(0, 80, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    SatchelItem {
        position: Qt.vector3d(16.48, -4.48, -17.52)
        eulerRotation: Qt.vector3d(0, 156, 0)
    }

    Healthkit {
        position: Qt.vector3d(21.36, -4.48, -15.76)
    }

    TripmineItem {
        position: Qt.vector3d(25.36, -4.32, -13.04)
        eulerRotation: Qt.vector3d(0, -155, 0)
    }

    Healthkit {
        position: Qt.vector3d(21.28, -4.48, -15.28)
    }

    SatchelItem {
        position: Qt.vector3d(16.24, -4.48, -17.2)
        eulerRotation: Qt.vector3d(0, -163, 0)
    }

    SatchelItem {
        position: Qt.vector3d(15.44, -4.48, -17.76)
        eulerRotation: Qt.vector3d(0, 156, 0)
    }

    SatchelItem {
        position: Qt.vector3d(16.08, -4.48, -17.6)
        eulerRotation: Qt.vector3d(0, 173, 0)
    }

    TripmineItem {
        position: Qt.vector3d(25.2, -4.32, -12.72)
        eulerRotation: Qt.vector3d(0, -155, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(13.28, -4.32, -16.32)
        eulerRotation: Qt.vector3d(0, -155, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(13.12, -4.32, -15.92)
        eulerRotation: Qt.vector3d(0, -155, 0)
    }

    TripmineItem {
        position: Qt.vector3d(25.04, -4.32, -13.04)
        eulerRotation: Qt.vector3d(0, -155, 0)
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(15.2, -4.32, -9.68)
        eulerRotation: Qt.vector3d(0, -59, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(16, -4.32, -8.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "aspawn6_2"
        position: Qt.vector3d(21.36, -4.32, -9.35)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Breakable {
        body: map.model_44
        target: "aspawn6_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 8
        mins: Qt.vector3d(20.8, -4.48, -9.91)
        maxs: Qt.vector3d(21.92, -3.36, -8.79)
    }

    Sprite {
        targetname: "aspawn6_2s"
        position: Qt.vector3d(21.36, -3.84, -9.35)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn6_2l"
        position: Qt.vector3d(21.36, -4.08, -9.35)
        style: 44
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn6_2"
        position: Qt.vector3d(21.72, -3.28, -9.35)
        targets: [{ name: "aspawn6_2s", delay: 0 }, { name: "aspawn6_2l#1", delay: 0.5 }, { name: "aspawn6_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn6_2s"
        position: Qt.vector3d(21.36, -3.92, -9.35)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn6_2"
        position: Qt.vector3d(21.36, -3.92, -9.35)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "aspawn7_2"
        position: Qt.vector3d(20.56, -4.32, -10.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn7_2s"
        position: Qt.vector3d(20.56, -3.84, -10.4)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn7_2l"
        position: Qt.vector3d(20.56, -4.08, -10.4)
        style: 45
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn7_2"
        position: Qt.vector3d(20.92, -3.28, -10.4)
        targets: [{ name: "aspawn7_2s", delay: 0 }, { name: "aspawn7_2l#1", delay: 0.5 }, { name: "aspawn7_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn7_2s"
        position: Qt.vector3d(20.56, -3.92, -10.4)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn7_2"
        position: Qt.vector3d(20.56, -3.92, -10.4)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_45
        target: "aspawn7_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 8
        mins: Qt.vector3d(20, -4.48, -10.96)
        maxs: Qt.vector3d(21.12, -3.36, -9.84)
    }

    AmbientGeneric {
        position: Qt.vector3d(19.44, -6.6, -1.52)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        position: Qt.vector3d(19.55, -5.35, -4.5)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl9_a"
        position: Qt.vector3d(19.55, -5.35, -4.5)
    }

    InfoTarget {
        targetname: "fl9_b"
        position: Qt.vector3d(19.55, -6.33, -4.5)
    }

    InfoTarget {
        targetname: "fl9_b2"
        position: Qt.vector3d(19.55, -5.71, -4.5)
    }

    Beam {
        position: Qt.vector3d(13.2, -9.79, -12.96)
        source: "sprites/xbeam3.png"
        lightningStart: "fl9_b2"
        lightningEnd: "fl9_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(13.2, -9.79, -12.64)
        source: "sprites/xbeam3.png"
        lightningStart: "fl9_b"
        lightningEnd: "fl9_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(18.35, -6.16, -13.74)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl10_a"
        position: Qt.vector3d(18.35, -6.16, -13.74)
    }

    InfoTarget {
        targetname: "fl10_b"
        position: Qt.vector3d(18.35, -7.14, -13.74)
    }

    Beam {
        position: Qt.vector3d(10.96, -4.16, -13.96)
        source: "sprites/xbeam3.png"
        lightningStart: "fl10_b"
        lightningEnd: "fl10_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    AlienController {
        position: Qt.vector3d(18.08, -12.32, -11.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 512
    }

    Train {
        body: map.model_46
        targetname: "updn_1"
        target: "updn_1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 20
        movesnd: 13
        mins: Qt.vector3d(17.31, -7.36, -4.56)
        maxs: Qt.vector3d(18.56, -4.48, -3.2)
    }

    AutoTrigger {
        target: "updn_1"
        position: Qt.vector3d(18.24, -4.08, -4.4)
        triggerstate: 1
        spawnflags: 1
    }

    PathCorner {
        targetname: "updn_1a"
        target: "updn_1b"
        position: Qt.vector3d(17.92, -8.56, -3.92)
        wait: 2
    }

    PathCorner {
        targetname: "updn_1b"
        target: "updn_1a"
        position: Qt.vector3d(17.92, -5.92, -3.92)
        wait: 2
    }

    PathCorner {
        targetname: "sack2_4"
        target: "sack2_5"
        position: Qt.vector3d(24.15, -3.52, -2.09)
        speed: 6
        message: "splash_1"
    }

    PathCorner {
        targetname: "pis1_2"
        target: "pis1_1"
        position: Qt.vector3d(23.44, -7.2, -5.36)
    }

    PathCorner {
        targetname: "pis2_1"
        target: "pis2_2"
        position: Qt.vector3d(24.32, -7.6, -6.08)
        message: "pis_2"
    }

    PathCorner {
        targetname: "sack3_2"
        target: "sack3_3"
        position: Qt.vector3d(13.75, -7.12, -15.93)
    }

    PathCorner {
        targetname: "sack3_4"
        target: "sack3_5s"
        position: Qt.vector3d(20.64, -7.12, -13.92)
    }

    PathCorner {
        targetname: "sack3_6"
        target: "sack3_7"
        position: Qt.vector3d(25.92, -7.12, -9.04)
    }

    PathCorner {
        targetname: "sack3_8"
        target: "sack3_1"
        position: Qt.vector3d(28.15, -5.28, -4.31)
    }

    PathCorner {
        targetname: "sack2_1a"
        target: "sack2_3"
        position: Qt.vector3d(18.08, -3.52, 7.2)
    }

    PathCorner {
        targetname: "sack2_2"
        target: "sack2_3"
        position: Qt.vector3d(14.71, -3.52, 10.55)
    }

    PathCorner {
        targetname: "sack1_2"
        target: "sack1_1"
        position: Qt.vector3d(28.48, -5.28, -1.92)
        spawnflags: 2
    }

    PathCorner {
        targetname: "sack1_1"
        target: "sack1_2"
        position: Qt.vector3d(28.48, -9.68, -1.92)
    }

    PathCorner {
        targetname: "sack2_1"
        target: "sack2_2"
        position: Qt.vector3d(14.71, -0.32, 10.55)
        spawnflags: 2
    }

    PathCorner {
        targetname: "sack3_5s"
        target: "sack3_5"
        position: Qt.vector3d(22.4, -7.12, -12.72)
        message: "tmm_1"
    }

    PathCorner {
        targetname: "sack3_7"
        target: "sack3_8"
        position: Qt.vector3d(28.15, -7.12, -4.31)
    }

    PathCorner {
        targetname: "sack3_5"
        target: "sack3_6"
        position: Qt.vector3d(23.68, -7.12, -11.68)
    }

    PathCorner {
        targetname: "sack3_3"
        target: "sack3_4"
        position: Qt.vector3d(17.24, -7.12, -15.36)
    }

    PathCorner {
        targetname: "sack3_1"
        target: "sack3_2"
        position: Qt.vector3d(13.75, -5.12, -15.93)
        spawnflags: 2
    }

    PathCorner {
        targetname: "pis2_2"
        target: "pis2_1"
        position: Qt.vector3d(24.32, -5.6, -6.08)
    }

    PathCorner {
        targetname: "pis1_1"
        target: "pis1_2"
        position: Qt.vector3d(23.44, -9.2, -5.36)
        message: "pis_2"
    }

    PathCorner {
        targetname: "sack2_5"
        target: "sack2_1"
        position: Qt.vector3d(24.15, -9.68, -2.09)
        speed: 1
        message: "splosh"
    }

    PathCorner {
        targetname: "sack2_3"
        target: "sack2_4"
        position: Qt.vector3d(24.16, -3.52, 1.04)
    }

    OnceTrigger {
        body: map.model_47
        target: "spawner1"
    }

    Sprite {
        position: Qt.vector3d(12.4, -4.16, -7.36)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.92, -4.32, -8.32)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.36, -4.24, -9.16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.16, -4.12, -10.24)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12, -4.24, -11.68)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.2, -3.84, -11.56)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(10.72, -4.72, -11.92)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(10.36, -4, -11.84)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(10.52, -5.68, -11.36)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(10.52, -4.08, -10.88)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(10.64, -4.64, -10.72)
        source: "sprites/flare3.png"
        spriteScale: 0.4
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.28, -3.52, -11.04)
        source: "sprites/flare3.png"
        spriteScale: 0.4
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.16, -6.64, -11.36)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(10.72, -6.8, -10.52)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.28, -5.6, -10.44)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.44, -5.6, -11.84)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(10.88, -6.32, -11.32)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.96, -4.28, -10.72)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12, -4.4, -8.88)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.88, -4.28, -9.56)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.36, -6.96, -10.88)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.12, -4.36, -11.24)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.92, -4.24, -7.92)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 140
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.16, -4.4, -7.04)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 140
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.04, -4.12, -6.76)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 140
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.88, -4.36, -7.44)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.48, -4, -7.72)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.08, -4.28, -8.28)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.44, -4.32, -10.6)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.44, -4.44, -9.76)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.08, -4.44, -11.24)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(11.92, -4.16, -6.88)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.32, -4.32, -6.64)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.24, -4.32, -8)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Water {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#97c3c2"
        fogDensity: 0.3375
        rendermode: 2
        renderamt: 128
        rendercolor: "#097b0e"
        mins: Qt.vector3d(23.36, -9.76, -2.72)
        maxs: Qt.vector3d(24.96, -8.16, -1.28)
    }

    AmbientGeneric {
        targetname: "splosh"
        position: Qt.vector3d(24.16, -7.84, -2.08)
        message: "gonarch/gon_birth1.wav"
        soundLength: 0.9
        health: 8
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(19.6, -4.32, -13.92)
        eulerRotation: Qt.vector3d(0, -35, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    InfoNodeAir {
        position: Qt.vector3d(15.2, -6.4, -12.16)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.24, -6.4, -11.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.16, -6.4, -9.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.08, -6.4, -9.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.04, -6.4, -7.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(21.28, -6.4, -10.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.6, -6.88, -12.16)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.08, -7.04, -15.04)
    }

    InfoNodeAir {
        position: Qt.vector3d(15.52, -7.04, -15.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.8, -7.04, -13.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.2, -7.04, -11.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(25.12, -7.04, -10.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(27.04, -7.04, -7.04)
    }

    InfoNodeAir {
        position: Qt.vector3d(24.64, -7.04, -4.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(21.6, -7.04, -2.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(21.6, -4, -2.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(24.64, -4, -4.48)
    }

    MonsterMaker {
        targetname: "spawner1"
        position: Qt.vector3d(20, -4.32, -12.64)
        eulerRotation: Qt.vector3d(0, -113, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    InfoNodeAir {
        position: Qt.vector3d(24, -2.24, -11.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.84, -2.24, -13.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.08, -2.24, -12.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.32, -2.24, -12.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.08, -2.24, -13.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.88, -2.24, -14.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.16, -2.24, -14.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(13.44, -2.24, -14.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(13.44, -2.24, -15.84)
    }

    AlienController {
        position: Qt.vector3d(16.64, -2.4, -16.96)
        eulerRotation: Qt.vector3d(0, -138, 0)
        spawnflags: 512
    }

    AlienController {
        position: Qt.vector3d(19.04, -1.28, -13.28)
        eulerRotation: Qt.vector3d(0, -138, 0)
        spawnflags: 512
    }

    AlienController {
        position: Qt.vector3d(20.48, -0.48, -10.4)
        eulerRotation: Qt.vector3d(0, 45, 0)
        spawnflags: 512
    }

    InfoNodeAir {
        position: Qt.vector3d(20.96, -2.24, -10.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.56, -2.24, -11.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.64, -2.24, -12.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(15.04, -2.24, -12.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(15.2, -4.16, -12.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(15.68, -4.16, -14.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(15.36, -2.24, -6.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(13.44, -2.24, -7.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.96, -2.24, -5.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.4, -2.24, -6.56)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.68, -2.24, -7.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.28, -2.24, -9.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.24, -2.24, -9.76)
    }

    AlienController {
        position: Qt.vector3d(13.92, -0.64, -6.72)
        eulerRotation: Qt.vector3d(0, -61, 0)
        spawnflags: 512
    }

    AlienController {
        position: Qt.vector3d(16.48, -0.64, -5.76)
        eulerRotation: Qt.vector3d(0, -61, 0)
        spawnflags: 512
    }

    Fade {
        targetname: "push_3"
        position: Qt.vector3d(14.72, -7.2, -15.71)
        rendercolor: "#3851fa"
        renderamt: 200
        holdtime: 0.2
        duration: 0.5
        spawnflags: 1
    }

    Shake {
        targetname: "push_3"
        position: Qt.vector3d(14.72, -7.2, -15.93)
        amplitude: 10
        frequency: 2.5
        duration: 5
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "push_3"
        position: Qt.vector3d(14.72, -7.2, -16.16)
        message: "debris/beamstart13.wav"
        health: 10
        spawnflags: 49
    }

    MultipleTrigger {
        body: map.model_49
        target: "push_3"
        wait: 1
    }

    AlienController {
        position: Qt.vector3d(18.72, -0.64, -3.04)
        eulerRotation: Qt.vector3d(0, -90, 0)
        triggerCondition: 4
        triggerTarget: "tele_spawner10"
        spawnflags: 512
    }

    Conveyor {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        spawnflags: 3
        rendermode: 2
        renderamt: 80
    }

    Sprite {
        position: Qt.vector3d(19.28, -9.72, -6.87)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    MultipleTrigger {
        body: map.model_51
        target: "conts"
        wait: 1
    }

    MonsterMaker {
        targetname: "conts"
        position: Qt.vector3d(16, -5.68, -11.6)
        eulerRotation: Qt.vector3d(0, -70, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 60
    }

    MonsterMaker {
        targetname: "conts"
        position: Qt.vector3d(19.92, -5.68, -10.8)
        eulerRotation: Qt.vector3d(0, 37, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 60
    }

    AlienSlave {
        position: Qt.vector3d(19.8, -6.96, -8.36)
        eulerRotation: Qt.vector3d(0, 30, 0)
        spawnflags: 512
    }

    Sprite {
        position: Qt.vector3d(13.26, -4.28, -10.81)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(13.26, -2.92, -10.81)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Conveyor {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        spawnflags: 3
        rendermode: 2
        renderamt: 80
    }

    HurtTrigger {
        body: map.model_53
        dmg: -2
    }

    AiScriptedSequence {
        targetname: "health_1"
        position: Qt.vector3d(13.25, -4.32, -10.81)
        entity: "aslave_3"
        play: "pushup"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(13.27, -1.84, -10.8)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        fadein: 30
        spawnflags: 2
    }

    HevDead {
        position: Qt.vector3d(13.04, -4.48, -10.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        pose: 1
    }

    WeaponBox {
        position: Qt.vector3d(12.96, -4.48, -9.6)
        contents: ({ ammoBolts: 5, ammoRockets: 6, handGrenadeAmmo: 4, satchelAmmo: 2, mp5Grenades: 4, ammo357: 12, ammo9mm: 50 })
    }

    InfoDecal {
        position: Qt.vector3d(13.33, -4.48, -9.91)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.04, -3.8, -10.23)
        source: "decals/_blood3.png"
    }

    HevDead {
        position: Qt.vector3d(30.81, -10, -1.41)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 1
    }

    InfoDecal {
        position: Qt.vector3d(20.97, -9.92, -10.24)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(21.71, -9.92, -10.06)
        source: "decals/_bigblood1.png"
    }

    MultipleTrigger {
        body: map.model_54
        target: "push_3"
        wait: 1
    }

    Sprite {
        position: Qt.vector3d(19.28, -8.36, -6.88)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    HurtTrigger {
        body: map.model_55
        dmg: -2
    }

    AmbientGeneric {
        position: Qt.vector3d(18.64, -8.96, -6.65)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        fadein: 30
        spawnflags: 2
    }
}
