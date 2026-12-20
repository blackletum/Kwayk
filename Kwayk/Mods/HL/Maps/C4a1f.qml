import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Interloper"
    skyname: "black"
    chaptertitle: "c4a1ftitle"
    startdark: true
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a1f/maps/lightmap.png")
    }

    Assets.C4a1f_map {
        id: map
    }

    Assets.C4a1f_map_hull0 {
        id: hull
    }

    Assets.C4a1f_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a1f/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-8.96, 8.36, -15.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(0, 31, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(13.12, 8.56, -16)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    Beam {
        position: Qt.vector3d(-13.12, 1.76, -23.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s1b"
        lightningEnd: "s1a"
        life: 0
        strikeTime: 1
        boltWidth: 250
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#33a28b"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(-13.12, 1.76, -23.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s2b"
        lightningEnd: "s2a"
        life: 0
        strikeTime: 1
        boltWidth: 250
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#33a28b"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "s2b"
        position: Qt.vector3d(10.76, 4.32, -15.72)
    }

    InfoTarget {
        targetname: "s2a"
        position: Qt.vector3d(10.76, 2.88, -15.72)
    }

    MultiManager {
        targetname: "a_x"
        position: Qt.vector3d(-14.4, 10, -22.24)
        targets: [{ name: "a_9", delay: 0 }, { name: "a_8", delay: 0 }, { name: "a_7", delay: 0 }, { name: "a_6", delay: 0 }, { name: "a_5", delay: 0 }, { name: "a_4", delay: 0 }, { name: "a_3", delay: 0 }, { name: "a_2", delay: 0 }]
    }

    AutoTrigger {
        target: "a_x"
        position: Qt.vector3d(-14.72, 1.92, -21.76)
        triggerstate: 1
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin"
        target: "x"
        position: Qt.vector3d(14.34, 4.88, -18.55)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin01"
        target: "x1"
        position: Qt.vector3d(14.49, 5.39, -18.4)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin02"
        target: "x2"
        position: Qt.vector3d(14.85, 5.6, -18.04)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin03"
        target: "x3"
        position: Qt.vector3d(15.21, 5.39, -17.68)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin04"
        target: "x4"
        position: Qt.vector3d(15.36, 4.88, -17.53)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin05"
        target: "x5"
        position: Qt.vector3d(15.21, 4.37, -17.68)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin06"
        target: "x6"
        position: Qt.vector3d(14.85, 4.16, -18.04)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "spin07"
        target: "x7"
        position: Qt.vector3d(14.49, 4.37, -18.4)
        wait: 3
        spawnflags: 1
    }

    PathCorner {
        targetname: "x1"
        target: "spin01"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    PathCorner {
        targetname: "x"
        target: "spin"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    PathCorner {
        targetname: "x2"
        target: "spin02"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    PathCorner {
        targetname: "x3"
        target: "spin03"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    PathCorner {
        targetname: "x4"
        target: "spin04"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    PathCorner {
        targetname: "x5"
        target: "spin05"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    PathCorner {
        targetname: "x6"
        target: "spin06"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    PathCorner {
        targetname: "x7"
        target: "spin07"
        position: Qt.vector3d(14.85, 4.88, -18.04)
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -23.2)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_3"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    Train {
        body: map.model_1
        targetname: "a_2"
        target: "x"
        position: Qt.vector3d(-14, 4.5, -23.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -23.56)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_4"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    Train {
        body: map.model_2
        targetname: "a_3"
        target: "x1"
        position: Qt.vector3d(-14, 4.5, -24.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Train {
        body: map.model_3
        targetname: "a_4"
        target: "x2"
        position: Qt.vector3d(-14, 4.5, -24.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -23.92)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_5"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    Train {
        body: map.model_4
        targetname: "a_5"
        target: "x3"
        position: Qt.vector3d(-14, 4.5, -24.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Train {
        body: map.model_5
        targetname: "a_6"
        target: "x4"
        position: Qt.vector3d(-14, 4.5, -24.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Train {
        body: map.model_6
        targetname: "a_7"
        target: "x5"
        position: Qt.vector3d(-14, 4.5, -24.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Train {
        body: map.model_7
        targetname: "a_8"
        target: "x6"
        position: Qt.vector3d(-14, 4.5, -25.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Train {
        body: map.model_8
        targetname: "a_9"
        target: "x7"
        position: Qt.vector3d(-14, 4.5, -25.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.02, 0.02)
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -24.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_6"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -24.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_7"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -25)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_8"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -25.36)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_9"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    Beam {
        position: Qt.vector3d(-14.24, 4.16, -25.72)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "x"
        lightningEnd: "a_2"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#dc0a0a"
        spawnflags: 257
    }

    AutoTrigger {
        target: "last"
        position: Qt.vector3d(-7.04, 1.92, -19.2)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(15.36, 3.36, -16)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(16.16, 3.36, -15.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(15.52, 3.36, -19.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(14.08, 3.36, -19.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(12.8, 3.36, -18.72)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(13.92, 4.16, -18.56)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(14.88, 4.32, -16.32)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(13.12, 4.8, -18.08)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(14.56, 4.16, -19.36)
        source: "sprites/lgtning.png"
        frameCount: 3
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 240
        radius: 1.28
        rendercolor: "#6c0202"
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c4a1f"
        position: Qt.vector3d(25.84, -3.28, -6.88)
    }

    ChangeLevelTrigger {
        body: map.model_9
        nextMap: "c4a1e"
        landmark: "c4a1f"
    }

    MultiManager {
        targetname: "go"
        position: Qt.vector3d(17.59, 0.32, -5.28)
        targets: [{ name: "flash_3#1", delay: 1.3 }, { name: "flash_1#1", delay: 1.2 }, { name: "zap_1", delay: 0 }, { name: "blocker", delay: 0 }, { name: "flash_3", delay: 0.8 }, { name: "flash_1", delay: 0.5 }, { name: "flash_2", delay: 1.5 }, { name: "zap_2", delay: 0 }, { name: "change", delay: 3 }]
    }

    Fade {
        targetname: "flash_2"
        position: Qt.vector3d(17.99, 0.24, -5.68)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 8
        duration: 0.5
    }

    Fade {
        targetname: "flash_1"
        position: Qt.vector3d(17.99, 0.24, -4.96)
        rendercolor: "#c91010"
        renderamt: 200
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_3"
        position: Qt.vector3d(17.99, 0.24, -5.28)
        rendercolor: "#ac6b1c"
        renderamt: 255
        holdtime: 0.1
        duration: 0.5
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(14.72, -0.8, -17.92)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 8
        fadein: 1
        fadeout: 3
        spawnflags: 2
    }

    TransitionTrigger {
        body: map.model_10
        targetname: "c4a3"
    }

    OnceTrigger {
        body: map.model_11
        target: "go"
    }

    WallToggle {
        body: map.model_12
        targetname: "blocker"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(14.08, 4, -18.72)
        maxs: Qt.vector3d(15.52, 5.28, -17.28)
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(14.49, -0.4, -18.25)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(15.06, -0.4, -17.68)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    ChangeLevelTrigger {
        body: map.model_13
        targetname: "change"
        nextMap: "c4a3"
        landmark: "c4a3"
    }

    InfoLandmark {
        targetname: "c4a3"
        position: Qt.vector3d(14.8, 4.8, -18)
    }

    Beam {
        position: Qt.vector3d(-12.64, 1.76, -23.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s1c"
        lightningEnd: "s1a"
        life: 0
        strikeTime: 1
        boltWidth: 250
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#38afbc"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(-12.64, 1.76, -23.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s2c"
        lightningEnd: "s2a"
        life: 0
        strikeTime: 1
        boltWidth: 250
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#38afbc"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "s2c"
        position: Qt.vector3d(10.76, 3.44, -15.72)
    }

    Sprite {
        position: Qt.vector3d(16.88, 4.84, -15.36)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#34ba7d"
        renderfx: 14
    }

    InfoTarget {
        targetname: "yl7_a"
        position: Qt.vector3d(16.9, 4.8, -15.34)
    }

    InfoTarget {
        targetname: "yl7_c"
        position: Qt.vector3d(17.44, 6.52, -14.56)
    }

    InfoTarget {
        targetname: "yl7_b"
        position: Qt.vector3d(17.12, 5.64, -15.04)
    }

    Beam {
        position: Qt.vector3d(17.76, 4.64, -15.36)
        source: "sprites/xbeam3.png"
        lightningStart: "yl7_c"
        lightningEnd: "yl7_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 160
        radius: 2.56
        rendercolor: "#4b4bef"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(17.76, 4.64, -15.04)
        source: "sprites/xbeam3.png"
        lightningStart: "yl7_b"
        lightningEnd: "yl7_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#0bca91"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(15.57, 4.21, -15.57)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#34ba7d"
        renderfx: 14
    }

    InfoTarget {
        targetname: "yl6_a"
        position: Qt.vector3d(15.59, 4.16, -15.56)
    }

    InfoTarget {
        targetname: "yl6_c"
        position: Qt.vector3d(15.11, 5.88, -14.6)
    }

    InfoTarget {
        targetname: "yl6_b"
        position: Qt.vector3d(15.35, 5.24, -15)
    }

    Beam {
        position: Qt.vector3d(15.84, 4, -15.2)
        source: "sprites/xbeam3.png"
        lightningStart: "yl6_c"
        lightningEnd: "yl6_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#4b4bef"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(15.84, 4, -14.88)
        source: "sprites/xbeam3.png"
        lightningStart: "yl6_b"
        lightningEnd: "yl6_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#0dd202"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(12.62, 4.99, -20.82)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#34ba7d"
        renderfx: 14
    }

    InfoTarget {
        targetname: "yl8_a"
        position: Qt.vector3d(12.64, 4.96, -20.8)
    }

    InfoTarget {
        targetname: "yl8_c"
        position: Qt.vector3d(12, 6.68, -21.76)
    }

    InfoTarget {
        targetname: "yl8_b"
        position: Qt.vector3d(12.32, 5.8, -21.28)
    }

    Beam {
        position: Qt.vector3d(12.96, 4.8, -21.6)
        source: "sprites/xbeam3.png"
        lightningStart: "yl8_c"
        lightningEnd: "yl8_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 160
        radius: 2.56
        rendercolor: "#4b4bef"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(12.96, 4.8, -21.28)
        source: "sprites/xbeam3.png"
        lightningStart: "yl8_b"
        lightningEnd: "yl8_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#0dd202"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(12.94, 4.2, -19.64)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#34ba7d"
        renderfx: 14
    }

    InfoTarget {
        targetname: "yl5_a"
        position: Qt.vector3d(12.96, 4.16, -19.61)
    }

    InfoTarget {
        targetname: "yl5_c"
        position: Qt.vector3d(12.32, 5.88, -20.61)
    }

    InfoTarget {
        targetname: "yl5_b"
        position: Qt.vector3d(12.64, 5, -20.09)
    }

    Beam {
        position: Qt.vector3d(13.44, 4, -20.48)
        source: "sprites/xbeam3.png"
        lightningStart: "yl5_c"
        lightningEnd: "yl5_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#4b4bef"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(13.44, 4, -20.16)
        source: "sprites/xbeam3.png"
        lightningStart: "yl5_b"
        lightningEnd: "yl5_a"
        life: 0
        strikeTime: 1
        boltWidth: 110
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#0dd202"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "s1c"
        position: Qt.vector3d(14.12, 3.44, -13.96)
    }

    InfoTarget {
        targetname: "s1b"
        position: Qt.vector3d(14.12, 4.32, -13.96)
    }

    InfoTarget {
        targetname: "s1a"
        position: Qt.vector3d(14.12, 2.88, -13.96)
    }

    Train {
        body: map.model_14
        targetname: "1"
        target: "1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.04
        mins: Qt.vector3d(-8.78, 4.81, -10.89)
        maxs: Qt.vector3d(-5.09, 7.03, -7.68)
    }

    PathCorner {
        targetname: "1a"
        target: "1b"
        position: Qt.vector3d(-6.88, 6, -9.19)
    }

    PathCorner {
        targetname: "1b"
        target: "1a"
        position: Qt.vector3d(-6.88, 5.92, -9.19)
    }

    PathCorner {
        targetname: "2a"
        target: "2b"
        position: Qt.vector3d(-1.37, 4.08, -6.33)
    }

    PathCorner {
        targetname: "2b"
        target: "2a"
        position: Qt.vector3d(-1.37, 4, -6.33)
    }

    Train {
        body: map.model_15
        targetname: "2"
        target: "2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.04
        mins: Qt.vector3d(-3.29, 3.11, -7.88)
        maxs: Qt.vector3d(0.19, 4.94, -4.65)
    }

    PathCorner {
        targetname: "3a"
        target: "3b"
        position: Qt.vector3d(-0.41, 3.44, -13.21)
    }

    PathCorner {
        targetname: "3b"
        target: "3a"
        position: Qt.vector3d(-0.41, 3.36, -13.21)
    }

    Train {
        body: map.model_16
        targetname: "3"
        target: "3a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.04
        mins: Qt.vector3d(-1.89, 2.56, -14.73)
        maxs: Qt.vector3d(1.24, 4.3, -11.53)
    }

    PathCorner {
        targetname: "4a"
        target: "4b"
        position: Qt.vector3d(5.37, 2.16, -8.57)
    }

    PathCorner {
        targetname: "4b"
        target: "4a"
        position: Qt.vector3d(5.37, 2.08, -8.57)
    }

    Train {
        body: map.model_17
        targetname: "4"
        target: "4a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.04
        mins: Qt.vector3d(3.53, 0.96, -10.22)
        maxs: Qt.vector3d(6.96, 3.18, -6.94)
    }

    PathCorner {
        targetname: "5a"
        target: "5b"
        position: Qt.vector3d(5.21, 0.56, -18.63)
    }

    PathCorner {
        targetname: "5b"
        target: "5a"
        position: Qt.vector3d(5.21, 0.48, -18.63)
    }

    Train {
        body: map.model_18
        targetname: "5"
        target: "5b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.04
        mins: Qt.vector3d(3.59, -0.39, -20)
        maxs: Qt.vector3d(6.8, 1.28, -16.88)
    }

    PathCorner {
        targetname: "6a"
        target: "6b"
        position: Qt.vector3d(7.29, 1.04, -13.85)
    }

    PathCorner {
        targetname: "6b"
        target: "6a"
        position: Qt.vector3d(7.29, 0.88, -13.85)
    }

    Train {
        body: map.model_19
        targetname: "6"
        target: "6b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.04
        mins: Qt.vector3d(5.44, 0.03, -15.52)
        maxs: Qt.vector3d(9.12, 1.92, -12)
    }

    PathCorner {
        targetname: "7a"
        target: "7b"
        position: Qt.vector3d(11.45, 1.04, -9.21)
    }

    PathCorner {
        targetname: "7b"
        target: "7a"
        position: Qt.vector3d(11.45, 0.96, -9.21)
    }

    Train {
        body: map.model_20
        targetname: "7"
        target: "7b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.04
        mins: Qt.vector3d(9.53, 0.08, -10.88)
        maxs: Qt.vector3d(13.01, 1.77, -7.6)
    }

    MultiManager {
        targetname: "rocks"
        position: Qt.vector3d(-13.12, 2.08, -21.28)
        targets: [{ name: "7", delay: 0 }, { name: "6", delay: 0.7 }, { name: "5", delay: 0 }, { name: "4", delay: 0.2 }, { name: "3", delay: 0 }, { name: "2", delay: 0.5 }, { name: "1", delay: 0 }]
    }

    GravityTrigger {
        body: map.model_21
        gravity: 0.6
    }

    AutoTrigger {
        target: "rocks"
        position: Qt.vector3d(-15.04, 1.92, -20.48)
        triggerstate: 1
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_22
        target: "deathfall"
    }

    LoadSaved {
        targetname: "deathfall"
        position: Qt.vector3d(-12.8, -3.84, 6.4)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 10
        duration: 1.8
        loadtime: 2.1
    }

    AmbientGeneric {
        targetname: "horror"
        position: Qt.vector3d(14.72, 10.88, -17.6)
        message: "ambience/the_horror3.wav"
        soundLength: 9.4
        health: 1
        preset: 4
        spawnflags: 52
    }

    MultiManager {
        targetname: "whore"
        position: Qt.vector3d(-13.12, 2.08, -19.52)
        targets: [{ name: "relay", delay: 25 }, { name: "horror", delay: 0 }]
    }

    MultiManager {
        targetname: "relay"
        position: Qt.vector3d(-12.8, 2.08, -19.52)
        targets: [{ name: "whore", delay: 0 }]
    }

    AutoTrigger {
        target: "whore"
        position: Qt.vector3d(-13.44, 1.92, -19.52)
        triggerstate: 1
        spawnflags: 1
    }

    EnvSound {
        position: Qt.vector3d(-8.96, 8.16, -15.68)
        radius: 2.56
        roomtype: 22
    }

    MultiManager {
        targetname: "voice1"
        position: Qt.vector3d(13.52, 2.08, -24.96)
        targets: [{ name: "a", delay: 1 }, { name: "relay_1", delay: 21 }]
    }

    MultiManager {
        targetname: "relay_1"
        position: Qt.vector3d(13.76, 2.08, -24.96)
        targets: [{ name: "voice1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "a"
        position: Qt.vector3d(14.31, 10.4, -15.93)
        message: "scientist/c1a0_sci_bigday.wav"
        soundLength: 1.4
        health: 5
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "b"
        position: Qt.vector3d(13.97, 9.68, -16.27)
        message: "scientist/c1a0_sci_crit3a.wav"
        soundLength: 2.6
        health: 3
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "c"
        position: Qt.vector3d(13.63, 11.04, -16.61)
        message: "scientist/c1a0_sci_dis14a.wav"
        soundLength: 3.9
        health: 3
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "d"
        position: Qt.vector3d(13.29, 10.24, -16.95)
        message: "scientist/c1a1_sci_2scan.wav"
        soundLength: 2.3
        health: 3
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "e"
        position: Qt.vector3d(13.07, 10.88, -17.17)
        message: "scientist/c1a3_sci_thankgod.wav"
        soundLength: 1.5
        health: 4
        spawnflags: 52
    }

    MultiManager {
        targetname: "relay_2"
        position: Qt.vector3d(13.76, 2.08, -25.28)
        targets: [{ name: "voice2", delay: 0 }]
    }

    MultiManager {
        targetname: "voice2"
        position: Qt.vector3d(13.52, 2.08, -25.28)
        targets: [{ name: "b", delay: 0 }, { name: "relay_2", delay: 12 }]
    }

    MultiManager {
        targetname: "relay_3"
        position: Qt.vector3d(13.76, 2.08, -25.6)
        targets: [{ name: "voice3", delay: 0 }]
    }

    MultiManager {
        targetname: "voice3"
        position: Qt.vector3d(13.52, 2.08, -25.6)
        targets: [{ name: "c", delay: 0 }, { name: "relay_3", delay: 10 }]
    }

    MultiManager {
        targetname: "relay_4"
        position: Qt.vector3d(13.76, 2.08, -25.92)
        targets: [{ name: "voice4", delay: 0 }]
    }

    MultiManager {
        targetname: "voice4"
        position: Qt.vector3d(13.52, 2.08, -25.92)
        targets: [{ name: "relay_4", delay: 12 }, { name: "d", delay: 0 }]
    }

    MultiManager {
        targetname: "relay_5"
        position: Qt.vector3d(13.76, 2.08, -26.24)
        targets: [{ name: "voice5", delay: 0 }]
    }

    MultiManager {
        targetname: "voice5"
        position: Qt.vector3d(13.52, 2.08, -26.24)
        targets: [{ name: "relay_5", delay: 10 }, { name: "e", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_23
        target: "voices"
    }

    MultiManager {
        targetname: "voices"
        position: Qt.vector3d(13.12, 2.48, -25.6)
        targets: [{ name: "voice5", delay: 1.2 }, { name: "voice4", delay: 3 }, { name: "voice3", delay: 2.1 }, { name: "voice2", delay: 1.6 }, { name: "voice1", delay: 1 }]
    }

    TeleportTrigger {
        body: map.model_24
        target: "tele_1"
        delay: 0.2
    }

    TeleportDestination {
        targetname: "tele_1"
        position: Qt.vector3d(-8.96, 10.36, -15.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Fade {
        targetname: "fade"
        position: Qt.vector3d(-11.28, 8.32, -16)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 5
        spawnflags: 1
    }

    AutoTrigger {
        target: "fade"
        position: Qt.vector3d(-11.28, 8.48, -15.68)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    GravityTrigger {
        body: map.model_25
        gravity: 0.6
    }

    AmbientGeneric {
        targetname: "last"
        position: Qt.vector3d(-7.04, -2.56, -18.56)
        message: "nihilanth/nil_thelast.wav"
        soundLength: 5.4
        health: 10
        spawnflags: 49
    }

    MusicTarget {
        targetname: "last"
        position: Qt.vector3d(-8.96, 9.6, -15.36)
        health: 26
        radius: 2.56
        spawnflags: 1
    }
}
