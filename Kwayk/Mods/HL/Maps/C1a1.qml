import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Unforeseen Consequences"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a1/maps/lightmap.png")
    }

    Assets.C1a1_map {
        id: map
    }

    Assets.C1a1_map_hull0 {
    }

    Assets.C1a1_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a1/meshes/solid_0_hull0_mesh.mesh")
    }

    InfoLandmark {
        targetname: "c1a1"
        position: Qt.vector3d(-21.12, 7.36, -0.84)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 36
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 36
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 36
        rendermode: 2
        renderamt: 96
        rendercolor: "#78783c"
    }

    ChangeLevelTrigger {
        body: map.model_4
        nextMap: "c1a1a"
        landmark: "c1a1"
    }

    Button {
        body: map.model_5
        target: "dethvmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0
        wait: -1
        sounds: 3
        spawnflags: 65
        mins: Qt.vector3d(-22.02, -1.1, -9.38)
        maxs: Qt.vector3d(-21.94, -0.94, -9.36)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 36
        rendermode: 2
        renderamt: 96
        rendercolor: "#78783c"
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.96, -1, -11.84)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-21.12, 0.08, -9.76)
        radius: 2.5
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-19.64, -0.08, -17.08)
        radius: 2.5
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-18.48, -0.08, -17.08)
        radius: 2.5
        roomtype: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-21.12, -1, -15.2)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-21.12, 0.08, -8.72)
        radius: 2.5
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-21.12, 8.72, -8.72)
        radius: 2.5
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-21.12, 8.56, -9.84)
        radius: 2.5
        roomtype: 1
    }

    Rotating {
        body: map.model_10
        position: Qt.vector3d(-14.68, 0.51, -13.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        volume: 0
        spawnflags: 1
    }

    Rotating {
        body: map.model_11
        position: Qt.vector3d(-14.68, 0.51, -5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        volume: 0
        spawnflags: 3
    }

    PathCorner {
        targetname: "deth2"
        target: "deth3"
        position: Qt.vector3d(-21.12, 6.4, -7.28)
        speed: 6
    }

    PathCorner {
        targetname: "deth3"
        target: "deth4"
        position: Qt.vector3d(-21.12, -8.9, -7.28)
        wait: -1
        message: "vatup"
    }

    Train {
        body: map.model_12
        targetname: "dethv"
        target: "deth2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 8000
        mins: Qt.vector3d(-22, -1.32, -8.32)
        maxs: Qt.vector3d(-20.24, 1.06, -6.4)
    }

    Light {
        targetname: "xve"
        position: Qt.vector3d(-21.48, -8.24, -7.56)
        style: 32
    }

    Light {
        targetname: "xve"
        position: Qt.vector3d(-20.88, -8.24, -7.6)
        style: 32
    }

    Light {
        targetname: "xve"
        position: Qt.vector3d(-21.56, -8.24, -6.92)
        style: 32
    }

    Light {
        targetname: "xve"
        position: Qt.vector3d(-20.8, -8.24, -6.96)
        style: 32
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-13.12, -0.54, -8.88)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.2, -0.79, -10.56)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.76, -1.19, -13.64)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.1, -1.06, -11.4)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.04, -1.17, -7.18)
        source: "decals/_dent6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.11, -1.23, -6.34)
        source: "decals/_dent6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.96, -1.44, -6.13)
        source: "decals/_dent6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.4, -1.35, -8.4)
        source: "decals/_dent6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.45, -1.44, -11.37)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.76, -1.44, -5.44)
        source: "decals/_crack3.png"
    }

    BarneyDead {
        position: Qt.vector3d(-15.08, -1.44, -9.24)
        eulerRotation: Qt.vector3d(0, -43, 0)
        pose: 1
    }

    InfoDecal {
        position: Qt.vector3d(-17.12, 7.95, -8.33)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.2, 7.94, -8.69)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.2, 8.07, -7.53)
        source: "decals/_ding8.png"
    }

    InfoDecal {
        position: Qt.vector3d(-25.12, 7.99, -8.5)
        source: "decals/_ding3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-24.6, 7.82, -4.19)
        source: "decals/_ding5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.2, 8.13, -6.19)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.12, 8.04, -6.03)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.04, 7.99, -6.25)
        source: "decals/_ding2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.05, -1.44, -9.17)
        source: "decals/_bigblood1.png"
    }

    Spark {
        position: Qt.vector3d(-13.96, -1.08, -7.04)
        maxDelay: 6
    }

    Spark {
        position: Qt.vector3d(-13.56, -1.04, -12.64)
        maxDelay: 4
    }

    Spark {
        position: Qt.vector3d(-13.56, -0.52, -11.04)
        maxDelay: 7
    }

    InfoDecal {
        position: Qt.vector3d(-20.68, -8.72, -7.95)
        source: "decals/_scorch2.png"
    }

    Breakable {
        body: map.model_14
        targetname: "vatup"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-21.44, -7.52, -7.68)
        maxs: Qt.vector3d(-20.8, -6.88, -7.04)
    }

    InfoDecal {
        position: Qt.vector3d(-14.17, -0.91, -6.87)
        source: "decals/_dent6.png"
    }

    Door {
        body: map.model_15
        targetname: "vatup"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 5
        lip: 0.96
        wait: -1
        dmg: 1000
        mins: Qt.vector3d(-22.8, -10.3, -8.88)
        maxs: Qt.vector3d(-19.45, -8.2, -5.68)
    }

    Spark {
        position: Qt.vector3d(-20.84, 0.56, -16.2)
        maxDelay: 5
    }

    Battery {
        position: Qt.vector3d(-21.96, -8.16, -6)
    }

    InfoDecal {
        position: Qt.vector3d(-22.38, 7.75, -10.15)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.75, 7.97, -10)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.11, 7.64, -9.8)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-25.12, 8.17, -7.31)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.77, 7.28, -8.53)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-24.33, 7.28, -7.3)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.73, 7.28, -5.31)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.47, 8.14, -10.02)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.24, 7.76, -9.76)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.81, 8.21, -3.97)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.4, 8.13, -4.72)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.36, 7.28, -3.96)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.88, 7.99, -3.48)
        source: "decals/_ding2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.96, 7.28, -1.2)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.32, 7.28, -0.52)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.08, 7.34, -1.8)
        source: "decals/_bigblood1.png"
    }

    BarneyDead {
        position: Qt.vector3d(-21.14, 7.36, -1.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 1
    }

    InfoDecal {
        position: Qt.vector3d(-20.91, 7.26, -1.6)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.31, 7.34, -1.6)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.09, 7.48, -1.6)
        source: "decals/_blood2.png"
    }

    AmbientGeneric {
        position: Qt.vector3d(-15.44, -0.16, -5.6)
        message: "ambience/bigwarning.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    ChangeLevelTrigger {
        body: map.model_16
        nextMap: "c1a0c"
        landmark: "c1a0catoc1a1"
    }

    InfoLandmark {
        targetname: "c1a0catoc1a1"
        position: Qt.vector3d(-6.22, -0.16, -11.72)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        mins: Qt.vector3d(-10.64, 1.2, -1.36)
        maxs: Qt.vector3d(-9.68, 1.68, -1.05)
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

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Spark {
        position: Qt.vector3d(-8.22, -0.92, -6.19)
        maxDelay: 5
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 150
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.24, -0.88, -3.96)
        message: "ambience/dronemachine3.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-11.72, 0.16, -1.76)
        radius: 2.5
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(-10.8, 0.24, -1.76)
        radius: 2.5
        roomtype: 9
    }

    EnvSound {
        position: Qt.vector3d(-9.76, -0.08, -7)
        radius: 2.5
        roomtype: 9
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Friction {
        body: map.model_31
        modifier: 15
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-9.72, -1.44, -5.76)
        maxs: Qt.vector3d(-7.2, -1.43, -3.32)
    }

    Friction {
        body: map.model_32
        modifier: 15
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-10.96, -1.44, -7.2)
        maxs: Qt.vector3d(-9, -1.43, -0.76)
    }

    InfoDecal {
        position: Qt.vector3d(-7.24, -0.87, -5.4)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.21, -0.91, -6.32)
        source: "decals/_dent1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.24, -1.08, -4.58)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.72, 1.24, -0.77)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.44, -1.28, -4.95)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.96, -0.84, -4.84)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.86, 0.72, -0.28)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.96, -0.66, -6.47)
        source: "decals/_ding8.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.2, -0.42, -4.52)
        source: "decals/_ding8.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.78, 0.98, -0.28)
        source: "decals/_ding7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.64, -1.28, -5.15)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.52, -1.28, -3.8)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.61, -1.28, -3.72)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.4, -1.28, -3.07)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.48, -1.28, -3.23)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.72, -1.28, -3.91)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.57, -1.28, -5.03)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.2, -0.86, -3.36)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.12, -1.02, -3.67)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.31, -1.28, -3.23)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.23, -1.28, -3.07)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.8, -1.28, -6.56)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.44, -1.28, -6.4)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.48, -1.28, -5.76)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.64, -1.28, -6.72)
        source: "decals/_blood4.png"
    }

    MultipleTrigger {
        body: map.model_33
        target: "labs1"
        wait: 4
    }

    MultipleTrigger {
        body: map.model_34
        target: "labs1"
        wait: 4
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rotating {
        body: map.model_37
        position: Qt.vector3d(-19.76, -1.16, -15.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1000
        fanfriction: 20
        volume: 10
        spawnflags: 9
    }

    InfoTarget {
        targetname: "gen_zap1a"
        position: Qt.vector3d(-20.26, -1.13, -15.6)
    }

    InfoTarget {
        targetname: "gen_zap1b"
        position: Qt.vector3d(-20.26, -1, -15.41)
    }

    Beam {
        position: Qt.vector3d(-20.25, -0.87, -15.13)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap1a"
        lightningEnd: "gen_zap1b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#1c13c4"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-20.25, -0.53, -15.13)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap1a"
        lightningEnd: "gen_zap1b"
        life: 0.7
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#8000ff"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-20.25, -0.19, -15.13)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap1a"
        lightningEnd: "gen_zap1b"
        life: 0.3
        strikeTime: 1
        boltWidth: 3
        noiseAmplitude: 90
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#d3a8ff"
        spawnflags: 37
    }

    InfoTarget {
        targetname: "gen_zap2b"
        position: Qt.vector3d(-19.68, -1.04, -15.41)
    }

    InfoTarget {
        targetname: "gen_zap2a"
        position: Qt.vector3d(-19.68, -1.16, -15.6)
    }

    Beam {
        position: Qt.vector3d(-19.87, -0.87, -15.1)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap2a"
        lightningEnd: "gen_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#1c13c4"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.87, -0.53, -15.1)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap2a"
        lightningEnd: "gen_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#8000ff"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.87, -0.19, -15.1)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap2a"
        lightningEnd: "gen_zap2b"
        life: 0.3
        strikeTime: 1
        boltWidth: 3
        noiseAmplitude: 90
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#d3a8ff"
        spawnflags: 37
    }

    Beam {
        position: Qt.vector3d(-19.52, -0.87, -15.09)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap3a"
        lightningEnd: "gen_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#400080"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.52, -0.53, -15.09)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap3a"
        lightningEnd: "gen_zap3b"
        life: 0.7
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#8000ff"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.52, -0.19, -15.09)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap3a"
        lightningEnd: "gen_zap3b"
        life: 0.3
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 90
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 37
    }

    InfoTarget {
        targetname: "gen_zap3b"
        position: Qt.vector3d(-19.83, -1.03, -15.79)
    }

    InfoTarget {
        targetname: "gen_zap3a"
        position: Qt.vector3d(-20.01, -1.15, -15.6)
    }

    Light {
        targetname: "gen_lights1"
        position: Qt.vector3d(-20.36, -1.23, -15.6)
        style: 33
        pattern: "amammamaamamama"
        spawnflags: 1
    }

    AutoTrigger {
        target: "gen_lightsmm"
        position: Qt.vector3d(-20.17, -1.26, -16.06)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "gen_lightsmm"
        position: Qt.vector3d(-19.93, -1.26, -16.08)
        targets: [{ name: "gen_lightsmm2", delay: 2 }, { name: "gen_lights1", delay: 0 }]
    }

    MultiManager {
        targetname: "gen_lightsmm2"
        position: Qt.vector3d(-19.75, -1.26, -16.11)
        targets: [{ name: "gen_lightsmm2", delay: 0 }]
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.37, -1.05, -15.6)
        message: "ambience/dronemachine2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    Spark {
        position: Qt.vector3d(-20.26, -1.01, -15.41)
        maxDelay: 2
        spawnflags: 64
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pendulum {
        body: map.model_40
        targetname: "control_door_shatter"
        position: Qt.vector3d(-4.87, -0.39, -14.06)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 1
        speed: 2
    }

    Pendulum {
        body: map.model_41
        targetname: "control_door_shatter"
        position: Qt.vector3d(-4.86, -0.98, -14.03)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 1
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-4.8, -0.81, -14.13)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.21, -1.05, -14.01)
        source: "decals/_scorch1.png"
    }

    RotatingDoor {
        body: map.model_42
        targetname: "crab_pipe"
        position: Qt.vector3d(-9.92, 1.23, -1.39)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 10
        speed: 200
        wait: -1
        spawnflags: 144
    }

    OnceTrigger {
        body: map.model_43
        target: "crab_pipemm"
    }

    MultiManager {
        targetname: "crab_pipemm"
        position: Qt.vector3d(-10.36, 0.94, -4.56)
        targets: [{ name: "teleport_mm1", delay: 0 }, { name: "crab_pipe_boom", delay: 1.5 }, { name: "crab_pipe", delay: 1.5 }]
    }

    Explosion {
        targetname: "crab_pipe_boom"
        position: Qt.vector3d(-9.9, 1.13, -4.3)
        magnitude: 150
        spawnflags: 1
    }

    Shake {
        targetname: "crab_pipe_boom"
        position: Qt.vector3d(-9.9, 1.07, -4.8)
        amplitude: 8
        frequency: 100
        duration: 1.5
        radius: 10
    }

    Breakable {
        body: map.model_44
        targetname: "crab_pipe_boom"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.64, 1.11, -4.7)
        maxs: Qt.vector3d(-9.68, 1.19, -4.35)
    }

    Laser {
        position: Qt.vector3d(-16.12, -0.56, -5.39)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/glow01.png"
        endFrames: 1
        laserTarget: "1_beam_target"
        damage: 5000
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#ec280d"
        spawnflags: 97
    }

    OnceTrigger {
        body: map.model_45
        target: "1_beam_target"
    }

    PathCorner {
        targetname: "beam_train_1"
        target: "beam_train_2"
        position: Qt.vector3d(-13.05, -0.87, -4.75)
    }

    PathCorner {
        targetname: "beam_train_2"
        target: "beam_train_1"
        position: Qt.vector3d(-13.05, -0.88, -11.44)
    }

    Train {
        body: map.model_46
        targetname: "1_beam_target"
        target: "beam_train_1"
        position: Qt.vector3d(-13.09, -0.86, -4.78)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        mins: Qt.vector3d(0.01, -0.06, -0.06)
        maxs: Qt.vector3d(0.05, 0.06, 0.06)
    }

    Breakable {
        body: map.model_47
        target: "cpu_fry2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-14.48, -0.83, -7.42)
        maxs: Qt.vector3d(-13.39, -0.71, -6.88)
    }

    Breakable {
        body: map.model_48
        target: "cpu_fry1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-14.57, -0.85, -7.62)
        maxs: Qt.vector3d(-13.4, -0.71, -6.92)
    }

    Breakable {
        body: map.model_49
        target: "cpu_fry3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 2
        mins: Qt.vector3d(-14.62, -0.86, -7.7)
        maxs: Qt.vector3d(-13.51, -0.71, -7)
    }

    Spark {
        targetname: "cpu_fry1"
        position: Qt.vector3d(-14.18, -0.85, -7.13)
    }

    Spark {
        targetname: "cpu_fry1"
        position: Qt.vector3d(-13.77, -0.85, -7.38)
        maxDelay: 2
    }

    Explosion {
        targetname: "cpu_fry2"
        position: Qt.vector3d(-14.25, -0.84, -7.18)
        magnitude: 100
        spawnflags: 1
    }

    Explosion {
        targetname: "cpu_fry3"
        position: Qt.vector3d(-13.68, -0.84, -7.39)
        magnitude: 100
        spawnflags: 1
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-13.36, -0.88, -11.1)
        maxs: Qt.vector3d(-13.12, -0.82, -10.64)
    }

    Spark {
        targetname: "2_cpu_fry1"
        position: Qt.vector3d(-13.23, -0.86, -10.87)
        spawnflags: 32
    }

    Breakable {
        body: map.model_51
        target: "2_cpu_fry1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-13.52, -0.88, -11.45)
        maxs: Qt.vector3d(-13.12, -0.82, -10.64)
    }

    Explosion {
        targetname: "2_cpu_fry1"
        position: Qt.vector3d(-13.22, -0.87, -11.03)
        magnitude: 100
        spawnflags: 1
    }

    Light {
        targetname: "2_cpu_fry1"
        position: Qt.vector3d(-13.25, -0.85, -11)
        style: 34
        pattern: "mmaamammmammmama"
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_52
        target: "2_beam_emitter_pipe"
    }

    AmbientGeneric {
        position: Qt.vector3d(-15.52, -0.16, -13.04)
        message: "ambience/bigwarning.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    Laser {
        targetname: "2_beam_emitter"
        position: Qt.vector3d(-16.21, -1.08, -11.6)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/glow01.png"
        endFrames: 1
        laserTarget: "beam_train1"
        damage: 5000
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#ec280d"
        spawnflags: 96
    }

    RotatingDoor {
        body: map.model_53
        targetname: "2_beam_emitter_pipe"
        target: "2_beam_emitter"
        position: Qt.vector3d(-16.2, -0.8, -10.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 10
        speed: 200
        wait: -1
        spawnflags: 144
    }

    Explosion {
        targetname: "2_beam_emitter_pipe"
        position: Qt.vector3d(-16.15, -0.98, -10.93)
        magnitude: 150
        spawnflags: 1
    }

    Shake {
        targetname: "2_beam_emitter_pipe"
        position: Qt.vector3d(-15.82, -0.87, -11.1)
        amplitude: 8
        frequency: 40
        duration: 2
        radius: 5
    }

    Breakable {
        body: map.model_54
        targetname: "2_beam_emitter_pipe"
        target: "beam_train1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-16.24, -1.29, -11.66)
        maxs: Qt.vector3d(-16.17, -1.2, -10.88)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-15.45, -1.2, -14.17)
        maxs: Qt.vector3d(-14.69, -1.04, -12.96)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        mins: Qt.vector3d(-15.45, -1.08, -14.17)
        maxs: Qt.vector3d(-14.69, -0.95, -12.96)
    }

    Breakable {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-15.45, -0.95, -14.17)
        maxs: Qt.vector3d(-14.69, -0.83, -12.96)
    }

    Breakable {
        body: map.model_58
        target: "cpu_smoke"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-15.45, -0.83, -14.17)
        maxs: Qt.vector3d(-14.69, -0.71, -12.96)
    }

    Beam {
        targetname: "cpu_smoke"
        position: Qt.vector3d(-14.36, -0.86, -13.81)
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
        spawnflags: 130
    }

    InfoTarget {
        targetname: "s1b"
        position: Qt.vector3d(-14.77, -0.24, -14.04)
    }

    InfoTarget {
        targetname: "s1a"
        position: Qt.vector3d(-14.77, -1.13, -14.04)
    }

    InfoTarget {
        targetname: "s1b2"
        position: Qt.vector3d(-15.31, -0.42, -13.18)
    }

    InfoTarget {
        targetname: "s1a2"
        position: Qt.vector3d(-15.31, -1.12, -13.18)
    }

    Beam {
        targetname: "cpu_smoke"
        position: Qt.vector3d(-14.82, -0.86, -12.85)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s1b2"
        lightningEnd: "s1a2"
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
        spawnflags: 130
    }

    Spark {
        targetname: "cpu_smoke"
        position: Qt.vector3d(-15.3, -1.14, -13.17)
        spawnflags: 32
    }

    Spark {
        targetname: "cpu_smoke"
        position: Qt.vector3d(-14.76, -1.15, -14.04)
        spawnflags: 32
    }

    PathCorner {
        targetname: "3_beam_train_1"
        target: "3_beam_train_2"
        position: Qt.vector3d(-13.29, -1.08, -16.52)
    }

    PathCorner {
        targetname: "3_beam_train_2"
        target: "3_beam_train_3"
        position: Qt.vector3d(-13.29, 0.33, -16.52)
    }

    Train {
        body: map.model_59
        targetname: "beam_train1"
        target: "3_beam_train_1"
        position: Qt.vector3d(-13.32, -1.07, -16.53)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        mins: Qt.vector3d(0.01, -0.06, -0.06)
        maxs: Qt.vector3d(0.05, 0.06, 0.06)
    }

    PathCorner {
        targetname: "3_beam_train_3"
        target: "3_beam_train_4"
        position: Qt.vector3d(-14, 0.33, -17.66)
    }

    PathCorner {
        targetname: "3_beam_train_4a"
        target: "3_beam_train_5"
        position: Qt.vector3d(-15.32, -1.57, -18.53)
        message: "cut"
    }

    PathCorner {
        targetname: "3_beam_train_5"
        target: "3_beam_train_6"
        position: Qt.vector3d(-15.32, -1.57, -16.86)
    }

    PathCorner {
        targetname: "3_beam_train_6"
        target: "3_beam_train_7"
        position: Qt.vector3d(-13.16, -1.51, -15.75)
    }

    PathCorner {
        targetname: "3_beam_train_7"
        target: "3_beam_train_1"
        position: Qt.vector3d(-13.12, -0.37, -15.52)
    }

    Breakable {
        body: map.model_60
        target: "cpu_smoke_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 2
        mins: Qt.vector3d(-15.58, -0.8, -13.17)
        maxs: Qt.vector3d(-15.53, -0.71, -13.05)
    }

    Breakable {
        body: map.model_61
        target: "cpu_boom_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-15.37, -1.21, -14.1)
        maxs: Qt.vector3d(-14.64, -0.71, -12.88)
    }

    Breakable {
        body: map.model_62
        target: "cpu_boom_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-15.58, -1.25, -14.26)
        maxs: Qt.vector3d(-14.75, -0.71, -13.05)
    }

    Spark {
        targetname: "cpu_smoke_2"
        position: Qt.vector3d(-15.55, -0.76, -13.1)
        spawnflags: 32
    }

    Explosion {
        targetname: "cpu_boom_2"
        position: Qt.vector3d(-15.56, -1.02, -13.05)
        magnitude: 100
        spawnflags: 1
    }

    Explosion {
        targetname: "cpu_boom_3"
        position: Qt.vector3d(-15.13, -1.02, -13.07)
        magnitude: 100
        spawnflags: 1
    }

    PathCorner {
        targetname: "3_beam_train_4"
        target: "3_beam_train_4a"
        position: Qt.vector3d(-15.36, 0.33, -18.52)
    }

    Breakable {
        body: map.model_63
        target: "cpu_boom_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-16.22, -1.17, -12.92)
        maxs: Qt.vector3d(-16.16, -1.05, -12)
    }

    Breakable {
        body: map.model_64
        target: "cpu_boom_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-16.22, -1.05, -12.92)
        maxs: Qt.vector3d(-16.16, -0.99, -12)
    }

    Breakable {
        body: map.model_65
        target: "cpu_boom_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 6
        mins: Qt.vector3d(-16.22, -0.99, -12.92)
        maxs: Qt.vector3d(-16.16, -0.91, -12)
    }

    Breakable {
        body: map.model_66
        target: "cut"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-15.72, -1.31, -16.36)
        maxs: Qt.vector3d(-15.42, -1.28, -16.27)
    }

    ScriptedSequence {
        targetname: "cut"
        position: Qt.vector3d(-15.58, -1.44, -16.32)
        entity: "b2"
        play: "laser_top"
        idle: "laseridle"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 8
    }

    ScriptedSequence {
        targetname: "cut"
        position: Qt.vector3d(-15.58, -1.44, -16.32)
        entity: "b1"
        play: "laser_bottom"
        idle: "laseridle"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 8
    }

    GibShooter {
        targetname: "cut"
        position: Qt.vector3d(-15.57, -1.16, -16.31)
        movedir: Qt.vector3d(0, 1, 0)
        count: 2
        speed: 0.3
        variance: 0.45
    }

    InfoDecal {
        targetname: "cut"
        position: Qt.vector3d(-15.57, -1.44, -16.31)
        source: "decals/_bigblood1.png"
    }

    GibShooter {
        targetname: "cut"
        position: Qt.vector3d(-15.57, -1.1, -16.31)
        movedir: Qt.vector3d(0, 1, 0)
        count: 1
        speed: 1
        variance: 0.15
    }

    GibShooter {
        targetname: "cut"
        position: Qt.vector3d(-15.58, -1.28, -16.32)
        movedir: Qt.vector3d(0, 0, -1)
        count: 6
        speed: 2
        variance: 0.3
    }

    GenericBarney {
        targetname: "b1"
        position: Qt.vector3d(-17.31, -1.44, -16.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    GenericBarney {
        targetname: "b2"
        position: Qt.vector3d(-17.31, -1.44, -17.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    CrowbarItem {
        position: Qt.vector3d(-18.47, -1.29, -17.45)
        eulerRotation: Qt.vector3d(0, 51, 0)
    }

    Breakable {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-19.1, -1.32, -17)
        maxs: Qt.vector3d(-19.02, -0.77, -16.48)
    }

    Breakable {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-19.1, -1.32, -17.68)
        maxs: Qt.vector3d(-19.02, -0.77, -17.16)
    }

    Breakable {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-19.1, -0.77, -17.68)
        maxs: Qt.vector3d(-19.02, -0.28, -17.16)
    }

    Breakable {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-19.1, -0.77, -17)
        maxs: Qt.vector3d(-19.02, -0.28, -16.48)
    }

    Breakable {
        body: map.model_71
        target: "dethvmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.72, -1.36, -9.3)
        maxs: Qt.vector3d(-21.2, -0.86, -9.26)
    }

    Breakable {
        body: map.model_72
        target: "dethvmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.04, -1.36, -9.3)
        maxs: Qt.vector3d(-20.52, -0.86, -9.26)
    }

    Breakable {
        body: map.model_73
        target: "dethvmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.04, -0.86, -9.3)
        maxs: Qt.vector3d(-20.52, -0.36, -9.26)
    }

    Breakable {
        body: map.model_74
        target: "dethvmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.72, -0.86, -9.3)
        maxs: Qt.vector3d(-21.2, -0.36, -9.26)
    }

    Scientist {
        position: Qt.vector3d(-21.52, 5.74, -7.14)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Scientist {
        position: Qt.vector3d(-20.68, 5.74, -7.04)
        eulerRotation: Qt.vector3d(0, 34, 0)
        modelBody: 2
    }

    Scientist {
        position: Qt.vector3d(-20.97, 5.74, -7.61)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
    }

    HurtTrigger {
        body: map.model_75
        targetname: "kill_pain"
        dmg: 100
        damagetype: 1
    }

    PathCorner {
        targetname: "deth4"
        target: "deth1"
        position: Qt.vector3d(-21.12, -9.28, -7.28)
        wait: -1
    }

    Explosion {
        targetname: "vatup"
        position: Qt.vector3d(-21.14, -7.6, -7.34)
        magnitude: 250
        spawnflags: 1
    }

    Player {
        id: player
        position: Qt.vector3d(-6.54, -0.8, -9.84)
        eulerRotation: Qt.vector3d(0, 101, 0)
    }

    Door {
        body: map.model_76
        targetname: "noentry"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-18.98, -0.94, -17.17)
        maxs: Qt.vector3d(-18.96, -0.68, -17.01)
    }

    MultiManager {
        targetname: "dethvmm"
        position: Qt.vector3d(-22.08, -1, -9.5)
        targets: [{ name: "kill_dethvmm", delay: 4 }, { name: "scientist_scream", delay: 0.3 }, { name: "kill_pain_relay", delay: 3.5 }, { name: "vdeth_shake1", delay: 0 }, { name: "dethv", delay: 0.5 }, { name: "vdeth_start_gibs", delay: 0 }]
    }

    Breakable {
        body: map.model_77
        targetname: "vdeth_start_gibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-21.78, 5.36, -7.82)
        maxs: Qt.vector3d(-20.46, 5.72, -6.78)
    }

    Breakable {
        body: map.model_78
        targetname: "vdeth_start_gibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-21.78, 5.3, -8.32)
        maxs: Qt.vector3d(-20.46, 5.66, -7.92)
    }

    Shake {
        targetname: "vdeth_shake1"
        position: Qt.vector3d(-22.07, -1, -9.68)
        amplitude: 8
        frequency: 50
        duration: 1
        radius: 5
    }

    Shake {
        targetname: "vatup"
        position: Qt.vector3d(-22.07, -1, -9.85)
        amplitude: 8
        frequency: 50
        duration: 1
        radius: 5
    }

    Explosion {
        targetname: "vdeth_start_gibs"
        position: Qt.vector3d(-21.18, 5.2, -7.34)
        magnitude: 150
        spawnflags: 1
    }

    Explosion {
        targetname: "vatup"
        position: Qt.vector3d(-21.18, -1.78, -7.82)
        magnitude: 200
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "kill_pain_relay"
        position: Qt.vector3d(-21.1, 5.12, -6.66)
        killtarget: "kill_pain"
    }

    AmbientGeneric {
        targetname: "scientist_scream"
        position: Qt.vector3d(-21.12, -0.86, -8.63)
        message: "scientist/scream1.wav"
        soundLength: 2
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "scientist_scream"
        position: Qt.vector3d(-21.32, -0.86, -8.62)
        message: "scientist/scream4.wav"
        soundLength: 1.5
        health: 10
        spawnflags: 52
    }

    RelayTrigger {
        targetname: "kill_dethvmm"
        position: Qt.vector3d(-21.91, -0.96, -9.53)
        killtarget: "dethvmm"
    }

    RotatingDoor {
        body: map.model_79
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 7.77, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 120
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_80
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 7.95, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_81
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 8.13, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_82
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 8.31, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_83
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 7.77, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_84
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 7.95, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_85
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 8.13, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_86
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 8.31, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_87
        targetname: "flipsign1"
        position: Qt.vector3d(-23.08, 7.77, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_88
        targetname: "flipsign2"
        position: Qt.vector3d(-23.08, 7.77, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_89
        targetname: "flipsign2"
        position: Qt.vector3d(-23.08, 8.13, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_90
        targetname: "flipsign2"
        position: Qt.vector3d(-23.08, 8.31, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    Barney {
        targetname: "fighting_barney"
        position: Qt.vector3d(-19.68, 7.28, -11.68)
        eulerRotation: Qt.vector3d(0, 143, 0)
    }

    ScriptedSentence {
        targetname: "fighting_barney_speak"
        position: Qt.vector3d(-19.48, 7.34, -11.6)
        entity: "fighting_barney"
        sentence: "!BA_GLAD"
        duration: 7
        refire: 3
        radius: 5.12
        soundLength: 6.4
        spawnflags: 5
    }

    AutoTrigger {
        target: "zombie_killer"
        position: Qt.vector3d(-21.4, 7.86, -11.74)
        delay: 4
        spawnflags: 1
    }

    Zombie {
        targetname: "attacking_zombie"
        position: Qt.vector3d(-20.48, 7.31, -3.48)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    ScriptedSequence {
        targetname: "attacking_zombie_start"
        position: Qt.vector3d(-18.2, 7.29, -9.6)
        entity: "attacking_zombie"
        moveTo: 1
        angle: 0
    }

    OnceTrigger {
        body: map.model_91
        target: "attacking_zombie_start"
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(-9.93, 1.03, -4.54)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beam_chaos"
        position: Qt.vector3d(-9.93, 1.01, -4.54)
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
        radius: 2
        rendercolor: "#00ff00"
        spawnflags: 34
    }

    Sprite {
        targetname: "tele_sprite2"
        position: Qt.vector3d(-9.93, 1.03, -4.54)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    InfoTarget {
        targetname: "center"
        position: Qt.vector3d(-9.93, 1.03, -4.54)
    }

    InfoTarget {
        targetname: "atarget2"
        position: Qt.vector3d(-10.27, 1.03, -4.54)
    }

    InfoTarget {
        targetname: "btarget2"
        position: Qt.vector3d(-10.22, 1.03, -4.71)
    }

    InfoTarget {
        targetname: "ctarget2"
        position: Qt.vector3d(-10.1, 1.03, -4.83)
    }

    InfoTarget {
        targetname: "dtarget2"
        position: Qt.vector3d(-9.93, 1.03, -4.88)
    }

    InfoTarget {
        targetname: "etarget2"
        position: Qt.vector3d(-9.76, 1.03, -4.83)
    }

    InfoTarget {
        targetname: "ftarget2"
        position: Qt.vector3d(-9.64, 1.03, -4.71)
    }

    InfoTarget {
        targetname: "gtarget2"
        position: Qt.vector3d(-9.59, 1.03, -4.54)
    }

    InfoTarget {
        targetname: "htarget2"
        position: Qt.vector3d(-9.64, 1.03, -4.37)
    }

    InfoTarget {
        targetname: "itarget2"
        position: Qt.vector3d(-9.76, 1.03, -4.25)
    }

    InfoTarget {
        targetname: "jtarget2"
        position: Qt.vector3d(-9.93, 1.03, -4.2)
    }

    InfoTarget {
        targetname: "ktarget2"
        position: Qt.vector3d(-10.1, 1.03, -4.25)
    }

    InfoTarget {
        targetname: "ltarget2"
        position: Qt.vector3d(-10.22, 1.03, -4.37)
    }

    MultiManager {
        targetname: "teleport_mm1"
        position: Qt.vector3d(-9.4, 1.07, -4.56)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "teleport_spawner", delay: 0.5 }, { name: "tele_sprite2", delay: 0 }, { name: "tele_sprite1", delay: 0 }, { name: "teleport_beam_chaos#1", delay: 1 }, { name: "teleport_beam_chaos", delay: 0 }, { name: "teleport_beams#1", delay: 1 }, { name: "teleport_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport_spawner"
        position: Qt.vector3d(-9.92, 0.82, -4.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(-9.93, 1.21, -4.54)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(-9.93, 1.37, -4.54)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-10.3, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "atarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.97, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "btarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.64, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ctarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.32, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "dtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-10.31, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "etarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.98, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ftarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.65, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "gtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.33, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "htarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-10.31, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "itarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.98, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "jtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.65, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ktarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-9.32, 1.18, -5.17)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ltarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Door {
        body: map.model_92
        targetname: "labs1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        mins: Qt.vector3d(-11.26, -1.44, -2.48)
        maxs: Qt.vector3d(-11.14, 0, -1.8)
    }

    Door {
        body: map.model_93
        targetname: "labs1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-11.21, -0.82, -2.48)
        maxs: Qt.vector3d(-11.2, 0, -1.8)
    }

    AmbientGeneric {
        position: Qt.vector3d(-15.95, -0.58, -5.56)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "2_beam_emitter"
        position: Qt.vector3d(-16.08, -1.06, -11.2)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 5
        spawnflags: 18
    }

    Shooter {
        targetname: "vatup"
        position: Qt.vector3d(-21.1, -6, -7.3)
        movedir: Qt.vector3d(0, 1, 0)
        count: 15
        speed: 10
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    OnceTrigger {
        body: map.model_94
        target: "spawn_target_zombie"
    }

    MonsterMaker {
        targetname: "spawn_target_zombie"
        position: Qt.vector3d(-24.08, 7.99, -9.64)
        eulerRotation: Qt.vector3d(0, -51, 0)
        monstertype: "monster_zombie"
        monsterComponent: Zombie {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Trigger {
        body: map.model_95
    }

    Trigger {
        body: map.model_96
    }

    Button {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.16
        wait: 3
        sounds: 11
        spawnflags: 65
        mins: Qt.vector3d(-20.4, 7.64, -9.38)
        maxs: Qt.vector3d(-20.32, 7.8, -9.36)
    }

    OnceTrigger {
        body: map.model_98
        target: "fighting_barney_speak"
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Spark {
        position: Qt.vector3d(-9.76, -0.21, -8)
        spawnflags: 64
    }

    Ladder {
        brush: map.model_104
        mins: Qt.vector3d(-22.48, -8.08, -9.02)
        maxs: Qt.vector3d(-22.16, -0.85, -9)
    }

    Ladder {
        brush: map.model_105
        mins: Qt.vector3d(-19.48, -1.48, -8.87)
        maxs: Qt.vector3d(-19.46, 8.05, -8.55)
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
}
