import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Anomalous Materials"
    skyname: "xen9"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a0e/maps/lightmap.png")
    }

    Assets.C1a0e_map {
        id: map
    }

    Assets.C1a0e_map_hull0 {
    }

    Assets.C1a0e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a0e/meshes/solid_0_hull0_mesh.mesh")
    }

    OnceTrigger {
        body: map.model_1
        target: "portal_begin_mm"
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.24, -1.32, -16.8)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-1.2, -1.72, -16.64)
        radius: 2.82
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-0.04, -2.04, -16.68)
        radius: 2.5
        roomtype: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.24, 2.08, -16.56)
        message: "ambience/wind1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    MultiManager {
        targetname: "device_1"
        position: Qt.vector3d(-1.8, -2.4, -17.52)
        targets: [{ name: "beam_3", delay: 30 }, { name: "sample", delay: 0 }, { name: "pc_1", delay: 28.1 }, { name: "beam_1", delay: 28 }]
    }

    Beam {
        targetname: "central_beam"
        position: Qt.vector3d(-7.72, -3.28, -13.36)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 150
        rendercolor: "#ffffff"
        spawnflags: 2
    }

    Beam {
        targetname: "stage_two_beams"
        position: Qt.vector3d(-7.72, -3.28, -13.76)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zap1"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 120
        rendercolor: "#ffffff"
        spawnflags: 2
    }

    Beam {
        targetname: "stage_two_beams"
        position: Qt.vector3d(-7.72, -3.28, -14.2)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zap2"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 120
        rendercolor: "#ffffff"
        spawnflags: 2
    }

    Beam {
        targetname: "stage_two_beams"
        position: Qt.vector3d(-7.72, -3.28, -14.56)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zap3"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 120
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 2
    }

    Beam {
        targetname: "stage_two_beams"
        position: Qt.vector3d(-8.12, -3.28, -14.56)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zap3"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 200
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        rendercolor: "#ec9800"
        spawnflags: 2
    }

    Beam {
        targetname: "stage_two_beams"
        position: Qt.vector3d(-8.12, -3.28, -14.16)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zap2"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 200
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        rendercolor: "#ec9800"
        spawnflags: 2
    }

    Beam {
        targetname: "stage_two_beams"
        position: Qt.vector3d(-8.12, -3.28, -13.76)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zap1"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 200
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        rendercolor: "#ec9800"
        spawnflags: 2
    }

    Beam {
        targetname: "central_beam"
        position: Qt.vector3d(-8.12, -3.28, -13.36)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "portal"
        life: 0
        strikeTime: 2
        boltWidth: 250
        noiseAmplitude: 10
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        radius: 2.56
        rendercolor: "#ec9800"
        spawnflags: 2
    }

    MultiManager {
        targetname: "startall"
        position: Qt.vector3d(-1.76, -3.12, -15.76)
        targets: [{ name: "device_1", delay: 0 }, { name: "gl_1", delay: 11 }, { name: "spark_4", delay: 35 }, { name: "spark_3", delay: 30 }, { name: "spark_2", delay: 28 }, { name: "spark_1", delay: 25 }, { name: "se", delay: 11 }, { name: "ctrl", delay: 5 }, { name: "bigzap", delay: 11 }, { name: "zap3", delay: 3 }, { name: "zap2", delay: 3 }, { name: "zap1", delay: 3 }]
    }

    Beam {
        targetname: "ctrl"
        position: Qt.vector3d(-3.28, -3.12, -17.52)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "zap1"
        life: 4
        strikeTime: 1
        boltWidth: 50
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        radius: 2.56
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "ctrl"
        position: Qt.vector3d(-2.88, -3.12, -17.52)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "zap3"
        life: 4
        strikeTime: 1
        boltWidth: 50
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "ctrl"
        position: Qt.vector3d(-2.48, -3.12, -17.52)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "zap2"
        life: 4
        strikeTime: 1
        boltWidth: 50
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        rendercolor: "#ffffff"
    }

    PathCorner {
        targetname: "zappath03"
        target: "zappath04"
        position: Qt.vector3d(-6.24, 0.24, -17.68)
    }

    PathCorner {
        targetname: "zappath02"
        target: "zappath03"
        position: Qt.vector3d(-6.76, 0.24, -17.56)
    }

    PathCorner {
        targetname: "zappath01"
        target: "zappath02"
        position: Qt.vector3d(-7.2, 0.24, -17.2)
    }

    PathCorner {
        targetname: "zappath"
        target: "zappath01"
        position: Qt.vector3d(-7.36, 0.24, -16.64)
    }

    PathCorner {
        targetname: "zappath11"
        target: "zappath"
        position: Qt.vector3d(-7.2, 0.24, -16.08)
    }

    PathCorner {
        targetname: "zappath10"
        target: "zappath11"
        position: Qt.vector3d(-6.76, 0.24, -15.72)
    }

    PathCorner {
        targetname: "zappath09"
        target: "zappath10"
        position: Qt.vector3d(-6.24, 0.24, -15.6)
    }

    PathCorner {
        targetname: "zappath08"
        target: "zappath09"
        position: Qt.vector3d(-5.68, 0.24, -15.72)
    }

    PathCorner {
        targetname: "zappath07"
        target: "zappath08"
        position: Qt.vector3d(-5.28, 0.24, -16.08)
    }

    Train {
        body: map.model_2
        targetname: "zap3"
        target: "zappath08"
        position: Qt.vector3d(-5.44, 0.12, -15.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        mins: Qt.vector3d(-0.24, -0.29, -0.22)
        maxs: Qt.vector3d(0.24, 0.29, 0.2)
    }

    Train {
        body: map.model_3
        targetname: "zap2"
        target: "zappath04"
        position: Qt.vector3d(-5.44, 0.12, -18.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        mins: Qt.vector3d(-0.24, -0.29, -0.21)
        maxs: Qt.vector3d(0.24, 0.29, 0.21)
    }

    Train {
        body: map.model_4
        targetname: "zap1"
        target: "zappath"
        position: Qt.vector3d(-7.84, 0.12, -16.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        mins: Qt.vector3d(-0.24, -0.29, -0.21)
        maxs: Qt.vector3d(0.24, 0.29, 0.21)
    }

    PathCorner {
        targetname: "zappath06"
        target: "zappath07"
        position: Qt.vector3d(-5.16, 0.24, -16.64)
    }

    PathCorner {
        targetname: "zappath05"
        target: "zappath06"
        position: Qt.vector3d(-5.28, 0.24, -17.2)
    }

    PathCorner {
        targetname: "zappath04"
        target: "zappath05"
        position: Qt.vector3d(-5.68, 0.24, -17.56)
    }

    InfoTarget {
        targetname: "zapper"
        position: Qt.vector3d(-6.24, 0, -16.64)
    }

    InfoTarget {
        targetname: "portal"
        position: Qt.vector3d(-6.19, -3.68, -16.63)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-6.18, 3.34, -14.3)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 120
        rendercolor: "#f79502"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-6.2, 3.34, -18.98)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 120
        rendercolor: "#f79502"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-3.82, 3.34, -16.6)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 120
        rendercolor: "#f79502"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-8.5, 3.34, -16.58)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 120
        rendercolor: "#f79502"
        renderfx: 14
    }

    Light {
        targetname: "se"
        position: Qt.vector3d(-6.24, -0.08, -16.64)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_9
        targetname: "tldoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 6
        stopsnd: 8
        spawnflags: 32
        mins: Qt.vector3d(-0.64, -3.6, -17.6)
        maxs: Qt.vector3d(-0.4, -2.88, -15.68)
    }

    Door {
        body: map.model_10
        targetname: "tldoor"
        netname: "kill_all_npcs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 6
        stopsnd: 8
        spawnflags: 32
        mins: Qt.vector3d(-0.64, -2.88, -17.6)
        maxs: Qt.vector3d(-0.4, -2.16, -15.68)
    }

    Spark {
        targetname: "spark_1"
        position: Qt.vector3d(-6.28, -2.88, -16.28)
        maxDelay: 5
        spawnflags: 32
    }

    Spark {
        targetname: "spark_2"
        position: Qt.vector3d(-6.8, 0.92, -16.52)
        maxDelay: 10
        spawnflags: 32
    }

    Spark {
        targetname: "spark_3"
        position: Qt.vector3d(-7.12, 2.8, -17.52)
        maxDelay: 3
        spawnflags: 32
    }

    Spark {
        targetname: "spark_4"
        position: Qt.vector3d(-5.92, 0.68, -17.04)
        maxDelay: 4
        spawnflags: 32
    }

    Spark {
        targetname: "spark_3"
        position: Qt.vector3d(-4.96, 2.8, -16.96)
        maxDelay: 3
        spawnflags: 32
    }

    Spark {
        targetname: "spark_3"
        position: Qt.vector3d(-6.56, 2.8, -15.6)
        maxDelay: 3
        spawnflags: 32
    }

    Glow {
        targetname: "glow_1"
        position: Qt.vector3d(-6.24, -0.06, -16.64)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 0
        rendercolor: "#000000"
        renderfx: 14
    }

    Render {
        targetname: "gl_1"
        target: "glow_1"
        position: Qt.vector3d(-4, -2.4, -18.16)
        rendermode: 3
        renderamt: 200
        renderfx: 14
        rendercolor: "#fdfa71"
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
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_19
        mins: Qt.vector3d(-7.39, -3.24, -21.85)
        maxs: Qt.vector3d(-7.07, 1.9, -21.81)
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

    Wall {
        body: map.model_23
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

    Beam {
        targetname: "beam_1"
        position: Qt.vector3d(-4.32, -2.4, -12.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "br_1"
        life: 1
        strikeTime: 20
        boltWidth: 25
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        radius: 2.56
        rendercolor: "#0618fd"
        spawnflags: 2
    }

    Beam {
        targetname: "beam_2"
        position: Qt.vector3d(-4.32, -2.4, -12.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "sample_cart2"
        life: 0
        strikeTime: 20
        boltWidth: 75
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        radius: 2.56
        rendercolor: "#6fff6f"
        spawnflags: 2
    }

    MultiManager {
        targetname: "samplemm"
        position: Qt.vector3d(-2, -2.4, -17.52)
        targets: [{ name: "pushover", delay: 0 }, { name: "pushup", delay: 0 }]
    }

    ScriptedSentence {
        targetname: "lock1"
        position: Qt.vector3d(0.8, -3.2, -16.16)
        entity: "test_airlock_sci1"
        sentence: "!SC_LOCK1A"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        soundLength: 5.8
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "lock2"
        position: Qt.vector3d(0.8, -3.2, -16.64)
        entity: "test_airlock_sci2"
        sentence: "!SC_LOCK2A"
        listener: "player"
        duration: 8
        refire: 3
        radius: 5.12
        soundLength: 7.1
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "lock3"
        position: Qt.vector3d(0.8, -3.2, -17.12)
        entity: "test_airlock_sci1"
        sentence: "!SC_LOCK3A"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        soundLength: 2.5
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "lock4"
        position: Qt.vector3d(0.8, -3.2, -17.6)
        entity: "test_airlock_sci2"
        sentence: "!SC_LOCK4A"
        listener: "player"
        duration: 5
        refire: 3
        radius: 5.12
        soundLength: 4.6
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "lock5"
        position: Qt.vector3d(1.28, -3.2, -16.16)
        entity: "test_airlock_sci1"
        sentence: "!SC_LOCK5A"
        listener: "test_airlock_sci2"
        duration: 11
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 10.5
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "lock6"
        position: Qt.vector3d(1.26, -3.2, -16.62)
        entity: "test_airlock_sci2"
        sentence: "!SC_LOCK6A"
        listener: "test_airlock_sci1"
        duration: 9
        refire: 3
        radius: 5.12
        soundLength: 8.2
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "lock7"
        position: Qt.vector3d(1.28, -3.2, -17.16)
        entity: "test_airlock_sci1"
        sentence: "!SC_LOCK7A"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        soundLength: 5.2
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "lock8"
        position: Qt.vector3d(1.28, -3.2, -17.62)
        entity: "test_airlock_sci2"
        sentence: "!SC_LOCK8A"
        duration: 4
        refire: 3
        radius: 5.12
        soundLength: 2.8
        spawnflags: 13
    }

    Beam {
        targetname: "beam_3"
        position: Qt.vector3d(-6.24, 0, -16.64)
        source: "sprites/laserbeam.png"
        lightningStart: "beam_3"
        life: 0.6
        strikeTime: -0.4
        boltWidth: 15
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 10.24
        rendercolor: "#fab73a"
        spawnflags: 32
    }

    MultiSource {
        targetname: "tldoorms"
        target: "tldoor"
        position: Qt.vector3d(0.22, -2.32, -16.62)
    }

    Wall {
        body: map.model_24
        targetname: "bretinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_25
        targetname: "cretinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Button {
        body: map.model_26
        target: "motorstartmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: -1
        sounds: 9
        lockedSound: 2
        master: "motor_button_coverms"
        spawnflags: 1
        mins: Qt.vector3d(-2.71, 1.11, -19.09)
        maxs: Qt.vector3d(-2.48, 1.3, -18.86)
    }

    Light {
        targetname: "p_1"
        position: Qt.vector3d(-2.26, 1.7, -18.38)
        style: 33
    }

    AmbientGeneric {
        targetname: "revjet1"
        position: Qt.vector3d(-4.02, 3.1, -15.62)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 6
        spawnflags: 52
    }

    MultiManager {
        targetname: "motorstartmm"
        position: Qt.vector3d(-2.78, 1.72, -19.03)
        targets: [{ name: "post_motor_speakermm", delay: 16 }, { name: "kill_reminder", delay: 0 }, { name: "revdonebeep", delay: 14 }, { name: "p_1", delay: 0 }, { name: "revjet2", delay: 7 }, { name: "revjet1", delay: 4 }]
    }

    Sprite {
        targetname: "revjet1"
        position: Qt.vector3d(-4.15, 3.13, -15.77)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 150
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "revjet2"
        position: Qt.vector3d(-7.05, 3.16, -18.64)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 150
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "revjet2"
        position: Qt.vector3d(-7.12, 3.05, -18.74)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 6
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "revdonebeep"
        position: Qt.vector3d(-2.69, 1.5, -18.89)
        message: "buttons/button3.wav"
        soundLength: 0.3
        health: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "portal_begin_mm"
        position: Qt.vector3d(-6.92, -3.08, -11.45)
        targets: [{ name: "motor_button_coverms", delay: 35 }, { name: "motor_button_cover", delay: 35 }, { name: "portal_remind_mm", delay: 35 }, { name: "portal_speaker_2", delay: 20 }, { name: "portal_speaker_1", delay: 10 }, { name: "tldoor", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "portal_speaker_1"
        position: Qt.vector3d(-6.92, -1.26, -11.69)
        message: "!SC_DISA"
        soundLength: 6.8
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "portal_speaker_2"
        position: Qt.vector3d(-6.71, -1.26, -11.7)
        message: "!SC_DIS1A"
        soundLength: 18.1
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "portal_speaker_remind1"
        position: Qt.vector3d(-6.72, -1.26, -12.18)
        message: "!SC_DIS1B"
        soundLength: 4.6
        health: 10
        spawnflags: 57
    }

    MultiManager {
        targetname: "portal_remind_mm"
        position: Qt.vector3d(-6.81, -3.08, -11.95)
        targets: [{ name: "portal_remind_mm2", delay: 30 }, { name: "portal_speaker_remind1", delay: 15 }]
    }

    AmbientGeneric {
        targetname: "portal_speaker_remind2"
        position: Qt.vector3d(-6.54, -1.26, -12.18)
        message: "!SC_DIS1C"
        soundLength: 2.8
        health: 10
        spawnflags: 57
    }

    MultiManager {
        targetname: "portal_remind_mm2"
        position: Qt.vector3d(-6.64, -3.08, -11.95)
        targets: [{ name: "portal_speaker_remind2", delay: 15 }, { name: "portal_remind_mm", delay: 15 }]
    }

    RelayTrigger {
        targetname: "kill_reminder"
        position: Qt.vector3d(-6.38, -1.55, -12.1)
        killtarget: "portal_remind_mm"
    }

    RelayTrigger {
        targetname: "kill_reminder"
        position: Qt.vector3d(-6.21, -1.55, -12.1)
        killtarget: "portal_remind_mm2"
    }

    RelayTrigger {
        targetname: "kill_reminder"
        position: Qt.vector3d(-6.38, -1.55, -11.93)
        killtarget: "portal_speaker_remind1"
    }

    RelayTrigger {
        targetname: "kill_reminder"
        position: Qt.vector3d(-6.2, -1.55, -11.93)
        killtarget: "portal_speaker_remind2"
    }

    MultiManager {
        targetname: "post_motor_speakermm"
        position: Qt.vector3d(-5.9, -3.08, -11.58)
        targets: [{ name: "se_rotor_sound_phase2_on", delay: 26 }, { name: "se_motor_sound", delay: 9.5 }, { name: "gl_1", delay: 8 }, { name: "post_stage_twomm", delay: 26 }, { name: "stage_two_beams", delay: 26 }, { name: "post_motor_speaker5", delay: 22 }, { name: "post_motor_speaker3", delay: 11 }, { name: "se", delay: 9.5 }, { name: "central_beam", delay: 9.5 }, { name: "ctrl", delay: 5 }, { name: "motor_button_cover", delay: 0 }, { name: "zap3", delay: 3 }, { name: "zap2", delay: 3 }, { name: "zap1", delay: 3 }, { name: "post_motor_speaker2", delay: 3 }, { name: "post_motor_speaker1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "post_motor_speaker1"
        position: Qt.vector3d(-5.9, -1.26, -11.8)
        message: "!SC_DIS1D"
        soundLength: 2.9
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "post_motor_speaker2"
        position: Qt.vector3d(-5.73, -1.26, -11.8)
        message: "!SC_DIS2A"
        soundLength: 5.8
        health: 10
        spawnflags: 57
    }

    RotatingDoor {
        body: map.model_27
        targetname: "motor_button_cover"
        target: "cover_click"
        position: Qt.vector3d(-2.64, 1.29, -18.92)
        eulerRotation: Qt.vector3d(0, 45, 0)
        distance: 160
        speed: 120
        wait: -1
        spawnflags: 106
        rendermode: 2
        renderamt: 175
    }

    AmbientGeneric {
        targetname: "cover_click"
        position: Qt.vector3d(-2.73, 1.34, -18.81)
        message: "buttons/lightswitch2.wav"
        soundLength: 0.1
        health: 4
        spawnflags: 50
    }

    MultiSource {
        targetname: "motor_button_coverms"
        position: Qt.vector3d(-3, 0.87, -18.89)
    }

    AmbientGeneric {
        targetname: "post_motor_speaker3"
        position: Qt.vector3d(-5.54, -1.26, -11.81)
        message: "!SC_DIS3A"
        soundLength: 2.8
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "post_motor_speaker5"
        position: Qt.vector3d(-5.19, -1.26, -11.81)
        message: "!SC_DIS5A"
        soundLength: 4.2
        health: 10
        spawnflags: 57
    }

    MultiManager {
        targetname: "post_stage_twomm"
        position: Qt.vector3d(-4.98, -3.08, -11.6)
        targets: [{ name: "reminder_mm", delay: 50 }, { name: "post_phasetwo_speaker6", delay: 21 }, { name: "post_phasetwo_speaker4", delay: 15 }, { name: "post_phasetwo_speaker2", delay: 3 }, { name: "samplemm", delay: 8 }, { name: "post_phasetwo_speaker1", delay: 33 }]
    }

    AmbientGeneric {
        targetname: "post_phasetwo_speaker1"
        position: Qt.vector3d(-4.84, -1.26, -11.8)
        message: "!SC_DIS6A"
        soundLength: 10.5
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "post_phasetwo_speaker4"
        position: Qt.vector3d(-4.35, -1.26, -11.8)
        message: "!SC_DIS9A"
        soundLength: 4.5
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "post_phasetwo_speaker2"
        position: Qt.vector3d(-4.67, -1.26, -11.8)
        message: "!SC_DIS10A"
        soundLength: 8.1
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "post_phasetwo_speaker6"
        position: Qt.vector3d(-4.02, -1.26, -11.79)
        message: "!SC_DIS11A"
        soundLength: 10.9
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "post_phasetwo_speaker7"
        position: Qt.vector3d(-3.86, -1.26, -11.9)
        message: "!SC_DIS12A"
        soundLength: 4.4
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "cretinal_blip1"
        position: Qt.vector3d(0.8, -2.47, -18.07)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "ccontrol_retinal1mm"
        position: Qt.vector3d(1.2, -2.79, -18.22)
        targets: [{ name: "sci1_end", delay: 5 }, { name: "ccontrol_retinal2", delay: 0 }, { name: "cretinal_scannermm", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "cretinal_blip2"
        position: Qt.vector3d(0.8, -2.47, -17.89)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 7
        volstart: 5
        spawnflags: 50
    }

    ScriptedSequence {
        targetname: "ccontrol_retinal2"
        target: "tldoorms"
        position: Qt.vector3d(0.81, -3.6, -18.31)
        entity: "test_airlock_sci1"
        play: "retina"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    MultiManager {
        targetname: "cretinal_scannermm"
        position: Qt.vector3d(0.82, -2.8, -18.47)
        targets: [{ name: "cretinal_scanner#11", delay: 2 }, { name: "cretinal_scanner#10", delay: 5.8 }, { name: "cretinal_scanner#9", delay: 5.5 }, { name: "cretinal_scanner#8", delay: 5.3 }, { name: "cretinal_scanner#7", delay: 5 }, { name: "cretinal_scanner#6", delay: 4.7 }, { name: "cretinal_scanner#5", delay: 4.4 }, { name: "cretinal_scanner#4", delay: 4.1 }, { name: "cretinal_scanner#3", delay: 3.8 }, { name: "cretinal_scanner#2", delay: 3.5 }, { name: "cretinal_blip2", delay: 3.5 }, { name: "cretinal_blip1#18", delay: 3 }, { name: "cretinal_blip1#17", delay: 2.9 }, { name: "cretinal_blip1#16", delay: 2.8 }, { name: "cretinal_blip1#15", delay: 2.7 }, { name: "cretinal_blip1#14", delay: 2.6 }, { name: "cretinal_blip1#13", delay: 2.5 }, { name: "cretinal_blip1#12", delay: 2.4 }, { name: "cretinal_blip1#11", delay: 2.3 }, { name: "cretinal_blip1#10", delay: 2.2 }, { name: "cretinal_blip1#9", delay: 2.1 }, { name: "cretinal_blip1#8", delay: 2 }, { name: "cretinal_blip1#7", delay: 1.8 }, { name: "cretinal_blip1#6", delay: 1.6 }, { name: "cretinal_blip1#5", delay: 1.4 }, { name: "cretinal_blip1#4", delay: 1.2 }, { name: "cretinal_blip1#3", delay: 1 }, { name: "cretinal_blip1#2", delay: 0.7 }, { name: "cretinal_blip1#1", delay: 0.4 }, { name: "cretinal_blip1", delay: 0.1 }, { name: "cretinal_scanner#1", delay: 2 }, { name: "cretinal_scanner", delay: 0 }]
    }

    MultiManager {
        targetname: "airlock"
        position: Qt.vector3d(1.28, -2.56, -18.08)
        targets: [{ name: "ccontrol_retinal1", delay: 41 }, { name: "bcontrol_retinal1", delay: 40.5 }, { name: "lock8", delay: 40.4 }, { name: "lock7", delay: 35.2 }, { name: "lock6", delay: 27 }, { name: "lock5", delay: 20 }, { name: "lock4", delay: 15.5 }, { name: "lock3", delay: 12.9 }, { name: "lock2", delay: 5.8 }, { name: "lock1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "bretinal_blip1"
        position: Qt.vector3d(0.79, -2.47, -15.21)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        volstart: 5
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "bretinal_blip2"
        position: Qt.vector3d(0.79, -2.47, -15.39)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 7
        volstart: 5
        spawnflags: 50
    }

    ScriptedSequence {
        targetname: "bcontrol_retinal2"
        target: "tldoorms"
        position: Qt.vector3d(0.8, -3.6, -14.97)
        entity: "test_airlock_sci2"
        play: "retina"
        moveTo: 1
        radius: 5.12
        angle: 180
    }

    MultiManager {
        targetname: "bretinal_scannermm"
        position: Qt.vector3d(0.81, -2.8, -14.81)
        targets: [{ name: "bretinal_scanner#11", delay: 2 }, { name: "bretinal_scanner#10", delay: 5.8 }, { name: "bretinal_scanner#9", delay: 5.5 }, { name: "bretinal_scanner#8", delay: 5.3 }, { name: "bretinal_scanner#7", delay: 5 }, { name: "bretinal_scanner#6", delay: 4.7 }, { name: "bretinal_scanner#5", delay: 4.4 }, { name: "bretinal_scanner#4", delay: 4.1 }, { name: "bretinal_scanner#3", delay: 3.8 }, { name: "bretinal_scanner#2", delay: 3.5 }, { name: "bretinal_blip2", delay: 3.5 }, { name: "bretinal_blip1#18", delay: 3 }, { name: "bretinal_blip1#17", delay: 2.9 }, { name: "bretinal_blip1#16", delay: 2.8 }, { name: "bretinal_blip1#15", delay: 2.7 }, { name: "bretinal_blip1#14", delay: 2.6 }, { name: "bretinal_blip1#13", delay: 2.5 }, { name: "bretinal_blip1#12", delay: 2.4 }, { name: "bretinal_blip1#11", delay: 2.3 }, { name: "bretinal_blip1#10", delay: 2.2 }, { name: "bretinal_blip1#9", delay: 2.1 }, { name: "bretinal_blip1#8", delay: 2 }, { name: "bretinal_blip1#7", delay: 1.8 }, { name: "bretinal_blip1#6", delay: 1.6 }, { name: "bretinal_blip1#5", delay: 1.4 }, { name: "bretinal_blip1#4", delay: 1.2 }, { name: "bretinal_blip1#3", delay: 1 }, { name: "bretinal_blip1#2", delay: 0.7 }, { name: "bretinal_blip1#1", delay: 0.4 }, { name: "bretinal_blip1", delay: 0.1 }, { name: "bretinal_scanner#1", delay: 2 }, { name: "bretinal_scanner", delay: 0 }]
    }

    MultiManager {
        targetname: "bcontrol_retinal1mm"
        position: Qt.vector3d(1.19, -2.79, -15.06)
        targets: [{ name: "sci2_end", delay: 5 }, { name: "bcontrol_retinal2", delay: 0 }, { name: "bretinal_scannermm", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "bcontrol_retinal1"
        target: "bcontrol_retinal1mm"
        position: Qt.vector3d(0.8, -3.6, -14.97)
        entity: "test_airlock_sci2"
        moveTo: 1
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "ccontrol_retinal1"
        target: "ccontrol_retinal1mm"
        position: Qt.vector3d(0.81, -3.6, -18.31)
        entity: "test_airlock_sci1"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ChangeLevelTrigger {
        body: map.model_28
        targetname: "change_level"
        nextMap: "c1a0c"
        landmark: "c1a0etoc"
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.74, -2.84, -16.72)
        killtarget: "ctrlsci3"
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.74, -2.84, -16.93)
        killtarget: "ctrlsci2"
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.74, -2.84, -17.17)
        killtarget: "ctrlsci1"
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.74, -2.84, -17.36)
        killtarget: "sitting_sci"
    }

    Door {
        body: map.model_29
        targetname: "sample_cart2_lift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.3
        lip: 0.16
        wait: -1
        movesnd: 1
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-6.8, -7.2, -13.21)
        maxs: Qt.vector3d(-5.6, -5.43, -11.44)
    }

    Pushable {
        body: map.model_30
        mass: 40
        grabbable: false
        mins: Qt.vector3d(-0.32, -0.32, -0.66)
        maxs: Qt.vector3d(0.32, 0.32, 0.66)
        targetname: "sample_cart2"
        position: Qt.vector3d(-6.2, -5.04, -13.02)
    }

    MultiManager {
        targetname: "probe_arm_mm"
        position: Qt.vector3d(-6.1, -3.08, -15.12)
        targets: [{ name: "start_disaster_debris_mm", delay: 7 }, { name: "speaker_ohno3", delay: 4 }, { name: "disaster_alien_fadein", delay: 0 }, { name: "speaker_ohno2", delay: 5 }, { name: "speaker_ohno", delay: 0.8 }, { name: "beam_2_audio", delay: 0 }, { name: "speaker_dis16a", delay: 1.8 }, { name: "start_disaster_events_mm", delay: 5 }, { name: "kill_reminder2", delay: 0 }, { name: "beam_2", delay: 0 }, { name: "probe_arm_3", delay: 0.5 }, { name: "probe_arm_2", delay: 0.3 }, { name: "probe_arm_1", delay: 0 }]
    }

    RotatingDoor {
        body: map.model_31
        targetname: "probe_arm_3"
        position: Qt.vector3d(-6.24, -3.04, -17.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 25
        wait: -1
        stopsnd: 8
        spawnflags: 130
    }

    MultiManager {
        targetname: "sample_cart_liftmm"
        position: Qt.vector3d(-6.24, -4.45, -11.58)
        targets: [{ name: "sample_block_wall_kill", delay: 0 }, { name: "red", delay: 2.9 }, { name: "sample_fence", delay: 3 }, { name: "sample_cart1", delay: 0 }, { name: "sample_delivery_door1", delay: 1 }, { name: "sample_cart2_lift", delay: 0 }]
    }

    Door {
        body: map.model_32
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
        body: map.model_33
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
        body: map.model_34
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
        body: map.model_35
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
        body: map.model_36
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

    Sprite {
        targetname: "red"
        position: Qt.vector3d(-5.82, -2.81, -11.46)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff0000"
    }

    Sprite {
        targetname: "red"
        position: Qt.vector3d(-5.62, -2.81, -13.23)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff0000"
    }

    Sprite {
        targetname: "red"
        position: Qt.vector3d(-6.78, -2.81, -13.23)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff0000"
    }

    Sprite {
        targetname: "red"
        position: Qt.vector3d(-6.58, -2.81, -11.46)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff0000"
    }

    MultiManager {
        targetname: "post_phasetwo_speaker1"
        position: Qt.vector3d(-6.24, -3.04, -13.44)
        targets: [{ name: "red#10", delay: 5 }, { name: "red#9", delay: 4.5 }, { name: "red#8", delay: 4 }, { name: "red#7", delay: 3.5 }, { name: "red#6", delay: 3 }, { name: "red#5", delay: 2.5 }, { name: "red#4", delay: 2 }, { name: "red#3", delay: 1.5 }, { name: "red#2", delay: 1 }, { name: "red#1", delay: 0.5 }, { name: "red", delay: 0 }, { name: "sample_cart_liftmm", delay: 5 }]
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_42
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
        body: map.model_43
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
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_46
        targetname: "sample_delivery_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: -0.04
        wait: -1
        movesnd: 3
        spawnflags: 32
        mins: Qt.vector3d(-6.76, -3.92, -13.21)
        maxs: Qt.vector3d(-5.64, -3.84, -11.48)
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 150
    }

    OnceTrigger {
        body: map.model_48
        target: "probe_arm_mm"
        spawnflags: 6
    }

    MultiManager {
        targetname: "reminder_mm"
        position: Qt.vector3d(-3.6, -0.38, -12.77)
        targets: [{ name: "remind1", delay: 10 }, { name: "reminder_loop_mm", delay: 20 }]
    }

    AmbientGeneric {
        targetname: "remind1"
        position: Qt.vector3d(-3.6, -0.37, -13.01)
        message: "!SC_DIS7A"
        soundLength: 7.2
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "remind2"
        position: Qt.vector3d(-3.62, -0.37, -13.21)
        message: "!SC_DIS13A"
        soundLength: 1.6
        health: 10
        spawnflags: 57
    }

    MultiManager {
        targetname: "reminder_loop_mm"
        position: Qt.vector3d(-3.61, -0.38, -12.57)
        targets: [{ name: "reminder_loop_2_mm", delay: 20 }, { name: "remind3", delay: 2 }, { name: "remind2", delay: 0 }]
    }

    RelayTrigger {
        targetname: "kill_reminder2"
        position: Qt.vector3d(-3.41, -0.62, -12.57)
        triggerstate: 1
        killtarget: "reminder_loop_mm"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "kill_reminder2"
        position: Qt.vector3d(-3.42, -0.62, -12.77)
        killtarget: "reminder_mm"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "kill_reminder2"
        target: "remind1"
        position: Qt.vector3d(-3.43, -0.62, -13.02)
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "kill_reminder2"
        target: "remind2"
        position: Qt.vector3d(-3.44, -0.62, -13.23)
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "remind3"
        position: Qt.vector3d(-3.61, -0.37, -13.42)
        message: "!SC_DIS12A"
        soundLength: 4.4
        health: 10
        spawnflags: 57
    }

    RelayTrigger {
        targetname: "kill_reminder2"
        target: "remind3"
        position: Qt.vector3d(-3.42, -0.62, -13.42)
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "speaker_dis16a"
        position: Qt.vector3d(-4.94, -1.26, -15.91)
        message: "!SC_DIS16A"
        soundLength: 3.2
        health: 10
        spawnflags: 57
    }

    Explosion {
        targetname: "start_disaster_boom_1"
        position: Qt.vector3d(-4.7, 3.39, -14.64)
        magnitude: 200
        spawnflags: 1
    }

    MultiManager {
        targetname: "start_disaster_events_mm"
        position: Qt.vector3d(-4.77, 3.27, -14.9)
        targets: [{ name: "start_disaster_red_lights", delay: 3 }, { name: "start_disaster_shake#3", delay: 3 }, { name: "start_disaster_shake#2", delay: 2 }, { name: "start_disaster_shake#1", delay: 1 }, { name: "start_disaster_shake", delay: 0 }, { name: "se#6", delay: 3 }, { name: "se#5", delay: 2.1 }, { name: "se#4", delay: 2 }, { name: "se#3", delay: 1.1 }, { name: "se#2", delay: 1 }, { name: "se#1", delay: 0.1 }, { name: "se", delay: 0 }, { name: "start_disaster_boom_4", delay: 3 }, { name: "start_disaster_boom_3", delay: 2 }, { name: "start_disaster_boom_2", delay: 1 }, { name: "start_disaster_boom_1", delay: 0 }]
    }

    Explosion {
        targetname: "start_disaster_boom_2"
        position: Qt.vector3d(-7.81, 3.39, -14.82)
        magnitude: 200
        spawnflags: 1
    }

    Explosion {
        targetname: "start_disaster_boom_3"
        position: Qt.vector3d(-7.8, 3.39, -18.34)
        magnitude: 200
        spawnflags: 1
    }

    Explosion {
        targetname: "start_disaster_boom_4"
        position: Qt.vector3d(-4.43, 3.39, -18.43)
        magnitude: 200
        spawnflags: 1
    }

    Shake {
        targetname: "start_disaster_shake"
        position: Qt.vector3d(-5, 1.4, -14.88)
        amplitude: 8
        frequency: 150
        duration: 1
        radius: 5
        spawnflags: 1
    }

    LightSpot {
        targetname: "start_disaster_red_lights"
        position: Qt.vector3d(-6.24, -0.58, -16.64)
        style: 34
        spawnflags: 1
    }

    LightSpot {
        targetname: "start_disaster_red_lights"
        position: Qt.vector3d(-6.24, -1.46, -16.64)
        style: 34
        spawnflags: 1
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-7.82, -3.47, -14.94)
        style: 35
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-7.82, -3.47, -18.34)
        style: 35
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-4.48, -3.47, -18.34)
        style: 35
    }

    LightSpot {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-4.48, -3.47, -14.94)
        style: 35
    }

    Light {
        targetname: "floor_spotlight_1"
        position: Qt.vector3d(-6.23, -2.39, -16.64)
        style: 35
    }

    RelayTrigger {
        targetname: "start_disaster_red_lights"
        target: "floor_spotlight_1"
        position: Qt.vector3d(-4.7, 3.68, -15.14)
    }

    RelayTrigger {
        targetname: "start_disaster_red_lights"
        target: "stage_two_beams"
        position: Qt.vector3d(-4.56, 3.68, -15.43)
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
        targetname: "speaker_ohno2"
        position: Qt.vector3d(-4.77, -1.26, -15.67)
        message: "!SC_FEAR2"
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "disaster_alien_fadein"
        position: Qt.vector3d(-5.93, -2.59, -14.38)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 10
        spawnflags: 52
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(-6.26, -2.99, -16.04)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "tele_sprite2"
        position: Qt.vector3d(-6.26, -2.99, -16.04)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "beam_2"
        position: Qt.vector3d(-6.27, -2.95, -15.41)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "tele_sprite2", delay: 0 }, { name: "tele_sprite1", delay: 0 }, { name: "teleport_beam_chaos#1", delay: 1 }, { name: "teleport_beam_chaos", delay: 0 }, { name: "teleport_beams#1", delay: 1 }, { name: "teleport_beams", delay: 0 }]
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

    Beam {
        targetname: "teleport_beam_chaos"
        position: Qt.vector3d(-6.24, -3.01, -16.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "teleport_beam_chaos"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1.5
        rendercolor: "#00ff00"
        spawnflags: 34
    }

    AmbientGeneric {
        targetname: "speaker_ohno3"
        position: Qt.vector3d(-4.59, -1.26, -15.68)
        message: "!SC_DIS15A"
        soundLength: 8.4
        health: 10
        spawnflags: 57
    }

    Beam {
        targetname: "start_disaster_debris_1"
        position: Qt.vector3d(-8.75, -3.28, -13.37)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "debris_endpoint1"
        life: 0.5
        strikeTime: 9999
        boltWidth: 250
        noiseAmplitude: 45
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        radius: 2.56
        rendercolor: "#97ff97"
    }

    Breakable {
        body: map.model_49
        targetname: "start_disaster_debris_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-11.35, 3.56, -19.14)
        maxs: Qt.vector3d(-10.79, 4.2, -18.32)
    }

    InfoTarget {
        targetname: "debris_endpoint1"
        position: Qt.vector3d(-10.87, 3.88, -18.73)
    }

    Explosion {
        targetname: "start_disaster_debris_1"
        position: Qt.vector3d(-10.88, 3.82, -18.73)
        magnitude: 100
        spawnflags: 32
    }

    Beam {
        targetname: "start_disaster_debris_2"
        position: Qt.vector3d(-8.75, -3.28, -13.77)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "debris_endpoint2"
        life: 0.5
        strikeTime: 9999
        boltWidth: 250
        noiseAmplitude: 45
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        radius: 2.56
        rendercolor: "#97ff97"
    }

    Breakable {
        body: map.model_50
        targetname: "start_disaster_debris_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.11, 3.56, -13.49)
        maxs: Qt.vector3d(-9.55, 4.2, -12.67)
    }

    InfoTarget {
        targetname: "debris_endpoint2"
        position: Qt.vector3d(-9.63, 3.88, -13.08)
    }

    Explosion {
        targetname: "start_disaster_debris_2"
        position: Qt.vector3d(-9.64, 3.82, -13.08)
        magnitude: 100
        spawnflags: 32
    }

    MultiManager {
        targetname: "start_disaster_debris_mm"
        position: Qt.vector3d(-9.07, -3.02, -13.48)
        targets: [{ name: "wacky_beams_mm", delay: 6.5 }, { name: "disaster_big_shake_2", delay: 6 }, { name: "disaster_big_shake", delay: 4 }, { name: "start_disaster_debris_7", delay: 6.5 }, { name: "start_disaster_debris_6", delay: 6 }, { name: "start_disaster_debris_5", delay: 5.5 }, { name: "disaster_screams_4", delay: 6 }, { name: "disaster_screams_3", delay: 5.5 }, { name: "disaster_screams_2", delay: 5 }, { name: "disaster_screams_1", delay: 4 }, { name: "start_disaster_debris_4", delay: 4 }, { name: "start_disaster_debris_3", delay: 3 }, { name: "start_disaster_debris_2", delay: 2 }, { name: "start_disaster_debris_1", delay: 0 }]
    }

    Beam {
        targetname: "start_disaster_debris_3"
        position: Qt.vector3d(-8.75, -3.28, -14.19)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "debris_endpoint3"
        life: 0.5
        strikeTime: 9999
        boltWidth: 250
        noiseAmplitude: 45
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        radius: 2.56
        rendercolor: "#97ff97"
    }

    Breakable {
        body: map.model_51
        targetname: "start_disaster_debris_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.43, 3.56, -17.83)
        maxs: Qt.vector3d(-0.87, 4.2, -17.01)
    }

    InfoTarget {
        targetname: "debris_endpoint3"
        position: Qt.vector3d(-0.95, 3.88, -17.42)
    }

    Explosion {
        targetname: "start_disaster_debris_3"
        position: Qt.vector3d(-0.96, 3.82, -17.42)
        magnitude: 100
        spawnflags: 32
    }

    Breakable {
        body: map.model_52
        targetname: "start_disaster_debris_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.45, -0.62, -11.71)
        maxs: Qt.vector3d(-5.89, 0.02, -10.89)
    }

    Beam {
        targetname: "start_disaster_debris_4"
        position: Qt.vector3d(-8.77, -3.28, -14.6)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapper"
        lightningEnd: "debris_endpoint4"
        life: 2.5
        strikeTime: 9999
        boltWidth: 250
        noiseAmplitude: 45
        textureScroll: 10
        framestart: 2
        framerate: 100
        renderamt: 100
        radius: 2.56
        rendercolor: "#97ff97"
    }

    Breakable {
        body: map.model_53
        targetname: "start_disaster_debris_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.45, -1.16, -11.78)
        maxs: Qt.vector3d(-5.89, -0.52, -10.96)
    }

    Breakable {
        body: map.model_54
        targetname: "start_disaster_debris_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.45, -1.44, -11.78)
        maxs: Qt.vector3d(-5.89, -0.8, -10.96)
    }

    Shake {
        targetname: "disaster_big_shake"
        position: Qt.vector3d(-9.18, -2.74, -13.8)
        amplitude: 6
        frequency: 50
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "disaster_big_shake_2"
        position: Qt.vector3d(-9.17, -2.74, -14.07)
        amplitude: 15
        frequency: 80
        duration: 2
        radius: 5
        spawnflags: 1
    }

    Beam {
        targetname: "wacky_beams"
        position: Qt.vector3d(-6.16, -0.98, -16.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "wacky_beams"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 80
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 8
        rendercolor: "#00ff00"
        spawnflags: 2
    }

    MultiManager {
        targetname: "wacky_beams_mm"
        position: Qt.vector3d(-9.97, -0.48, -13.79)
        targets: [{ name: "wacky_beams_on_mm", delay: 0 }, { name: "reinforcements", delay: 4 }, { name: "se_motor_sound", delay: 0 }, { name: "groan_shake#1", delay: 5 }, { name: "groan_shake", delay: 1 }, { name: "groan_sound2", delay: 5 }, { name: "groan_sound1", delay: 1 }, { name: "teleport_sound2a", delay: 3.5 }, { name: "teleport_sounda", delay: 3.5 }, { name: "kill_central_beam", delay: 0 }]
    }

    RelayTrigger {
        targetname: "kill_central_beam"
        position: Qt.vector3d(-9.54, -1.26, -14.08)
        killtarget: "central_beam"
    }

    Sprite {
        targetname: "tele_sprite1a"
        position: Qt.vector3d(-6.16, -0.97, -16.65)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 4
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
    }

    Sprite {
        targetname: "tele_sprite2a"
        position: Qt.vector3d(-6.16, -0.97, -16.65)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
    }

    MultiManager {
        targetname: "wacky_beams_fx"
        position: Qt.vector3d(-6.17, -1.12, -16.65)
        targets: [{ name: "tele_sprite2a", delay: 0 }, { name: "tele_sprite1a", delay: 0 }, { name: "teleport_sound2a", delay: 0.5 }, { name: "teleport_sounda", delay: 0 }]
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
        targetname: "groan_sound1"
        position: Qt.vector3d(-9.46, -1.04, -14.51)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "groan_sound2"
        position: Qt.vector3d(-9.69, -1.04, -14.51)
        message: "ambience/rocket_groan2.wav"
        soundLength: 1.5
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "groan_shake"
        position: Qt.vector3d(-9.83, -1.25, -14.24)
        amplitude: 6
        frequency: 200
        duration: 4
        radius: 5
        spawnflags: 1
    }

    MultiManager {
        targetname: "D_teleport_mm1"
        position: Qt.vector3d(-5.55, 4.97, -20.42)
        targets: [{ name: "D_teleport_sound2", delay: 0.5 }, { name: "D_teleport_sound", delay: 0 }, { name: "D_teleport_spawner", delay: 0.5 }, { name: "D_tele_sprite1", delay: 0 }]
    }

    MultiManager {
        targetname: "D_teleport_mm1a"
        position: Qt.vector3d(-5.55, 1.65, -20.42)
        targets: [{ name: "D_tele_sprite1a", delay: 0 }, { name: "D_teleport_sound2", delay: 0.5 }, { name: "D_teleport_sound", delay: 0 }]
    }

    InfoTarget {
        targetname: "A_teleport_destination_1a"
        position: Qt.vector3d(-29.34, -33.92, -37.29)
    }

    HurtTrigger {
        body: map.model_55
        dmg: 25
    }

    InfoTarget {
        targetname: "B_teleport_destination_1a"
        position: Qt.vector3d(-28.96, -33.94, -37.24)
    }

    InfoTarget {
        targetname: "C_teleport_destination_1a"
        position: Qt.vector3d(-28.37, -33.94, -37.28)
    }

    InfoTarget {
        targetname: "D_teleport_destination_1a"
        position: Qt.vector3d(-27.74, -33.94, -37.34)
    }

    MultiManager {
        targetname: "reinforcements"
        position: Qt.vector3d(-8.99, 0.44, -12.56)
        targets: [{ name: "roving_portal_fx_mm", delay: 4 }, { name: "D_teleport_mm1", delay: 3 }, { name: "C_teleport_mm1", delay: 2 }, { name: "B_teleport_mm1", delay: 1 }, { name: "A_teleport_mm1", delay: 0 }]
    }

    MultiManager {
        targetname: "reminder_loop_2_mm"
        position: Qt.vector3d(-3.61, -0.38, -12.38)
        targets: [{ name: "remind4", delay: 0 }, { name: "reminder_mm", delay: 20 }]
    }

    AmbientGeneric {
        targetname: "remind4"
        position: Qt.vector3d(-3.61, -0.37, -13.62)
        message: "!SC_DIS10A"
        soundLength: 8.1
        health: 10
        spawnflags: 57
    }

    RelayTrigger {
        targetname: "kill_reminder2"
        target: "remind4"
        position: Qt.vector3d(-3.4, -0.62, -13.65)
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "kill_reminder2"
        position: Qt.vector3d(-3.4, -0.62, -12.38)
        triggerstate: 1
        killtarget: "reminder_loop_2_mm"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "se_rotor_sound_phase2"
        target: "se_motor_sound"
        position: Qt.vector3d(-7.64, 1.09, -11.83)
    }

    RelayTrigger {
        targetname: "se_rotor_sound_phase2_on"
        target: "se_rotor_sound_phase2"
        position: Qt.vector3d(-7.64, 1.09, -12.01)
        triggerstate: 1
    }

    AmbientGeneric {
        targetname: "se_rotor_sound_phase2"
        position: Qt.vector3d(-6.26, -0.31, -16.65)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 4
        spawnflags: 24
    }

    TeleportTrigger {
        body: map.model_56
        targetname: "v_green_room1"
        target: "v_exit_green_room1"
    }

    InfoTarget {
        targetname: "v_to_green_room_1"
        position: Qt.vector3d(-30.82, -31.67, -6.4)
    }

    AmbientGeneric {
        targetname: "v_green_room_telesounds_1"
        position: Qt.vector3d(-30.93, -30.86, -6.12)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    MultiManager {
        targetname: "v_green_room_sounds_mm1"
        position: Qt.vector3d(-31.12, -30.92, -6.12)
        targets: [{ name: "v_black_room_sounds_mm1", delay: 1 }, { name: "v_green_room_telesounds_2", delay: 0.5 }, { name: "v_green_room_telesounds_1", delay: 0 }]
    }

    TeleportTrigger {
        body: map.model_57
        targetname: "killtele1"
        target: "v_to_green_room_1"
        master: "v_green_room_1_ms"
    }

    Beam {
        targetname: "v_green_room_wacky_beam"
        position: Qt.vector3d(-31.2, -31.53, -6.38)
        source: "sprites/laserbeam.png"
        lightningStart: "v_green_room_wacky_beam"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#189628"
        spawnflags: 1
    }

    TeleportTrigger {
        body: map.model_58
        target: "v_to_green_room_2"
        master: "v_green_room_2_ms"
    }

    InfoTarget {
        targetname: "v_exit_green_room1"
        position: Qt.vector3d(-30.22, -34.38, -9.89)
    }

    MultiSource {
        targetname: "v_green_room_1_ms"
        target: "v_green_room_sounds_mm1"
        position: Qt.vector3d(-8.71, -2.6, -19.2)
    }

    AmbientGeneric {
        targetname: "v_green_room_telesounds_2"
        position: Qt.vector3d(-31.04, -31.54, -6.39)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 52
    }

    MultiManager {
        targetname: "v_black_room_sounds_mm1"
        position: Qt.vector3d(-31.04, -33.5, -9.56)
        targets: [{ name: "kill_w_green_room", delay: 19 }, { name: "funnel2", delay: 14.5 }, { name: "w_green_room_1_ms", delay: 18 }, { name: "w_begin_debris_scream1", delay: 13.8 }, { name: "groan_sound1", delay: 14 }, { name: "w_begin_debris_boom1", delay: 14 }, { name: "w_begin_debris_1", delay: 13.5 }, { name: "v_black_room_breathing1#1", delay: 13 }, { name: "v_black_room_heartbeat1#1", delay: 13 }, { name: "v_green_room_2_ms", delay: 13 }, { name: "v_black_room_breathing1", delay: 0 }, { name: "v_black_room_suckout1", delay: 9 }, { name: "v_black_room_heartbeat1", delay: 0 }, { name: "v_black_room_suckin1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "v_black_room_suckin1"
        position: Qt.vector3d(-30.81, -33.44, -9.56)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "v_black_room_breathing1"
        position: Qt.vector3d(-30.63, -33.44, -9.56)
        message: "player/breathe1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "v_black_room_suckout1"
        position: Qt.vector3d(-30.44, -33.44, -9.56)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "v_black_room_heartbeat1"
        position: Qt.vector3d(-30.63, -33.44, -9.74)
        message: "player/heartbeat1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    MultiSource {
        targetname: "v_green_room_2_ms"
        target: "v_green_room_sounds_mm2"
        position: Qt.vector3d(-31.42, -33.48, -9.51)
    }

    TeleportTrigger {
        body: map.model_59
        target: "exiting_v"
    }

    InfoTarget {
        targetname: "v_to_green_room_2"
        position: Qt.vector3d(-30.72, -31.69, -11.27)
    }

    AmbientGeneric {
        targetname: "v_green_room_telesounds_1b"
        position: Qt.vector3d(-30.83, -30.86, -11)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    MultiManager {
        targetname: "v_green_room_sounds_mm2"
        position: Qt.vector3d(-31.02, -30.92, -11)
        targets: [{ name: "v_green_room_telesounds_2", delay: 0.5 }, { name: "v_green_room_telesounds_1", delay: 0 }]
    }

    Beam {
        targetname: "v_green_room_wacky_beam2"
        position: Qt.vector3d(-31.1, -31.53, -11.26)
        source: "sprites/laserbeam.png"
        lightningStart: "v_green_room_wacky_beam2"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#189628"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "v_green_room_telesounds_2b"
        position: Qt.vector3d(-30.94, -31.54, -11.27)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 52
    }

    InfoTarget {
        targetname: "exiting_v"
        position: Qt.vector3d(-8.21, -3.44, -18.77)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    MultiManager {
        targetname: "wacky_beams_on_mm"
        position: Qt.vector3d(-10.35, -0.48, -13.8)
        targets: [{ name: "wacky_beams_fx#2", delay: 7 }, { name: "wacky_beams_fx", delay: 0 }, { name: "wacky_beams#5", delay: 7 }, { name: "wacky_beams#4", delay: 6 }, { name: "wacky_beams#3", delay: 4.5 }, { name: "wacky_beams#2", delay: 3.5 }, { name: "wacky_beams#1", delay: 1 }, { name: "wacky_beams", delay: 0 }]
    }

    MultiManager {
        targetname: "roving_portal_fx_mm"
        position: Qt.vector3d(-10.63, -0.48, -14.12)
        targets: [{ name: "funnel_sound2", delay: 1.9 }, { name: "funnel_sound1", delay: 0 }, { name: "funnel", delay: 0 }, { name: "wacky_beams#1", delay: 6 }, { name: "wacky_beams", delay: 5 }, { name: "kill_v_green_room", delay: 10 }, { name: "v_green_room_1_ms", delay: 6 }, { name: "roving_portal_6", delay: 5 }, { name: "roving_portal_5", delay: 4 }, { name: "roving_portal_4", delay: 3 }, { name: "roving_portal_3", delay: 2 }, { name: "roving_portal_2", delay: 1 }, { name: "roving_portal_1", delay: 0 }]
    }

    Sprite {
        targetname: "roving_portal_1"
        position: Qt.vector3d(-10.77, -2.3, -16.68)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_1"
        position: Qt.vector3d(-10.76, -2.3, -16.68)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_2"
        position: Qt.vector3d(-7.97, -2.3, -19.46)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_2"
        position: Qt.vector3d(-7.96, -2.3, -19.46)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_3"
        position: Qt.vector3d(-3.83, -2.3, -19.14)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_3"
        position: Qt.vector3d(-3.82, -2.3, -19.14)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_4"
        position: Qt.vector3d(-2.75, -2.3, -15.84)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_4"
        position: Qt.vector3d(-2.74, -2.3, -15.84)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_5"
        position: Qt.vector3d(-5.19, -2.3, -13.48)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_5"
        position: Qt.vector3d(-5.18, -2.3, -13.48)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_6"
        position: Qt.vector3d(-8.49, -2.3, -14.92)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_6"
        position: Qt.vector3d(-8.48, -2.3, -14.92)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    RelayTrigger {
        targetname: "kill_v_green_room"
        position: Qt.vector3d(-10.62, -0.48, -14.35)
        triggerstate: 1
        killtarget: "killtele1"
    }

    Sprite {
        targetname: "roving_portal_4"
        position: Qt.vector3d(-9.59, -2.3, -17.08)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_4"
        position: Qt.vector3d(-9.58, -2.3, -17.08)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_3"
        position: Qt.vector3d(-9.15, -2.3, -15.34)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_3"
        position: Qt.vector3d(-9.14, -2.3, -15.34)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_6"
        position: Qt.vector3d(-7.49, -2.3, -19.84)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_6"
        position: Qt.vector3d(-7.48, -2.3, -19.84)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Sprite {
        targetname: "roving_portal_2"
        position: Qt.vector3d(-3.93, -2.3, -14.6)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 3
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "roving_portal_2"
        position: Qt.vector3d(-3.92, -2.3, -14.6)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 2
        spawnflags: 52
    }

    Funnel {
        targetname: "funnel"
        position: Qt.vector3d(-6.23, -3.68, -16.64)
    }

    Breakable {
        body: map.model_60
        targetname: "w_begin_debris_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.67, 1.92, -18.99)
        maxs: Qt.vector3d(-8.02, 2.56, -18.19)
    }

    Breakable {
        body: map.model_61
        targetname: "w_begin_debris_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.3, 1.92, -19.26)
        maxs: Qt.vector3d(-7.65, 2.56, -18.46)
    }

    AmbientGeneric {
        targetname: "w_begin_debris_1"
        position: Qt.vector3d(-6.76, -0.22, -17.14)
        message: "ambience/siren.wav"
        looped: true
        health: 7
        spawnflags: 24
    }

    Shake {
        targetname: "w_begin_debris_boom1"
        position: Qt.vector3d(-8.41, -0.22, -19.11)
        amplitude: 8
        frequency: 150
        duration: 3
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "w_begin_debris_scream1"
        position: Qt.vector3d(-7.32, -2.36, -17.81)
        message: "ambience/particle_suck1.wav"
        soundLength: 2.7
        health: 6
        spawnflags: 57
    }

    Explosion {
        targetname: "w_begin_debris_boom1"
        position: Qt.vector3d(-8.37, 1.68, -19.26)
        magnitude: 250
        spawnflags: 1
    }

    TeleportTrigger {
        body: map.model_62
        targetname: "killtele2"
        target: "w_to_green_room_1"
        master: "w_green_room_1_ms"
    }

    TeleportTrigger {
        body: map.model_63
        targetname: "w_green_room1"
        target: "w_exit_green_room1"
    }

    InfoTarget {
        targetname: "w_to_green_room_1"
        position: Qt.vector3d(-23.78, -31.67, -6.06)
    }

    AmbientGeneric {
        targetname: "w_green_room_telesounds_1"
        position: Qt.vector3d(-23.89, -30.86, -5.8)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 53
    }

    MultiManager {
        targetname: "w_green_room_sounds_mm1"
        position: Qt.vector3d(-24.08, -30.92, -5.8)
        targets: [{ name: "w_black_room_sounds_mm1", delay: 1 }, { name: "w_green_room_telesounds_2", delay: 0.5 }, { name: "w_green_room_telesounds_1", delay: 0 }]
    }

    Beam {
        targetname: "w_green_room_wacky_beam"
        position: Qt.vector3d(-24.16, -31.53, -6.06)
        source: "sprites/laserbeam.png"
        lightningStart: "w_green_room_wacky_beam"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#189628"
        spawnflags: 1
    }

    TeleportTrigger {
        body: map.model_64
        target: "w_to_green_room_2"
        master: "w_green_room_2_ms"
    }

    InfoTarget {
        targetname: "w_exit_green_room1"
        position: Qt.vector3d(35.16, 28.71, 21.91)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    AmbientGeneric {
        targetname: "w_green_room_telesounds_2"
        position: Qt.vector3d(-24, -31.54, -6.07)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    MultiManager {
        targetname: "w_black_room_sounds_mm1"
        position: Qt.vector3d(25.72, 34.66, 24.42)
        targets: [{ name: "alien_wacky_beams#1", delay: 0.5 }, { name: "alien_squid_walk1", delay: 0 }, { name: "alien_wind#1", delay: 5 }, { name: "alien_wind", delay: 0 }, { name: "groan_sound2", delay: 5 }, { name: "w_green_room_2_ms", delay: 5 }, { name: "w_black_room_suckout1", delay: 3 }, { name: "w_black_room_suckin1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "w_black_room_suckin1"
        position: Qt.vector3d(34.11, 29.68, 22.51)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "w_black_room_suckout1"
        position: Qt.vector3d(34.48, 29.88, 22.36)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    MultiSource {
        targetname: "w_green_room_2_ms"
        target: "w_green_room_sounds_mm2"
        position: Qt.vector3d(25.34, 34.84, 24.48)
    }

    TeleportTrigger {
        body: map.model_65
        target: "exiting_w"
    }

    InfoTarget {
        targetname: "w_to_green_room_2"
        position: Qt.vector3d(-23.68, -31.68, -10.94)
    }

    AmbientGeneric {
        targetname: "w_green_room_telesounds_1b"
        position: Qt.vector3d(-23.79, -30.86, -10.68)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 53
    }

    MultiManager {
        targetname: "w_green_room_sounds_mm2"
        position: Qt.vector3d(-23.98, -30.92, -10.68)
        targets: [{ name: "x_black_room_sounds_mm1", delay: 1 }, { name: "w_green_room_telesounds_2", delay: 0.5 }, { name: "w_green_room_telesounds_1", delay: 0 }]
    }

    Beam {
        targetname: "w_green_room_wacky_beam2"
        position: Qt.vector3d(-24.06, -31.53, -10.94)
        source: "sprites/laserbeam.png"
        lightningStart: "w_green_room_wacky_beam2"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#189628"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "w_green_room_telesounds_2b"
        position: Qt.vector3d(-23.9, -31.54, -10.95)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    MultiSource {
        targetname: "w_green_room_1_ms"
        target: "w_green_room_sounds_mm1"
        position: Qt.vector3d(-10.02, -2.6, -19.2)
    }

    Funnel {
        targetname: "funnel2"
        position: Qt.vector3d(-6.23, -3.68, -16.64)
        spawnflags: 1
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

    RelayTrigger {
        targetname: "kill_w_green_room"
        position: Qt.vector3d(-9.64, -1.9, -19.43)
        triggerstate: 1
        killtarget: "killtele2"
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-45, 15, 0)
    }

    Headcrab {
        position: Qt.vector3d(26.08, 30.4, 13.68)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Water {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -1
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(27.2, 28.32, 16.72)
        maxs: Qt.vector3d(36, 28.48, 29.2)
    }

    XenHair {
        position: Qt.vector3d(33.86, 28.32, 27.82)
    }

    XenHair {
        position: Qt.vector3d(34.36, 28.32, 27.8)
    }

    XenHair {
        position: Qt.vector3d(33.54, 28.32, 28.16)
    }

    XenHair {
        position: Qt.vector3d(30.52, 28.32, 27.84)
    }

    XenHair {
        position: Qt.vector3d(30.36, 28.32, 28.48)
    }

    XenHair {
        position: Qt.vector3d(29.44, 28.32, 23.28)
    }

    XenHair {
        position: Qt.vector3d(29.28, 28.32, 23.92)
    }

    XenHair {
        position: Qt.vector3d(28.96, 28.32, 23.76)
    }

    XenHair {
        position: Qt.vector3d(28.32, 28.32, 22.72)
    }

    XenHair {
        position: Qt.vector3d(28.16, 28.32, 20.56)
    }

    XenHair {
        position: Qt.vector3d(28.12, 28.32, 21.04)
    }

    XenHair {
        position: Qt.vector3d(27.84, 28.32, 20.76)
    }

    XenHair {
        position: Qt.vector3d(27.84, 28.37, 20.32)
    }

    XenHair {
        position: Qt.vector3d(33.96, 28.32, 19.2)
    }

    XenHair {
        position: Qt.vector3d(33.84, 28.32, 19.56)
    }

    XenHair {
        position: Qt.vector3d(34.04, 28.32, 20.12)
    }

    XenHair {
        position: Qt.vector3d(34.2, 28.32, 19.76)
    }

    XenSporeLarge {
        position: Qt.vector3d(31.2, 28.68, 21.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(31.84, 28.68, 20.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Protozoa {
        targetname: "protozoa"
        position: Qt.vector3d(32.72, 30.24, 24.88)
    }

    Render {
        targetname: "airlock"
        target: "protozoa"
        position: Qt.vector3d(33.44, 30, 24.88)
        rendermode: 5
        renderamt: 200
        renderfx: 3
        rendercolor: "#000000"
    }

    Illusionary {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Glow {
        position: Qt.vector3d(32.24, 30.96, 29.76)
        source: "sprites/glow05.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    XenSporeMedium {
        position: Qt.vector3d(32.72, 28.68, 24.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Glow {
        position: Qt.vector3d(28.4, 28.96, 18.8)
        source: "sprites/glow05.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(31.92, 29.84, 26.44)
        source: "sprites/glow05.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#7a97da"
    }

    Glow {
        position: Qt.vector3d(33.68, 29.28, 23.12)
        source: "sprites/glow05.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "A_tele_sprite1"
        position: Qt.vector3d(-2.58, 2.12, -16.76)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "A_teleport_mm1"
        position: Qt.vector3d(-1.95, 2.24, -16.76)
        targets: [{ name: "A_teleport_sound2", delay: 0.5 }, { name: "A_teleport_sound", delay: 0 }, { name: "A_teleport_spawner", delay: 0.5 }, { name: "A_tele_sprite1", delay: 0 }]
    }

    MonsterMaker {
        targetname: "A_teleport_spawner"
        position: Qt.vector3d(-2.58, 1.89, -16.76)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "A_teleport_sound"
        position: Qt.vector3d(-2.58, 2.4, -16.76)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "A_teleport_sound2"
        position: Qt.vector3d(-2.58, 2.58, -16.76)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    TeleportTrigger {
        body: map.model_70
        target: "A_teleport_destination_1a"
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_71
        target: "A_teleport_mm1a"
        spawnflags: 3
    }

    Sprite {
        targetname: "A_tele_sprite1a"
        position: Qt.vector3d(-2.58, -2.32, -16.76)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "A_teleport_mm1a"
        position: Qt.vector3d(-1.95, -2.2, -16.76)
        targets: [{ name: "A_tele_sprite1a", delay: 0 }, { name: "A_teleport_sound2", delay: 0.5 }, { name: "A_teleport_sound", delay: 0 }]
    }

    Sprite {
        targetname: "B_tele_sprite1"
        position: Qt.vector3d(-9.38, 5.21, -14.46)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "B_teleport_mm1"
        position: Qt.vector3d(-8.75, 5.33, -14.46)
        targets: [{ name: "B_teleport_sound2", delay: 0.5 }, { name: "B_teleport_sound", delay: 0 }, { name: "B_teleport_spawner", delay: 0.5 }, { name: "B_tele_sprite1", delay: 0 }]
    }

    MonsterMaker {
        targetname: "B_teleport_spawner"
        position: Qt.vector3d(-9.38, 4.98, -14.46)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "B_teleport_sound"
        position: Qt.vector3d(-9.38, 5.49, -14.46)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "B_teleport_sound2"
        position: Qt.vector3d(-9.38, 5.67, -14.46)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    TeleportTrigger {
        body: map.model_72
        target: "B_teleport_destination_1a"
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_73
        target: "B_teleport_mm1a"
        spawnflags: 3
    }

    Sprite {
        targetname: "B_tele_sprite1a"
        position: Qt.vector3d(-9.38, -2.11, -14.46)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "B_teleport_mm1a"
        position: Qt.vector3d(-8.75, -1.99, -14.46)
        targets: [{ name: "B_tele_sprite1a", delay: 0 }, { name: "B_teleport_sound2", delay: 0.5 }, { name: "B_teleport_sound", delay: 0 }]
    }

    Sprite {
        targetname: "C_tele_sprite1"
        position: Qt.vector3d(-3.34, 4.53, -14.1)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "C_teleport_mm1"
        position: Qt.vector3d(-2.71, 4.65, -14.1)
        targets: [{ name: "C_teleport_sound2", delay: 0.5 }, { name: "C_teleport_sound", delay: 0 }, { name: "C_teleport_spawner", delay: 0.5 }, { name: "C_tele_sprite1", delay: 0 }]
    }

    MonsterMaker {
        targetname: "C_teleport_spawner"
        position: Qt.vector3d(-3.34, 4.3, -14.1)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "C_teleport_sound"
        position: Qt.vector3d(-3.34, 4.81, -14.1)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "C_teleport_sound2"
        position: Qt.vector3d(-3.34, 4.99, -14.1)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    TeleportTrigger {
        body: map.model_74
        target: "C_teleport_destination_1a"
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_75
        target: "C_teleport_mm1a"
        spawnflags: 3
    }

    Sprite {
        targetname: "C_tele_sprite1a"
        position: Qt.vector3d(-3.34, -3.07, -14.26)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "C_teleport_mm1a"
        position: Qt.vector3d(-2.71, -2.95, -14.26)
        targets: [{ name: "C_tele_sprite1a", delay: 0 }, { name: "C_teleport_sound2", delay: 0.5 }, { name: "C_teleport_sound", delay: 0 }]
    }

    Sprite {
        targetname: "D_tele_sprite1"
        position: Qt.vector3d(-6.18, 4.85, -13.24)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "D_teleport_spawner"
        position: Qt.vector3d(-6.18, 4.62, -13.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "D_teleport_sound"
        position: Qt.vector3d(-6.18, 5.13, -13.24)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "D_teleport_sound2"
        position: Qt.vector3d(-6.18, 5.31, -13.24)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    TeleportTrigger {
        body: map.model_76
        target: "D_teleport_destination_1a"
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_77
        target: "D_teleport_mm1a"
        spawnflags: 3
    }

    Sprite {
        targetname: "D_tele_sprite1a"
        position: Qt.vector3d(-6.18, -3.41, -13.38)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Bullsquid {
        targetname: "alien_squid"
        position: Qt.vector3d(33.82, 28.33, 22.97)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 16
    }

    ScriptedSequence {
        targetname: "alien_squid_walk1"
        position: Qt.vector3d(33.82, 28.32, 22.98)
        entity: "alien_squid"
        idle: "eat"
        radius: 5.12
        angle: 326
    }

    Bullsquid {
        targetname: "alien_squid2"
        position: Qt.vector3d(34.56, 28.33, 23.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 16
    }

    ScriptedSequence {
        targetname: "alien_squid_walk1"
        position: Qt.vector3d(30.98, 28.32, 27.32)
        entity: "alien_squid2"
        moveTo: 1
        radius: 5.12
        angle: -2
    }

    AmbientGeneric {
        targetname: "alien_wind"
        position: Qt.vector3d(32.16, 29.34, 22.01)
        message: "ambience/aliencave1.wav"
        looped: true
        health: 10
        spawnflags: 21
    }

    AmbientGeneric {
        targetname: "alien_wind"
        position: Qt.vector3d(31.86, 29.34, 22.34)
        message: "ambience/alienwind2.wav"
        looped: true
        health: 2
        spawnflags: 21
    }

    InfoTarget {
        targetname: "exiting_w"
        position: Qt.vector3d(-8.94, -15.84, 21)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    MultiManager {
        targetname: "x_black_room_sounds_mm1"
        position: Qt.vector3d(-9.92, -15.7, 21.02)
        targets: [{ name: "change_level", delay: 10 }, { name: "slave_audio#1", delay: 9.5 }, { name: "kill_slave_stuff", delay: 9.5 }, { name: "slave_audio", delay: 0 }, { name: "slave_light#1", delay: 7.5 }, { name: "slave_light", delay: 2.5 }, { name: "x_black_room_breathing1#1", delay: 9.5 }, { name: "x_black_room_heartbeat1#1", delay: 9.5 }, { name: "x_black_room_breathing1", delay: 0 }, { name: "x_black_room_suckout1", delay: 6 }, { name: "x_black_room_heartbeat1", delay: 0 }, { name: "x_black_room_suckin1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "x_black_room_suckin1"
        position: Qt.vector3d(-9.69, -15.64, 21.02)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "x_black_room_breathing1"
        position: Qt.vector3d(-9.51, -15.64, 21.02)
        message: "player/breathe1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "x_black_room_suckout1"
        position: Qt.vector3d(-9.32, -15.64, 21.02)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "x_black_room_heartbeat1"
        position: Qt.vector3d(-9.51, -15.64, 20.84)
        message: "player/heartbeat1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    Beam {
        targetname: "alien_wacky_beams"
        position: Qt.vector3d(34.87, 29.26, 22.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "alien_wacky_beams"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 80
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 75
        radius: 8
        rendercolor: "#00ff00"
        spawnflags: 3
    }

    AlienSlave {
        targetname: "slaves"
        position: Qt.vector3d(-10.62, -15.84, 20.6)
        eulerRotation: Qt.vector3d(0, -102, 0)
        spawnflags: 16
    }

    AlienSlave {
        targetname: "slaves"
        position: Qt.vector3d(-10.6, -15.84, 21.56)
        eulerRotation: Qt.vector3d(0, -59, 0)
        spawnflags: 16
    }

    AlienSlave {
        targetname: "slaves"
        position: Qt.vector3d(-9.96, -15.84, 20.16)
        eulerRotation: Qt.vector3d(0, -156, 0)
        spawnflags: 16
    }

    AlienSlave {
        targetname: "slaves"
        position: Qt.vector3d(-9.9, -15.84, 21.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 16
    }

    Light {
        targetname: "slave_light"
        position: Qt.vector3d(-9.92, -15.41, 21.04)
        style: 36
        pattern: "zzzzzmzzzzmzzzzzzzzza"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "slave_audio"
        position: Qt.vector3d(-10.17, -15.46, 21.05)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 10
        spawnflags: 18
    }

    RelayTrigger {
        targetname: "kill_slave_stuff"
        position: Qt.vector3d(-9.41, -15.46, 20.3)
        killtarget: "slaves"
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.76, -2.84, -15.79)
        killtarget: "inspect1"
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.75, -2.84, -16)
        killtarget: "inspect2"
    }

    InfoLandmark {
        targetname: "c1a0etoc"
        position: Qt.vector3d(-11.2, 5.66, -16.68)
    }

    Player {
        id: player
        position: Qt.vector3d(1.6, -3.2, -15)
        eulerRotation: Qt.vector3d(0, 44, 0)

        //position: Qt.vector3d(-9.04476, -3.08002, -12.407)
        // onPositionChanged: console.log(position)
    }

    ChangeLevelTrigger {
        body: map.model_78
        nextMap: "c1a0b"
        landmark: "c1a0btoe"
    }

    HurtTrigger {
        body: map.model_79
        targetname: "central_beam"
        dmg: 200
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_80
        targetname: "central_beam"
        dmg: 10
        damagetype: 256
        spawnflags: 2
    }

    Wall {
        body: map.model_81
        targetname: "sample_block_wall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    RelayTrigger {
        targetname: "sample_block_wall_kill"
        position: Qt.vector3d(-5.31, -2.6, -12.24)
        killtarget: "sample_block_wall"
        spawnflags: 1
    }

    Rotating {
        body: map.model_82
        targetname: "p_1"
        position: Qt.vector3d(-6.24, 1.48, -16.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 300
        fanfriction: 1
        sounds: 1
        message: "ambience/zapmachine.wav"
        looped: true
        volume: 10
        spawnflags: 16
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(0.35, -2.78, -14.81)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "denied_retinalmm"
        position: Qt.vector3d(0.56, -2.79, -14.81)
        targets: [{ name: "bretinal_scanner#1", delay: 3 }, { name: "bretinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_83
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
        mins: Qt.vector3d(0.69, -3.24, -14.81)
        maxs: Qt.vector3d(0.93, -2.93, -14.8)
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(1.27, -2.79, -18.47)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "denied_retinalmmx"
        position: Qt.vector3d(1.06, -2.8, -18.47)
        targets: [{ name: "cretinal_scanner#1", delay: 3 }, { name: "cretinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_84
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
        mins: Qt.vector3d(0.69, -3.25, -18.48)
        maxs: Qt.vector3d(0.93, -2.94, -18.47)
    }

    ScriptedSequence {
        targetname: "sci2_end"
        position: Qt.vector3d(0.06, -3.6, -15.42)
        entity: "test_airlock_sci2"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "sci1_end"
        position: Qt.vector3d(0.06, -3.6, -18.04)
        entity: "test_airlock_sci1"
        moveTo: 1
        radius: 5.12
        angle: 180
    }

    InfoLandmark {
        targetname: "c1a0btoe"
        position: Qt.vector3d(-0.01, -2.48, -14.82)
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

    Trigger {
        body: map.model_85
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.77, -2.84, -16.29)
        killtarget: "test_airlock_sci1"
    }

    RelayTrigger {
        targetname: "kill_all_npcs"
        position: Qt.vector3d(1.75, -2.84, -16.5)
        killtarget: "test_airlock_sci2"
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Trigger {
        body: map.model_90
    }

    Door {
        body: map.model_91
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

    Scientist {
        targetname: "test_airlock_sci1"
        position: Qt.vector3d(0.32, -3.2, -16.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 3
        spawnflags: 258
    }

    Scientist {
        targetname: "test_airlock_sci2"
        position: Qt.vector3d(0.32, -3.2, -16.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 1
        spawnflags: 258
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_93
        target: "test_lab_entry_door"
    }

    InfoLandmark {
        targetname: "c1a0btoe"
        position: Qt.vector3d(-0.01, -2.48, -14.82)
    }

    OnceTrigger {
        body: map.model_94
        target: "test_lab_entry_start"
    }

    RelayTrigger {
        targetname: "test_lab_entry_start"
        target: "airlock"
        position: Qt.vector3d(1.8, -2.26, -15.34)
        delay: 1
    }

    RelayTrigger {
        targetname: "test_lab_entry_start"
        target: "test_lab_entry_door"
        position: Qt.vector3d(1.87, -2.26, -15.11)
    }
}
