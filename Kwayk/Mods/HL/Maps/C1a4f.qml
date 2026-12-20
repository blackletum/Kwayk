import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Blast Pit"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a4f/maps/lightmap.png")
    }

    Assets.C1a4f_map {
        id: map
    }

    Assets.C1a4f_map_hull0 {
        id: hull
    }

    Assets.C1a4f_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4f/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#7ba56b"
        fogDensity: 0.2875
    }

    RotatingDoor {
        body: map.model_1
        targetname: "bucket"
        position: Qt.vector3d(-9.28, -9.94, 9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 50
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 48
        rendermode: 4
        renderamt: 255
    }

    Button {
        body: map.model_2
        target: "bucket"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0.13
        wait: 3
        sounds: 1
        delay: 1
        spawnflags: 1
        mins: Qt.vector3d(-9.34, -9.15, 5.24)
        maxs: Qt.vector3d(-9.22, -9.05, 5.36)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_4
        target: "bucket"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0.13
        wait: 3
        sounds: 1
        delay: 1
        spawnflags: 1
        mins: Qt.vector3d(-9.34, -9.15, 12.88)
        maxs: Qt.vector3d(-9.22, -9.05, 13)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_7
        mins: Qt.vector3d(-4.58, -7.04, 8.96)
        maxs: Qt.vector3d(-4.56, -2.88, 9.28)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_9
        mins: Qt.vector3d(-14, -7.04, 8.96)
        maxs: Qt.vector3d(-13.98, -2.88, 9.28)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MultiManager {
        targetname: "electrode1"
        position: Qt.vector3d(-10.32, -0.16, 10.4)
        targets: [{ name: "zaptrain12", delay: 5 }, { name: "zap1start2", delay: 5 }, { name: "zap1start", delay: 5 }, { name: "zaptrain1", delay: 5 }, { name: "cord1on", delay: 5 }, { name: "arm1on", delay: 0 }]
    }

    RotatingDoor {
        body: map.model_11
        targetname: "arm1on"
        position: Qt.vector3d(-14, -0.24, 9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 50
        wait: 4
        dmg: 9999
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    Door {
        body: map.model_12
        targetname: "cord1on"
        target: "firegen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0
        wait: -1
        dmg: 9999
        movesnd: 5
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-17.67, -2.63, 9)
        maxs: Qt.vector3d(-14.08, -2.58, 9.26)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_14
        mins: Qt.vector3d(-9.44, -9.04, 13.82)
        maxs: Qt.vector3d(-9.12, -6.08, 13.84)
    }

    RotatingDoor {
        body: map.model_15
        targetname: "crazybucket"
        position: Qt.vector3d(-9.29, -7.01, 9.11)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 330
        speed: 110
        wait: 4
        dmg: 9999
        movesnd: 1
        stopsnd: 6
        spawnflags: 50
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_16
        targetname: "arm2on"
        position: Qt.vector3d(-4.55, -0.24, 9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 50
        wait: 4
        dmg: 9999
        movesnd: 1
        stopsnd: 6
        spawnflags: 98
    }

    Door {
        body: map.model_17
        targetname: "cord2on"
        target: "firegen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0
        wait: -1
        dmg: 9999
        movesnd: 5
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-4.48, -2.63, 9)
        maxs: Qt.vector3d(-0.89, -2.58, 9.26)
    }

    OnceTrigger {
        body: map.model_18
        target: "crazymanager1"
    }

    MultiManager {
        targetname: "crazymanager1"
        position: Qt.vector3d(-11.04, -7.86, 10)
        targets: [{ name: "crazymanager2", delay: 5 }, { name: "crazybucket", delay: 0 }]
    }

    MultiManager {
        targetname: "crazymanager2"
        position: Qt.vector3d(-11.08, -7.86, 10.3)
        targets: [{ name: "crazymanager1", delay: 5 }, { name: "crazybucket", delay: 0 }]
    }

    MultiManager {
        targetname: "electrode2"
        position: Qt.vector3d(-10.34, -0.16, 10.68)
        targets: [{ name: "zaptrain14", delay: 5 }, { name: "zap1start4", delay: 5 }, { name: "zap1start3", delay: 5 }, { name: "zaptrain3", delay: 5 }, { name: "cord2on", delay: 5 }, { name: "arm2on", delay: 0 }]
    }

    MultiManager {
        targetname: "lightson"
        position: Qt.vector3d(1.1, -8.8, -4.12)
        targets: [{ name: "ele_ready_ms", delay: 15.7 }, { name: "lighteles", delay: 5.7 }, { name: "lightele", delay: 7 }]
    }

    Light {
        targetname: "lights2"
        position: Qt.vector3d(3.24, -3.66, -7.92)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "lights2"
        position: Qt.vector3d(5.7, -3.66, -5.46)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "lights2"
        position: Qt.vector3d(3.26, -3.66, -3.05)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "lights3"
        position: Qt.vector3d(3.24, 1.46, -7.92)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "lights3"
        position: Qt.vector3d(5.7, 1.46, -5.46)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "lights3"
        position: Qt.vector3d(3.26, 1.46, -3.05)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "lights4"
        position: Qt.vector3d(3.24, 6.58, -7.92)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "lights4"
        position: Qt.vector3d(5.7, 6.58, -5.46)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "lights4"
        position: Qt.vector3d(3.26, 6.58, -3.05)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "lights5"
        position: Qt.vector3d(3.24, 11.7, -7.92)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "lights5"
        position: Qt.vector3d(5.7, 11.7, -5.46)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "lights5"
        position: Qt.vector3d(3.26, 11.7, -3.05)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "lights1"
        position: Qt.vector3d(3.24, -8.79, -7.92)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "lights1"
        position: Qt.vector3d(5.7, -8.79, -5.46)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "lights1"
        position: Qt.vector3d(3.26, -8.79, -3.05)
        style: 36
        spawnflags: 1
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "lights5"
        position: Qt.vector3d(3.24, 11.52, -5.46)
        style: 35
        spawnflags: 1
    }

    Button {
        body: map.model_22
        target: "lightson"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0.14
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(2.26, 10.72, -5.92)
        maxs: Qt.vector3d(2.38, 10.82, -5.8)
    }

    AmbientGeneric {
        targetname: "lights1s"
        position: Qt.vector3d(3.26, -8.79, -3.22)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights1s"
        position: Qt.vector3d(5.54, -8.79, -5.46)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights1s"
        position: Qt.vector3d(3.24, -8.79, -7.76)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    Light {
        targetname: "lights1"
        position: Qt.vector3d(3.26, -8.79, -5.48)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "lights2"
        position: Qt.vector3d(3.26, -3.66, -5.48)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "lights3"
        position: Qt.vector3d(3.28, 1.46, -5.48)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "lights4"
        position: Qt.vector3d(3.3, 6.58, -5.48)
        style: 34
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "lights2s"
        position: Qt.vector3d(3.26, -3.66, -3.22)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights2s"
        position: Qt.vector3d(5.54, -3.66, -5.46)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights2s"
        position: Qt.vector3d(3.24, -3.66, -7.76)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights3s"
        position: Qt.vector3d(3.26, 1.46, -3.22)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights3s"
        position: Qt.vector3d(5.54, 1.46, -5.46)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights3s"
        position: Qt.vector3d(3.24, 1.46, -7.76)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights4s"
        position: Qt.vector3d(3.26, 6.58, -3.22)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights4s"
        position: Qt.vector3d(5.54, 6.58, -5.46)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights4s"
        position: Qt.vector3d(3.24, 6.58, -7.76)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights5s"
        position: Qt.vector3d(3.26, 11.7, -3.24)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights5s"
        position: Qt.vector3d(5.54, 11.7, -5.48)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lights5s"
        position: Qt.vector3d(3.24, 11.7, -7.78)
        message: "buttons/button4.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "lighteles"
        position: Qt.vector3d(2.98, 11.28, -5.48)
        message: "buttons/lever5.wav"
        soundLength: 1.6
        health: 5
        spawnflags: 56
    }

    MultiManager {
        targetname: "lightson"
        position: Qt.vector3d(0.9, -8.8, -4.12)
        targets: [{ name: "lights5s", delay: 4.5 }, { name: "lights4s", delay: 3.5 }, { name: "lights3s", delay: 2.5 }, { name: "lights2s", delay: 1.5 }, { name: "lights1s", delay: 0.5 }, { name: "lights5", delay: 5 }, { name: "lights4", delay: 4 }, { name: "lights3", delay: 3 }, { name: "lights2", delay: 2 }, { name: "lights1", delay: 1 }]
    }

    Bubbles {
        body: map.model_23
        density: 12
        frequency: 15
        current: 0.5
        angle: 230
        mins: Qt.vector3d(2.29, -13.96, -3.74)
        maxs: Qt.vector3d(2.88, -10.48, -3.08)
    }

    Illusionary {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PushTrigger {
        brush: map.model_26
        movedir: Qt.vector3d(0.9848, 0, 0.1736)
        speed: 1
        mins: Qt.vector3d(2.26, -14.08, -4.1)
        maxs: Qt.vector3d(2.9, -13.5, -3.26)
    }

    PushTrigger {
        brush: map.model_27
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.4
        mins: Qt.vector3d(2.28, -14.08, -4.38)
        maxs: Qt.vector3d(3.74, -13.5, -2.9)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Glow {
        position: Qt.vector3d(-9.29, -2.87, 9.13)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Light {
        targetname: "gen"
        position: Qt.vector3d(-9.3, -2.9, 9.12)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "gen"
        position: Qt.vector3d(-9.3, -2.9, 7.78)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "gen"
        position: Qt.vector3d(-9.3, -2.9, 10.54)
        style: 37
        spawnflags: 1
    }

    InfoTarget {
        targetname: "b1_2"
        position: Qt.vector3d(-9.29, -3.8, 9.13)
    }

    InfoTarget {
        targetname: "b1_1"
        position: Qt.vector3d(-9.29, -1.86, 9.13)
    }

    Beam {
        targetname: "gen"
        position: Qt.vector3d(-9.96, -2.28, 7.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        life: 0
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 30
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 80
        rendercolor: "#0caddc"
        spawnflags: 2
    }

    Beam {
        targetname: "gen"
        position: Qt.vector3d(-9.48, -2.28, 7.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        life: 0
        strikeTime: 2
        boltWidth: 200
        noiseAmplitude: 10
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 50
        rendercolor: "#07fcb3"
        spawnflags: 2
    }

    Beam {
        targetname: "gen"
        position: Qt.vector3d(-9, -2.28, 7.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        life: 0
        strikeTime: 2
        boltWidth: 255
        noiseAmplitude: 5
        textureScroll: 45
        framestart: 0
        framerate: 40
        renderamt: 50
        rendercolor: "#28c9db"
        spawnflags: 2
    }

    Beam {
        targetname: "gen"
        position: Qt.vector3d(-8.52, -2.28, 7.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        life: 0
        strikeTime: 2
        boltWidth: 255
        noiseAmplitude: 5
        textureScroll: 75
        framestart: 0
        framerate: 60
        renderamt: 50
        rendercolor: "#0595fe"
        spawnflags: 2
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiSource {
        targetname: "firegen"
        target: "genmm"
        position: Qt.vector3d(-9.22, -2.24, 6.96)
    }

    Beam {
        targetname: "zap1start"
        position: Qt.vector3d(-11.6, -2.28, 8.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "zaptrain1start"
        lightningEnd: "zaptrain1"
        life: 0
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 80
        rendercolor: "#0caddc"
        spawnflags: 2
    }

    Train {
        body: map.model_30
        targetname: "zaptrain1"
        target: "zap1a"
        position: Qt.vector3d(-14.18, -2.6, 9.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.5
        rendermode: 5
        renderamt: 0
        mins: Qt.vector3d(-0.03, -0.03, -0.05)
        maxs: Qt.vector3d(0.03, 0.03, 0.05)
    }

    InfoTarget {
        targetname: "zaptrain1start"
        position: Qt.vector3d(-14.02, -2.6, 9.24)
    }

    PathCorner {
        targetname: "zap1a"
        target: "zap1b"
        position: Qt.vector3d(-14.18, -2.6, 9.24)
    }

    PathCorner {
        targetname: "zap1b"
        target: "zaptrain1start"
        position: Qt.vector3d(-10.74, -2.6, 9.24)
        spawnflags: 1
    }

    Train {
        body: map.model_31
        targetname: "zaptrain12"
        target: "zap1a2"
        position: Qt.vector3d(-14.08, -2.6, 9.03)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.5
        rendermode: 5
        renderamt: 0
        mins: Qt.vector3d(-0.03, -0.03, -0.05)
        maxs: Qt.vector3d(0.03, 0.03, 0.05)
    }

    PathCorner {
        targetname: "zap1a2"
        target: "zap1b2"
        position: Qt.vector3d(-14.08, -2.6, 9.03)
    }

    PathCorner {
        targetname: "zap1b2"
        target: "zaptrain1start2"
        position: Qt.vector3d(-10.64, -2.6, 9.03)
        spawnflags: 1
    }

    InfoTarget {
        targetname: "zaptrain1start2"
        position: Qt.vector3d(-14.02, -2.6, 9.03)
    }

    Beam {
        targetname: "zap1start2"
        position: Qt.vector3d(-11.96, -2.28, 8.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "zaptrain1start2"
        lightningEnd: "zaptrain12"
        life: 0
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 80
        rendercolor: "#0caddc"
        spawnflags: 2
    }

    Train {
        body: map.model_32
        targetname: "zaptrain3"
        target: "zap1a3"
        position: Qt.vector3d(-4.38, -2.6, 9.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.5
        rendermode: 5
        renderamt: 0
        mins: Qt.vector3d(-0.03, -0.03, -0.05)
        maxs: Qt.vector3d(0.03, 0.03, 0.05)
    }

    InfoTarget {
        targetname: "zaptrain1start3"
        position: Qt.vector3d(-4.54, -2.6, 9.24)
    }

    PathCorner {
        targetname: "zap1a3"
        target: "zap1b3"
        position: Qt.vector3d(-4.38, -2.6, 9.24)
    }

    PathCorner {
        targetname: "zap1b3"
        target: "zaptrain1start3"
        position: Qt.vector3d(-7.82, -2.6, 9.24)
        spawnflags: 1
    }

    PathCorner {
        targetname: "zap1b4"
        target: "zaptrain1start4"
        position: Qt.vector3d(-7.92, -2.6, 9.03)
        spawnflags: 1
    }

    InfoTarget {
        targetname: "zaptrain1start4"
        position: Qt.vector3d(-4.54, -2.6, 9.03)
    }

    Train {
        body: map.model_33
        targetname: "zaptrain14"
        target: "zap1a4"
        position: Qt.vector3d(-4.48, -2.6, 9.03)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.5
        rendermode: 5
        renderamt: 0
        mins: Qt.vector3d(-0.03, -0.03, -0.05)
        maxs: Qt.vector3d(0.03, 0.03, 0.05)
    }

    PathCorner {
        targetname: "zap1a4"
        target: "zap1b4"
        position: Qt.vector3d(-4.48, -2.6, 9.03)
    }

    Beam {
        targetname: "zap1start3"
        position: Qt.vector3d(-6.76, -2.28, 8.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "zaptrain1start3"
        lightningEnd: "zaptrain3"
        life: 0
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 80
        rendercolor: "#0caddc"
        spawnflags: 2
    }

    Beam {
        targetname: "zap1start4"
        position: Qt.vector3d(-6.4, -2.28, 8.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "zaptrain1start4"
        lightningEnd: "zaptrain14"
        life: 0
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 80
        rendercolor: "#0caddc"
        spawnflags: 2
    }

    MultiManager {
        targetname: "genmm"
        position: Qt.vector3d(-9.22, -2.28, 6.64)
        targets: [{ name: "4electrode", delay: 5 }, { name: "3electrode", delay: 5 }, { name: "2electrode", delay: 5 }, { name: "1electrode", delay: 5 }, { name: "delectrode", delay: 3 }, { name: "celectrode", delay: 3.6 }, { name: "belectrode", delay: 2.9 }, { name: "aelectrode", delay: 3.3 }, { name: "gen", delay: 0 }]
    }

    RotatingDoor {
        body: map.model_34
        targetname: "celectrode"
        position: Qt.vector3d(-12.52, 0.64, 12.36)
        eulerRotation: Qt.vector3d(0, 45, 0)
        distance: -45
        speed: 40
        wait: 4
        movesnd: 8
        stopsnd: 5
        spawnflags: 112
    }

    RotatingDoor {
        body: map.model_35
        targetname: "delectrode"
        position: Qt.vector3d(-12.48, 0.64, 5.84)
        eulerRotation: Qt.vector3d(0, 315, 0)
        distance: -45
        speed: 40
        wait: 4
        movesnd: 8
        stopsnd: 5
        spawnflags: 112
    }

    RotatingDoor {
        body: map.model_36
        targetname: "aelectrode"
        position: Qt.vector3d(-6.04, 0.64, 5.88)
        eulerRotation: Qt.vector3d(0, 45, 0)
        distance: -45
        speed: 40
        wait: 4
        movesnd: 8
        stopsnd: 5
        spawnflags: 114
    }

    RotatingDoor {
        body: map.model_37
        targetname: "belectrode"
        position: Qt.vector3d(-6.04, 0.64, 12.36)
        eulerRotation: Qt.vector3d(0, 315, 0)
        distance: -45
        speed: 40
        wait: 4
        movesnd: 8
        stopsnd: 5
        spawnflags: 114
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

    InfoTarget {
        targetname: "electrodea"
        position: Qt.vector3d(-8.34, -2.04, 8.16)
    }

    InfoTarget {
        targetname: "electrodeb"
        position: Qt.vector3d(-8.34, -2.04, 10.08)
    }

    InfoTarget {
        targetname: "electrodec"
        position: Qt.vector3d(-10.26, -2.04, 10.08)
    }

    InfoTarget {
        targetname: "electroded"
        position: Qt.vector3d(-10.26, -2.04, 8.16)
    }

    InfoTarget {
        targetname: "aelectrode2"
        position: Qt.vector3d(-5.9, 0.36, 5.84)
    }

    InfoTarget {
        targetname: "belectrode2"
        position: Qt.vector3d(-5.94, 0.36, 12.4)
    }

    InfoTarget {
        targetname: "celectrode2"
        position: Qt.vector3d(-12.66, 0.36, 12.38)
    }

    InfoTarget {
        targetname: "delectrode2"
        position: Qt.vector3d(-12.56, 0.36, 5.78)
    }

    Illusionary {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_59
        dmg: 500
        damagetype: 262144
        mins: Qt.vector3d(-14.88, -19.36, 3.83)
        maxs: Qt.vector3d(-3.68, -19.16, 15.03)
        spawnflags: 32
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.01, -9.04, -7.12)
        message: "ambience/breather.wav"
        looped: true
        health: 1
    }

    Rotating {
        body: map.model_70
        targetname: "gen"
        position: Qt.vector3d(-3.1, -8.66, -7.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 20
        volume: 10
        spawnflags: 4
    }

    Pendulum {
        body: map.model_71
        targetname: "gen"
        position: Qt.vector3d(-3.1, -8.36, -7.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 22
        spawnflags: 64
    }

    Pendulum {
        body: map.model_72
        targetname: "gen"
        position: Qt.vector3d(-3.4, -8.35, -7.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        speed: 50
        spawnflags: 64
    }

    Rotating {
        body: map.model_73
        targetname: "gen"
        position: Qt.vector3d(-3.4, -8.66, -7.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 10
        spawnflags: 4
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "1electrode"
        position: Qt.vector3d(-8.32, -1.92, 8.16)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "2electrode"
        position: Qt.vector3d(-8.34, -1.92, 10.08)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "3electrode"
        position: Qt.vector3d(-10.26, -1.92, 10.08)
        style: 40
        spawnflags: 1
    }

    Light {
        targetname: "4electrode"
        position: Qt.vector3d(-10.26, -1.92, 8.16)
        style: 41
        spawnflags: 1
    }

    Spark {
        targetname: "1electrode"
        position: Qt.vector3d(-8.34, -1.92, 8.16)
        spawnflags: 32
    }

    Spark {
        targetname: "2electrode"
        position: Qt.vector3d(-8.34, -1.92, 10.08)
        spawnflags: 32
    }

    Spark {
        targetname: "3electrode"
        position: Qt.vector3d(-10.26, -1.92, 10.08)
        spawnflags: 32
    }

    Spark {
        targetname: "4electrode"
        position: Qt.vector3d(-10.26, -1.92, 8.16)
        spawnflags: 32
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "gen"
        position: Qt.vector3d(-3.24, -8.54, -7.2)
        message: "ambience/techamb2.wav"
        looped: true
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "gen"
        position: Qt.vector3d(-1.96, -8.82, -7.18)
        message: "ambience/breather.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "1electrode"
        position: Qt.vector3d(-9.26, -1.66, 9.12)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 8
        spawnflags: 20
    }

    Beam {
        targetname: "1electrode"
        position: Qt.vector3d(-7.08, 0.68, 6.96)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "aelectrode2"
        lightningEnd: "electrodea"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "1electrode"
        position: Qt.vector3d(-6.7, 0.68, 6.96)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "aelectrode2"
        lightningEnd: "electrodea"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 100
        rendercolor: "#0caddc"
    }

    Beam {
        targetname: "2electrode"
        position: Qt.vector3d(-7.12, 0.68, 11.2)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "belectrode2"
        lightningEnd: "electrodeb"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "2electrode"
        position: Qt.vector3d(-6.74, 0.68, 11.2)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "belectrode2"
        lightningEnd: "electrodeb"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 100
        rendercolor: "#0caddc"
    }

    Beam {
        targetname: "3electrode"
        position: Qt.vector3d(-11.44, 0.68, 11.12)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "celectrode2"
        lightningEnd: "electrodec"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "3electrode"
        position: Qt.vector3d(-11.06, 0.68, 11.12)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "celectrode2"
        lightningEnd: "electrodec"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 100
        rendercolor: "#0caddc"
    }

    Beam {
        targetname: "4electrode"
        position: Qt.vector3d(-11.44, 0.68, 6.8)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "delectrode2"
        lightningEnd: "electroded"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "3electrode"
        position: Qt.vector3d(-11.06, 0.68, 6.8)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "delectrode2"
        lightningEnd: "electroded"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 100
        rendercolor: "#0caddc"
    }

    AmbientGeneric {
        targetname: "lighteles2"
        position: Qt.vector3d(2.98, 11.08, -5.48)
        message: "buttons/lever5.wav"
        soundLength: 1.6
        health: 5
        spawnflags: 56
    }

    Ladder {
        brush: map.model_79
        mins: Qt.vector3d(1.92, -14.08, -4.16)
        maxs: Qt.vector3d(2.24, -9.68, -4.14)
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvGlobal {
        targetname: "gen"
        position: Qt.vector3d(-2.52, -8.76, -6.94)
        globalstate: "c1a4fpower"
        triggermode: 1
        spawnflags: 1
    }

    HurtTrigger {
        body: map.model_81
        dmg: 10
        damagetype: 262144
        mins: Qt.vector3d(-6.4, -9.28, -1.92)
        maxs: Qt.vector3d(-3.84, -8.7, 1.28)
    }

    HurtTrigger {
        body: map.model_82
        dmg: 40
        damagetype: 262144
        mins: Qt.vector3d(-14.88, -19.33, 3.84)
        maxs: Qt.vector3d(-3.68, -18.79, 15.04)
    }

    HurtTrigger {
        body: map.model_83
        dmg: 3
        damagetype: 131072
    }

    InfoLandmark {
        targetname: "c1a4btoc"
        position: Qt.vector3d(1.02, 13.1, 10.96)
    }

    Wall {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_89
        target: "electrode2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.05
        lip: 0.09
        wait: -1
        sounds: 8
        mins: Qt.vector3d(-7.73, -2.26, 9.1)
        maxs: Qt.vector3d(-7.65, -2.24, 9.14)
    }

    Illusionary {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_92
        target: "electrode1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0.09
        wait: -1
        sounds: 8
        mins: Qt.vector3d(-10.91, -2.26, 9.1)
        maxs: Qt.vector3d(-10.83, -2.24, 9.14)
    }

    Illusionary {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Train {
        body: map.model_94
        targetname: "lightele"
        target: "etrain0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        dmg: 5000
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(2.38, 10.28, -6.42)
        maxs: Qt.vector3d(4.14, 11.88, -4.5)
    }

    Train {
        body: map.model_95
        targetname: "lightele"
        target: "rtrain0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        dmg: 5000
        spawnflags: 1
        mins: Qt.vector3d(2.8, 11.88, -6.42)
        maxs: Qt.vector3d(3.62, 39.06, -4.5)
    }

    PathCorner {
        targetname: "etrain2"
        target: "etrain3a"
        position: Qt.vector3d(3.26, 5.88, -5.46)
        message: "ele_halt_mm"
    }

    PathCorner {
        targetname: "rtrain2"
        target: "rtrain3a"
        position: Qt.vector3d(3.21, 20.27, -5.46)
    }

    PathCorner {
        targetname: "etrain3"
        target: "etrain4"
        position: Qt.vector3d(3.26, -12.98, -5.46)
        spawnflags: 1
    }

    PathCorner {
        targetname: "rtrain3"
        target: "rtrain4"
        position: Qt.vector3d(3.21, 1.41, -5.46)
        speed: 0.25
        spawnflags: 1
    }

    PathCorner {
        targetname: "etrain4"
        target: "etrain1"
        position: Qt.vector3d(3.26, -9.58, -5.46)
        speed: 0.8
    }

    PathCorner {
        targetname: "rtrain4"
        target: "rtrain1"
        position: Qt.vector3d(3.21, 4.81, -5.46)
        speed: 0.8
    }

    PathCorner {
        targetname: "etrain1"
        target: "etrain2"
        position: Qt.vector3d(3.26, 11.08, -5.46)
        spawnflags: 1
    }

    PathCorner {
        targetname: "rtrain1"
        target: "rtrain2"
        position: Qt.vector3d(3.21, 25.47, -5.46)
        spawnflags: 1
    }

    PathCorner {
        targetname: "etrain0"
        target: "etrain1"
        position: Qt.vector3d(3.26, 17.01, -5.46)
    }

    PathCorner {
        targetname: "rtrain0"
        target: "rtrain1"
        position: Qt.vector3d(3.21, 31.4, -5.46)
    }

    PathCorner {
        targetname: "etrain3a"
        target: "etrain3"
        position: Qt.vector3d(3.26, 5.86, -5.46)
        speed: 8
        spawnflags: 1
    }

    PathCorner {
        targetname: "rtrain3a"
        target: "rtrain3"
        position: Qt.vector3d(3.21, 20.25, -5.46)
        speed: 8
        spawnflags: 1
    }

    MultiManager {
        targetname: "ele_halt_mm"
        position: Qt.vector3d(3.69, 5.87, -5.44)
        targets: [{ name: "ele_halt_groan1_ms", delay: 7.5 }, { name: "ele_halt_groan1", delay: 6 }, { name: "ele_halt_zaps1", delay: 0 }, { name: "ele_halt_stopsound2", delay: 1 }, { name: "ele_halt_stopsound1", delay: 0 }, { name: "ele_halt_shake1", delay: 0 }]
    }

    Shake {
        targetname: "ele_halt_shake1"
        position: Qt.vector3d(3.94, 5.87, -5.42)
        amplitude: 8
        frequency: 2.5
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "ele_halt_stopsound1"
        position: Qt.vector3d(3.67, 5.56, -5.42)
        message: "plats/platstop1.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ele_halt_stopsound2"
        position: Qt.vector3d(3.67, 5.39, -5.42)
        message: "plats/freightstop1.wav"
        soundLength: 2.1
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ele_halt_zaps1"
        position: Qt.vector3d(3.37, 7.22, -5.42)
        message: "debris/zap1.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    Shooter {
        targetname: "ele_halt_zaps1"
        position: Qt.vector3d(2.95, 7.22, -5.47)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 4
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "ele_halt_zaps1"
        position: Qt.vector3d(3.3, 7.22, -5.41)
        movedir: Qt.vector3d(0.7771, 0, 0.6293)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "ele_halt_zaps1"
        position: Qt.vector3d(3.3, 7.22, -5.48)
        movedir: Qt.vector3d(0.7771, 0, -0.6293)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 4
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    AmbientGeneric {
        targetname: "ele_halt_groan1"
        position: Qt.vector3d(3.44, 6.95, -5.42)
        message: "ambience/rocket_groan2.wav"
        soundLength: 1.5
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "ele_halt_groan1"
        position: Qt.vector3d(3.64, 6.95, -5.42)
        amplitude: 4
        frequency: 1
        duration: 0.5
        radius: 5
    }

    OnceTrigger {
        body: map.model_96
        target: "ele_halt_beginfall_mm"
        master: "ele_halt_groan1_ms"
    }

    MultiSource {
        targetname: "ele_halt_groan1_ms"
        position: Qt.vector3d(3.69, 6.15, -5.45)
    }

    MultiManager {
        targetname: "ele_halt_beginfall_mm"
        position: Qt.vector3d(1.91, 5.9, -5.44)
        targets: [{ name: "ele_halt_zaps1#1", delay: 1.5 }, { name: "ele_halt_zaps1", delay: 1 }, { name: "ele_halt_fall", delay: 2 }, { name: "ele_halt_fall_shake2", delay: 2 }, { name: "ele_halt_fall_groan1", delay: 0 }, { name: "ele_halt_fall_shake1", delay: 0 }]
    }

    Shake {
        targetname: "ele_halt_fall_shake1"
        position: Qt.vector3d(2.22, 5.92, -5.42)
        amplitude: 3
        frequency: 2.5
        duration: 3
        radius: 5
    }

    AmbientGeneric {
        targetname: "ele_halt_fall_groan1"
        position: Qt.vector3d(1.93, 6.1, -5.42)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "ele_halt_fall_shake2"
        position: Qt.vector3d(2.21, 5.72, -5.42)
        amplitude: 10
        frequency: 2.5
        duration: 2
        radius: 5
    }

    RelayTrigger {
        targetname: "ele_halt_fall"
        target: "lightele"
        position: Qt.vector3d(1.63, 5.94, -5.45)
    }

    Ladder {
        brush: map.model_97
        mins: Qt.vector3d(1.67, -9.55, -2.55)
        maxs: Qt.vector3d(1.97, 14.1, -2.39)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(3.24, -10.06, -5.46)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    Scientist {
        targetname: "gear_scientist"
        position: Qt.vector3d(-3.21, -9.28, -6.94)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_99
        target: "gear_sci_script"
        delay: 1
    }

    ScriptedSentence {
        targetname: "gear_sci_script"
        position: Qt.vector3d(-3.23, -9.27, -6.26)
        entity: "gear_scientist"
        sentence: "!SC_POWEROFF"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 5.6
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_100
        target: "gear_sci_script2"
        master: "script2_ms"
    }

    MultiSource {
        targetname: "script2_ms"
        position: Qt.vector3d(-2.1, -8.57, -6.69)
    }

    ScriptedSentence {
        targetname: "gear_sci_script2"
        position: Qt.vector3d(-3.24, -9.27, -5.87)
        entity: "gear_scientist"
        sentence: "!SC_POWERON"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 5.6
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "gen"
        target: "script2_ms"
        position: Qt.vector3d(-2.08, -8.96, -6.41)
    }

    MonsterClip {
        body: map.model_101
    }

    MonsterClip {
        body: map.model_102
    }

    MultiSource {
        targetname: "ele_ready_ms"
        position: Qt.vector3d(2.24, 10.78, -6.1)
    }

    MultiManager {
        targetname: "lightele_startup_mm"
        position: Qt.vector3d(0.96, -8.8, -4.48)
        targets: [{ name: "lighteles", delay: 0 }, { name: "lightele", delay: 1.5 }]
    }

    HealthCharger {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-1.36, -8.96, -7.03)
        maxs: Qt.vector3d(-1.28, -8.48, -6.71)
    }

    Wall {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ScientistDead {
        position: Qt.vector3d(-2.66, 10.42, -8.64)
        eulerRotation: Qt.vector3d(0, -135, 0)
        pose: 2
    }

    InfoDecal {
        position: Qt.vector3d(-2.48, 10.4, -8.51)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.42, 10.56, -8.8)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.82, 10.56, -8.33)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.82, 11.23, -8.31)
        source: "decals/_blood1.png"
    }

    ScriptedSequence {
        targetname: "alien_squid_walk1"
        target: "alien_squid_walk2"
        position: Qt.vector3d(-2.34, 10.42, -8.32)
        entity: "alien_squid"
        idle: "eat"
        moveTo: 4
        radius: 5.12
        angle: 45
    }

    Bullsquid {
        targetname: "alien_squid"
        position: Qt.vector3d(-1.82, 10.43, -7.7)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    HurtTrigger {
        body: map.model_109
        targetname: "electrode1_hurt"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "electrode1"
        target: "electrode1_hurt"
        position: Qt.vector3d(-10.97, -3.3, 9.61)
        delay: 12
    }

    HurtTrigger {
        body: map.model_110
        targetname: "electrode1_hurt2"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "electrode2"
        target: "electrode1_hurt2"
        position: Qt.vector3d(-7.04, -3.3, 9.68)
        delay: 12
    }

    OnceTrigger {
        body: map.model_111
        target: "alien_squid_walk1"
    }

    ScriptedSequence {
        targetname: "alien_squid_walk2"
        position: Qt.vector3d(-2.01, 10.42, -7.97)
        entity: "alien_squid"
        moveTo: 5
        radius: 5.12
        angle: 45
    }

    Zombie {
        position: Qt.vector3d(-8.47, -9.28, 2.14)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_112
    }

    Bullsquid {
        position: Qt.vector3d(-9.12, -18.56, 10.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(1.76, 10.76, 11)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_113
        nextMap: "c1a4b"
        landmark: "c1a4btoc"
    }

    Wall {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_120
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_122
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_123
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_124
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(0.66, 10.64, 10.64)
        message: "ambience/breather.wav"
        looped: true
        health: 1
    }

    Rotating {
        body: map.model_125
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.02, 11.73)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    Pendulum {
        body: map.model_126
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.32, 11.73)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 22
        spawnflags: 128
    }

    Pendulum {
        body: map.model_127
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.32, 12.03)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        speed: 50
        spawnflags: 128
    }

    Rotating {
        body: map.model_128
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.02, 12.03)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(0.74, 11.2, 11.72)
        message: "ambience/techamb2.wav"
        looped: true
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(0.76, 10.92, 10.44)
        message: "ambience/breather.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(0.84, 11.2, 5.04)
        message: "ambience/techamb2.wav"
        looped: true
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(0.86, 10.92, 3.76)
        message: "ambience/breather.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    Wall {
        body: map.model_129
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_130
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_132
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_134
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(0.66, 10.64, 3.88)
        message: "ambience/breather.wav"
        looped: true
        health: 1
    }

    Rotating {
        body: map.model_135
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.02, 4.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    Pendulum {
        body: map.model_136
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.32, 4.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 22
        spawnflags: 128
    }

    Pendulum {
        body: map.model_137
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.32, 5.27)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        speed: 50
        spawnflags: 128
    }

    Rotating {
        body: map.model_138
        targetname: "gen"
        position: Qt.vector3d(0.47, 11.02, 5.27)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.12, 11.84, -1.56)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(-2.14, 11.64, -1.56)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    Water {
        body: map.model_139
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        mins: Qt.vector3d(0.4, 10.4, 2)
        maxs: Qt.vector3d(2.6, 10.41, 5.83)
    }

    Shooter {
        targetname: "drip1"
        position: Qt.vector3d(1.51, 12.43, 5.48)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        variance: 0.15
        life: 1
        shot: Drip {
            source: "sprites/glow01.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 200
            rendercolor: "#0066cc"
        }
    }

    AutoTrigger {
        target: "drip_mm"
        position: Qt.vector3d(1.85, 12.32, 5.78)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "drip_mm"
        position: Qt.vector3d(1.23, 12.37, 5.66)
        targets: [{ name: "drip3", delay: 2 }, { name: "loop_drip_mm", delay: 2 }, { name: "drip2", delay: 1.5 }, { name: "drip1", delay: 0 }]
    }

    Shooter {
        targetname: "drip2"
        position: Qt.vector3d(1.52, 12.43, 4.8)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        variance: 0.15
        life: 1
        shot: Drip {
            source: "sprites/glow01.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 200
            rendercolor: "#0066cc"
        }
    }

    MultiManager {
        targetname: "loop_drip_mm"
        position: Qt.vector3d(1.23, 12.37, 5.42)
        targets: [{ name: "drip_mm", delay: 2 }]
    }

    Shooter {
        targetname: "drip3"
        position: Qt.vector3d(1.85, 12.43, 2.87)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        variance: 0.15
        life: 1
        shot: Drip {
            source: "sprites/glow01.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 200
            rendercolor: "#0066cc"
        }
    }

    HurtTrigger {
        body: map.model_140
        targetname: "electrified_water"
        dmg: 75
        damagetype: 256
        spawnflags: 2
    }

    Beam {
        targetname: "water_zap"
        position: Qt.vector3d(0.42, 10.72, 4.93)
        source: "sprites/laserbeam.png"
        lightningStart: "water_zap"
        lightningEnd: "water_zap_end"
        life: 0.5
        strikeTime: 0.5
        boltWidth: 5
        noiseAmplitude: 60
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0000ff"
        spawnflags: 32
    }

    MultiManager {
        targetname: "gen"
        position: Qt.vector3d(1.23, 10.61, 2.32)
        targets: [{ name: "water_zap", delay: 0 }, { name: "electrified_water", delay: 0 }]
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.36, 10.41, 5.18)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.35, 10.41, 4.82)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.12, 10.41, 5)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(0.8, 10.41, 4.34)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.03, 10.41, 4.16)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.04, 10.41, 4.52)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(0.65, 10.41, 5.2)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(0.88, 10.41, 5.02)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(0.89, 10.41, 5.38)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.43, 10.41, 4.31)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.66, 10.41, 4.13)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(1.67, 10.41, 4.49)
    }

    Beam {
        targetname: "water_zap"
        position: Qt.vector3d(0.42, 10.72, 4.93)
        source: "sprites/laserbeam.png"
        lightningStart: "water_zap"
        lightningEnd: "water_zap_end"
        life: 0.5
        strikeTime: 0.2
        boltWidth: 6
        noiseAmplitude: 60
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#9b9bff"
        spawnflags: 32
    }

    Pushable {
        body: map.model_141
        mins: Qt.vector3d(-0.2, -0.16, -0.2)
        maxs: Qt.vector3d(0.2, 0.16, 0.2)
    }

    Pushable {
        body: map.model_142
        mins: Qt.vector3d(-0.2, -0.16, -0.2)
        maxs: Qt.vector3d(0.2, 0.16, 0.2)
    }

    Pushable {
        body: map.model_143
        mins: Qt.vector3d(-0.2, -0.16, -0.2)
        maxs: Qt.vector3d(0.2, 0.16, 0.2)
    }

    Pushable {
        body: map.model_144
        mins: Qt.vector3d(-0.2, -0.16, -0.2)
        maxs: Qt.vector3d(0.2, 0.16, 0.2)
    }

    Pushable {
        body: map.model_145
        mins: Qt.vector3d(-0.2, -0.16, -0.2)
        maxs: Qt.vector3d(0.2, 0.16, 0.2)
    }

    Barnacle {
        position: Qt.vector3d(-0.84, 16.64, -3.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pendulum {
        body: map.model_146
        position: Qt.vector3d(-1.83, 16.61, -3.81)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 1
        speed: 2
        spawnflags: 65
    }

    Pendulum {
        body: map.model_147
        position: Qt.vector3d(-0.68, 16.61, -5.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 1
        speed: 2
        spawnflags: 129
    }

    Pendulum {
        body: map.model_148
        position: Qt.vector3d(-1.33, 16.61, -7.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 1
        speed: 2
        spawnflags: 65
    }

    Barnacle {
        position: Qt.vector3d(-2.66, 16.64, -4.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-1.62, 16.64, -5.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-0.78, 16.64, -7.14)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_149
        targetname: "elev_start_down"
        target: "lightele_startup_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.06
        wait: -1
        killtarget: "elev_start_down"
        spawnflags: 264
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.64, 10.71, -6.33)
        maxs: Qt.vector3d(2.7, 10.8, -6.27)
    }

    AmbientGeneric {
        position: Qt.vector3d(1.59, 12.2, 3.94)
        message: "ambience/drips.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.92, 13.86, -4.42)
        message: "ambience/wind1.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-9.25, -7.24, 9.1)
        message: "ambience/wind1.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    Scientist {
        targetname: "rocketcrawl_sci"
        position: Qt.vector3d(-9.64, -1.72, 9.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        position: Qt.vector3d(-9.29, -1.76, 9.69)
        entity: "rocketcrawl_sci"
        idle: "rocketcrawl"
        moveTo: 4
        angle: 90
    }

    ScriptedSentence {
        targetname: "rocket_sci_sentence"
        position: Qt.vector3d(-8.93, -1.38, 9.67)
        entity: "rocketcrawl_sci"
        sentence: "!SC_GENER"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 8
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_150
        target: "rocket_sci_sentence"
    }

    ScriptedSentence {
        targetname: "gen_sci_speak1"
        position: Qt.vector3d(-8.91, -1.38, 10.19)
        entity: "rocketcrawl_sci"
        sentence: "!SC_SCREAM7"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 0.6
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "gen_sci_speak2"
        position: Qt.vector3d(-8.92, -1.38, 10.62)
        entity: "rocketcrawl_sci"
        sentence: "!SC_SCREAM6"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 0.8
        spawnflags: 5
    }

    MultiManager {
        targetname: "gen"
        position: Qt.vector3d(-8.88, -1.48, 10.95)
        targets: [{ name: "gen_sci_speak2", delay: 1.2 }, { name: "gen_sci_speak1", delay: 0 }]
    }

    Spark {
        targetname: "water_zap"
        position: Qt.vector3d(0.52, 10.71, 4.92)
        spawnflags: 32
    }

    Trigger {
        body: map.model_151
    }

    MultiSource {
        targetname: "done_with_power_save_ms"
        position: Qt.vector3d(-9.12, -9.12, 2.24)
    }

    RelayTrigger {
        targetname: "gen"
        target: "done_with_power_save_ms"
        position: Qt.vector3d(-8.8, -9.12, 2.24)
    }

    Trigger {
        body: map.model_152
    }

    Wall {
        body: map.model_153
        targetname: "electrode2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "electrode2"
        position: Qt.vector3d(-7.65, -2.19, 9.07)
        style: 42
        spawnflags: 1
    }

    Light {
        targetname: "electrode2"
        position: Qt.vector3d(-7.65, -2.19, 9.17)
        style: 42
        spawnflags: 1
    }

    Light {
        targetname: "electrode1"
        position: Qt.vector3d(-10.91, -2.19, 9.17)
        style: 43
        spawnflags: 1
    }

    Light {
        targetname: "electrode1"
        position: Qt.vector3d(-10.91, -2.19, 9.07)
        style: 43
        spawnflags: 1
    }

    Wall {
        body: map.model_154
        targetname: "electrode1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_155
    }

    HealthCharger {
        body: map.model_156
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(1.17, 10.72, -2.48)
        maxs: Qt.vector3d(1.25, 11.2, -2.16)
    }
}
