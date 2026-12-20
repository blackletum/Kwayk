import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Anomalous Materials"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a0b/maps/lightmap.png")
    }

    Assets.C1a0b_map {
        id: map
    }

    Assets.C1a0b_map_hull0 {
    }

    Assets.C1a0b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a0b/meshes/solid_0_hull0_mesh.mesh")
    }

    Door {
        body: map.model_1
        targetname: "test_lab_entry_door"
        globalname: "c1a0e_airlock_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 7
        stopsnd: 8
        spawnflags: 32
        mins: Qt.vector3d(1.12, -3.48, -14.64)
        maxs: Qt.vector3d(1.84, -2.52, -14.4)
    }

    Door {
        body: map.model_2
        targetname: "edoor_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: -0.08
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-6, -3.52, -2.66)
        maxs: Qt.vector3d(-5.48, -2.52, -2.62)
    }

    Door {
        body: map.model_3
        targetname: "edoor_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.08
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-6.08, -3.6, -2.68)
        maxs: Qt.vector3d(-5.4, -2.44, -2.6)
    }

    Door {
        body: map.model_4
        targetname: "edoor_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.08
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-6.68, -3.52, -2.66)
        maxs: Qt.vector3d(-6.16, -2.52, -2.62)
    }

    Door {
        body: map.model_5
        targetname: "edoor_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.08
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-6.76, -3.6, -2.68)
        maxs: Qt.vector3d(-6.08, -2.44, -2.6)
    }

    MultipleTrigger {
        body: map.model_6
        target: "edoor_2"
        wait: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.24, -1.32, -16.8)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.24, 2.08, -16.56)
        message: "ambience/wind1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    Train {
        body: map.model_7
        targetname: "zap3"
        target: "zappath08"
        position: Qt.vector3d(-5.44, 0.12, -15.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        mins: Qt.vector3d(-0.24, -0.29, -0.22)
        maxs: Qt.vector3d(0.24, 0.29, 0.2)
    }

    Train {
        body: map.model_8
        targetname: "zap2"
        target: "zappath04"
        position: Qt.vector3d(-5.44, 0.12, -18.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        mins: Qt.vector3d(-0.24, -0.29, -0.21)
        maxs: Qt.vector3d(0.24, 0.29, 0.21)
    }

    Train {
        body: map.model_9
        targetname: "zap1"
        target: "zappath"
        position: Qt.vector3d(-7.84, 0.12, -16.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        mins: Qt.vector3d(-0.24, -0.29, -0.21)
        maxs: Qt.vector3d(0.24, 0.29, 0.21)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Light {
        targetname: "se"
        position: Qt.vector3d(-6.24, -0.08, -16.64)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        targetname: "se_motor_sound"
        position: Qt.vector3d(-6.26, -0.22, -16.65)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 4
        spawnflags: 24
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightSpot {
        targetname: "se"
        position: Qt.vector3d(-6.24, -1.28, -16.64)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "se"
        position: Qt.vector3d(-6.24, -0.4, -16.64)
        style: 32
        spawnflags: 1
    }

    MultipleTrigger {
        body: map.model_23
        target: "edoor_2"
        wait: 2
    }

    OnceTrigger {
        body: map.model_24
        target: "inspect"
    }

    MultipleTrigger {
        body: map.model_25
        target: "ld2"
        wait: 4
    }

    MultipleTrigger {
        body: map.model_26
        target: "ld2"
        wait: 4
    }

    Door {
        body: map.model_27
        targetname: "retinal_scanner_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: 0.04
        wait: -1
        movesnd: 4
        spawnflags: 36
        mins: Qt.vector3d(-3.72, -1.44, -9.6)
        maxs: Qt.vector3d(-3.64, -0.36, -8.84)
    }

    Door {
        body: map.model_28
        targetname: "retinal_scanner_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: -0.08
        wait: -1
        movesnd: 4
        spawnflags: 36
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-3.7, -1.36, -9.52)
        maxs: Qt.vector3d(-3.66, -0.44, -8.92)
    }

    Door {
        body: map.model_29
        targetname: "ld2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: -0.08
        wait: 3
        movesnd: 4
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-8.42, -1.36, -9.52)
        maxs: Qt.vector3d(-8.38, -0.44, -8.92)
    }

    Door {
        body: map.model_30
        targetname: "ld2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: 0.04
        wait: 3
        movesnd: 4
        spawnflags: 4
        mins: Qt.vector3d(-8.44, -1.44, -9.6)
        maxs: Qt.vector3d(-8.36, -0.36, -8.84)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 60
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 60
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 60
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.44, -0.88, -4.32)
        message: "ambience/pulsemachine.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.84, -0.68, -10.68)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-7.96, 0, -9.36)
        radius: 2.5
    }

    EnvSound {
        position: Qt.vector3d(-4.08, 0, -9.24)
        radius: 2.5
    }

    EnvSound {
        position: Qt.vector3d(-2.4, -0.08, -7.04)
        radius: 2.5
        roomtype: 9
    }

    Scientist {
        targetname: "panic2sci"
        position: Qt.vector3d(-3.76, -1.44, -1.68)
        eulerRotation: Qt.vector3d(0, -104, 0)
        modelBody: 1
        spawnflags: 256
    }

    MultiManager {
        targetname: "tld"
        position: Qt.vector3d(-6.72, -0.48, -10.56)
        targets: [{ name: "ush1", delay: 4 }, { name: "sc2", delay: 0 }, { name: "sc1", delay: 0 }, { name: "tldoor", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.2, -0.88, -0.8)
        message: "ambience/signalgear1.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-4.04, 0.24, -1.28)
        radius: 2.5
        roomtype: 9
    }

    Button {
        body: map.model_42
        target: "ele_x"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-4.32, -1.04, -2.28)
        maxs: Qt.vector3d(-4.3, -0.88, -2.2)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    EnvSound {
        position: Qt.vector3d(-5.6, 0.24, -1.2)
        radius: 2.5
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.48, -0.68, -0.64)
        message: "ambience/industrial2.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    Scientist {
        targetname: "panic1sci"
        position: Qt.vector3d(-3.28, -1.44, -1.28)
        eulerRotation: Qt.vector3d(0, 80, 0)
        modelBody: 2
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_44
        target: "panicmm"
    }

    ScriptedSequence {
        targetname: "panic"
        target: "panic1_speak2"
        position: Qt.vector3d(-0.24, -1.44, -1.2)
        entity: "panic1sci"
        play: "franticbutton"
        moveTo: 2
        radius: 5.12
        angle: 271
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "panic2"
        target: "panic2_speak2"
        position: Qt.vector3d(-0.64, -1.44, -1.6)
        entity: "panic2sci"
        play: "quicklook"
        moveTo: 2
        radius: 5.12
        angle: 240
        delay: 2.5
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "panic2_no"
        target: "converse2speak"
        position: Qt.vector3d(-0.64, -1.44, -1.6)
        entity: "panic2sci"
        play: "no"
        radius: 5.12
        angle: 240
        spawnflags: 32
    }

    MultiManager {
        targetname: "panicmm"
        position: Qt.vector3d(-2.48, -0.72, -2.8)
        targets: [{ name: "panic2", delay: 0.5 }, { name: "panic", delay: 0.5 }, { name: "panic1_speak", delay: 0 }, { name: "cpusmoke", delay: 0 }, { name: "cpuspark", delay: 0 }, { name: "gen_lightsmm", delay: 0 }, { name: "blowupbeams", delay: 0 }, { name: "blowupcpu", delay: 0 }]
    }

    Glow {
        position: Qt.vector3d(-4.18, -0.78, -3.26)
        source: "sprites/glow04.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#f7f0b3"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-4.18, -0.78, -4.3)
        source: "sprites/glow04.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#f2e98e"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-4.18, -0.78, -5.34)
        source: "sprites/glow04.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#f2e98e"
        renderfx: 14
    }

    Beam {
        targetname: "aa"
        position: Qt.vector3d(-4.18, -0.8, -5.34)
        source: "sprites/laserbeam.png"
        lightningStart: "aa"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 4
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 110
        radius: 0.64
        rendercolor: "#6c4600"
        spawnflags: 1
    }

    Beam {
        targetname: "yy"
        position: Qt.vector3d(-4.18, -0.8, -4.3)
        source: "sprites/laserbeam.png"
        lightningStart: "yy"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 4
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 110
        radius: 0.64
        rendercolor: "#6c4600"
        spawnflags: 1
    }

    Beam {
        targetname: "xx"
        position: Qt.vector3d(-4.18, -0.8, -3.26)
        source: "sprites/laserbeam.png"
        lightningStart: "xx"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 4
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 0.64
        rendercolor: "#990202"
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_45
        target: "ctrltalkmm"
    }

    Scientist {
        targetname: "ctrlsci1"
        position: Qt.vector3d(-7, -1.44, -10.12)
        eulerRotation: Qt.vector3d(0, 154, 0)
        spawnflags: 258
    }

    Scientist {
        targetname: "ctrlsci2"
        position: Qt.vector3d(-6.48, -1.44, -9.1)
        eulerRotation: Qt.vector3d(0, 43, 0)
        modelBody: 1
        spawnflags: 258
    }

    Scientist {
        targetname: "ctrlsci3"
        position: Qt.vector3d(-6.28, -1.44, -10.1)
        eulerRotation: Qt.vector3d(0, 123, 0)
        modelBody: 2
        spawnflags: 258
    }

    MultiManager {
        targetname: "ctrltalkmm"
        position: Qt.vector3d(-6.02, -0.64, -9.08)
        targets: [{ name: "control_retinal", delay: 25.2 }, { name: "ctrltalk4", delay: 20.4 }, { name: "ctrltalk3", delay: 11.6 }, { name: "ctrltalk2", delay: 5.2 }, { name: "ctrltalk1", delay: 1 }]
    }

    ScriptedSentence {
        targetname: "ctrltalk1"
        position: Qt.vector3d(-5.72, -1.52, -9.1)
        entity: "ctrlsci1"
        sentence: "!SC_CTRL1A"
        listener: "player"
        duration: 5
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 4.5
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "ctrltalk2"
        position: Qt.vector3d(-5.38, -1.52, -9.08)
        entity: "ctrlsci2"
        sentence: "!SC_CTRL2A"
        listener: "player"
        duration: 7
        refire: 3
        radius: 5.12
        soundLength: 6.5
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "ctrltalk3"
        position: Qt.vector3d(-4.98, -1.52, -9.07)
        entity: "ctrlsci3"
        sentence: "!SC_CTRL3A"
        listener: "player"
        duration: 8
        refire: 3
        radius: 5.12
        soundLength: 7.4
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "ctrltalk4"
        position: Qt.vector3d(-4.64, -1.52, -9.08)
        entity: "ctrlsci1"
        sentence: "!SC_CTRL4A"
        listener: "player"
        duration: 5
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 3.8
        spawnflags: 5
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c1a0atob"
        position: Qt.vector3d(-9.74, -0.16, -7.21)
    }

    ChangeLevelTrigger {
        body: map.model_48
        nextMap: "c1a0a"
        landmark: "c1a0atob"
    }

    Beam {
        targetname: "blowupbeams"
        position: Qt.vector3d(0.26, -0.49, -1.6)
        source: "sprites/xbeam2.png"
        lightningStart: "vat_zap2a"
        lightningEnd: "vat_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#0000a0"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "vat_zap2b"
        position: Qt.vector3d(0.54, -0.85, -0.66)
    }

    InfoTarget {
        targetname: "vat_zap2a"
        position: Qt.vector3d(0.08, -0.43, -1.02)
    }

    Breakable {
        body: map.model_49
        targetname: "blowupcpu"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        mins: Qt.vector3d(0, -0.76, -1.14)
        maxs: Qt.vector3d(0.01, -0.48, -0.91)
    }

    Breakable {
        body: map.model_50
        targetname: "blowupcpu"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        mins: Qt.vector3d(0.01, -0.76, -1.14)
        maxs: Qt.vector3d(0.02, -0.48, -0.91)
    }

    Light {
        targetname: "gen_lights1"
        position: Qt.vector3d(0.34, -0.88, -1.02)
        style: 33
        pattern: "amammamaamamama"
        spawnflags: 1
    }

    MultiManager {
        targetname: "gen_lightsmm"
        position: Qt.vector3d(-1.23, -0.69, -0.38)
        targets: [{ name: "gen_lightsmm2", delay: 2 }, { name: "gen_lights1", delay: 0 }]
    }

    MultiManager {
        targetname: "gen_lightsmm2"
        position: Qt.vector3d(-1.05, -0.69, -0.41)
        targets: [{ name: "gen_lightsmm2", delay: 0 }]
    }

    InfoTarget {
        targetname: "vat_zap2c"
        position: Qt.vector3d(0.56, -0.85, -1.27)
    }

    Beam {
        targetname: "blowupbeams"
        position: Qt.vector3d(0.58, -0.49, -1.6)
        source: "sprites/xbeam2.png"
        lightningStart: "vat_zap2a"
        lightningEnd: "vat_zap2c"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#8080ff"
        spawnflags: 4
    }

    Sprite {
        targetname: "cpusmoke"
        position: Qt.vector3d(0.6, -0.7, -1.01)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        framerate: 15
        rendermode: 5
        renderamt: 150
        rendercolor: "#000000"
    }

    Spark {
        targetname: "cpuspark"
        position: Qt.vector3d(0.18, -0.29, -1.01)
        maxDelay: 2
        spawnflags: 32
    }

    Breakable {
        body: map.model_51
        targetname: "cpubreak2"
        target: "cpuredlightsmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.05, -0.08, -1.84)
        maxs: Qt.vector3d(0.1, 0, -0.56)
    }

    Breakable {
        body: map.model_52
        targetname: "cpubreak2"
        target: "cpuredlights"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        mins: Qt.vector3d(-0.03, -0.16, -1.84)
        maxs: Qt.vector3d(0.1, -0.08, -0.56)
    }

    OnceTrigger {
        body: map.model_53
        target: "cpubreak2"
    }

    Light {
        targetname: "cpuredlightsmm"
        position: Qt.vector3d(0.06, -0.13, -1.68)
        style: 34
        pattern: "mmaamammammamma"
        spawnflags: 1
    }

    Wall {
        body: map.model_54
        targetname: "retinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "control_retinal"
        target: "control_retinal1mm"
        position: Qt.vector3d(-4.01, -1.44, -9.77)
        entity: "ctrlsci3"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    MultiManager {
        targetname: "ele_x"
        position: Qt.vector3d(-4.08, -0.8, -2.44)
        targets: [{ name: "edoor_1", delay: 5 }, { name: "ele_2", delay: 1 }]
    }

    PlatRot {
        body: map.model_55
        targetname: "ele_2"
        position: Qt.vector3d(-6.08, -2.18, -1.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        height: -2.16
        rotationAngle: 90
        movesnd: 12
        stopsnd: 8
        spawnflags: 1
        mins: Qt.vector3d(-0.68, -1.42, -0.68)
        maxs: Qt.vector3d(0.68, 2.98, 0.68)
    }

    Door {
        body: map.model_56
        targetname: "edoor_1"
        globalname: "c1a0a_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: -0.08
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 36
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-4.54, -1.36, -2)
        maxs: Qt.vector3d(-4.5, -0.36, -1.48)
    }

    Door {
        body: map.model_57
        targetname: "edoor_1"
        globalname: "c1a0a_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0.08
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 36
        mins: Qt.vector3d(-4.56, -1.44, -2.08)
        maxs: Qt.vector3d(-4.48, -0.28, -1.4)
    }

    Door {
        body: map.model_58
        targetname: "edoor_1"
        globalname: "c1a0a_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: -0.08
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 36
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-4.54, -1.36, -1.32)
        maxs: Qt.vector3d(-4.5, -0.36, -0.8)
    }

    Door {
        body: map.model_59
        targetname: "edoor_1"
        globalname: "c1a0a_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.08
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 36
        mins: Qt.vector3d(-4.56, -1.44, -1.4)
        maxs: Qt.vector3d(-4.48, -0.28, -0.72)
    }

    Sprite {
        targetname: "cpusmoke"
        position: Qt.vector3d(-0.2, -0.61, -1.03)
        source: "sprites/zerogxplode.png"
        frameCount: 15
        framerate: 15
        rendermode: 5
        renderamt: 150
        rendercolor: "#000000"
        spawnflags: 2
    }

    ScriptedSentence {
        targetname: "panic1_speak"
        position: Qt.vector3d(-3.24, -1.44, -1.72)
        entity: "panic2sci"
        sentence: "!SC_CRIT1A"
        duration: 30
        refire: 3
        radius: 5.12
        soundLength: 2.4
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "panic2_speak2"
        position: Qt.vector3d(-0.96, -1.44, -1.95)
        entity: "panic2sci"
        sentence: "!SC_CRIT3A"
        listener: "panic2sci"
        duration: 30
        refire: 3
        radius: 5.12
        soundLength: 2.6
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "panic1_speak2"
        position: Qt.vector3d(-0.58, -1.44, -0.82)
        entity: "panic1sci"
        sentence: "!SC_CRIT2A"
        listener: "panic2sci"
        duration: 30
        refire: 3
        radius: 5.12
        soundLength: 2.6
        spawnflags: 5
    }

    Button {
        body: map.model_60
        target: "motorstartmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: -1
        sounds: 9
        master: "motor_button_coverms"
        spawnflags: 1
        mins: Qt.vector3d(-2.71, 1.11, -19.09)
        maxs: Qt.vector3d(-2.48, 1.3, -18.86)
    }

    Light {
        targetname: "p_1"
        position: Qt.vector3d(-2.26, 1.7, -18.38)
        style: 35
    }

    Wall {
        body: map.model_61
        targetname: "retinal_scannerz"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_62
        targetname: "change_level"
        nextMap: "c1a0c"
        landmark: "c1a0btoc"
    }

    SittingScientist {
        targetname: "sitting_sci"
        position: Qt.vector3d(-4.87, -0.88, -10.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(-9.8, -0.78, -7.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_63
        target: "ele_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 0.05
        lip: 0
        wait: 5
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-6.13, -0.89, -2.19)
        maxs: Qt.vector3d(-6.02, -0.73, -2.18)
    }

    Button {
        body: map.model_64
        target: "ele_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 0.05
        lip: 0
        wait: 5
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-6.85, -3.04, -1.42)
        maxs: Qt.vector3d(-6.84, -2.88, -1.31)
    }

    Door {
        body: map.model_65
        targetname: "sample_cart2_lift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.4
        lip: 0.16
        wait: -1
        movesnd: 1
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-6.8, -7.2, -13.21)
        maxs: Qt.vector3d(-5.6, -5.44, -11.44)
    }

    RotatingDoor {
        body: map.model_66
        targetname: "probe_arm_3"
        position: Qt.vector3d(-6.24, -3.04, -17.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 25
        wait: -1
        stopsnd: 8
        spawnflags: 130
    }

    Door {
        body: map.model_67
        targetname: "sample_fence"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        lip: 0
        wait: -1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.2, -3.92, -11.64)
        maxs: Qt.vector3d(-5.6, -2.83, -11.44)
    }

    Door {
        body: map.model_68
        targetname: "sample_fence"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        lip: 0
        wait: -1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.8, -3.92, -11.64)
        maxs: Qt.vector3d(-6.2, -2.83, -11.44)
    }

    Door {
        body: map.model_69
        targetname: "sample_fence"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        lip: 0
        wait: -1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.8, -3.92, -13.21)
        maxs: Qt.vector3d(-6.76, -2.83, -11.64)
    }

    Door {
        body: map.model_70
        targetname: "sample_fence"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        lip: 0
        wait: -1
        killtarget: "sample_fence"
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-5.64, -3.92, -13.21)
        maxs: Qt.vector3d(-5.6, -2.83, -11.64)
    }

    Door {
        body: map.model_71
        targetname: "sample_fence"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        lip: 0
        wait: -1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.8, -3.92, -13.25)
        maxs: Qt.vector3d(-5.6, -2.81, -11.44)
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_77
        targetname: "probe_arm_1"
        position: Qt.vector3d(-4.92, -2.97, -16.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 25
        wait: -1
        movesnd: 7
        stopsnd: 8
        spawnflags: 66
    }

    RotatingDoor {
        body: map.model_78
        targetname: "probe_arm_2"
        position: Qt.vector3d(-7.56, -2.97, -16.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 25
        wait: -1
        movesnd: 7
        stopsnd: 8
        spawnflags: 64
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-10.44, -3.52, -10.48)
        message: "ambience/signalgear1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-6.12, -1.96, -8.36)
        radius: 2.5
        roomtype: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.32, -2.88, -8.28)
        message: "ambience/industrial4.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.04, -3.51, -10.49)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Scientist {
        targetname: "inspect1"
        position: Qt.vector3d(-0.24, -3.6, -9.92)
        eulerRotation: Qt.vector3d(0, 41, 0)
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "inspect"
        target: "inspecta"
        position: Qt.vector3d(-0.8, -3.6, -10.4)
        entity: "inspect1"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 36
    }

    Scientist {
        targetname: "inspect2"
        position: Qt.vector3d(-9.84, -3.6, -9.92)
        eulerRotation: Qt.vector3d(0, 79, 0)
        modelBody: 3
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "inspecta"
        target: "inspectb"
        position: Qt.vector3d(-3.92, -3.6, -10.4)
        entity: "inspect1"
        play: "pondering2"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 36
    }

    ScriptedSequence {
        targetname: "inspectb"
        target: "inspect"
        position: Qt.vector3d(-10.4, -3.6, -8.8)
        entity: "inspect1"
        play: "pondering3"
        moveTo: 1
        radius: 5.12
        angle: 90
        spawnflags: 36
    }

    ScriptedSequence {
        targetname: "inspectc"
        target: "inspect2b"
        position: Qt.vector3d(-10.4, -3.6, -10.08)
        entity: "inspect2"
        play: "pondering3"
        moveTo: 1
        radius: 5.12
        angle: 88
        spawnflags: 36
    }

    ScriptedSequence {
        targetname: "inspect2b"
        target: "inspectc"
        position: Qt.vector3d(-8, -3.6, -10.4)
        entity: "inspect2"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 36
    }

    AmbientGeneric {
        targetname: "retinal_blip1"
        position: Qt.vector3d(-4.25, -0.31, -9.76)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "control_retinal1mm"
        position: Qt.vector3d(-4.1, -0.63, -10.16)
        targets: [{ name: "retinal_scannermm", delay: 0 }, { name: "control_retinal2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "retinal_blip2"
        position: Qt.vector3d(-4.43, -0.31, -9.76)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 7
        volstart: 5
        spawnflags: 50
    }

    ScriptedSequence {
        targetname: "control_retinal2"
        target: "control_retinal_done"
        position: Qt.vector3d(-4.01, -1.44, -9.77)
        entity: "ctrlsci3"
        play: "retina"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    MultiManager {
        targetname: "retinal_scannermm"
        position: Qt.vector3d(-3.85, -0.64, -9.78)
        targets: [{ name: "retinal_scanner_door", delay: 4 }, { name: "retinal_scanner#11", delay: 2 }, { name: "retinal_scanner#10", delay: 5.8 }, { name: "retinal_scanner#9", delay: 5.5 }, { name: "retinal_scanner#8", delay: 5.3 }, { name: "retinal_scanner#7", delay: 5 }, { name: "retinal_scanner#6", delay: 4.7 }, { name: "retinal_scanner#5", delay: 4.4 }, { name: "retinal_scanner#4", delay: 4.1 }, { name: "retinal_scanner#3", delay: 3.8 }, { name: "retinal_scanner#2", delay: 3.5 }, { name: "retinal_blip2", delay: 3.5 }, { name: "retinal_blip1#18", delay: 3 }, { name: "retinal_blip1#17", delay: 2.9 }, { name: "retinal_blip1#16", delay: 2.8 }, { name: "retinal_blip1#15", delay: 2.7 }, { name: "retinal_blip1#14", delay: 2.6 }, { name: "retinal_blip1#13", delay: 2.5 }, { name: "retinal_blip1#12", delay: 2.4 }, { name: "retinal_blip1#11", delay: 2.3 }, { name: "retinal_blip1#10", delay: 2.2 }, { name: "retinal_blip1#9", delay: 2.1 }, { name: "retinal_blip1#8", delay: 2 }, { name: "retinal_blip1#7", delay: 1.8 }, { name: "retinal_blip1#6", delay: 1.6 }, { name: "retinal_blip1#5", delay: 1.4 }, { name: "retinal_blip1#4", delay: 1.2 }, { name: "retinal_blip1#3", delay: 1 }, { name: "retinal_blip1#2", delay: 0.7 }, { name: "retinal_blip1#1", delay: 0.4 }, { name: "retinal_blip1", delay: 0.1 }, { name: "retinal_scanner#1", delay: 2 }, { name: "retinal_scanner", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "control_retinal_done"
        position: Qt.vector3d(-5.34, -1.44, -10.45)
        entity: "ctrlsci3"
        moveTo: 1
        radius: 5.12
        angle: 315
    }

    RelayTrigger {
        targetname: "inspect"
        target: "inspectc"
        position: Qt.vector3d(-6.57, -2.88, -7.34)
        triggerstate: 1
        spawnflags: 1
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_84
        targetname: "sample_delivery_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.8
        lip: -0.04
        wait: -1
        movesnd: 3
        spawnflags: 32
        mins: Qt.vector3d(-6.76, -3.92, -13.21)
        maxs: Qt.vector3d(-5.64, -3.84, -11.48)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 150
    }

    AmbientGeneric {
        targetname: "speaker_dis16a"
        position: Qt.vector3d(-4.94, -1.26, -15.91)
        message: "!SC_DIS16A"
        soundLength: 3.2
        health: 10
        spawnflags: 57
    }

    LightSpot {
        targetname: "start_disaster_red_lights"
        position: Qt.vector3d(-6.24, -0.58, -16.64)
        style: 36
        spawnflags: 1
    }

    LightSpot {
        targetname: "start_disaster_red_lights"
        position: Qt.vector3d(-6.24, -1.46, -16.64)
        style: 36
        spawnflags: 1
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-7.82, -3.47, -14.94)
        style: 37
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-7.82, -3.47, -18.34)
        style: 37
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-4.48, -3.47, -18.34)
        style: 37
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-4.48, -3.47, -14.94)
        style: 37
    }

    Light {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-6.23, -2.39, -16.64)
        style: 37
    }

    AmbientGeneric {
        targetname: "beam_2_audio"
        position: Qt.vector3d(-6.35, -2.59, -15.17)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "speaker_ohno"
        position: Qt.vector3d(-4.95, -1.26, -15.66)
        message: "!SC_SCREAM6"
        soundLength: 0.8
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(-6.26, -2.81, -16.04)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(-6.26, -2.65, -16.04)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    InfoTarget {
        targetname: "debris_endpoint4"
        position: Qt.vector3d(-6.17, -0.77, -10.6)
    }

    Explosion {
        targetname: "start_disaster_debris_4"
        position: Qt.vector3d(-6.17, -0.82, -10.93)
        magnitude: 100
        spawnflags: 32
    }

    AmbientGeneric {
        targetname: "disaster_screams_3"
        position: Qt.vector3d(-6.52, -1.33, -10.39)
        message: "scientist/scream02.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "disaster_screams_4"
        position: Qt.vector3d(-6.36, -1.33, -10.43)
        message: "scientist/scream25.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "disaster_screams_2"
        position: Qt.vector3d(-6.15, -1.33, -10.43)
        message: "scientist/scream01.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "disaster_screams_1"
        position: Qt.vector3d(-5.93, -1.33, -10.46)
        message: "scientist/scream10.wav"
        soundLength: 0.5
        health: 10
        spawnflags: 56
    }

    Explosion {
        targetname: "start_disaster_debris_5"
        position: Qt.vector3d(-7.02, -0.82, -10.49)
        magnitude: 100
        spawnflags: 1
    }

    Explosion {
        targetname: "start_disaster_debris_6"
        position: Qt.vector3d(-5.63, -0.82, -9.96)
        magnitude: 100
        spawnflags: 1
    }

    Explosion {
        targetname: "start_disaster_debris_7"
        position: Qt.vector3d(-6.17, -0.86, -11.4)
        magnitude: 200
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "teleport_sounda"
        position: Qt.vector3d(-6.16, -0.79, -16.65)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2a"
        position: Qt.vector3d(-6.16, -0.63, -16.65)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "se_rotor_sound_phase2"
        position: Qt.vector3d(-6.26, -0.31, -16.65)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 4
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "w_begin_debris_1"
        position: Qt.vector3d(-6.76, -0.22, -17.14)
        message: "ambience/siren.wav"
        looped: true
        health: 7
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "funnel_sound1"
        position: Qt.vector3d(-6.22, -3.41, -16.65)
        message: "ambience/particle_suck1.wav"
        soundLength: 2.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "funnel_sound2"
        position: Qt.vector3d(-6.22, -3.24, -16.65)
        message: "ambience/particle_suck2.wav"
        soundLength: 4.4
        health: 10
        spawnflags: 56
    }

    InfoLandmark {
        targetname: "c1a0btoc"
        position: Qt.vector3d(-11.2, 5.66, -16.68)
    }

    Rotating {
        body: map.model_86
        targetname: "p_1"
        position: Qt.vector3d(-6.24, 1.48, -16.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 300
        fanfriction: 60
        sounds: 1
        message: "ambience/zapmachine.wav"
        looped: true
        volume: 10
        spawnflags: 16
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(-2.95, -0.63, -7.39)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "denied_retinalmm"
        position: Qt.vector3d(-2.95, -0.64, -7.6)
        targets: [{ name: "retinal_scannerz#1", delay: 3 }, { name: "retinal_scannerz", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_87
        target: "denied_retinalmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 3
        lockedSound: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.96, -1.09, -7.97)
        maxs: Qt.vector3d(-2.95, -0.78, -7.73)
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(-3.84, -0.63, -10.24)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "denied_retinalmmx"
        position: Qt.vector3d(-3.84, -0.64, -10.03)
        targets: [{ name: "retinal_scanner#1", delay: 3 }, { name: "retinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_88
        target: "denied_retinalmmx"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 3
        lockedSound: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.85, -1.09, -9.9)
        maxs: Qt.vector3d(-3.84, -0.78, -9.66)
    }

    InfoLandmark {
        targetname: "c1a0btoe"
        position: Qt.vector3d(-0.01, -2.48, -14.82)
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_90
        mins: Qt.vector3d(-7.39, -3.24, -21.85)
        maxs: Qt.vector3d(-7.07, 1.9, -21.81)
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_98
        targetname: "change_to_c1a0e"
        nextMap: "c1a0e"
        landmark: "c1a0btoe"
    }

    Wall {
        body: map.model_99
        targetname: "cretinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_100
        targetname: "bretinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
