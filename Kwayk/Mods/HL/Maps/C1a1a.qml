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
        value: Qt.resolvedUrl("../Assets/maps/c1a1a/maps/lightmap.png")
    }

    Assets.C1a1a_map {
        id: map
    }

    Assets.C1a1a_map_hull0 {
    }

    Assets.C1a1a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a1a/meshes/solid_0_hull0_mesh.mesh")
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.96, -1.6, 6.56)
        message: "ambience/computalk2.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.64, -2, 22.4)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "beep3"
        position: Qt.vector3d(-12.17, -1.97, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "beep2"
        position: Qt.vector3d(-12.17, -1.99, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "beep1"
        position: Qt.vector3d(-12.17, -2.01, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.36, -1.6, 6.32)
        message: "ambience/computalk1.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "beep5"
        position: Qt.vector3d(-12.17, -1.91, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "beep4"
        position: Qt.vector3d(-12.17, -1.94, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(8.4, -2.07, 25.92)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.8, -1.6, 4.24)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    Beam {
        targetname: "smoke"
        position: Qt.vector3d(-11.97, -1.86, 22.41)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s1b"
        lightningEnd: "s1a"
        life: 0
        strikeTime: 1
        boltWidth: 100
        noiseAmplitude: 2
        textureScroll: 5
        framestart: 0
        framerate: 0
        renderamt: 70
        radius: 2.56
        rendercolor: "#46463c"
        spawnflags: 2
    }

    Render {
        targetname: "renderstewon"
        target: "stew2"
        position: Qt.vector3d(-12.33, -2.29, 22.24)
        rendermode: 0
        renderamt: 255
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "renderstewoff"
        target: "stew"
        position: Qt.vector3d(-12.32, -2.29, 22.58)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Spark {
        position: Qt.vector3d(-2.36, -1.56, 3.28)
        maxDelay: 8
    }

    Spark {
        position: Qt.vector3d(-5.14, -2.44, 19.22)
        maxDelay: 4
    }

    Spark {
        position: Qt.vector3d(-3.04, -2.04, 19.24)
        maxDelay: 6
    }

    Spark {
        position: Qt.vector3d(-1.84, -1.84, 6.48)
        maxDelay: 4
    }

    Spark {
        position: Qt.vector3d(-5.68, -1.12, 5.92)
        maxDelay: 6
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-11.84, -2.44, 24.62)
        maxs: Qt.vector3d(-10.88, -1.8, 24.64)
    }

    Breakable {
        body: map.model_2
        targetname: "stewgibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-12.41, -2.4, 21.54)
        maxs: Qt.vector3d(-12.29, -2.33, 21.68)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-12.35, -2.5, 21.61)
        maxs: Qt.vector3d(-12.16, -2.26, 21.8)
    }

    Button {
        body: map.model_4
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
        mins: Qt.vector3d(8.39, -2.53, 26.26)
        maxs: Qt.vector3d(8.4, -2.22, 26.5)
    }

    Door {
        body: map.model_5
        targetname: "lk1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: 4
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(7.52, -2.88, 25.28)
        maxs: Qt.vector3d(8.2, -1.8, 25.36)
    }

    Door {
        body: map.model_6
        targetname: "lk1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: 4
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(6.84, -2.88, 25.28)
        maxs: Qt.vector3d(7.52, -1.8, 25.36)
    }

    Rotating {
        body: map.model_7
        targetname: "stew2"
        position: Qt.vector3d(-12.35, -2.5, 21.61)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 0
        spawnflags: 1
    }

    Rotating {
        body: map.model_8
        targetname: "stew"
        position: Qt.vector3d(-12.35, -2.5, 21.61)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 0
        spawnflags: 1
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_11
        targetname: "retinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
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
        targetname: "stew2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    InfoLandmark {
        targetname: "c1a1atof"
        position: Qt.vector3d(-3.18, -1.96, 13.67)
    }

    InfoLandmark {
        targetname: "c1a1"
        position: Qt.vector3d(7.52, -2.8, 24.6)
    }

    Player {
        id: player
        position: Qt.vector3d(7.52, -2.48, 25.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    InfoTarget {
        targetname: "s1b"
        position: Qt.vector3d(-12.35, -2.28, 21.61)
    }

    InfoTarget {
        targetname: "s1a"
        position: Qt.vector3d(-12.35, -2.45, 21.61)
    }

    InfoDecal {
        position: Qt.vector3d(-10.84, -2.86, 22.92)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.9, -1.26, 9.92)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.84, -1.58, 7.53)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6, -2.15, 4.19)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.73, -1.99, 5.89)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.68, -2.4, 8.38)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.08, -2, 4.23)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.68, -1.92, 5.78)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.6, -2.33, 5.88)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.52, -2.86, 22.48)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.52, -2.86, 22.12)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.6, -2.33, 6.69)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.84, -1.65, 6.56)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.98, -1.77, 4.24)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.71, -2.56, 24)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.6, 23.91)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.42, -2.86, 21.94)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.69, -2.86, 19.74)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.57, -2.86, 20.46)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.69, -2.86, 20.68)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.38, -2.86, 21.56)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.33, 23.83)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.57, -2.86, 19.38)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.75, -2.86, 20.86)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -2.86, 22.24)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.2, -2.86, 21.64)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.58, 23.93)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.76, -2.86, 23.56)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.61, -2.86, 19.8)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.42, -2.86, 21.72)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.05, -2.86, 20.26)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.26, -2.86, 21.28)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.61, -2.86, 23.16)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.92, -2.86, 23.68)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.08, -2.86, 23.6)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.93, -2.86, 23.16)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.05, -2.86, 23.12)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.04, -2.2, 19.32)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.35, -2.29, 28.24)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.06, -2.88, 29.05)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.26, -2.88, 28.74)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.49, -2.24, 26.79)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.35, -2.88, 29.45)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.88, -2.88, 29.19)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.64, -2.88, 29.24)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.64, -2.88, 29.56)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.11, -2.88, 29.47)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.79, -2.88, 29.32)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.95, -2.88, 29.47)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.2, -2.88, 29.24)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(3, -2.88, 29.27)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.91, -2.88, 29.3)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.26, -2.52, 21.73)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.37, -2.46, 21.49)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.44, -2.49, 21.72)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.91, -2.88, 29.2)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.83, -2.88, 29.48)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.52, -2.88, 29.11)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.63, -2.88, 29.55)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.59, -2.88, 29.35)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.35, -2.88, 29.24)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.44, -2.88, 29.15)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.79, -2.88, 29.07)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.11, -2.17, 26.88)
        source: "decals/_ding8.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.64, -2.36, 21.72)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.58, -2.42, 21.5)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.48, -2.51, 21.52)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.6, -2.51, 21.69)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.51, -2.51, 21.64)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.48, -2.51, 21.52)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.68, -2.33, 21.6)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.68, -2.46, 21.6)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-11.42, -2.36, 21.54)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.96, -2.29, 19.85)
        source: "decals/_bloodhand2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.49, -2.01, 26.39)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.39, -2.77, 28.09)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.01, -2.26, 30.16)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.05, -2.4, 3.67)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.89, -2.4, 3.79)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.63, -2.88, 24.08)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.76, -2.59, 24.07)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.85, -2.88, 23.36)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.03, -1.82, 10.12)
        source: "decals/_ding6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.6, -1.76, 12.04)
        source: "decals/_ding8.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.36, 24.52)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.79, -2.88, 23.95)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.59, 24)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.59, -2.88, 23.99)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.72, -2.88, 24.09)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.96, -1.58, 3.04)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -2.86, 23.2)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.01, -2.86, 23.28)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.85, -2.86, 23.68)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.77, -2.86, 23.6)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.3, -2.86, 21.42)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.34, -2.86, 21.82)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.35, -2.86, 20.44)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.85, -2.86, 20.04)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.68, -2.86, 22.88)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.37, 22.46)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.91, -2.57, 22.6)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.56, -1.76, 5.72)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.45, -2.05, 5.7)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.09, -1.89, 9.12)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.4, -1.8, 19.32)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.52, -2.86, 22.32)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.72, -2.33, 17)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.91, -0.9, 9.12)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.05, -2.4, 3.56)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.08, -1.54, 3.69)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.08, -1.58, 4.19)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.43, -2.06, 5.44)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.32, -1.28, 5.75)
        source: "decals/_dent4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -1.9, 17.97)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.68, -2.86, 22.68)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.65, -1.61, 5.81)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.43, -2.06, 5.81)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.35, -1.58, 3.2)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.44, -2.36, 5.09)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.68, -2.86, 23)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.49, -2.86, 22.72)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.35, -1.2, 9.92)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.97, -2.4, 3.65)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.21, 24.07)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.05, -2.86, 23.52)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.88, -2.42, 22.43)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.88, -2.53, 22.34)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.8, -2.71, 23.95)
        source: "decals/_blood2.png"
    }

    Headcrab {
        targetname: "headcrabbing"
        position: Qt.vector3d(0.05, -2.75, 24.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 16
    }

    ScientistDead {
        position: Qt.vector3d(2.71, -2.88, 29.31)
        eulerRotation: Qt.vector3d(0, 90, 0)
        pose: 1
        modelBody: 2
    }

    ScientistDead {
        position: Qt.vector3d(0.64, -2.88, 24)
        eulerRotation: Qt.vector3d(0, 90, 0)
        pose: 2
        modelBody: 2
    }

    Zombie {
        position: Qt.vector3d(-0.54, -2.88, 17.94)
        eulerRotation: Qt.vector3d(0, -123, 0)
    }

    Zombie {
        position: Qt.vector3d(-0.02, -2.88, 19.38)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    MultiManager {
        targetname: "denied_retinalmmx"
        position: Qt.vector3d(8.4, -2.08, 26.13)
        targets: [{ name: "retinal_scanner#1", delay: 3 }, { name: "retinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    MultiManager {
        targetname: "microwavepopmm1"
        position: Qt.vector3d(-11.97, -2.37, 21.47)
        targets: [{ name: "microwavespeak", delay: 1 }, { name: "beep5", delay: 0 }, { name: "smoke", delay: 1 }, { name: "stewgibs", delay: 1 }, { name: "renderstewon", delay: 1 }, { name: "renderstewoff", delay: 1 }, { name: "microwavegoop", delay: 1 }]
    }

    MultiSource {
        targetname: "beep5ms"
        target: "microwavepopmm1"
        position: Qt.vector3d(-12.33, -1.91, 21.34)
    }

    MultiSource {
        targetname: "beep2ms"
        target: "beep2"
        position: Qt.vector3d(-12.33, -1.99, 21.34)
    }

    MultiSource {
        targetname: "beep3ms"
        target: "beep3"
        position: Qt.vector3d(-12.33, -1.97, 21.34)
    }

    MultiSource {
        targetname: "beep4ms"
        target: "beep4"
        position: Qt.vector3d(-12.33, -1.94, 21.34)
    }

    MultiSource {
        targetname: "beep1ms"
        target: "beep1"
        position: Qt.vector3d(-12.33, -2.01, 21.34)
    }

    ScriptedSequence {
        position: Qt.vector3d(0.64, -2.86, 24.02)
        entity: "headcrabbing"
        idle: "headidle"
        moveTo: 4
        angle: 80
    }

    AutoTrigger {
        target: "microwavepopmm1"
        position: Qt.vector3d(-11.96, -2.56, 21.63)
        triggerstate: 1
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_15
        nextMap: "c1a1f"
        landmark: "c1a1atof"
    }

    ChangeLevelTrigger {
        body: map.model_16
        nextMap: "c1a1"
        landmark: "c1a1"
    }

    MultipleTrigger {
        body: map.model_17
        target: "lk1"
        wait: 4
    }

    MultipleTrigger {
        body: map.model_18
        target: "lk1"
        wait: 4
    }

    OnceTrigger {
        body: map.model_19
        target: "machine1"
    }

    Door {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 4
        stopsnd: 5
        mins: Qt.vector3d(-12, -2.92, 26.28)
        maxs: Qt.vector3d(-11.36, -1.76, 26.36)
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

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-12.21, -2.22, 30.53)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.84, -2.52, 31.4)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.72, -2.58, 31.8)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.95, -2.52, 31.72)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.03, -2.56, 31.72)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.61, -2.58, 31.66)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.84, -2.52, 32.16)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.55, -1.8, 27.94)
        source: "decals/_blood5.png"
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(-15.7, -2.48, 36.04)
        maxs: Qt.vector3d(-15.52, -2.24, 36.32)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-16.66, -2.52, 30.36)
        maxs: Qt.vector3d(-15.7, -1.88, 30.38)
    }

    MultipleTrigger {
        body: map.model_29
        target: "rr1"
        wait: 4
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 100
    }

    Door {
        body: map.model_32
        targetname: "stall2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 0
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(-16.98, -2.72, 33.57)
        maxs: Qt.vector3d(-16.94, -1.92, 34.23)
    }

    HealthCharger {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-15.6, -2.56, 33.56)
        maxs: Qt.vector3d(-15.52, -2.08, 33.88)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_35
        targetname: "stall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 0
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(-16.98, -2.72, 32.73)
        maxs: Qt.vector3d(-16.94, -1.92, 33.39)
    }

    Wall {
        body: map.model_36
        targetname: "step"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_38
        targetname: "freeman_locker"
        position: Qt.vector3d(-14.45, -2.28, 32.78)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 150
        wait: -1
        movesnd: 10
        unlockedSound: 13
        spawnflags: 24
    }

    Battery {
        position: Qt.vector3d(-14.74, -2.5, 33.2)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-13, -2.88, 28.58)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.38, -2.88, 29.14)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.26, -2.88, 29.05)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.3, -2.88, 29.49)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.21, -2.88, 29.29)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.21, -2.88, 28.58)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.89, -2.88, 28.29)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.1, -2.88, 28.34)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.98, -2.88, 28.82)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.9, -2.88, 29.3)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.13, -2.88, 29.14)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.34, -2.88, 29.41)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.98, -2.88, 28.98)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.18, -2.88, 28.93)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.21, -2.88, 28.73)
        source: "decals/_blood3.png"
    }

    ScientistDead {
        position: Qt.vector3d(-13.14, -2.88, 29.22)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 1
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(-12.97, -2.88, 28.1)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.15, -2.88, 28.02)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.25, -2.88, 28.02)
        source: "decals/_blood6.png"
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-14.86, -2.16, 35.32)
        maxs: Qt.vector3d(-14.74, -2.05, 35.44)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-14.84, -2.16, 35.45)
        maxs: Qt.vector3d(-14.72, -2.05, 35.57)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-14.87, -2.16, 35.52)
        maxs: Qt.vector3d(-14.74, -1.94, 35.69)
    }

    Battery {
        position: Qt.vector3d(-14.74, -2.5, 33.2)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pendulum {
        body: map.model_46
        position: Qt.vector3d(-11.04, -2.28, 30.09)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 30
        speed: 15
        spawnflags: 1
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(-10.67, -2.47, 30.47)
    }

    GlockclipItem {
        position: Qt.vector3d(-10.48, -2.47, 30.47)
        eulerRotation: Qt.vector3d(0, 117, 0)
    }

    Breakable {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-11.24, -2, 36.28)
        maxs: Qt.vector3d(-10.52, -1.84, 36.45)
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 32
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-8.68, -2, 36.28)
        maxs: Qt.vector3d(-7.96, -1.84, 36.45)
    }

    Button {
        body: map.model_51
        targetname: "hevmaster1"
        target: "redspot"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-9.68, -1.88, 36.4)
        maxs: Qt.vector3d(-9.52, -1.85, 36.56)
    }

    Door {
        body: map.model_52
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 4
        stopsnd: 5
        lockedSound: 10
        mins: Qt.vector3d(-3.65, -2.46, 9.32)
        maxs: Qt.vector3d(-2.75, -1.22, 9.4)
    }

    Button {
        body: map.model_53
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.52, -2.26, 23.88)
        maxs: Qt.vector3d(-12.48, -2.18, 24)
    }

    Button {
        body: map.model_54
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.52, -2.34, 23.88)
        maxs: Qt.vector3d(-12.48, -2.26, 24)
    }

    Button {
        body: map.model_55
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.52, -2.41, 23.88)
        maxs: Qt.vector3d(-12.48, -2.34, 24)
    }

    Button {
        body: map.model_56
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.52, -2.5, 23.88)
        maxs: Qt.vector3d(-12.48, -2.41, 24)
    }

    Button {
        body: map.model_57
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.52, -2.58, 23.88)
        maxs: Qt.vector3d(-12.48, -2.5, 24)
    }

    Breakable {
        body: map.model_58
        target: "busted_soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-12.52, -2.7, 24)
        maxs: Qt.vector3d(-12.48, -1.88, 24.48)
    }

    Beverage {
        targetname: "soda_spawner_1"
        position: Qt.vector3d(-12.57, -2.39, 24.17)
        skin: 6
        movedir: Qt.vector3d(1, 0, 0)
        spillSounds: 2
    }

    RelayTrigger {
        targetname: "busted_soda_spawner_1"
        target: "soda_spawner_1"
        position: Qt.vector3d(-12.76, -2.17, 24.17)
    }

    Beverage {
        targetname: "soda"
        position: Qt.vector3d(-12.56, -2.39, 23.4)
    }

    Breakable {
        body: map.model_59
        target: "soda_frame_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-12.51, -2.84, 23.08)
        maxs: Qt.vector3d(-12.48, -1.89, 23.7)
    }

    RotatingDoor {
        body: map.model_60
        targetname: "soda_frame_1"
        position: Qt.vector3d(-12.49, -2.86, 23.39)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 200
        wait: -1
        spawnflags: 88
    }

    Button {
        body: map.model_61
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.26, 23.11)
        maxs: Qt.vector3d(-12.48, -2.18, 23.23)
    }

    Button {
        body: map.model_62
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.34, 23.11)
        maxs: Qt.vector3d(-12.48, -2.26, 23.23)
    }

    Button {
        body: map.model_63
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.41, 23.11)
        maxs: Qt.vector3d(-12.48, -2.34, 23.23)
    }

    Button {
        body: map.model_64
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.5, 23.11)
        maxs: Qt.vector3d(-12.48, -2.41, 23.23)
    }

    Button {
        body: map.model_65
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.58, 23.11)
        maxs: Qt.vector3d(-12.48, -2.5, 23.23)
    }

    Beverage {
        targetname: "soda_spawner_2"
        position: Qt.vector3d(-12.56, -2.39, 23.4)
        skin: 6
    }

    RelayTrigger {
        targetname: "soda_frame_1"
        position: Qt.vector3d(-12.75, -2.17, 23.41)
        killtarget: "soda_spawner_2"
    }

    Spark {
        targetname: "soda_frame_1"
        position: Qt.vector3d(-12.5, -2.14, 23.15)
        spawnflags: 32
    }

    OnceTrigger {
        body: map.model_66
        target: "freeman_locker"
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
