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
        value: Qt.resolvedUrl("../Assets/maps/c2a5d/maps/lightmap.png")
    }

    Assets.C2a5d_map {
        id: map
    }

    Assets.C2a5d_map_hull0 {
        id: hull
    }

    Assets.C2a5d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5d/meshes/solid_0_hull0_mesh.mesh")
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(-0.96, -11.52, -3.36)
        maxs: Qt.vector3d(-0.32, -10.24, -2.72)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(-0.64, -11.52, -0.48)
        maxs: Qt.vector3d(0, -10.88, 0.16)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(-1.28, -11.52, 0.16)
        maxs: Qt.vector3d(-0.64, -10.24, 0.8)
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(-4.16, -11.52, -3.2)
        maxs: Qt.vector3d(-3.52, -10.24, -2.56)
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 9
        mins: Qt.vector3d(-2.08, -11.52, -4.64)
        maxs: Qt.vector3d(-1.44, -10.88, -4)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(-4.48, -11.52, -2.56)
        maxs: Qt.vector3d(-3.84, -10.88, -1.92)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c2a5e"
        position: Qt.vector3d(-11.92, -11.44, 5.36)
    }

    ChangeLevelTrigger {
        body: map.model_8
        nextMap: "c2a5e"
        landmark: "c2a5e"
    }

    Player {
        id: player
        position: Qt.vector3d(6.88, -1.12, 1.12)
        eulerRotation: Qt.vector3d(0, -133, 0)
    }

    Pushable {
        body: map.model_9
        globalname: "c2a5d_1"
        mins: Qt.vector3d(-0.24, -0.24, -0.32)
        maxs: Qt.vector3d(0.24, 0.24, 0.32)
    }

    Pushable {
        body: map.model_10
        globalname: "c2a5d_2"
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Pushable {
        body: map.model_11
        globalname: "c2a5d_3"
        mins: Qt.vector3d(-0.32, -0.48, -0.24)
        maxs: Qt.vector3d(0.32, 0.48, 0.24)
    }

    Pushable {
        body: map.model_12
        globalname: "c2a5d_6"
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Breakable {
        body: map.model_13
        globalname: "c2a5d_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(7.19, -3.36, 1.59)
        maxs: Qt.vector3d(7.83, -2.4, 2.07)
    }

    Pushable {
        body: map.model_14
        globalname: "c2a5d_4"
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    ChangeLevelTrigger {
        body: map.model_15
        nextMap: "c2a5c"
        landmark: "c2a5d"
    }

    InfoLandmark {
        targetname: "c2a5d"
        position: Qt.vector3d(7.76, -1.36, 2)
    }

    TripmineMine {
        position: Qt.vector3d(5.36, -3.14, 0.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Pushable {
        body: map.model_16
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Pushable {
        body: map.model_17
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    RotatingDoor {
        body: map.model_18
        position: Qt.vector3d(5.44, -2.88, 1.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 100
        wait: -1
        movesnd: 9
        spawnflags: 16
    }

    RotatingDoor {
        body: map.model_19
        position: Qt.vector3d(3.55, -3.04, 3.65)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 85
        speed: 100
        wait: -1
        movesnd: 9
    }

    TripmineMine {
        position: Qt.vector3d(5.36, -2.88, -3.2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Breakable {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(1.92, -3.52, 3.12)
        maxs: Qt.vector3d(2.56, -2.24, 3.76)
    }

    RotatingDoor {
        body: map.model_21
        position: Qt.vector3d(3.62, -2.4, -5.62)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 87
        speed: 60
        wait: -1
        movesnd: 9
    }

    TripmineMine {
        position: Qt.vector3d(1.44, -3.04, -6.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Pushable {
        body: map.model_22
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_23
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Pushable {
        body: map.model_24
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    Pushable {
        body: map.model_25
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_26
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Door {
        body: map.model_27
        targetname: "lift_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.9
        lip: 0.48
        wait: 4
        dmg: 500
        movesnd: 5
        stopsnd: 7
        spawnflags: 33
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-2.88, -20.04, -3.28)
        maxs: Qt.vector3d(-1.12, -11.52, -1.52)
    }

    Breakable {
        body: map.model_28
        target: "death_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-3.28, -3.44, -6.48)
        maxs: Qt.vector3d(-2.64, -2.8, -5.84)
    }

    Breakable {
        body: map.model_29
        target: "death_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(0.56, -3.52, -1.6)
        maxs: Qt.vector3d(1.84, -2.88, -0.96)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(1.76, -3.52, -1.6)
        maxs: Qt.vector3d(2.96, -2.24, -0.32)
    }

    TripmineMine {
        position: Qt.vector3d(2, -2, -2.56)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-0.72, -3.44, 0.16)
        maxs: Qt.vector3d(-0.64, -2.32, 0.68)
    }

    Breakable {
        body: map.model_32
        target: "top_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-1.6, -3.44, 0.96)
        maxs: Qt.vector3d(-0.64, -2.32, 1.04)
    }

    Breakable {
        body: map.model_33
        target: "top_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-1.6, -3.44, 0.08)
        maxs: Qt.vector3d(-0.64, -2.32, 0.16)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-1.6, -3.44, 0.16)
        maxs: Qt.vector3d(-1.52, -2.32, 0.96)
    }

    Breakable {
        body: map.model_35
        targetname: "top_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(-1.6, -2.32, 0.08)
        maxs: Qt.vector3d(-0.64, -2.24, 1.04)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-1.6, -3.52, 0.08)
        maxs: Qt.vector3d(-0.64, -3.44, 1.04)
    }

    TripmineMine {
        position: Qt.vector3d(-1.12, -3.14, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    TripmineMine {
        position: Qt.vector3d(-5.46, -3.06, 3.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(-4.8, -3.52, 0.16)
        maxs: Qt.vector3d(-4.16, -2.24, 0.8)
    }

    TripmineMine {
        position: Qt.vector3d(-6.48, -2.34, 0.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Illusionary {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
        rendermode: 4
        renderamt: 255
    }

    TripmineMine {
        position: Qt.vector3d(-3.08, -3.24, -1.44)
        eulerRotation: Qt.vector3d(0, 0, -90)
    }

    InfoTarget {
        targetname: "p_2"
        position: Qt.vector3d(-3.08, -3.24, -3.48)
    }

    BarneyDead {
        position: Qt.vector3d(-2.88, -3.52, 0.88)
        eulerRotation: Qt.vector3d(0, -145, 0)
        pose: 2
    }

    InfoDecal {
        position: Qt.vector3d(-2.88, -3.52, 0.86)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.76, -3.52, -6.22)
        source: "decals/_bigblood2.png"
    }

    BarneyDead {
        position: Qt.vector3d(-1.76, -3.52, -6.24)
        eulerRotation: Qt.vector3d(0, -37, 0)
        pose: 2
    }

    InfoDecal {
        position: Qt.vector3d(-1.77, -2.69, -7.68)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.82, -3.52, -6.85)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.82, -3.24, -7.68)
        source: "decals/_blood3.png"
    }

    Button {
        body: map.model_39
        target: "lift_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.26
        sounds: 9
        unlockedSound: 1
        master: "ms1"
        mins: Qt.vector3d(-1.08, -3.16, -2.48)
        maxs: Qt.vector3d(-1, -2.92, -2.32)
    }

    Pushable {
        body: map.model_40
        mins: Qt.vector3d(-0.32, -0.24, -0.24)
        maxs: Qt.vector3d(0.32, 0.24, 0.24)
    }

    InfoTarget {
        targetname: "s_2"
        position: Qt.vector3d(-1.84, -3.44, -6.16)
    }

    InfoTarget {
        targetname: "s_1"
        position: Qt.vector3d(-1.84, -1.92, -6.16)
    }

    Beam {
        position: Qt.vector3d(-1.84, -2.8, -6.08)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s_1"
        lightningEnd: "s_2"
        life: 0
        strikeTime: 10
        boltWidth: 70
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 2
        framerate: 0
        renderamt: 50
        rendercolor: "#464646"
        spawnflags: 1
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-0.72, -3.44, 0.68)
        maxs: Qt.vector3d(-0.64, -2.32, 1)
    }

    EnvSound {
        position: Qt.vector3d(6.8, -2.24, 1.12)
        radius: 2.56
        roomtype: 18
    }

    InfoTarget {
        targetname: "u_2"
        position: Qt.vector3d(-2.92, -3.44, 0.8)
    }

    Beam {
        position: Qt.vector3d(-2.96, -2.8, 0.92)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "u_1"
        lightningEnd: "u_2"
        life: 0
        strikeTime: 10
        boltWidth: 70
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 2
        framerate: 0
        renderamt: 50
        rendercolor: "#464646"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "u_1"
        position: Qt.vector3d(-2.92, -1.92, 0.8)
    }

    Breakable {
        body: map.model_42
        target: "death_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-1.28, -3.52, -6.08)
        maxs: Qt.vector3d(-0.64, -2.88, -5.44)
    }

    MultipleTrigger {
        body: map.model_43
        target: "ms1"
        wait: 10
    }

    MultiSource {
        targetname: "ms1"
        position: Qt.vector3d(-1.2, -3.2, -2.64)
    }

    InfoTarget {
        targetname: "sm_1"
        position: Qt.vector3d(6.52, -0.96, 1.24)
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

    InfoTarget {
        targetname: "sm_2"
        position: Qt.vector3d(6.52, 0.96, 1.24)
    }

    Pushable {
        body: map.model_44
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(1.92, -3.52, 2.48)
        maxs: Qt.vector3d(2.56, -2.88, 3.12)
    }

    TripmineItem {
        position: Qt.vector3d(2.24, -2.16, 3.28)
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(-6, -11.52, -0.8)
        maxs: Qt.vector3d(-5.36, -10.88, -0.16)
    }

    Breakable {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(-6, -11.52, -0.16)
        maxs: Qt.vector3d(-5.36, -10.24, 0.48)
    }

    Breakable {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 16
        mins: Qt.vector3d(-5.36, -11.52, -0.16)
        maxs: Qt.vector3d(-4.72, -10.88, 0.48)
    }

    Spark {
        position: Qt.vector3d(-5.12, -9.69, -2.4)
        maxDelay: 6
    }

    Breakable {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(2.76, -2.88, -5.16)
        maxs: Qt.vector3d(3.4, -2.4, -4.68)
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1.92, -2.88, -6.2)
        maxs: Qt.vector3d(2.56, -1.92, -5.72)
    }

    TripmineMine {
        position: Qt.vector3d(0.48, -3.14, -1.32)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    TripmineMine {
        position: Qt.vector3d(-1.12, -3.14, 1.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    TripmineMine {
        position: Qt.vector3d(-3.2, -3.14, -3.48)
        eulerRotation: Qt.vector3d(0, 90, -90)
    }

    TripmineMine {
        position: Qt.vector3d(-3.08, -2.76, -3.36)
        eulerRotation: Qt.vector3d(180, 0, -90)
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1.6, -2.88, -3.12)
        maxs: Qt.vector3d(2.24, -1.92, -2.64)
    }

    TripmineMine {
        position: Qt.vector3d(1.44, -1.84, -0.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    TripmineMine {
        position: Qt.vector3d(5.36, -2.58, -6.72)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Breakable {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 18
        spawnflags: 256
        mins: Qt.vector3d(0.64, -3.52, -5.12)
        maxs: Qt.vector3d(1.28, -2.56, -4.48)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -81, 0)
    }

    Door {
        body: map.model_53
        targetname: "lift_small"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        lip: 0.16
        wait: -1
        movesnd: 6
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-6.72, -3.68, -3.36)
        maxs: Qt.vector3d(-5.12, -2.24, -1.76)
    }

    Pushable {
        body: map.model_54
        target: "death_3"
        mins: Qt.vector3d(-0.32, -0.47, -0.32)
        maxs: Qt.vector3d(0.32, 0.47, 0.32)
    }

    Button {
        body: map.model_55
        target: "lift_small"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-5.28, -2.4, -1.28)
        maxs: Qt.vector3d(-5.2, -2, -1.12)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 6
        mins: Qt.vector3d(-6.72, -2.64, -0.48)
        maxs: Qt.vector3d(-6.56, -1.36, 0.48)
    }

    Breakable {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 6
        mins: Qt.vector3d(-6.72, -2.64, -1.44)
        maxs: Qt.vector3d(-6.56, -1.36, -0.48)
    }

    TripmineMine {
        position: Qt.vector3d(-6.16, -1.44, -3.28)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    ExplosiveBarrel {
        body: map.model_58
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_59
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_60
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    TripmineMine {
        position: Qt.vector3d(-4.36, -3.14, -4.24)
        eulerRotation: Qt.vector3d(0, -65, 0)
    }

    Fade {
        targetname: "leveldead_fade"
        position: Qt.vector3d(-3.84, -3.36, -1.92)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 15
        duration: 3
    }

    Shake {
        targetname: "leveldead_shake1"
        position: Qt.vector3d(-3.84, -3.36, -2.32)
        amplitude: 10
        frequency: 2.5
        duration: 2
        radius: 5
        spawnflags: 1
    }

    MultiManager {
        targetname: "leveldead_mm"
        position: Qt.vector3d(-4.16, -3.36, -2.08)
        targets: [{ name: "leveldead_shake5", delay: 4.5 }, { name: "leveldead_shake4", delay: 4 }, { name: "leveldead_shake3", delay: 3.5 }, { name: "leveldead_shake2", delay: 3 }, { name: "leveldead_shake1", delay: 2 }, { name: "leveldead_hurt", delay: 0 }, { name: "leveldead_loadsaved", delay: 9 }, { name: "leveldead_fade", delay: 3.5 }]
    }

    Headcrab {
        targetname: "leveldead_loadsaved"
        position: Qt.vector3d(-3.36, -3.36, -2.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_61
        targetname: "leveldead_hurt"
        dmg: 1000
        damagetype: 64
        spawnflags: 2
    }

    Breakable {
        body: map.model_62
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(5.28, -2.84, -3.28)
        maxs: Qt.vector3d(5.44, -2.8, -3.12)
    }

    Breakable {
        body: map.model_63
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(5.28, -3.1, 0.56)
        maxs: Qt.vector3d(5.44, -3.06, 0.72)
    }

    Breakable {
        body: map.model_64
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.36, -2.96, -6.72)
        maxs: Qt.vector3d(1.52, -2.92, -6.56)
    }

    Breakable {
        body: map.model_65
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.92, -1.96, -2.64)
        maxs: Qt.vector3d(2.08, -1.92, -2.48)
    }

    Breakable {
        body: map.model_66
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.36, -1.8, -0.48)
        maxs: Qt.vector3d(1.52, -1.76, -0.32)
    }

    Breakable {
        body: map.model_67
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.4, -3.1, -1.4)
        maxs: Qt.vector3d(0.56, -3.06, -1.24)
    }

    Breakable {
        body: map.model_68
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.2, -3.1, -0.08)
        maxs: Qt.vector3d(-1.04, -3.06, 0.08)
    }

    Breakable {
        body: map.model_69
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.2, -3.1, 1.04)
        maxs: Qt.vector3d(-1.04, -3.06, 1.2)
    }

    Breakable {
        body: map.model_70
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.54, -3.02, 3.36)
        maxs: Qt.vector3d(-5.38, -2.98, 3.52)
    }

    Breakable {
        body: map.model_71
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.28, -3.1, -3.56)
        maxs: Qt.vector3d(-3.12, -3.06, -3.4)
    }

    Breakable {
        body: map.model_72
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.16, -2.72, -3.44)
        maxs: Qt.vector3d(-3, -2.68, -3.28)
    }

    Breakable {
        body: map.model_73
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.16, -3.2, -1.52)
        maxs: Qt.vector3d(-3, -3.16, -1.36)
    }

    Breakable {
        body: map.model_74
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.24, -1.4, -3.36)
        maxs: Qt.vector3d(-6.08, -1.36, -3.2)
    }

    Breakable {
        body: map.model_75
        target: "leveldead_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.56, -2.3, 0.24)
        maxs: Qt.vector3d(-6.4, -2.26, 0.4)
    }

    Shake {
        targetname: "leveldead_shake2"
        position: Qt.vector3d(-3.84, -3.36, -2.48)
        amplitude: 10
        frequency: 2.5
        duration: 2
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "leveldead_shake3"
        position: Qt.vector3d(-3.84, -3.36, -2.64)
        amplitude: 10
        frequency: 2.5
        duration: 2
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "leveldead_shake4"
        position: Qt.vector3d(-3.84, -3.36, -2.8)
        amplitude: 10
        frequency: 2.5
        duration: 2
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "leveldead_shake5"
        position: Qt.vector3d(-3.84, -3.36, -2.96)
        amplitude: 16
        frequency: 255
        duration: 2
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "leveldead_shake1"
        position: Qt.vector3d(-3.68, -3.36, -2.32)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "leveldead_shake2"
        position: Qt.vector3d(-3.68, -3.36, -2.48)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "leveldead_shake3"
        position: Qt.vector3d(-3.68, -3.36, -2.64)
        message: "weapons/explode4.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "leveldead_shake4"
        position: Qt.vector3d(-3.68, -3.36, -2.8)
        message: "weapons/explode5.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "leveldead_shake5"
        position: Qt.vector3d(-3.68, -3.36, -2.96)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 49
    }

    Sprite {
        targetname: "leveldead_shake1"
        position: Qt.vector3d(-0.56, -2.24, -5.36)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "leveldead_shake2"
        position: Qt.vector3d(-2.4, -2.24, 2.88)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "leveldead_shake3"
        position: Qt.vector3d(-0.56, -2.24, -2.48)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "leveldead_shake4"
        position: Qt.vector3d(-2.4, -2.24, -0.88)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "leveldead_shake5"
        position: Qt.vector3d(-3.52, -3.36, -2.96)
        message: "weapons/explode4.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    Sprite {
        targetname: "leveldead_shake2"
        position: Qt.vector3d(-1.92, -2.24, 2.08)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "leveldead_shake4"
        position: Qt.vector3d(-2, -2.24, -0.24)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "leveldead_shake3"
        position: Qt.vector3d(-0.24, -2.24, -3.28)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "leveldead_shake1"
        position: Qt.vector3d(-0.08, -2.24, -6)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Fade {
        targetname: "leveldead_shake5"
        position: Qt.vector3d(-3.84, -3.36, -1.6)
        rendercolor: "#ffffff"
        renderamt: 255
        holdtime: 15
        duration: 0.5
    }

    ScriptedSentence {
        targetname: "sci_speak"
        position: Qt.vector3d(7.2, -3.36, 0.8)
        entity: "scientist"
        sentence: "!SC_BOOBIE"
        listener: "player"
        duration: 10
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 17.7
        spawnflags: 4
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ExplosiveBarrel {
        body: map.model_78
        globalname: "c2a5debar1"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_79
        globalname: "c2a5debar2"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_80
        globalname: "c2a5debar3"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_81
        globalname: "c2a5debar4"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    HurtTrigger {
        body: map.model_82
        dmg: 10
        damagetype: 2097152
    }

    Sprite {
        position: Qt.vector3d(-3.24, -10.78, 5.48)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-3.16, -10.73, 5.48)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-3.08, -10.68, 5.48)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.12, -10.62, 5.36)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(-10.92, -9.84, 6.08)
        message: "ambience/drips.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    Breakable {
        body: map.model_84
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-4.64, -11.52, 0.32)
        maxs: Qt.vector3d(-4, -10.88, 0.96)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(-4.32, -10.72, 0.64)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-4.32, -11.2, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_85
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-0.64, -11.52, -1.44)
        maxs: Qt.vector3d(0, -10.88, -0.8)
    }

    Explosion {
        targetname: "crateexpl2"
        position: Qt.vector3d(-0.32, -10.72, -1.12)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl2"
        position: Qt.vector3d(-0.32, -11.2, -1.12)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    OnceTrigger {
        body: map.model_86
        target: "sci_speak"
    }

    HumanGrunt {
        targetname: "chase_grunt1"
        netname: "squad_chase"
        position: Qt.vector3d(-11.68, -11.52, 6.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    HumanGrunt {
        targetname: "chase_grunt2"
        netname: "squad_chase"
        position: Qt.vector3d(-11.68, -11.52, 5.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 32
    }

    Barney {
        targetname: "chase_barney"
        position: Qt.vector3d(-8.64, -11.52, 6.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSequence {
        targetname: "chase_barney_seq_idle"
        target: "chase_barney_seq_act"
        position: Qt.vector3d(-8.64, -11.52, 6.08)
        entity: "chase_barney"
        idle: "idle1"
        radius: 5.12
        angle: 270
    }

    ScriptedSequence {
        targetname: "chase_grunt1_seq_idle"
        position: Qt.vector3d(-11.68, -11.52, 6.56)
        entity: "chase_grunt1"
        idle: "idle1"
        radius: 5.12
        angle: 270
    }

    ScriptedSequence {
        targetname: "chase_grunt2_seq_idle"
        position: Qt.vector3d(-11.68, -11.52, 6.24)
        entity: "chase_grunt2"
        idle: "idle1"
        radius: 5.12
        angle: 270
    }

    ScriptedSequence {
        targetname: "chase_barney_seq_act"
        position: Qt.vector3d(-1.92, -11.52, -0.64)
        entity: "chase_barney"
        moveTo: 2
        radius: 5.12
        angle: 132
        spawnflags: 32
    }

    OnceTrigger {
        body: map.model_87
        target: "chase_mm"
    }

    ScriptedSequence {
        targetname: "chase_grunt2_seq_act"
        position: Qt.vector3d(-3.68, -11.52, 3.2)
        entity: "chase_grunt2"
        moveTo: 2
        radius: 5.12
        angle: 11
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "chase_grunt1_seq_act"
        position: Qt.vector3d(-2.56, -11.52, 1.6)
        entity: "chase_grunt1"
        moveTo: 2
        radius: 5.12
        angle: 11
        spawnflags: 2
    }

    MultiManager {
        targetname: "chase_mm"
        position: Qt.vector3d(-3.2, -10.56, 1.6)
        targets: [{ name: "chase_grunt1_seq_act", delay: 1.8 }, { name: "chase_grunt2_seq_act", delay: 1.5 }, { name: "chase_grunt2_seq_idle", delay: 0 }, { name: "chase_grunt1_seq_idle", delay: 0 }, { name: "chase_barney_wav", delay: 0 }, { name: "chase_barney_seq_idle", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "chase_barney_wav"
        position: Qt.vector3d(-5.76, -10.62, 6.4)
        message: "barney/c1a4_ba_octo3.wav"
        soundLength: 3
        health: 10
        spawnflags: 56
    }

    Door {
        body: map.model_88
        targetname: "door_neveropen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(-4.16, -3.04, -7.84)
        maxs: Qt.vector3d(-3.52, -2.08, -7.76)
    }

    Door {
        body: map.model_89
        targetname: "door_neveropen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(-0.64, -3.52, -7.92)
        maxs: Qt.vector3d(1.28, -2.08, -7.84)
    }

    Door {
        body: map.model_90
        targetname: "door_neveropen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(-0.64, -3.52, 4)
        maxs: Qt.vector3d(1.28, -2.08, 4.08)
    }

    Headcrab {
        position: Qt.vector3d(-4.08, -3.52, -3.52)
        eulerRotation: Qt.vector3d(0, -37, 0)
    }

    Headcrab {
        targetname: "leveldead_loadsaved"
        position: Qt.vector3d(-5.84, -2.56, -0.96)
        eulerRotation: Qt.vector3d(0, -171, 0)
        spawnflags: 1
    }

    HumanGrunt {
        netname: "squad_chase"
        position: Qt.vector3d(-14, -11.52, 5.52)
        eulerRotation: Qt.vector3d(0, -123, 0)
        spawnflags: 35
    }

    HornetgunItem {
        position: Qt.vector3d(-3.2, -11.17, -0.96)
        eulerRotation: Qt.vector3d(0, 172, 0)
    }

    Trigger {
        body: map.model_91
    }

    Trigger {
        body: map.model_92
    }

    Trigger {
        body: map.model_93
    }

    Breakable {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1.6, -3.52, 1.36)
        maxs: Qt.vector3d(2.24, -2.88, 2)
    }

    Breakable {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(2.24, -3.52, 0.08)
        maxs: Qt.vector3d(3.52, -2.88, 2)
    }

    LoadSaved {
        targetname: "leveldead_loadsaved"
        position: Qt.vector3d(-4.16, -3.36, -1.6)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 0
        loadtime: 0
    }

    MusicTrigger {
        body: map.model_96
        health: 27
    }
}
