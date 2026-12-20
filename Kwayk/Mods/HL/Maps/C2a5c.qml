import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Surface Tension"
    skyname: "desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a5c/maps/lightmap.png")
    }

    Assets.C2a5c_map {
        id: map
    }

    Assets.C2a5c_map_hull0 {
        id: hull
    }

    Assets.C2a5c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5c/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(0.32, -3.12, -11.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -81, 0)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -81, 0)
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(8.56, -3.04, -2.4)
        source: "sprites/laserbeam.png"
        lightningStart: "a"
        lightningEnd: "b"
        life: 2
        strikeTime: 6
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#140ac8"
        spawnflags: 1
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(8.56, -3.04, -2.88)
        source: "sprites/laserbeam.png"
        lightningStart: "a"
        lightningEnd: "b"
        life: 2
        strikeTime: 6
        boltWidth: 10
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#140ac8"
        spawnflags: 1
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(9.04, -3.04, -2.88)
        source: "sprites/laserbeam.png"
        lightningStart: "c"
        lightningEnd: "d"
        life: 2
        strikeTime: 6
        boltWidth: 10
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#140ac8"
        spawnflags: 1
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(9.04, -3.04, -2.4)
        source: "sprites/laserbeam.png"
        lightningStart: "c"
        lightningEnd: "d"
        life: 2
        strikeTime: 6
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#140ac8"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "a"
        position: Qt.vector3d(10.88, -2.96, -1.52)
    }

    InfoTarget {
        targetname: "b"
        position: Qt.vector3d(6.8, -2.96, -2.16)
    }

    InfoTarget {
        targetname: "c"
        position: Qt.vector3d(9.92, -3.28, -6.64)
    }

    InfoTarget {
        targetname: "d"
        position: Qt.vector3d(6.88, -2.56, -3.52)
    }

    Spark {
        position: Qt.vector3d(6.8, -2.96, -2.32)
        maxDelay: 4
        spawnflags: 64
    }

    Spark {
        position: Qt.vector3d(6.8, -2.56, -3.68)
        maxDelay: 5
        spawnflags: 64
    }

    Spark {
        position: Qt.vector3d(10.88, -2.56, -1.36)
        maxDelay: 6
    }

    Door {
        body: map.model_3
        targetname: "xx"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        master: "xx_1"
        mins: Qt.vector3d(-9.12, -3.52, 7.03)
        maxs: Qt.vector3d(-8.48, -2.56, 7.04)
    }

    Rotating {
        body: map.model_4
        position: Qt.vector3d(0, -0.9, -6.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 600
        sounds: 1
        looped: true
        volume: 2
        spawnflags: 131
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-7.35, -1.11, 9.92)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.99, -1.59, 7.52)
        source: "decals/_crack2.png"
    }

    ChangeLevelTrigger {
        body: map.model_6
        nextMap: "c2a5d"
        landmark: "c2a5d"
    }

    InfoLandmark {
        targetname: "c2a5d"
        position: Qt.vector3d(7.76, -1.36, 2)
    }

    InfoDecal {
        position: Qt.vector3d(7.09, -0.95, 0.64)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.56, -0.95, 1.28)
        source: "decals/_scorch2.png"
    }

    InfoTarget {
        targetname: "sm_1"
        position: Qt.vector3d(6.52, -0.96, 1.24)
    }

    InfoTarget {
        targetname: "sm_2"
        position: Qt.vector3d(6.52, 0.96, 1.24)
    }

    Beam {
        position: Qt.vector3d(6.8, -0.08, 1.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "sm_2"
        lightningEnd: "sm_1"
        life: 0
        strikeTime: 10
        boltWidth: 120
        noiseAmplitude: 3
        textureScroll: 15
        framestart: 3
        framerate: 0
        renderamt: 60
        rendercolor: "#3c3c3c"
        spawnflags: 1
    }

    Pushable {
        body: map.model_7
        globalname: "c2a5d_6"
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Breakable {
        body: map.model_8
        globalname: "c2a5d_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(7.19, -3.36, 1.59)
        maxs: Qt.vector3d(7.83, -2.4, 2.07)
    }

    Pushable {
        body: map.model_9
        globalname: "c2a5d_4"
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Pushable {
        body: map.model_10
        globalname: "c2a5d_3"
        mins: Qt.vector3d(-0.32, -0.48, -0.24)
        maxs: Qt.vector3d(0.32, 0.48, 0.24)
    }

    Pushable {
        body: map.model_11
        globalname: "c2a5d_2"
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Pushable {
        body: map.model_12
        globalname: "c2a5d_1"
        mins: Qt.vector3d(-0.24, -0.24, -0.32)
        maxs: Qt.vector3d(0.24, 0.24, 0.32)
    }

    Door {
        body: map.model_13
        targetname: "xx"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        master: "xx_1"
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.16, -3.04, -7.96)
        maxs: Qt.vector3d(-3.52, -2.08, -7.92)
    }

    Door {
        body: map.model_14
        targetname: "xx"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lockedSound: 12
        master: "xx_1"
        mins: Qt.vector3d(9.9, -3.52, -6.88)
        maxs: Qt.vector3d(9.92, -2.56, -6.24)
    }

    InfoDecal {
        position: Qt.vector3d(-6.24, -2.39, -3.52)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.26, -2.57, 2.88)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.92, -2.79, 2.88)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.67, -2.41, 4.25)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.48, -0.07, 1.41)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.48, -0.08, 0.24)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.43, -1.46, 5.44)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.71, -1.88, 5.44)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.08, -1.75, 5.44)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.46, -3.09, 5.44)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.76, -2.6, 2.49)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(8, -1.21, 1.95)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(8, -2.72, 0.53)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.76, -1.67, -4.56)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.69, -1.59, -8)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.12, -1.78, -8)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.24, -0.78, -8.96)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.64, -1.47, -8)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.28, -2.64, -8)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.82, -0.81, -8.96)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.96, -0.73, -3.13)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.96, -2.43, -1.88)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.74, -0.32, 2.88)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.05, -2.38, 2.88)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.11, -2.57, 5.44)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.41, -1.37, 5.44)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.25, -1.62, 2.24)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.4, -0.7, -4.8)
        source: "decals/_crack4.png"
    }

    InfoDecal {
        position: Qt.vector3d(8, -1.08, 0.67)
        source: "decals/_water1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.43, -1.09, 5.44)
        source: "decals/_water1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.68, -2.57, 5.44)
        source: "decals/_water1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.98, -1.38, -8)
        source: "decals/_water1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.38, -2.6, -8)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.66, -2.59, -8)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.17, -1.07, 5.44)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.76, -1, -1.03)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.66, -2.36, -8.96)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.62, -3.1, 5.44)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.45, -1.14, 2.88)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.28, -3.52, 5.31)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.97, -3.52, 6.09)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.27, -3.52, 6.16)
        source: "decals/_bigblood2.png"
    }

    Illusionary {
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
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(7.52, -3.04, -4.32)
        source: "sprites/laserbeam.png"
        lightningStart: "fallentower_a"
        lightningEnd: "fallentower_b"
        life: 2
        strikeTime: 4
        boltWidth: 10
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#140ac8"
        spawnflags: 49
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(7.52, -3.04, -5.28)
        source: "sprites/laserbeam.png"
        lightningStart: "fallentower_a"
        lightningEnd: "fallentower_b"
        life: 2
        strikeTime: 6
        boltWidth: 15
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#a8a4fb"
        spawnflags: 49
    }

    InfoTarget {
        targetname: "fallentower_a"
        position: Qt.vector3d(5.76, -0.16, -4.8)
    }

    InfoTarget {
        targetname: "fallentower_b"
        position: Qt.vector3d(8.48, -3.04, -4.8)
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(8.48, -3.04, -3.52)
        source: "sprites/laserbeam.png"
        lightningStart: "tower_a"
        lightningEnd: "tower_b"
        life: 2
        strikeTime: 3.5
        boltWidth: 10
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 250
        radius: 2.56
        rendercolor: "#140ac8"
        spawnflags: 49
    }

    Beam {
        targetname: "beams"
        position: Qt.vector3d(9.6, -3.04, -3.52)
        source: "sprites/laserbeam.png"
        lightningStart: "tower_a"
        lightningEnd: "tower_b"
        life: 2
        strikeTime: 4.5
        boltWidth: 15
        noiseAmplitude: 100
        textureScroll: 20
        framestart: 0
        framerate: 0
        renderamt: 250
        radius: 2.56
        rendercolor: "#b0acfb"
        spawnflags: 49
    }

    InfoTarget {
        targetname: "tower_a"
        position: Qt.vector3d(9.12, 1.76, -3.52)
    }

    InfoTarget {
        targetname: "tower_b"
        position: Qt.vector3d(8.96, -2.88, -3.52)
    }

    HurtTrigger {
        body: map.model_20
        targetname: "beams"
        dmg: 100
        damagetype: 256
    }

    Speaker {
        position: Qt.vector3d(-1.28, -1.92, -9.6)
        health: 10
        phrases: [
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.5 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.6 },
            { record: "ambience/distantmortar3.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.15 },
            { record: "ambience/rifle2.wav", length: 1.8, volume: 0.2 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.1 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.1 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.3 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.15 },
            { record: "ambience/biggun1.wav", length: 1.1, volume: 0.2 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.6 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.3 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.1 },
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.15 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-5.76, -1.92, -1.28)
        health: 10
        phrases: [
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.5 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.6 },
            { record: "ambience/distantmortar3.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.15 },
            { record: "ambience/rifle2.wav", length: 1.8, volume: 0.2 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.1 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.1 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.3 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.15 },
            { record: "ambience/biggun1.wav", length: 1.1, volume: 0.2 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.6 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.3 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.1 },
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.15 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-7.68, -1.92, 6.4)
        health: 10
        phrases: [
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.5 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.6 },
            { record: "ambience/distantmortar3.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.15 },
            { record: "ambience/rifle2.wav", length: 1.8, volume: 0.2 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.1 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.1 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.3 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.15 },
            { record: "ambience/biggun1.wav", length: 1.1, volume: 0.2 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.6 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.3 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.1 },
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.15 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 }
        ]
    }

    Speaker {
        position: Qt.vector3d(4.8, 1.12, 3.52)
        health: 10
        phrases: [
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.5 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.6 },
            { record: "ambience/distantmortar3.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.15 },
            { record: "ambience/rifle2.wav", length: 1.8, volume: 0.2 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.1 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.1 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.3 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.15 },
            { record: "ambience/biggun1.wav", length: 1.1, volume: 0.2 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.6 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.3 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.1 },
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.15 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 }
        ]
    }

    WallToggle {
        body: map.model_21
        targetname: "can_expl4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(5.76, -3.52, -4.16)
        maxs: Qt.vector3d(6.72, -2.32, -3.2)
    }

    Breakable {
        body: map.model_22
        targetname: "can_expl4"
        target: "beams_ms_targ_b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 2
        mins: Qt.vector3d(5.76, -3.52, -2.88)
        maxs: Qt.vector3d(6.72, -2.32, -1.92)
    }

    RelayTrigger {
        targetname: "beams_ms"
        position: Qt.vector3d(7.36, -2.72, -1.76)
        killtarget: "beams"
    }

    MultiManager {
        targetname: "beams_ms_targ_a"
        position: Qt.vector3d(6.24, -2.24, -3.68)
        targets: [{ name: "explo_01", delay: 0 }, { name: "beams_ms", delay: 0 }]
    }

    MultiManager {
        targetname: "beams_ms_targ_b"
        position: Qt.vector3d(6.24, -2.24, -2.24)
        targets: [{ name: "explo_02", delay: 0 }, { name: "beams_ms", delay: 0 }]
    }

    Explosion {
        targetname: "explo_01"
        position: Qt.vector3d(6.24, -1.92, -3.68)
        magnitude: 200
    }

    ExplosiveBarrel {
        body: map.model_23
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_24
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_25
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Barney {
        targetname: "barney"
        position: Qt.vector3d(-4, -2.72, 6.88)
        eulerRotation: Qt.vector3d(0, -108, 0)
    }

    ScriptedSequence {
        targetname: "barn_seq"
        position: Qt.vector3d(-4, -3.52, 6.88)
        entity: "barney"
        play: "almost"
        idle: "almostidle"
        radius: 5.12
        angle: 247
        spawnflags: 40
    }

    OnceTrigger {
        body: map.model_27
        target: "barn_seq"
    }

    ShotgunItem {
        position: Qt.vector3d(-3.68, -3.52, 7.2)
    }

    Breakable {
        body: map.model_28
        targetname: "rubble2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8, -1.6, -0.8)
        maxs: Qt.vector3d(-6.4, -0.16, -0.64)
    }

    OnceTrigger {
        body: map.model_29
        target: "break2"
    }

    Breakable {
        body: map.model_30
        targetname: "rubble3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.04, -1.6, -6.56)
        maxs: Qt.vector3d(-6.88, -0.64, -5.76)
    }

    OnceTrigger {
        body: map.model_31
        target: "break3"
    }

    HurtTrigger {
        body: map.model_32
        targetname: "hurt3"
        dmg: 5
        damagetype: 1
        spawnflags: 2
    }

    MultiManager {
        targetname: "break3"
        position: Qt.vector3d(-6.08, -2.88, -7.2)
        targets: [{ name: "hurt3#1", delay: 1.5 }, { name: "hurt3", delay: 0.5 }, { name: "rubble3", delay: 0 }]
    }

    MultiManager {
        targetname: "break2"
        position: Qt.vector3d(-8.32, -2.88, -1.28)
        targets: [{ name: "hurt2#1", delay: 1.5 }, { name: "hurt2", delay: 0.5 }, { name: "rubble2", delay: 0 }]
    }

    HurtTrigger {
        body: map.model_33
        targetname: "hurt2"
        dmg: 5
        damagetype: 1
        spawnflags: 2
    }

    Breakable {
        body: map.model_34
        targetname: "rubble4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.08, -1.44, 2.88)
        maxs: Qt.vector3d(-9.12, -0.16, 3.04)
    }

    MultiManager {
        targetname: "break4"
        position: Qt.vector3d(-9.44, -2.88, 3.68)
        targets: [{ name: "hurt4#1", delay: 1.5 }, { name: "hurt4", delay: 0.5 }, { name: "rubble4", delay: 0 }]
    }

    HurtTrigger {
        body: map.model_35
        targetname: "hurt4"
        dmg: 5
        damagetype: 1
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_36
        target: "break4"
    }

    Illusionary {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    TrackTrain {
        body: map.model_38
        targetname: "plane"
        target: "plane1"
        position: Qt.vector3d(33.2, 8.08, -5.93)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        height: 0.04
        wheels: 0.5
        volume: 10
    }

    PathTrack {
        targetname: "plane1"
        target: "plane2"
        position: Qt.vector3d(29.44, 4.08, -5.12)
        speed: 30
    }

    PathTrack {
        targetname: "plane2"
        target: "plane3"
        position: Qt.vector3d(-26.72, 4.64, -3.04)
        speed: 2
    }

    Render {
        targetname: "plane_disappear"
        target: "plane"
        position: Qt.vector3d(-34.4, 4.64, -2)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    PathTrack {
        targetname: "plane3"
        position: Qt.vector3d(-30.72, 4.64, -2.4)
        netname: "plane_disappear"
        speed: 26
    }

    AmbientGeneric {
        targetname: "plane_wav"
        position: Qt.vector3d(8.32, -0.64, -8.32)
        message: "ambience/jetflyby1.wav"
        soundLength: 7.7
        health: 10
        spawnflags: 49
    }

    MultiManager {
        targetname: "plane_mm"
        position: Qt.vector3d(29.44, 3.2, -10.88)
        targets: [{ name: "plane", delay: 1 }, { name: "plane_wav", delay: 0 }]
    }

    TrackTrain {
        body: map.model_39
        targetname: "alienship"
        target: "alienship1"
        position: Qt.vector3d(34.07, 3.36, 11.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        height: 0.04
        wheels: 7
        volume: 10
        spawnflags: 2
    }

    PathTrack {
        targetname: "alienship1"
        target: "alienship2"
        position: Qt.vector3d(25.28, 4.08, 24)
        message: "alienship_wav"
        speed: 30
    }

    PathTrack {
        targetname: "alienship2"
        target: "alienship3"
        position: Qt.vector3d(15.68, 4.08, 2.24)
        speed: 20
    }

    PathTrack {
        targetname: "alienship3"
        target: "alienship4"
        position: Qt.vector3d(8.32, 4.08, -7.68)
        speed: 10
    }

    PathTrack {
        targetname: "alienship4"
        target: "alienship5"
        position: Qt.vector3d(3.84, 4.08, -9.92)
        message: "alien_maker1"
        speed: 5
    }

    PathTrack {
        targetname: "alienship5"
        target: "alienship6"
        position: Qt.vector3d(-5.92, 4.08, -10.56)
        message: "alien_maker2"
        speed: 7
    }

    PathTrack {
        targetname: "alienship6"
        target: "alienship7"
        position: Qt.vector3d(-10.56, 4.08, -8.32)
        speed: 30
    }

    PathTrack {
        targetname: "alienship7"
        target: "alienship8"
        position: Qt.vector3d(-33.92, 4.08, 1.6)
        speed: 3
    }

    PathTrack {
        targetname: "alienship8"
        position: Qt.vector3d(-36.16, 4.08, 4.16)
        netname: "ship_disappear"
        speed: 30
    }

    Render {
        targetname: "ship_disappear"
        target: "alienship"
        position: Qt.vector3d(-35.52, 4.64, 1.92)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    OnceTrigger {
        body: map.model_40
        target: "fliers"
    }

    MonsterMaker {
        targetname: "alien_maker1"
        position: Qt.vector3d(4.32, 3.2, -9.92)
        eulerRotation: Qt.vector3d(0, 69, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MultiManager {
        targetname: "fliers"
        position: Qt.vector3d(0.16, 0, -13.44)
        targets: [{ name: "alienship_wav", delay: 0.5 }, { name: "plane_mm", delay: 5 }, { name: "alienship", delay: 0 }]
    }

    MonsterMaker {
        targetname: "alien_maker2"
        position: Qt.vector3d(-5.44, 3.36, -10.56)
        eulerRotation: Qt.vector3d(0, -58, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    OnceTrigger {
        body: map.model_41
        target: "sniper1"
    }

    AmbientGeneric {
        targetname: "sniper1_shotwav"
        position: Qt.vector3d(-9.92, -1.2, 5.16)
        message: "ambience/rifle1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Illusionary {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Tank {
        body: map.model_45
        targetname: "sniper1"
        target: "sniper1_shotwav"
        position: Qt.vector3d(-10.14, -1.06, 5.62)
        eulerRotation: Qt.vector3d(0, -94, 0)
        yawrate: 300
        yawrange: 65
        pitchrate: 100
        pitchrange: 30
        firerate: 2
        spritescale: 0.5
        persistence: 1
        yawtolerance: 0
        pitchtolerance: 0
        bullet: 3
        barrel: 0.28
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 18
        mins: Qt.vector3d(-0.02, -0.01, -0.3)
        maxs: Qt.vector3d(0.02, 0.08, 0.1)
    }

    Breakable {
        body: map.model_46
        target: "mine9_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.56, -3.52, 3.76)
        maxs: Qt.vector3d(7.04, -3.5, 4.24)
    }

    MultiManager {
        targetname: "mine9_mm"
        position: Qt.vector3d(6.56, -3.36, 4)
        targets: [{ name: "mine9_hurt#1", delay: 1 }, { name: "mine9_hurt", delay: 0 }, { name: "mine9_expl", delay: 0 }, { name: "mine9_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.79, -3.52, 4.01)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.64, -3.28, 4.16)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.64, -3.28, 3.84)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.96, -3.28, 3.84)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.96, -3.28, 4.16)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.8, -3.28, 4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.8, -2.88, 4)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine9_expl_wav"
        position: Qt.vector3d(6.4, -2.96, 4)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.8, -2.96, 4)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_47
        targetname: "mine9_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine9_expl"
        position: Qt.vector3d(6.8, -3.12, 4)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_48
        target: "mine8_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.64, -3.52, 5.92)
        maxs: Qt.vector3d(3.12, -3.5, 6.4)
    }

    MultiManager {
        targetname: "mine8_mm"
        position: Qt.vector3d(2.64, -3.36, 6.16)
        targets: [{ name: "mine8_hurt#1", delay: 1 }, { name: "mine8_hurt", delay: 0 }, { name: "mine8_expl", delay: 0 }, { name: "mine8_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.87, -3.52, 6.17)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.72, -3.28, 6.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.72, -3.28, 6)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(3.04, -3.28, 6)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(3.04, -3.28, 6.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.88, -3.28, 6.16)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.88, -2.88, 6.16)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine8_expl_wav"
        position: Qt.vector3d(2.48, -2.96, 6.16)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.88, -2.96, 6.16)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_49
        targetname: "mine8_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.88, -3.12, 6.16)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_50
        target: "mine0_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.88, -3.52, 6.24)
        maxs: Qt.vector3d(7.36, -3.5, 6.72)
    }

    MultiManager {
        targetname: "mine0_mm"
        position: Qt.vector3d(6.88, -3.36, 6.48)
        targets: [{ name: "mine0_hurt#1", delay: 1 }, { name: "mine0_hurt", delay: 0 }, { name: "mine0_expl", delay: 0 }, { name: "mine0_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine0_expl"
        position: Qt.vector3d(7.11, -3.52, 6.49)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(6.96, -3.28, 6.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(6.96, -3.28, 6.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(7.28, -3.28, 6.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(7.28, -3.28, 6.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(7.12, -3.28, 6.48)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine0_expl"
        position: Qt.vector3d(7.12, -2.88, 6.48)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine0_expl_wav"
        position: Qt.vector3d(6.72, -2.96, 6.48)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine0_expl"
        position: Qt.vector3d(7.12, -2.96, 6.48)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_51
        targetname: "mine0_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine0_expl"
        position: Qt.vector3d(7.12, -3.12, 6.48)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_52
        target: "mine4_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4.96, -3.52, 6)
        maxs: Qt.vector3d(5.44, -3.5, 6.48)
    }

    MultiManager {
        targetname: "mine4_mm"
        position: Qt.vector3d(4.96, -3.36, 6.24)
        targets: [{ name: "mine4_hurt#1", delay: 1 }, { name: "mine4_hurt", delay: 0 }, { name: "mine4_expl", delay: 0 }, { name: "mine4_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.19, -3.52, 6.25)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.04, -3.28, 6.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.04, -3.28, 6.08)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.36, -3.28, 6.08)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.36, -3.28, 6.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.2, -3.28, 6.24)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.2, -2.88, 6.24)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine4_expl_wav"
        position: Qt.vector3d(4.8, -2.96, 6.24)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.2, -2.96, 6.24)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_53
        targetname: "mine4_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine4_expl"
        position: Qt.vector3d(5.2, -3.12, 6.24)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_54
        target: "mine5_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.88, -3.52, 8)
        maxs: Qt.vector3d(3.36, -3.5, 8.48)
    }

    MultiManager {
        targetname: "mine5_mm"
        position: Qt.vector3d(2.88, -3.36, 8.24)
        targets: [{ name: "mine5_hurt#1", delay: 1 }, { name: "mine5_hurt", delay: 0 }, { name: "mine5_expl", delay: 0 }, { name: "mine5_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine5_expl"
        position: Qt.vector3d(3.11, -3.52, 8.25)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(2.96, -3.28, 8.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(2.96, -3.28, 8.08)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(3.28, -3.28, 8.08)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(3.28, -3.28, 8.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(3.12, -3.28, 8.24)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine5_expl"
        position: Qt.vector3d(3.12, -2.88, 8.24)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine5_expl_wav"
        position: Qt.vector3d(2.72, -2.96, 8.24)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine5_expl"
        position: Qt.vector3d(3.12, -2.96, 8.24)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_55
        targetname: "mine5_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine5_expl"
        position: Qt.vector3d(3.12, -3.12, 8.24)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_56
        target: "mine6_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.64, -3.52, 2)
        maxs: Qt.vector3d(9.12, -3.5, 2.48)
    }

    MultiManager {
        targetname: "mine6_mm"
        position: Qt.vector3d(8.64, -3.36, 2.24)
        targets: [{ name: "mine6_hurt#1", delay: 1 }, { name: "mine6_hurt", delay: 0 }, { name: "mine6_expl", delay: 0 }, { name: "mine6_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine6_expl"
        position: Qt.vector3d(8.87, -3.52, 2.25)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(8.72, -3.28, 2.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(8.72, -3.28, 2.08)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(9.04, -3.28, 2.08)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(9.04, -3.28, 2.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(8.88, -3.28, 2.24)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine6_expl"
        position: Qt.vector3d(8.88, -2.88, 2.24)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine6_expl_wav"
        position: Qt.vector3d(8.48, -2.96, 2.24)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine6_expl"
        position: Qt.vector3d(8.88, -2.96, 2.24)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_57
        targetname: "mine6_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine6_expl"
        position: Qt.vector3d(8.88, -3.12, 2.24)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Tank {
        body: map.model_58
        targetname: "sniper2"
        target: "sniper2_shotwav"
        position: Qt.vector3d(9.44, -1.26, 3.54)
        eulerRotation: Qt.vector3d(0, 16, 0)
        yawrate: 300
        yawrange: 65
        pitchrate: 100
        pitchrange: 50
        firerate: 2
        spritescale: 0.5
        persistence: 1
        yawtolerance: 0
        pitchtolerance: 0
        bullet: 3
        firespread: 0
        barrel: 0.28
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 19
        mins: Qt.vector3d(-0.02, -0.01, -0.3)
        maxs: Qt.vector3d(0.02, 0.08, 0.1)
    }

    Breakable {
        body: map.model_59
        target: "sniper_die1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 3
        mins: Qt.vector3d(-10.4, -1.28, 5.44)
        maxs: Qt.vector3d(-10.32, -0.76, 5.68)
    }

    MultiManager {
        targetname: "sniper_die1"
        position: Qt.vector3d(-10.64, -1.08, 4.96)
        targets: [{ name: "sniper1_die_wav", delay: 0 }, { name: "sniper1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "sniper1_die_wav"
        position: Qt.vector3d(-10.64, -1.08, 5.24)
        message: "hgrunt/gr_die2.wav"
        soundLength: 2.3
        health: 10
        spawnflags: 56
    }

    RelayTrigger {
        targetname: "sniper_die1"
        position: Qt.vector3d(-10.92, -1.08, 4.96)
        triggerstate: 1
        killtarget: "sniper1"
    }

    InfoDecal {
        targetname: "sniper1_die_wav"
        position: Qt.vector3d(-10.08, -1.15, 5.63)
        source: "decals/_bigblood2.png"
    }

    Illusionary {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        targetname: "sniper2_die_wav"
        position: Qt.vector3d(9.06, -1.08, 4.08)
        message: "hgrunt/gr_die2.wav"
        soundLength: 2.3
        health: 10
        spawnflags: 56
    }

    RelayTrigger {
        targetname: "sniper_die2"
        position: Qt.vector3d(8.78, -1.08, 4.36)
        triggerstate: 1
        killtarget: "sniper2"
    }

    MultiManager {
        targetname: "sniper_die2"
        position: Qt.vector3d(8.78, -1.08, 4.08)
        targets: [{ name: "sniper2_die_wav", delay: 0 }, { name: "sniper2", delay: 0 }]
    }

    InfoDecal {
        targetname: "sniper2_die_wav"
        position: Qt.vector3d(9.45, -1.15, 3.52)
        source: "decals/_bigblood2.png"
    }

    Breakable {
        body: map.model_61
        target: "sniper_die2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 3
        mins: Qt.vector3d(9.32, -1.44, 3.84)
        maxs: Qt.vector3d(9.56, -0.96, 3.92)
    }

    AmbientGeneric {
        targetname: "sniper2_shotwav"
        position: Qt.vector3d(9.24, -1.2, 3.38)
        message: "ambience/rifle1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    TripmineMine {
        position: Qt.vector3d(-0.88, -3.04, 9.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-5.2, -3.28, -6.96)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Illusionary {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_64
        targetname: "c2a5cexit"
        nextMap: "c2a5b"
        landmark: "c2a5_c"
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "c2a5_c"
        position: Qt.vector3d(0.48, -1.04, -15.04)
    }

    MultipleTrigger {
        body: map.model_65
        target: "enddoor"
        wait: 6
        master: "enddoor_ms"
    }

    TransitionTrigger {
        body: map.model_66
        targetname: "c2a5_c"
    }

    Door {
        body: map.model_67
        targetname: "enddoor"
        netname: "c2a5cexit"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1.5
        lip: 0.16
        wait: 1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-0.48, -3.52, -14.56)
        maxs: Qt.vector3d(1.44, -1.6, -14.4)
    }

    Scientist {
        targetname: "scientist"
        position: Qt.vector3d(7.68, -3.36, 0.64)
        eulerRotation: Qt.vector3d(0, 95, 0)
        modelBody: -1
        triggerCondition: 10
        triggerTarget: "sci_speak_relay"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "alienship_wav"
        position: Qt.vector3d(7.68, -0.64, -8.32)
        message: "ambience/alienflyby1.wav"
        soundLength: 7.5
        health: 10
        spawnflags: 49
    }

    Breakable {
        body: map.model_68
        target: "mine3_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.04, -3.52, -10.72)
        maxs: Qt.vector3d(3.52, -3.5, -10.24)
    }

    MultiManager {
        targetname: "mine3_mm"
        position: Qt.vector3d(3.04, -3.36, -10.48)
        targets: [{ name: "mine3_hurt#1", delay: 1 }, { name: "mine3_hurt", delay: 0 }, { name: "mine3_expl", delay: 0 }, { name: "mine3_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.27, -3.52, -10.47)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.12, -3.28, -10.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.12, -3.28, -10.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.44, -3.28, -10.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.44, -3.28, -10.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.28, -3.28, -10.48)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine9_expl"
        position: Qt.vector3d(3.28, -2.88, -10.48)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine3_expl_wav"
        position: Qt.vector3d(2.88, -2.96, -10.48)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.28, -2.96, -10.48)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_69
        targetname: "mine3_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine3_expl"
        position: Qt.vector3d(3.28, -3.12, -10.48)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_70
        target: "mine2_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.24, -3.52, -9.92)
        maxs: Qt.vector3d(6.72, -3.5, -9.44)
    }

    MultiManager {
        targetname: "mine2_mm"
        position: Qt.vector3d(6.24, -3.36, -9.68)
        targets: [{ name: "mine2_hurt#1", delay: 1 }, { name: "mine2_hurt", delay: 0 }, { name: "mine2_expl", delay: 0 }, { name: "mine2_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.47, -3.52, -9.67)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.32, -3.28, -9.52)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.32, -3.28, -9.84)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.64, -3.28, -9.84)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.64, -3.28, -9.52)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.48, -3.28, -9.68)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.48, -2.88, -9.68)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine2_expl_wav"
        position: Qt.vector3d(6.08, -2.96, -9.68)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.48, -2.96, -9.68)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_71
        targetname: "mine2_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine2_expl"
        position: Qt.vector3d(6.48, -3.12, -9.68)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_72
        target: "mine1_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.56, -3.52, -10.72)
        maxs: Qt.vector3d(9.04, -3.5, -10.24)
    }

    MultiManager {
        targetname: "mine1_mm"
        position: Qt.vector3d(8.56, -3.36, -10.48)
        targets: [{ name: "mine1_hurt#1", delay: 1 }, { name: "mine1_hurt", delay: 0 }, { name: "mine1_expl", delay: 0 }, { name: "mine1_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.79, -3.52, -10.47)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.64, -3.28, -10.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.64, -3.28, -10.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.96, -3.28, -10.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.96, -3.28, -10.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.8, -3.28, -10.48)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine2_expl"
        position: Qt.vector3d(8.8, -2.88, -10.48)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine1_expl_wav"
        position: Qt.vector3d(8.4, -2.96, -10.48)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.8, -2.96, -10.48)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_73
        targetname: "mine1_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine1_expl"
        position: Qt.vector3d(8.8, -3.12, -10.48)
        amplitude: 10
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    TripmineMine {
        position: Qt.vector3d(-6.56, -4.08, 2.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-6.32, -4.08, 0.08)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSentence {
        targetname: "barn_seq"
        position: Qt.vector3d(-3.68, -2.72, 6.56)
        entity: "barney"
        sentence: "!BA_HELPME"
        listener: "player"
        duration: 9
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 9.1
        spawnflags: 4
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

    Trigger {
        body: map.model_77
    }

    Trigger {
        body: map.model_78
    }

    AutoTrigger {
        target: "enddoor_ms"
        position: Qt.vector3d(-0.48, -2.56, -15.2)
        delay: 2
        spawnflags: 1
    }

    MultiSource {
        targetname: "enddoor_ms"
        target: "enddoor"
        position: Qt.vector3d(-0.8, -2.56, -15.2)
    }

    MusicTarget {
        position: Qt.vector3d(-5.76, -4.08, 1.12)
        health: 20
        radius: 3.2
    }
}
