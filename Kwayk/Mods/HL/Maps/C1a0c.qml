import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Unforeseen Consequences"
    chaptertitle: "C1A1TITLE"
    sounds: 5

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a0c/maps/lightmap.png")
    }

    Assets.C1a0c_map {
        id: map
    }

    Assets.C1a0c_map_hull0 {
    }

    Assets.C1a0c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a0c/meshes/solid_0_hull0_mesh.mesh")
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pendulum {
        body: map.model_2
        position: Qt.vector3d(-3, 6.68, -17.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 5
        speed: 8
        spawnflags: 65
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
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
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Rotating {
        body: map.model_10
        position: Qt.vector3d(-2.08, -1.64, -9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        spawnflags: 1
    }

    Rotating {
        body: map.model_11
        position: Qt.vector3d(-7.2, -1.64, -9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        spawnflags: 3
    }

    ScientistDead {
        position: Qt.vector3d(1.01, -3.56, -12.07)
        eulerRotation: Qt.vector3d(0, 134, 0)
        modelBody: 2
    }

    ScientistDead {
        position: Qt.vector3d(-4.72, -3.6, -9.52)
        eulerRotation: Qt.vector3d(0, -134, 0)
    }

    ScientistDead {
        position: Qt.vector3d(-6.52, -3.52, -10.89)
        eulerRotation: Qt.vector3d(0, -174, 0)
        pose: 2
    }

    Spark {
        position: Qt.vector3d(-6.68, -3.03, -16.24)
        maxDelay: 5
    }

    Spark {
        position: Qt.vector3d(-4.96, 2.8, -16.96)
        maxDelay: 3
    }

    Spark {
        position: Qt.vector3d(-6.8, 1.48, -16.6)
        maxDelay: 1
    }

    Spark {
        position: Qt.vector3d(-7.12, 2.8, -17.52)
        maxDelay: 3
    }

    Spark {
        position: Qt.vector3d(-6.24, 1.52, -17.04)
        maxDelay: 4
    }

    Spark {
        position: Qt.vector3d(-6.56, 2.8, -15.6)
        maxDelay: 3
    }

    Spark {
        position: Qt.vector3d(-10.65, -2.56, -8.79)
        maxDelay: 6
    }

    EnvSound {
        position: Qt.vector3d(-6.12, -2.16, -7.6)
        radius: 2.5
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-1.44, -1.72, -16.64)
        radius: 2.82
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-6.12, -2, -7.88)
        radius: 2.5
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(-0.04, -2.04, -16.64)
        radius: 2.5
        roomtype: 1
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

    Glow {
        position: Qt.vector3d(-6.18, 3.34, -14.3)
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

    Glow {
        position: Qt.vector3d(-3.82, 3.34, -16.6)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 120
        rendercolor: "#f79502"
        renderfx: 14
    }

    Sprite {
        targetname: "gas_1"
        position: Qt.vector3d(-4.28, -3.12, -8.12)
        source: "sprites/steam1.png"
        frameCount: 16
        framerate: 12
        rendermode: 4
        renderamt: 20
        rendercolor: "#c1eaf4"
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.25, 2.08, -16.56)
        message: "ambience/wind1.wav"
        looped: true
        health: 5
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "clutter_noise"
        position: Qt.vector3d(-6.24, -1.28, -15.2)
        message: "ambience/siren.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    InfoDecal {
        position: Qt.vector3d(-4.4, -3.23, -11.04)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.46, -3.6, -10.6)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.49, -3.59, -10.86)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.59, -3.47, -10.12)
        source: "decals/_dent1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.21, -3.59, -10.56)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.56, -2.72, -9.54)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.55, -3.57, -10.8)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.72, -2.47, -7.92)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.32, -2.96, -11.04)
        source: "decals/_dent4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.24, -3.4, -11.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.17, -2.95, -10.14)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.81, -3.59, -9.51)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.58, -2.43, -13.33)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.04, -2.86, -11.04)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.32, -3.4, -11)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.63, -2.89, -11.03)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.48, -3.23, -11)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.79, -3.58, -10.89)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.44, -3.16, -9.69)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.43, -3.17, -10.42)
        source: "decals/_dent1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.27, -2.76, -8.04)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.18, -3.6, -9.2)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.45, -3.1, -11.02)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.05, -3.59, -9.45)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.17, -3.14, -10.15)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.17, -3.05, -11.04)
        source: "decals/_dent4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.03, -3.59, -9.91)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.72, -3.59, -9.35)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.4, -2.88, -10.68)
        source: "decals/_dent4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.26, -3.6, -9.51)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.18, -3.33, -10.39)
        source: "decals/_scorch2.png"
    }

    Rotating {
        body: map.model_12
        position: Qt.vector3d(-2.08, -1.8, -9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        spawnflags: 65
        rendermode: 5
        renderamt: 30
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(0.85, -3.6, -16.06)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.27, -3.6, -18.36)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.6, -2.8, -18.56)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(2, -3.09, -17.47)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2, -2.6, -15.43)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.5, -2.96, -14.72)
        source: "decals/_bloodhand2.png"
    }

    Spark {
        position: Qt.vector3d(-0.96, -2.16, -16.64)
        maxDelay: 4
    }

    Light {
        targetname: "bl1_1"
        position: Qt.vector3d(0.88, -2.95, -17.52)
        style: 32
    }

    Spark {
        targetname: "bl1_1"
        position: Qt.vector3d(1.2, -2.02, -17.36)
        maxDelay: 4
        spawnflags: 32
    }

    Spark {
        position: Qt.vector3d(0.88, -2, -15.36)
        maxDelay: 2
    }

    Rotating {
        body: map.model_14
        position: Qt.vector3d(-7.2, -1.8, -9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        spawnflags: 67
        rendermode: 5
        renderamt: 30
    }

    Spark {
        position: Qt.vector3d(-6.44, -2.44, -21.72)
        maxDelay: 3
    }

    InfoDecal {
        position: Qt.vector3d(-4.63, -3.6, -15.27)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.92, -3.6, -14.73)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.25, 1.54, -16.56)
        source: "decals/_scorch3.png"
    }

    InfoTarget {
        targetname: "a_a1"
        position: Qt.vector3d(-6.04, -3.44, -16.32)
    }

    InfoTarget {
        targetname: "a_b1"
        position: Qt.vector3d(-6.04, -0.28, -16.32)
    }

    Beam {
        position: Qt.vector3d(-4.64, -3.2, -11.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "a_b1"
        lightningEnd: "a_a1"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 20
        rendercolor: "#dfe3c4"
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-4.52, -3.6, -9.6)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.78, -3.6, -9.34)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.34, -3.39, -9.65)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.96, -2.39, -11.04)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.04, -2.98, -10.25)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.01, -3.6, -12.07)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.11, -2.06, -13.21)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.74, -2.93, -9.97)
        source: "decals/_dent1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.16, -2.71, -8.12)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.04, -1.88, -11.13)
        source: "decals/_scorch3.png"
    }

    Pendulum {
        body: map.model_15
        position: Qt.vector3d(1.86, -1.52, -11.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 25
        speed: 40
        spawnflags: 65
    }

    Spark {
        position: Qt.vector3d(1.98, -2.43, -11.68)
        maxDelay: 4
    }

    Spark {
        position: Qt.vector3d(1.76, -2.04, -12.12)
        maxDelay: 1
    }

    InfoDecal {
        position: Qt.vector3d(-2.4, -3.59, -16.16)
        source: "decals/_scorch3.png"
    }

    Breakable {
        body: map.model_16
        targetname: "crete_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.8, 4.64, -14.24)
        maxs: Qt.vector3d(-8.48, 5.28, -13.76)
    }

    AutoTrigger {
        target: "crete_x"
        position: Qt.vector3d(-7.52, -2.88, -11.84)
        triggerstate: 1
    }

    MultiManager {
        targetname: "crete_x"
        position: Qt.vector3d(-7.52, -2.88, -12.16)
        targets: [{ name: "crete_4", delay: 20 }, { name: "crete_2", delay: 5 }, { name: "crete_1", delay: 12 }]
    }

    Breakable {
        body: map.model_17
        targetname: "break_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.72, 6, -16.32)
        maxs: Qt.vector3d(-1.92, 6.56, -15.68)
    }

    Breakable {
        body: map.model_18
        targetname: "brkr_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.24, 5.92, -20.96)
        maxs: Qt.vector3d(-5.76, 6.56, -20)
    }

    OnceTrigger {
        body: map.model_19
        target: "gas_1"
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_21
        targetname: "crete_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.24, 5.76, -13.68)
        maxs: Qt.vector3d(-3.92, 6.4, -13.2)
    }

    Breakable {
        body: map.model_22
        targetname: "b_light_1"
        target: "bl1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        mins: Qt.vector3d(0.8, -2, -17.6)
        maxs: Qt.vector3d(0.96, -1.88, -17.44)
    }

    OnceTrigger {
        body: map.model_23
        target: "b_light_1"
        delay: 1
    }

    Sprite {
        targetname: "bl1_1"
        position: Qt.vector3d(0.88, -2.04, -17.52)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 80
        rendercolor: "#ced6fb"
        spawnflags: 1
    }

    Glow {
        position: Qt.vector3d(0.88, -2.04, -15.76)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 80
        rendercolor: "#ced6fb"
    }

    Pendulum {
        body: map.model_24
        position: Qt.vector3d(-9.12, 8.36, -15.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 2
        speed: 2
        spawnflags: 65
    }

    Pendulum {
        body: map.model_25
        position: Qt.vector3d(-9.6, 8.36, -15.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 2
        speed: 2
        spawnflags: 65
    }

    InfoDecal {
        position: Qt.vector3d(-6.4, -2.06, -21.92)
        source: "decals/_scorch2.png"
    }

    Beam {
        position: Qt.vector3d(-4.64, -3.2, -12.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b_b1"
        lightningEnd: "b_a1"
        life: 0
        strikeTime: 1
        boltWidth: 200
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 20
        rendercolor: "#dfe3c4"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "b_a1"
        position: Qt.vector3d(-9.56, -2.52, -12.76)
    }

    InfoTarget {
        targetname: "b_b1"
        position: Qt.vector3d(-9.56, -1.72, -12.76)
    }

    Train {
        body: map.model_26
        targetname: "break_2"
        target: "brk_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 9
        mins: Qt.vector3d(-2.96, -1.98, -17.13)
        maxs: Qt.vector3d(-1.22, -0.85, -15.46)
    }

    PathCorner {
        targetname: "brk_1"
        target: "brk_2"
        position: Qt.vector3d(-1.92, 7.6, -16)
    }

    PathCorner {
        targetname: "brk_2"
        target: "brk_1"
        position: Qt.vector3d(-1.92, -3.51, -16)
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_27
        target: "bk_1"
    }

    Breakable {
        body: map.model_28
        targetname: "bg_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.04, -1.48, -11.56)
        maxs: Qt.vector3d(-5.84, -1.28, -11.52)
    }

    Beam {
        position: Qt.vector3d(-4.64, -3.2, -12.72)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "d_b1"
        lightningEnd: "d_a1"
        life: 1
        strikeTime: 4
        boltWidth: 25
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#2631f4"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "d_b1"
        position: Qt.vector3d(-5.92, 1.92, -16.28)
    }

    InfoTarget {
        targetname: "d_a1"
        position: Qt.vector3d(-5.76, -3.2, -16.4)
    }

    Beam {
        position: Qt.vector3d(-4.64, -3.2, -13.2)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "d_b1"
        lightningEnd: "d_a1"
        life: 1
        strikeTime: 5
        boltWidth: 30
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#d2d5fd"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "e_b1"
        position: Qt.vector3d(-7.32, 1.92, -16.28)
    }

    InfoTarget {
        targetname: "e_a1"
        position: Qt.vector3d(-5.2, 1.52, -16.44)
    }

    Beam {
        position: Qt.vector3d(-4.64, -3.2, -13.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "e_b1"
        lightningEnd: "e_a1"
        life: 2
        strikeTime: 5
        boltWidth: 30
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#2631f4"
        spawnflags: 5
    }

    Sprite {
        position: Qt.vector3d(3.52, -2.42, -12.74)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 80
        rendercolor: "#ee0e02"
    }

    Glow {
        position: Qt.vector3d(0.88, -2.04, -17.92)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 80
        rendercolor: "#ced6fb"
    }

    Sprite {
        position: Qt.vector3d(0, -2.38, -10.96)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 80
        rendercolor: "#ee0e02"
    }

    Sprite {
        position: Qt.vector3d(-3.4, -2.38, -8)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 80
        rendercolor: "#ee0e02"
    }

    InfoDecal {
        position: Qt.vector3d(-0.47, -3.2, -16.64)
        source: "decals/_bigblood2.png"
    }

    OnceTrigger {
        body: map.model_29
        target: "brkr_2"
        delay: 1
    }

    Breakable {
        body: map.model_30
        targetname: "crete_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.56, 5.92, -17.52)
        maxs: Qt.vector3d(-8.16, 6.56, -17.2)
    }

    MultiManager {
        targetname: "brkr_2"
        position: Qt.vector3d(-6.08, -3.04, -13.12)
        targets: [{ name: "breaker_2", delay: 0.4 }, { name: "brkr_3", delay: 0 }]
    }

    MultiManager {
        targetname: "bk_1"
        position: Qt.vector3d(-7.36, -3.04, -14.72)
        targets: [{ name: "break_2", delay: 0.4 }, { name: "break_1", delay: 0 }]
    }

    Light {
        targetname: "bl1_1"
        position: Qt.vector3d(0.88, -2.08, -17.52)
        style: 32
        pattern: "gmgmmmmgmgmgmmmmgaaagaaa"
        spawnflags: 1
    }

    AutoTrigger {
        target: "bl1_1"
        position: Qt.vector3d(-7.2, -2.88, -11.84)
        triggerstate: 1
        delay: 1
    }

    Illusionary {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
    }

    Spark {
        position: Qt.vector3d(-6.32, -3.36, -15.48)
        maxDelay: 1
    }

    Beam {
        targetname: "pp"
        position: Qt.vector3d(-6.26, 1.36, -16.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "pp"
        life: 0.5
        strikeTime: -1.5
        boltWidth: 35
        noiseAmplitude: 300
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 10.24
        rendercolor: "#754a02"
        spawnflags: 1
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 60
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
        position: Qt.vector3d(-3.92, -0.88, -4.84)
        message: "ambience/pulsemachine.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.52, -0.68, -10.52)
        message: "ambience/computalk2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "clutter_noise"
        position: Qt.vector3d(-5.76, -0.68, -10.56)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-2.4, -0.08, -7.04)
        radius: 2.5
        roomtype: 9
    }

    EnvSound {
        position: Qt.vector3d(-4.04, 0.24, -1.28)
        radius: 2.5
        roomtype: 9
    }

    RotatingDoor {
        body: map.model_42
        targetname: "sine1"
        position: Qt.vector3d(-2.14, -0.64, -9.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 60
        speed: 180
        wait: -1
        spawnflags: 98
    }

    OnceTrigger {
        body: map.model_43
        target: "sine1"
    }

    InfoDecal {
        position: Qt.vector3d(-5.12, -1.44, -10.48)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.35, -1.44, -10.4)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.75, -0.9, -9.84)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.9, -0.82, -5.34)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.95, -1.02, -4.16)
        source: "decals/_break3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.86, -0.88, -8.56)
        source: "decals/_dent3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.68, -0.67, -10.27)
        source: "decals/_dent3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.32, -1.14, -8.81)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.4, -0.7, -10.08)
        source: "decals/_dent4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.92, -1.03, -4.23)
        source: "decals/_break3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.91, -1.02, -5.2)
        source: "decals/_break3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.6, -0.88, -9.6)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.19, -1.44, -10.27)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.91, -1.44, -10.32)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.7, -1.11, -10.75)
        source: "decals/_blood2.png"
    }

    OnceTrigger {
        body: map.model_44
        target: "gbreak1"
        delay: 2
    }

    Breakable {
        body: map.model_45
        targetname: "gbreak1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.56, -0.4, -9.52)
        maxs: Qt.vector3d(-3.48, -0.12, -8.88)
    }

    ScientistDead {
        position: Qt.vector3d(-5.56, -1.44, -10.32)
        eulerRotation: Qt.vector3d(0, 38, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-5.49, -1.44, -10.21)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.55, -1.43, -3.24)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.47, -1.43, -3.09)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.84, -1.44, -6.89)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.08, -1.14, -7.16)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.71, -1.44, -7.96)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.6, -1.44, -7.6)
        source: "decals/_blood3.png"
    }

    ScriptedSequence {
        position: Qt.vector3d(-0.4, -1.44, -2)
        entity: "freak"
        idle: "cowering_in_corner"
        moveTo: 4
        radius: 40.98
        angle: 135
        spawnflags: 32
    }

    ScientistDead {
        position: Qt.vector3d(-3.36, -1.44, -5.97)
        eulerRotation: Qt.vector3d(0, 135, 0)
        pose: 1
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(-3.39, -1.43, -6.15)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.19, -0.82, -7.04)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.76, -0.85, -8.71)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.78, -1.44, -7.63)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.63, -1.44, -6.33)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.74, -1.06, -7.18)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.69, 0.77, -7.2)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.76, -0.88, -7.83)
        source: "decals/_ding2.png"
    }

    Spark {
        position: Qt.vector3d(-0.03, -0.52, -0.88)
        maxDelay: 3
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-5.6, 0.24, -1.2)
        radius: 2.5
        roomtype: 12
    }

    Button {
        body: map.model_46
        target: "edoor_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-4.32, -1.04, -2.28)
        maxs: Qt.vector3d(-4.3, -0.88, -2.2)
    }

    Door {
        body: map.model_47
        targetname: "edoor_1"
        globalname: "c1a1_el1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: -0.08
        wait: 4
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-4.54, -1.36, -2)
        maxs: Qt.vector3d(-4.5, -0.36, -1.48)
    }

    Door {
        body: map.model_48
        targetname: "edoor_1"
        globalname: "c1a1_el3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0.08
        wait: 4
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-4.56, -1.44, -2.08)
        maxs: Qt.vector3d(-4.48, -0.28, -1.4)
    }

    Door {
        body: map.model_49
        targetname: "edoor_1"
        globalname: "c1a1_el4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.08
        wait: 4
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-4.56, -1.44, -1.4)
        maxs: Qt.vector3d(-4.48, -0.28, -0.72)
    }

    MultiManager {
        targetname: "brkr_2"
        position: Qt.vector3d(-5.36, -0.88, -9.04)
        targets: [{ name: "crete_1", delay: 0 }, { name: "breaker_2", delay: 1.6 }, { name: "brkr_3", delay: 2 }]
    }

    OnceTrigger {
        body: map.model_50
        target: "brkr_2"
        delay: 1
    }

    Scientist {
        targetname: "freak"
        position: Qt.vector3d(-0.4, -1.4, -2)
        eulerRotation: Qt.vector3d(0, 135, 0)
        modelBody: 1
        spawnflags: 16
    }

    Beam {
        targetname: "yy"
        position: Qt.vector3d(-4.17, -0.71, -5.34)
        source: "sprites/laserbeam.png"
        lightningStart: "yy"
        life: 0.5
        strikeTime: -2
        boltWidth: 4
        noiseAmplitude: 300
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 0.64
        rendercolor: "#6c4600"
        spawnflags: 1
    }

    Glow {
        position: Qt.vector3d(-4.17, -0.69, -5.34)
        source: "sprites/glow04.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#f2e98e"
        renderfx: 14
    }

    Spark {
        position: Qt.vector3d(-4.19, -0.6, -4.3)
        maxDelay: 2
    }

    Spark {
        position: Qt.vector3d(-4.18, -0.62, -3.26)
        maxDelay: 5
    }

    ChangeLevelTrigger {
        body: map.model_51
        nextMap: "c1a1"
        landmark: "c1a0catoc1a1"
    }

    Button {
        body: map.model_52
        target: "ele_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 0.05
        lip: 0
        wait: 5
        sounds: 9
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.61, -1.04, -1.89)
        maxs: Qt.vector3d(-5.52, -0.88, -1.8)
    }

    Button {
        body: map.model_53
        target: "ele_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 0.05
        lip: 0
        wait: 5
        sounds: 9
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.63, -3.2, -1.9)
        maxs: Qt.vector3d(-6.54, -3.04, -1.81)
    }

    PlatRot {
        body: map.model_54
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

    Wall {
        body: map.model_55
        targetname: "broken_retinal"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_56
        targetname: "cretinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_57
        target: "edoor_2"
    }

    Door {
        body: map.model_58
        targetname: "edoor_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.08
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-6.68, -3.52, -2.66)
        maxs: Qt.vector3d(-6.16, -2.52, -2.62)
    }

    Door {
        body: map.model_59
        targetname: "edoor_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.08
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-6.76, -3.6, -2.68)
        maxs: Qt.vector3d(-6.08, -2.44, -2.6)
    }

    Wall {
        body: map.model_60
        targetname: "edoor_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 36
        rendermode: 2
        renderamt: 60
    }

    InfoDecal {
        position: Qt.vector3d(-6.39, -2.78, -2.66)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.31, -3.34, -2.66)
        source: "decals/_break3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.87, -2.66, -2.66)
        source: "decals/_break3.png"
    }

    MultipleTrigger {
        body: map.model_61
        target: "edoor_1"
        wait: 4
    }

    MultipleTrigger {
        body: map.model_62
        target: "edoor_1"
        wait: 4
    }

    RotatingDoor {
        body: map.model_63
        targetname: "tipping_computer"
        target: "tipping_computer_debris"
        position: Qt.vector3d(-3.76, -3.6, -10.03)
        eulerRotation: Qt.vector3d(0, 45, 0)
        distance: 90
        speed: 180
        wait: -1
        spawnflags: 146
    }

    OnceTrigger {
        body: map.model_64
        target: "tipping_computer"
    }

    Breakable {
        body: map.model_65
        targetname: "tipping_computer_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4, -3.6, -10.31)
        maxs: Qt.vector3d(-2.75, -3.59, -9.06)
    }

    Breakable {
        body: map.model_66
        targetname: "tipping_computer_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.49, -3.6, -10.38)
        maxs: Qt.vector3d(-2.68, -3.59, -9.57)
    }

    Breakable {
        body: map.model_67
        targetname: "tipping_computer_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.07, -3.6, -9.8)
        maxs: Qt.vector3d(-3.26, -3.59, -8.99)
    }

    ScientistDead {
        position: Qt.vector3d(-3.07, -3.6, -9.84)
        eulerRotation: Qt.vector3d(0, -45, 0)
        pose: 1
    }

    Shake {
        targetname: "tipping_computer_debris"
        position: Qt.vector3d(-3.36, -2.84, -10.58)
        amplitude: 2
        frequency: 40
        duration: 2.5
        radius: 10
    }

    InfoDecal {
        targetname: "tipping_computer_debris"
        position: Qt.vector3d(-3.03, -3.59, -10.02)
        source: "decals/_bigblood1.png"
    }

    Breakable {
        body: map.model_68
        targetname: "tipping_computer_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.27, -3.59, -10.16)
        maxs: Qt.vector3d(-2.9, -3.58, -9.79)
    }

    ScriptedSequence {
        targetname: "console_script"
        target: "consoletalk4_script"
        position: Qt.vector3d(-0.4, -1.44, -1.65)
        entity: "console_guy"
        idle: "console"
        radius: 40.98
        angle: 0
        spawnflags: 32
    }

    Scientist {
        targetname: "console_guy"
        position: Qt.vector3d(-0.4, -1.4, -1.65)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 2
        triggerCondition: 4
        triggerTarget: "retinal_scanner_door"
        spawnflags: 16
    }

    Wall {
        body: map.model_69
        targetname: "retinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "control_retinal1"
        target: "control_retinal1mm"
        position: Qt.vector3d(-2.78, -1.44, -7.84)
        entity: "monster_scientist"
        moveTo: 1
        radius: 1.5
        angle: 90
        killtarget: "trigger_for_retinal"
        spawnflags: 32
    }

    MultipleTrigger {
        body: map.model_70
        targetname: "trigger_for_retinal"
        target: "control_retinal1"
        wait: 1
    }

    ScriptedSentence {
        targetname: "retinal_goodluck"
        target: "return_to_freak"
        position: Qt.vector3d(-2.52, -1.08, -7.82)
        entity: "monster_scientist"
        sentence: "!SC_CONSOLE5"
        duration: 3
        refire: 3
        radius: 3
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "retinal_blip1"
        position: Qt.vector3d(-2.55, -0.31, -7.83)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "control_retinal1mm"
        position: Qt.vector3d(-2.7, -0.63, -8.23)
        targets: [{ name: "retinal_scannermm", delay: 0 }, { name: "control_retinal2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "retinal_blip2"
        position: Qt.vector3d(-2.37, -0.31, -7.83)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 7
        volstart: 5
        spawnflags: 50
    }

    ScriptedSequence {
        targetname: "control_retinal2"
        target: "retinal_goodluck"
        position: Qt.vector3d(-2.78, -1.44, -7.84)
        entity: "monster_scientist"
        play: "retina"
        moveTo: 1
        radius: 1.5
        angle: 90
        spawnflags: 32
    }

    MultiManager {
        targetname: "retinal_scannermm"
        position: Qt.vector3d(-2.95, -0.64, -7.85)
        targets: [{ name: "retinal_scanner_door", delay: 4 }, { name: "retinal_scanner#11", delay: 2 }, { name: "retinal_scanner#10", delay: 5.8 }, { name: "retinal_scanner#9", delay: 5.5 }, { name: "retinal_scanner#8", delay: 5.3 }, { name: "retinal_scanner#7", delay: 5 }, { name: "retinal_scanner#6", delay: 4.7 }, { name: "retinal_scanner#5", delay: 4.4 }, { name: "retinal_scanner#4", delay: 4.1 }, { name: "retinal_scanner#3", delay: 3.8 }, { name: "retinal_scanner#2", delay: 3.5 }, { name: "retinal_blip2", delay: 3.5 }, { name: "retinal_blip1#18", delay: 3 }, { name: "retinal_blip1#17", delay: 2.9 }, { name: "retinal_blip1#16", delay: 2.8 }, { name: "retinal_blip1#15", delay: 2.7 }, { name: "retinal_blip1#14", delay: 2.6 }, { name: "retinal_blip1#13", delay: 2.5 }, { name: "retinal_blip1#12", delay: 2.4 }, { name: "retinal_blip1#11", delay: 2.3 }, { name: "retinal_blip1#10", delay: 2.2 }, { name: "retinal_blip1#9", delay: 2.1 }, { name: "retinal_blip1#8", delay: 2 }, { name: "retinal_blip1#7", delay: 1.8 }, { name: "retinal_blip1#6", delay: 1.6 }, { name: "retinal_blip1#5", delay: 1.4 }, { name: "retinal_blip1#4", delay: 1.2 }, { name: "retinal_blip1#3", delay: 1 }, { name: "retinal_blip1#2", delay: 0.7 }, { name: "retinal_blip1#1", delay: 0.4 }, { name: "retinal_blip1", delay: 0.1 }, { name: "retinal_scanner#1", delay: 2 }, { name: "retinal_scanner", delay: 0 }]
    }

    Wall {
        body: map.model_71
        targetname: "retinal_scannerz"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Breakable {
        body: map.model_72
        targetname: "2_control_beam_hurt"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 6
        spawnflags: 1
        mins: Qt.vector3d(-6.82, -1.04, -8.56)
        maxs: Qt.vector3d(-6.26, -0.4, -8.53)
    }

    Breakable {
        body: map.model_73
        targetname: "3_control_beam_hurt"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 6
        spawnflags: 1
        mins: Qt.vector3d(-5.8, -1.04, -8.56)
        maxs: Qt.vector3d(-5.24, -0.4, -8.53)
    }

    Breakable {
        body: map.model_74
        targetname: "1_control_beam_hurt"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 6
        spawnflags: 1
        mins: Qt.vector3d(-7.84, -1.04, -8.56)
        maxs: Qt.vector3d(-7.28, -0.4, -8.53)
    }

    InfoTarget {
        targetname: "1_control_beam_5"
        position: Qt.vector3d(-7.58, -0.8, -8.32)
    }

    OnceTrigger {
        body: map.model_75
        target: "1_control_beam_entity_1mm"
    }

    HurtTrigger {
        body: map.model_76
        targetname: "1_control_beam_hurt"
        dmg: 15
        damagetype: 1024
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_77
        targetname: "2_control_beam_hurt"
        dmg: 15
        damagetype: 1024
        spawnflags: 2
    }

    InfoTarget {
        targetname: "2_control_beam_5"
        position: Qt.vector3d(-6.58, -0.8, -8.32)
    }

    InfoTarget {
        targetname: "2_control_beam_4"
        position: Qt.vector3d(-5.64, -0.88, -14.38)
    }

    InfoTarget {
        targetname: "2_control_beam_3"
        position: Qt.vector3d(-5.72, -0.4, -15.26)
    }

    InfoTarget {
        targetname: "2_control_beam_2"
        position: Qt.vector3d(-5.96, 0.46, -16.14)
    }

    InfoTarget {
        targetname: "2_control_beam_1"
        position: Qt.vector3d(-6.14, 1.5, -16.6)
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.26, 1.4, -17.66)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_1"
        lightningEnd: "2_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.26, 1.05, -17.66)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_1"
        lightningEnd: "2_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.26, 1.4, -18.14)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_2"
        lightningEnd: "2_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.26, 1.05, -18.14)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_2"
        lightningEnd: "2_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.26, 1.4, -18.58)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_3"
        lightningEnd: "2_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.26, 1.05, -18.58)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_3"
        lightningEnd: "2_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.27, 1.4, -19)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_4"
        lightningEnd: "2_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
        spawnflags: 32
    }

    Beam {
        targetname: "2_control_beam_entity_1"
        position: Qt.vector3d(-6.27, 1.05, -19)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2_control_beam_4"
        lightningEnd: "2_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
        spawnflags: 32
    }

    MultiManager {
        targetname: "2_control_beam_entity_1mm"
        position: Qt.vector3d(-6.24, 1.42, -19.36)
        targets: [{ name: "control_room_shake", delay: 0 }, { name: "3_control_beam_entity_1mm", delay: 3 }, { name: "2_control_beam_hurt#1", delay: 1 }, { name: "2_control_beam_hurt", delay: 0 }, { name: "2_control_beam_entity_1#1", delay: 1 }, { name: "2_control_beam_entity_1", delay: 0 }]
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.78, 1.4, -17.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_1"
        lightningEnd: "3_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.78, 1.05, -17.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_1"
        lightningEnd: "3_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.78, 1.4, -18.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_2"
        lightningEnd: "3_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.78, 1.05, -18.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_2"
        lightningEnd: "3_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.78, 1.4, -18.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_3"
        lightningEnd: "3_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.78, 1.05, -18.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_3"
        lightningEnd: "3_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.79, 1.4, -19.02)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_4"
        lightningEnd: "3_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
        spawnflags: 32
    }

    Beam {
        targetname: "3_control_beam_entity_1"
        position: Qt.vector3d(-5.79, 1.05, -19.02)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "3_control_beam_4"
        lightningEnd: "3_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
        spawnflags: 32
    }

    MultiManager {
        targetname: "3_control_beam_entity_1mm"
        position: Qt.vector3d(-5.76, 1.42, -19.38)
        targets: [{ name: "control_room_shake", delay: 0 }, { name: "1_control_beam_entity_1mm", delay: 3 }, { name: "3_control_beam_hurt#1", delay: 1 }, { name: "3_control_beam_hurt", delay: 0 }, { name: "3_control_beam_entity_1#1", delay: 1 }, { name: "3_control_beam_entity_1", delay: 0 }]
    }

    InfoTarget {
        targetname: "3_control_beam_1"
        position: Qt.vector3d(-6.06, 1.5, -16.6)
    }

    InfoTarget {
        targetname: "3_control_beam_2"
        position: Qt.vector3d(-6.1, 0.16, -15.84)
    }

    InfoTarget {
        targetname: "3_control_beam_3"
        position: Qt.vector3d(-5.76, -0.4, -15.04)
    }

    InfoTarget {
        targetname: "3_control_beam_4"
        position: Qt.vector3d(-5.56, -0.88, -13.9)
    }

    InfoTarget {
        targetname: "3_control_beam_5"
        position: Qt.vector3d(-5.58, -0.8, -8.32)
    }

    HurtTrigger {
        body: map.model_78
        targetname: "3_control_beam_hurt"
        dmg: 15
        damagetype: 1024
        spawnflags: 2
    }

    Explosion {
        targetname: "1_control_beam_hurt"
        position: Qt.vector3d(-7.57, -0.8, -8.43)
        magnitude: 100
        spawnflags: 1
    }

    Explosion {
        targetname: "2_control_beam_hurt"
        position: Qt.vector3d(-6.58, -0.8, -8.42)
        magnitude: 100
        spawnflags: 1
    }

    Explosion {
        targetname: "3_control_beam_hurt"
        position: Qt.vector3d(-5.58, -0.8, -8.41)
        magnitude: 100
        spawnflags: 1
    }

    InfoTarget {
        targetname: "4_control_beam_5"
        position: Qt.vector3d(-8.37, -0.91, -9.21)
    }

    Breakable {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-9.38, -1.44, -9.49)
        maxs: Qt.vector3d(-8.64, -1.42, -8.97)
    }

    InfoDecal {
        position: Qt.vector3d(-8.92, -1.39, -9.28)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.92, -1.4, -9.06)
        source: "decals/_blood6.png"
    }

    InfoLandmark {
        targetname: "c1a0catoc1a1"
        position: Qt.vector3d(-9.74, -0.16, -7.21)
    }

    InfoDecal {
        position: Qt.vector3d(-8.38, -0.6, -9.03)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.38, -0.51, -9.2)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.42, -0.51, -9.23)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.42, -0.79, -9.02)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.42, -0.61, -9.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.38, -0.8, -9.16)
        source: "decals/_blood2.png"
    }

    Breakable {
        body: map.model_80
        targetname: "control_door_shatter"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-8.42, -1.36, -9.52)
        maxs: Qt.vector3d(-8.38, -0.44, -8.92)
    }

    Explosion {
        targetname: "control_door_shatter"
        position: Qt.vector3d(-8.36, -0.96, -9.41)
        magnitude: 150
        spawnflags: 1
    }

    Breakable {
        body: map.model_81
        targetname: "control_door_shatter"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        mins: Qt.vector3d(-8.44, -1.44, -9.6)
        maxs: Qt.vector3d(-8.36, -0.36, -8.84)
    }

    Door {
        body: map.model_82
        targetname: "retinal_scanner_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        mins: Qt.vector3d(-3.72, -1.44, -9.6)
        maxs: Qt.vector3d(-3.64, -0.36, -8.84)
    }

    Door {
        body: map.model_83
        targetname: "retinal_scanner_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: -0.08
        wait: -1
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-3.7, -1.36, -9.52)
        maxs: Qt.vector3d(-3.66, -0.44, -8.92)
    }

    InfoDecal {
        position: Qt.vector3d(-3.66, -0.6, -9.03)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.66, -0.51, -9.2)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.7, -0.51, -9.23)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.7, -0.79, -9.02)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.7, -0.61, -9.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.66, -0.8, -9.16)
        source: "decals/_blood2.png"
    }

    RelayTrigger {
        targetname: "kill_teleport_control"
        position: Qt.vector3d(-7.17, -1.26, -19.67)
        triggerstate: 1
        killtarget: "4_control_beam_entity_1mm"
    }

    OnceTrigger {
        body: map.model_84
        target: "4_control_beam_entity_1mm"
    }

    InfoTarget {
        targetname: "5_control_beam_3"
        position: Qt.vector3d(-5.74, -0.22, -13.26)
    }

    InfoTarget {
        targetname: "5_control_beam_2"
        position: Qt.vector3d(-5.62, 0.76, -14.88)
    }

    InfoTarget {
        targetname: "5_control_beam_1"
        position: Qt.vector3d(-6.2, 1.5, -16.66)
    }

    Pendulum {
        body: map.model_85
        targetname: "control_door_shatter"
        position: Qt.vector3d(-8.39, -0.39, -9.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 1
        speed: 2
        rendermode: 2
        renderamt: 0
    }

    Pendulum {
        body: map.model_86
        targetname: "control_door_shatter"
        position: Qt.vector3d(-8.38, -0.98, -9.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 1
        rendermode: 2
        renderamt: 0
    }

    InfoDecal {
        position: Qt.vector3d(-8.32, -0.81, -9.62)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.73, -1.05, -9.5)
        source: "decals/_scorch1.png"
    }

    Render {
        targetname: "control_door_shatter"
        target: "control_door_shatter"
        position: Qt.vector3d(-8.82, -0.5, -8.78)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Headcrab {
        position: Qt.vector3d(-4.17, -0.98, -5.34)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Wall {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 60
    }

    HurtTrigger {
        body: map.model_88
        targetname: "crab_bake"
        dmg: 200
        damagetype: 256
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_89
        target: "crab_bake"
    }

    Explosion {
        targetname: "tipping_computer"
        position: Qt.vector3d(-3.76, -2.91, -10.59)
        magnitude: 150
        spawnflags: 1
    }

    Shake {
        targetname: "tipping_computer"
        position: Qt.vector3d(-3.15, -2.84, -10.58)
        amplitude: 8
        frequency: 100
        duration: 1.5
        radius: 10
    }

    ChangeLevelTrigger {
        body: map.model_90
        targetname: "change_level"
        nextMap: "c1a0e"
        landmark: "c1a0etoc"
    }

    Button {
        body: map.model_91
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
        body: map.model_92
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

    InfoDecal {
        position: Qt.vector3d(-5.12, -2.99, -5.6)
        source: "decals/_scorch1.png"
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.72, 1.4, -17.66)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_1"
        lightningEnd: "1_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.72, 1.05, -17.66)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_1"
        lightningEnd: "1_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.72, 1.4, -18.14)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_2"
        lightningEnd: "1_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.72, 1.05, -18.14)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_2"
        lightningEnd: "1_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.72, 1.4, -18.58)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_3"
        lightningEnd: "1_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.72, 1.05, -18.58)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_3"
        lightningEnd: "1_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.73, 1.4, -19)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_4"
        lightningEnd: "1_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
        spawnflags: 32
    }

    Beam {
        targetname: "1_control_beam_entity_1"
        position: Qt.vector3d(-6.73, 1.05, -19)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1_control_beam_4"
        lightningEnd: "1_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
        spawnflags: 32
    }

    MultiManager {
        targetname: "1_control_beam_entity_1mm"
        position: Qt.vector3d(-6.7, 1.42, -19.36)
        targets: [{ name: "control_room_shake", delay: 0 }, { name: "2_control_beam_entity_1mm", delay: 3 }, { name: "1_control_beam_hurt#1", delay: 1 }, { name: "1_control_beam_hurt", delay: 0 }, { name: "1_control_beam_entity_1#1", delay: 1 }, { name: "1_control_beam_entity_1", delay: 0 }]
    }

    InfoTarget {
        targetname: "1_control_beam_1"
        position: Qt.vector3d(-6.18, 1.5, -16.66)
    }

    InfoTarget {
        targetname: "1_control_beam_2"
        position: Qt.vector3d(-5.72, 0.16, -16.26)
    }

    InfoTarget {
        targetname: "1_control_beam_3"
        position: Qt.vector3d(-5.39, -0.4, -15.69)
    }

    InfoTarget {
        targetname: "1_control_beam_4"
        position: Qt.vector3d(-5.4, -0.88, -14.92)
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.18, 1.4, -17.66)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_1"
        lightningEnd: "4_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.18, 1.05, -17.66)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_1"
        lightningEnd: "4_control_beam_2"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.18, 1.4, -18.14)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_2"
        lightningEnd: "4_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.18, 1.05, -18.14)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_2"
        lightningEnd: "4_control_beam_3"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.18, 1.4, -18.58)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_3"
        lightningEnd: "4_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.18, 1.05, -18.58)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_3"
        lightningEnd: "4_control_beam_4"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.19, 1.4, -19)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_4"
        lightningEnd: "4_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#b4ff60"
        spawnflags: 32
    }

    Beam {
        targetname: "4_control_beam_entity_1"
        position: Qt.vector3d(-7.19, 1.05, -19)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "4_control_beam_4"
        lightningEnd: "4_control_beam_5"
        life: 0
        strikeTime: 1
        boltWidth: 25
        noiseAmplitude: 15
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#b9ffbe"
        spawnflags: 32
    }

    MultiManager {
        targetname: "4_control_beam_entity_1mm"
        position: Qt.vector3d(-7.16, 1.42, -19.36)
        targets: [{ name: "kill_shake", delay: 9 }, { name: "control_room_shake", delay: 7.8 }, { name: "control_door_shatter", delay: 7.8 }, { name: "4_control_beam_entity_1#1", delay: 8 }, { name: "4_control_beam_entity_1", delay: 7 }]
    }

    InfoTarget {
        targetname: "4_control_beam_4"
        position: Qt.vector3d(-5.89, -0.9, -11.82)
    }

    InfoTarget {
        targetname: "4_control_beam_3"
        position: Qt.vector3d(-5.52, -0.44, -13.54)
    }

    InfoTarget {
        targetname: "4_control_beam_2"
        position: Qt.vector3d(-5.4, 0.34, -15.14)
    }

    InfoTarget {
        targetname: "4_control_beam_1"
        position: Qt.vector3d(-6.64, 1.5, -16.66)
    }

    Shake {
        targetname: "control_room_shake"
        position: Qt.vector3d(-6.57, -0.82, -8.72)
        amplitude: 4
        frequency: 50
        duration: 1.5
        radius: 5
    }

    Breakable {
        body: map.model_93
        targetname: "control_door_shatter"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.36, -0.64, -9.53)
        maxs: Qt.vector3d(-8.26, -0.46, -8.91)
    }

    Breakable {
        body: map.model_94
        targetname: "control_door_shatter"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.36, -1.01, -9.54)
        maxs: Qt.vector3d(-8.26, -0.87, -8.92)
    }

    Explosion {
        targetname: "control_door_shatter"
        position: Qt.vector3d(-8.36, -1.36, -9.06)
        magnitude: 70
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(-4.19, -0.87, -4.3)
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
        position: Qt.vector3d(-4.19, -0.89, -4.3)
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
        position: Qt.vector3d(-4.19, -0.87, -4.3)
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
        position: Qt.vector3d(-4.19, -0.87, -4.3)
    }

    InfoTarget {
        targetname: "atarget2"
        position: Qt.vector3d(-4.53, -0.87, -4.3)
    }

    InfoTarget {
        targetname: "btarget2"
        position: Qt.vector3d(-4.48, -0.87, -4.47)
    }

    InfoTarget {
        targetname: "ctarget2"
        position: Qt.vector3d(-4.36, -0.87, -4.59)
    }

    InfoTarget {
        targetname: "dtarget2"
        position: Qt.vector3d(-4.19, -0.87, -4.64)
    }

    InfoTarget {
        targetname: "etarget2"
        position: Qt.vector3d(-4.02, -0.87, -4.59)
    }

    InfoTarget {
        targetname: "ftarget2"
        position: Qt.vector3d(-3.9, -0.87, -4.47)
    }

    InfoTarget {
        targetname: "gtarget2"
        position: Qt.vector3d(-3.85, -0.87, -4.3)
    }

    InfoTarget {
        targetname: "htarget2"
        position: Qt.vector3d(-3.9, -0.87, -4.13)
    }

    InfoTarget {
        targetname: "itarget2"
        position: Qt.vector3d(-4.02, -0.87, -4.01)
    }

    InfoTarget {
        targetname: "jtarget2"
        position: Qt.vector3d(-4.19, -0.87, -3.96)
    }

    InfoTarget {
        targetname: "ktarget2"
        position: Qt.vector3d(-4.36, -0.87, -4.01)
    }

    InfoTarget {
        targetname: "ltarget2"
        position: Qt.vector3d(-4.48, -0.87, -4.13)
    }

    MultiManager {
        targetname: "teleport_mm1"
        position: Qt.vector3d(-3.66, -0.83, -4.32)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "teleport_spawner", delay: 0.5 }, { name: "tele_sprite2", delay: 0 }, { name: "tele_sprite1", delay: 0 }, { name: "teleport_beam_chaos#1", delay: 1 }, { name: "teleport_beam_chaos", delay: 0 }, { name: "teleport_beams#1", delay: 1 }, { name: "teleport_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport_spawner"
        position: Qt.vector3d(-4.17, -0.89, -4.3)
        eulerRotation: Qt.vector3d(0, -89, 0)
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
        position: Qt.vector3d(-4.19, -0.69, -4.3)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(-4.19, -0.53, -4.3)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(-4.56, -0.72, -4.93)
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
        position: Qt.vector3d(-4.23, -0.72, -4.93)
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
        position: Qt.vector3d(-3.9, -0.72, -4.93)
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
        position: Qt.vector3d(-3.58, -0.72, -4.93)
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
        position: Qt.vector3d(-4.57, -0.72, -4.93)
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
        position: Qt.vector3d(-4.24, -0.72, -4.93)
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
        position: Qt.vector3d(-3.91, -0.72, -4.93)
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
        position: Qt.vector3d(-3.59, -0.72, -4.93)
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
        position: Qt.vector3d(-4.57, -0.72, -4.93)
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
        position: Qt.vector3d(-4.24, -0.72, -4.93)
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
        position: Qt.vector3d(-3.91, -0.72, -4.93)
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
        position: Qt.vector3d(-3.58, -0.72, -4.93)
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

    OnceTrigger {
        body: map.model_95
        target: "teleport_mm1"
    }

    RelayTrigger {
        targetname: "kill_shake"
        target: "control_room_shake"
        position: Qt.vector3d(-6.6, -0.8, -8.92)
    }

    Train {
        body: map.model_96
        targetname: "broken_airlock"
        target: "broken_airlock_path1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.4
        movesnd: 7
        stopsnd: 8
        mins: Qt.vector3d(1.12, -3.48, -14.64)
        maxs: Qt.vector3d(1.84, -2.52, -14.4)
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_99
        target: "consolers"
    }

    ScriptedSequence {
        targetname: "consoletalk4_script"
        position: Qt.vector3d(-0.4, -1.44, -1.65)
        entity: "console_guy"
        play: "converse1"
        moveTo: 1
        radius: 40.98
        angle: 90
        spawnflags: 32
    }

    MultiManager {
        targetname: "consolers"
        position: Qt.vector3d(-2.6, -0.68, -3.48)
        targets: [{ name: "console_script", delay: 10 }, { name: "consoletalk4", delay: 11.1 }, { name: "consoletalk3", delay: 5.6 }, { name: "consoletalk2", delay: 3.1 }, { name: "consoletalk1", delay: 1 }]
    }

    ScriptedSentence {
        targetname: "consoletalk1"
        position: Qt.vector3d(-2.56, -1.32, -1.98)
        entity: "freak"
        sentence: "!SC_CONSOLE1a"
        duration: 1.9
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 1.9
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "consoletalk2"
        position: Qt.vector3d(-2.56, -1.32, -2.38)
        entity: "console_guy"
        sentence: "!SC_CONSOLE2a"
        duration: 2.3
        refire: 3
        radius: 5.12
        attenuation: 2
        soundLength: 2.3
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "consoletalk3"
        position: Qt.vector3d(-2.57, -1.32, -2.76)
        entity: "freak"
        sentence: "!SC_CONSOLE3a"
        duration: 5.3
        refire: 3
        radius: 5.12
        attenuation: 2
        soundLength: 5.3
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "consoletalk4"
        position: Qt.vector3d(-2.57, -1.32, -3.16)
        entity: "console_guy"
        sentence: "!SC_CONSOLE4a"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 17.5
        spawnflags: 5
    }

    ScriptedSequence {
        targetname: "retinal_goodluck"
        target: "retinal_goodluck_sentence"
        position: Qt.vector3d(-2.78, -1.44, -7.84)
        entity: "monster_scientist"
        moveTo: 1
        radius: 1.5
        angle: 0
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "return_to_freak"
        position: Qt.vector3d(-0.75, -1.44, -1.65)
        entity: "console_guy"
        moveTo: 1
        radius: 1.5
        angle: 270
        killtarget: "trigger_for_retinal"
        spawnflags: 32
    }

    Breakable {
        body: map.model_100
        targetname: "edoor_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-4.54, -0.82, -1.14)
        maxs: Qt.vector3d(-4.5, -0.36, -0.8)
    }

    Scientist {
        targetname: "cprguy"
        position: Qt.vector3d(2.52, -3.6, -13.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 1
    }

    Barney {
        targetname: "cpree"
        position: Qt.vector3d(2.16, -3.6, -13.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSequence {
        targetname: "cpr"
        position: Qt.vector3d(2.39, -3.6, -12.5)
        entity: "cprguy"
        play: "cprscientistrevive"
        idle: "cprscientist"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "cpr"
        position: Qt.vector3d(2.34, -3.6, -12.7)
        entity: "cpree"
        play: "cprbarneyrevive"
        idle: "cprbarney"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_101
        target: "cpr"
        delay: 26
    }

    OnceTrigger {
        body: map.model_102
        target: "bzfight"
    }

    InfoDecal {
        targetname: "splatbz"
        position: Qt.vector3d(-7.01, -3.15, -10.07)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        targetname: "splatbz"
        position: Qt.vector3d(-7.01, -3.38, -9.88)
        source: "decals/_blood6.png"
    }

    RelayTrigger {
        targetname: "killzombie"
        target: "hidden_bully_on"
        position: Qt.vector3d(-6.3, -0.85, -10.19)
        killtarget: "bully"
    }

    Render {
        targetname: "hidden_bully_off"
        target: "hidden_bully"
        position: Qt.vector3d(-6.26, -0.77, -10.45)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "hidden_bully_on"
        target: "hidden_bully"
        position: Qt.vector3d(-5.94, -0.77, -10.45)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AutoTrigger {
        target: "hidden_bully_off"
        position: Qt.vector3d(-6.1, -0.77, -10.68)
        triggerstate: 1
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-9.59, -2.06, -12.63)
        source: "decals/_scorch2.png"
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Trigger {
        body: map.model_104
    }

    InfoLandmark {
        targetname: "c1a0etoc"
        position: Qt.vector3d(-11.2, 5.66, -16.68)
    }

    Player {
        id: player
        position: Qt.vector3d(-8.94, -15.46, 21.06)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    TeleportTrigger {
        body: map.model_105
        target: "start_c1a0c"
        master: "tele_start_ms"
    }

    InfoTarget {
        targetname: "start_c1a0c"
        position: Qt.vector3d(-6.14, -3.84, -12.57)
    }

    PathCorner {
        targetname: "broken_airlock_path1"
        target: "broken_airlock_path2"
        position: Qt.vector3d(1.48, -3, -14.53)
    }

    PathCorner {
        targetname: "broken_airlock_path2"
        target: "broken_airlock_path3"
        position: Qt.vector3d(1.11, -3, -14.53)
        wait: 0.1
        speed: 0.15
    }

    Button {
        body: map.model_106
        target: "broken_airlockmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.7, -3.25, -14.86)
        maxs: Qt.vector3d(0.94, -2.93, -14.79)
    }

    PathCorner {
        targetname: "broken_airlock_path3"
        target: "broken_airlock_path4"
        position: Qt.vector3d(1.42, -3, -14.53)
    }

    PathCorner {
        targetname: "broken_airlock_path4"
        target: "broken_airlock_path5"
        position: Qt.vector3d(1.21, -3, -14.53)
        wait: 0.3
        speed: 1
    }

    PathCorner {
        targetname: "broken_airlock_path5"
        target: "broken_airlock_path6"
        position: Qt.vector3d(1.31, -3, -14.53)
    }

    PathCorner {
        targetname: "broken_airlock_path6"
        target: "broken_airlock_path7"
        position: Qt.vector3d(0.9, -3, -14.53)
        speed: 5
        spawnflags: 1
    }

    PathCorner {
        targetname: "broken_airlock_path7"
        target: "broken_airlock_path8"
        position: Qt.vector3d(0.96, -3, -14.53)
        speed: 1
    }

    PathCorner {
        targetname: "broken_airlock_path7"
        target: "broken_airlock_path8"
        position: Qt.vector3d(0.84, -3, -14.53)
        speed: 1
    }

    OnceTrigger {
        body: map.model_107
        target: "broken_airlock"
    }

    MultipleTrigger {
        body: map.model_108
        targetname: "broken_airlock_denied_vox"
        target: "broken_airlock_denied_sound"
        wait: 10
    }

    AmbientGeneric {
        targetname: "broken_airlock_denied_sound"
        position: Qt.vector3d(1.91, -2.62, -14.84)
        message: "buttons/button2.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "broken_airlock_denied_vox"
        position: Qt.vector3d(0.25, -2.62, -14.81)
        message: "!na8"
        health: 10
        preset: 25
        spawnflags: 50
    }

    Spark {
        position: Qt.vector3d(0.76, -2.91, -14.73)
        spawnflags: 64
    }

    AutoTrigger {
        target: "broken_retinal"
        position: Qt.vector3d(0.51, -2.99, -14.89)
        triggerstate: 2
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "broken_airlockmm"
        position: Qt.vector3d(0.06, -2.82, -14.82)
        targets: [{ name: "broken_airlock", delay: 5 }, { name: "broken_retinal_debris", delay: 5 }, { name: "broken_retinal", delay: 4 }, { name: "kill_vox1", delay: 1.5 }, { name: "broken_airlock_denied_vox2", delay: 1.8 }, { name: "broken_airlock_denied_vox", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "broken_airlock_denied_vox2"
        position: Qt.vector3d(-0.02, -2.62, -15.04)
        message: "!na8"
        health: 10
        preset: 15
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "kill_vox1"
        position: Qt.vector3d(0, -3.08, -15.31)
        killtarget: "broken_airlock_denied_vox"
    }

    Breakable {
        body: map.model_109
        targetname: "broken_retinal_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.71, -3.07, -14.85)
        maxs: Qt.vector3d(0.92, -2.73, -14.64)
    }

    Wall {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        position: Qt.vector3d(-6.84, -2.38, -10.96)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 80
        rendercolor: "#ee0e02"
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
        body: map.model_111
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
        targets: [{ name: "retinal_scannerz#1", delay: 3 }, { name: "retinal_scannerz", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_112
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
        targets: [{ name: "retinal_scanner#1", delay: 3 }, { name: "retinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_113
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

    Trigger {
        body: map.model_114
    }

    Wall {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScientistDead {
        position: Qt.vector3d(1.1, -3.6, -16.08)
        eulerRotation: Qt.vector3d(0, 54, 0)
        modelBody: 3
    }

    Wall {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_120
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_122
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_123
        mins: Qt.vector3d(-7.39, -3.24, -21.85)
        maxs: Qt.vector3d(-7.07, 1.9, -21.81)
    }

    Wall {
        body: map.model_124
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Healthkit {
        position: Qt.vector3d(1.63, -3.6, -12.22)
    }

    Spark {
        position: Qt.vector3d(-13.28, -0.21, -3.49)
        spawnflags: 64
    }

    Wall {
        body: map.model_125
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AutoTrigger {
        target: "fade_in"
        position: Qt.vector3d(-9.6, -14.08, 18.56)
        triggerstate: 1
        delay: 0.5
        spawnflags: 1
    }

    MultiSource {
        targetname: "tele_start_ms"
        position: Qt.vector3d(-9.1, -14.72, 19.26)
    }

    RelayTrigger {
        targetname: "fade_in"
        target: "tele_start_ms"
        position: Qt.vector3d(-9.18, -14.72, 18.24)
        delay: 1
    }

    Fade {
        targetname: "fade_in"
        position: Qt.vector3d(-8.96, -14.08, 18.56)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 3
        duration: 2
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "consolers"
        target: "clutter_noise"
        position: Qt.vector3d(-1.17, -0.64, -1.12)
    }
}
