import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On A Rail"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a2b1/maps/lightmap.png")
    }

    Assets.C2a2b1_map {
        id: map
    }

    Assets.C2a2b1_map_hull0 {
        id: hull
    }

    Assets.C2a2b1_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2b1/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#0a1302"
        fogDensity: 0.0375
    }

    TrackChange {
        body: map.model_1
        targetname: "trainlift"
        position: Qt.vector3d(5.44, 5, 34.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        toptrack: "trainlift2"
        bottomtrack: "trainlift1"
        train: "train"
        angle: 720
        height: 9.12
        speed: 0.5
        movesnd: 8
        stopsnd: 4
        volume: 0.85
        spawnflags: 10
        mins: Qt.vector3d(-1.28, -5.12, -1.28)
        maxs: Qt.vector3d(1.28, 5.28, 1.28)
    }

    EnvSound {
        position: Qt.vector3d(4.16, 1.76, 34.52)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(3.2, 1.76, 34.52)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(3.76, 1.76, 34.52)
        message: "ambience/wind2.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    PathTrack {
        targetname: "trainlift1"
        position: Qt.vector3d(5.44, 1.08, 34.52)
        netname: "trainliftmm"
    }

    PathTrack {
        targetname: "gruntlift2"
        position: Qt.vector3d(5.44, 12.92, 36.94)
        spawnflags: 8
    }

    Illusionary {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Train {
        body: map.model_3
        targetname: "gruntlift"
        target: "gruntlift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.5
        movesnd: 6
        stopsnd: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(4.4, 3.48, 36.12)
        maxs: Qt.vector3d(6.48, 4.12, 37.76)
    }

    PathTrack {
        targetname: "gruntlift1"
        target: "gruntlift2"
        position: Qt.vector3d(5.44, 3.64, 36.94)
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanGrunt {
        position: Qt.vector3d(7.16, 3.68, 33.52)
        eulerRotation: Qt.vector3d(0, 55, 0)
    }

    Illusionary {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanGrunt {
        position: Qt.vector3d(4.84, 3.68, 36.76)
        eulerRotation: Qt.vector3d(0, -86, 0)
        spawnflags: 3
    }

    HumanGrunt {
        position: Qt.vector3d(5.84, 3.68, 37.04)
        eulerRotation: Qt.vector3d(0, -86, 0)
        spawnflags: 3
    }

    PathTrack {
        targetname: "z3trackend7"
        target: "trainlift1"
        position: Qt.vector3d(3.96, 1.08, 34.52)
    }

    PathTrack {
        targetname: "trainlift2"
        target: "train3"
        position: Qt.vector3d(5.44, 10.32, 34.52)
    }

    PathTrack {
        targetname: "train3"
        target: "train4"
        position: Qt.vector3d(6.88, 10.32, 34.52)
        message: "gruntlift"
    }

    PathTrack {
        targetname: "train4"
        target: "train5"
        position: Qt.vector3d(10.68, 10.32, 34.52)
        message: "gruntlift"
    }

    MultiManager {
        targetname: "trainliftmm"
        position: Qt.vector3d(5.44, 3.72, 37.84)
        targets: [{ name: "trainlift", delay: 0 }, { name: "gruntlift", delay: 4 }]
    }

    Illusionary {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MomentaryRotatingButton {
        body: map.model_9
        target: "bar1"
        position: Qt.vector3d(-6.86, 3.04, 26.75)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 22
        returnspeed: 0
        sounds: 3
        spawnflags: 64
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.08, 0.01)
    }

    Door {
        body: map.model_10
        targetname: "bar1"
        globalname: "c2a2a_crane"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.15
        lip: 1.9
        wait: 2
        movesnd: 5
        stopsnd: 6
        mins: Qt.vector3d(-4.26, 1.4, 25.84)
        maxs: Qt.vector3d(-3.7, 3.32, 26.28)
    }

    Illusionary {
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

    Ladder {
        brush: map.model_13
        mins: Qt.vector3d(-4.6, -0.12, 28.36)
        maxs: Qt.vector3d(-4.28, 0.92, 28.4)
    }

    EnvSound {
        position: Qt.vector3d(-4, 1.76, 28.64)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-4, 1.76, 27.68)
        radius: 0.32
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-7.24, 1.76, 23.6)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-6.28, 1.76, 23.6)
        radius: 0.32
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-0.68, 1.76, 23.56)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-1.64, 1.76, 23.56)
        radius: 0.32
        roomtype: 18
    }

    Barnacle {
        position: Qt.vector3d(-6.04, 3.68, 27.68)
        eulerRotation: Qt.vector3d(0, -2, 0)
    }

    MultiManager {
        targetname: "z3trackend"
        position: Qt.vector3d(-0.67, 2.32, 24.52)
        targets: [{ name: "z3trackend1", delay: 0 }, { name: "z3track1h", delay: 0 }]
    }

    PathTrack {
        targetname: "z3trackend1"
        target: "z3trackend2"
        position: Qt.vector3d(-2.08, 1.08, 23.56)
        altpath: "z3track1h"
        spawnflags: 4
    }

    PathTrack {
        targetname: "z3trackend2"
        target: "z3trackend3"
        position: Qt.vector3d(-3.36, 1.08, 24.2)
    }

    PathTrack {
        targetname: "z3trackend3"
        target: "z3trackend4"
        position: Qt.vector3d(-4, 1.08, 25.48)
    }

    Illusionary {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PathTrack {
        targetname: "z3trackend4"
        target: "z3trackend5"
        position: Qt.vector3d(-4, 1.08, 32.6)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "z3trackend5"
        target: "z3trackend6"
        position: Qt.vector3d(-3.36, 1.08, 33.88)
    }

    PathTrack {
        targetname: "z3trackend6"
        target: "z3trackend7"
        position: Qt.vector3d(-2.08, 1.08, 34.52)
        altpath: "z3trackend2"
    }

    ChangeLevelTrigger {
        body: map.model_15
        nextMap: "c2a2a"
        landmark: "c2a2ac2a2b1"
    }

    InfoLandmark {
        targetname: "c2a2ac2a2b1"
        position: Qt.vector3d(-4, 2.56, 29.88)
    }

    Headcrab {
        position: Qt.vector3d(-7.44, 1.24, 20.24)
        eulerRotation: Qt.vector3d(0, -69, 0)
        spawnflags: 3
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.56, 1.24, 19.72)
        eulerRotation: Qt.vector3d(0, -69, 0)
        spawnflags: 3
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.24, 1.24, 19.56)
        eulerRotation: Qt.vector3d(0, -69, 0)
        spawnflags: 3
    }

    Player {
        id: player
        position: Qt.vector3d(-2.8, 1.92, 34.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathTrack {
        targetname: "train7"
        target: "train8a"
        position: Qt.vector3d(15.8, 10.28, 32.6)
    }

    PathTrack {
        targetname: "train6"
        target: "train7"
        position: Qt.vector3d(15.16, 10.28, 33.88)
    }

    PathTrack {
        targetname: "train6b"
        target: "train7b"
        position: Qt.vector3d(21.16, 10.28, 34.52)
        spawnflags: 4
    }

    PathTrack {
        targetname: "train7b"
        target: "train8b"
        position: Qt.vector3d(22.44, 10.28, 33.88)
    }

    PathTrack {
        targetname: "train8b"
        target: "train9b1"
        position: Qt.vector3d(23.08, 10.28, 32.6)
        altpath: "z3trackend2"
    }

    PathTrack {
        targetname: "train5"
        target: "train6b"
        position: Qt.vector3d(13.88, 10.28, 34.52)
        altpath: "train6"
        message: "gruntboard"
    }

    PathTrack {
        targetname: "train12"
        target: "train13"
        position: Qt.vector3d(20.12, 10.28, 14.52)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "train11"
        target: "train12"
        position: Qt.vector3d(18.84, 10.28, 15.16)
    }

    PathTrack {
        targetname: "train10"
        target: "train11"
        position: Qt.vector3d(18.2, 10.28, 16.44)
        altpath: "z3trackend2"
    }

    PathTrack {
        targetname: "z3track2i"
        target: "z3track2j"
        position: Qt.vector3d(18.2, 10.28, 16.44)
    }

    PathTrack {
        targetname: "train15"
        target: "train16"
        position: Qt.vector3d(25.92, 10.28, 12.6)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "train14"
        target: "train15"
        position: Qt.vector3d(25.28, 10.28, 13.88)
    }

    PathTrack {
        targetname: "train13"
        target: "train14"
        position: Qt.vector3d(24, 10.28, 14.52)
        altpath: "z3trackend2"
    }

    PathTrack {
        targetname: "z3track2i"
        target: "z3track2j"
        position: Qt.vector3d(24, 10.28, 14.52)
    }

    PathTrack {
        targetname: "train16"
        target: "train17"
        position: Qt.vector3d(25.92, 10.28, 6.8)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "train17"
        target: "train18"
        position: Qt.vector3d(25.28, 10.28, 5.52)
    }

    PathTrack {
        targetname: "train18"
        target: "train19"
        position: Qt.vector3d(24, 10.28, 4.88)
        altpath: "z3trackend2"
    }

    PathTrack {
        targetname: "z3track2i"
        target: "z3track2j"
        position: Qt.vector3d(24, 10.28, 4.88)
    }

    Illusionary {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pushable {
        body: map.model_24
        mins: Qt.vector3d(-0.22, -0.27, -0.21)
        maxs: Qt.vector3d(0.22, 0.27, 0.21)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(20.44, 10.68, 28.24)
        eulerRotation: Qt.vector3d(0, 78, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(20.8, 10.68, 29.04)
        eulerRotation: Qt.vector3d(0, 78, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(19.84, 10.68, 27.4)
        eulerRotation: Qt.vector3d(0, 78, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(25.88, 10.68, 29.28)
        eulerRotation: Qt.vector3d(0, 78, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(27.68, 12.48, 21.32)
        eulerRotation: Qt.vector3d(0, -4, 0)
        weapons: 5
    }

    MultiManager {
        targetname: "gvsftrackswitchmm"
        position: Qt.vector3d(11.31, 11.52, 33.56)
        targets: [{ name: "train5", delay: 0 }]
    }

    PathTrack {
        targetname: "train8"
        target: "train9"
        position: Qt.vector3d(15.8, 10.28, 22.6)
        spawnflags: 1
    }

    PathTrack {
        targetname: "train9"
        target: "train10"
        position: Qt.vector3d(18.2, 10.28, 20.12)
    }

    PathTrack {
        targetname: "train9b"
        target: "train9"
        position: Qt.vector3d(23.08, 10.28, 24.92)
        spawnflags: 1
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(19.16, 10.44, 29.44)
        maxs: Qt.vector3d(20.04, 11.72, 29.48)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(19.16, 10.44, 28.56)
        maxs: Qt.vector3d(20.04, 10.48, 29.44)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(20.04, 10.44, 28.84)
        maxs: Qt.vector3d(20.08, 11.72, 29.48)
    }

    Pushable {
        body: map.model_35
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_36
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    HumanGrunt {
        position: Qt.vector3d(23.36, 10.68, 0.04)
        eulerRotation: Qt.vector3d(0, -8, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(23.88, 12.48, 18.72)
        eulerRotation: Qt.vector3d(0, -101, 0)
    }

    InfoLandmark {
        targetname: "c2a2b1c2a2c"
        position: Qt.vector3d(22.08, 11.16, 14.56)
    }

    ChangeLevelTrigger {
        body: map.model_37
        nextMap: "c2a2c"
        landmark: "c2a2b1c2a2c"
    }

    ChangeLevelTrigger {
        body: map.model_38
        nextMap: "c2a2c"
        landmark: "c2a2b1c2a2c-2"
    }

    InfoLandmark {
        targetname: "c2a2b1c2a2c-2"
        position: Qt.vector3d(26.24, 12.92, 18.72)
    }

    Ladder {
        brush: map.model_39
        mins: Qt.vector3d(6.96, 0.52, 34.36)
        maxs: Qt.vector3d(7, 3.64, 34.68)
    }

    Ladder {
        brush: map.model_40
        mins: Qt.vector3d(7.64, 3.64, 37.84)
        maxs: Qt.vector3d(7.96, 11.72, 37.88)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(7.48, 4, 36.12)
    }

    Mp5clipItem {
        position: Qt.vector3d(7.48, 3.68, 36.44)
    }

    Mp5clipItem {
        position: Qt.vector3d(7.48, 3.68, 36.8)
    }

    EnvSound {
        position: Qt.vector3d(7.84, 4.24, 35.6)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(7.84, 4.24, 36.52)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(7.84, 11.2, 36.52)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(7.84, 11.2, 35.6)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(10.84, 10.92, 34.52)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(10.28, 10.92, 34.52)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(9.88, 10.92, 34.52)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(7.8, 13.52, 33.08)
        radius: 0.32
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(6.84, 13.52, 33.08)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(13.12, 13.04, 32.8)
        radius: 0.32
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(13.12, 12.97, 31.88)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(27.92, 11.12, 26.12)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(27.92, 11.12, 25.16)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(18.2, 11.12, 19.68)
        radius: 0.32
        roomtype: 12
    }

    HurtTrigger {
        body: map.model_41
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_42
        dmg: 20
        damagetype: 256
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanGrunt {
        position: Qt.vector3d(25.76, 12.48, 7.88)
        eulerRotation: Qt.vector3d(0, 176, 0)
    }

    Illusionary {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AlienSlave {
        position: Qt.vector3d(13.68, 10.6, 28.64)
        eulerRotation: Qt.vector3d(0, -87, 0)
    }

    Cockroach {
        position: Qt.vector3d(14.08, 10.52, 30.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.4, 10.52, 30.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.88, 10.52, 29.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(29.61, 10.52, 22.59)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(29.81, 10.52, 23.39)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_45
        globalname: "c2a2b1book7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(23.28, 13.02, 16.72)
        maxs: Qt.vector3d(23.48, 13.18, 16.88)
    }

    Breakable {
        body: map.model_46
        globalname: "c2a2b1book6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(23.04, 13.02, 16.72)
        maxs: Qt.vector3d(23.28, 13.18, 16.88)
    }

    Breakable {
        body: map.model_47
        globalname: "c2a2b1book5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(22.84, 13.02, 16.72)
        maxs: Qt.vector3d(23.04, 13.18, 16.88)
    }

    Breakable {
        body: map.model_48
        globalname: "c2a2b1book9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(22.84, 12.82, 16.72)
        maxs: Qt.vector3d(23.08, 12.98, 16.88)
    }

    Breakable {
        body: map.model_49
        globalname: "c2a2b1book8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.6, 12.82, 16.72)
        maxs: Qt.vector3d(22.84, 12.98, 16.88)
    }

    Breakable {
        body: map.model_50
        globalname: "c2a2b1book10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(23.32, 12.82, 16.72)
        maxs: Qt.vector3d(23.48, 12.98, 16.88)
    }

    Breakable {
        body: map.model_51
        globalname: "c2a2b1book11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.6, 12.62, 16.72)
        maxs: Qt.vector3d(22.76, 12.78, 16.88)
    }

    Breakable {
        body: map.model_52
        globalname: "c2a2b1book12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(23.16, 12.62, 16.72)
        maxs: Qt.vector3d(23.48, 12.78, 16.88)
    }

    Breakable {
        body: map.model_53
        globalname: "c2a2b1book13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.6, 12.42, 16.72)
        maxs: Qt.vector3d(22.92, 12.58, 16.88)
    }

    Breakable {
        body: map.model_54
        globalname: "c2a2b1book14"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.92, 12.42, 16.72)
        maxs: Qt.vector3d(23.2, 12.58, 16.88)
    }

    Breakable {
        body: map.model_55
        globalname: "c2a2b1book15"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(23.2, 12.42, 16.72)
        maxs: Qt.vector3d(23.48, 12.58, 16.88)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_57
        globalname: "c2a2b1box2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.36, 12.68, 14.2)
        maxs: Qt.vector3d(31.58, 12.84, 14.42)
    }

    Breakable {
        body: map.model_58
        globalname: "c2a2b1box3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.22, 12.92, 14.18)
        maxs: Qt.vector3d(31.48, 13.08, 14.44)
    }

    Breakable {
        body: map.model_59
        globalname: "c2a2b1box1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(30.8, 12.36, 14.48)
        maxs: Qt.vector3d(31.08, 12.52, 14.76)
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_61
        globalname: "c2a2b1box5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.36, 12.68, 12.4)
        maxs: Qt.vector3d(31.58, 12.84, 12.62)
    }

    Breakable {
        body: map.model_62
        globalname: "c2a2b1box6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(30.76, 12.68, 12.4)
        maxs: Qt.vector3d(31.06, 12.84, 12.62)
    }

    Breakable {
        body: map.model_63
        globalname: "c2a2b1box4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(30.84, 12.44, 12.34)
        maxs: Qt.vector3d(31.12, 12.6, 12.62)
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_65
        globalname: "c2a2b1box8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.32, 12.68, 10.4)
        maxs: Qt.vector3d(31.54, 12.84, 10.62)
    }

    Breakable {
        body: map.model_66
        globalname: "c2a2b1box9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.18, 12.92, 10.38)
        maxs: Qt.vector3d(31.44, 13.08, 10.64)
    }

    Breakable {
        body: map.model_67
        globalname: "c2a2b1box7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(30.76, 12.44, 10.38)
        maxs: Qt.vector3d(31.04, 12.6, 10.66)
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_69
        globalname: "c2a2b1box14"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.74, 12.68, 13.38)
        maxs: Qt.vector3d(29.96, 12.84, 13.6)
    }

    Breakable {
        body: map.model_70
        globalname: "c2a2b1box13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.74, 12.68, 13.9)
        maxs: Qt.vector3d(29.96, 12.84, 14.2)
    }

    Breakable {
        body: map.model_71
        globalname: "c2a2b1box15"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(29.64, 12.36, 12.44)
        maxs: Qt.vector3d(29.92, 12.52, 12.72)
    }

    Breakable {
        body: map.model_72
        globalname: "c2a2b1trash"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        mins: Qt.vector3d(23.6, 12.36, 20.12)
        maxs: Qt.vector3d(23.96, 12.92, 20.48)
    }

    ArmorCharger {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(3.68, 13.32, 35.52)
        maxs: Qt.vector3d(3.76, 13.8, 35.84)
    }

    Breakable {
        body: map.model_74
        globalname: "c2a2b1book1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(20.88, 12.62, 19.16)
        maxs: Qt.vector3d(21.04, 12.8, 19.32)
    }

    Breakable {
        body: map.model_75
        globalname: "c2a2b1book2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(20.88, 12.62, 18.44)
        maxs: Qt.vector3d(21.04, 12.8, 18.76)
    }

    Breakable {
        body: map.model_76
        globalname: "c2a2b1book3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(21.04, 12.42, 18.84)
        maxs: Qt.vector3d(21.2, 12.6, 19.32)
    }

    Pushable {
        body: map.model_77
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_78
        target: "xxx"
        globalname: "c2a2b1radio"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 6
        mins: Qt.vector3d(28.48, 12.68, 23.16)
        maxs: Qt.vector3d(28.72, 13.62, 23.48)
    }

    Breakable {
        body: map.model_79
        globalname: "c2a2b1table"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(26.84, 12.37, 22.32)
        maxs: Qt.vector3d(27.48, 12.78, 23.52)
    }

    Mp5clipItem {
        position: Qt.vector3d(27.16, 12.92, 22.4)
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_81
        globalname: "c2a2b1box11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.78, 12.68, 11.46)
        maxs: Qt.vector3d(30, 12.84, 11.76)
    }

    Breakable {
        body: map.model_82
        globalname: "c2a2b1box10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.76, 12.92, 11.04)
        maxs: Qt.vector3d(30.02, 13.08, 11.3)
    }

    Breakable {
        body: map.model_83
        targetname: "middle_file_1"
        globalname: "c2a2b1cab2part2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.48, 12.69, 19.84)
        maxs: Qt.vector3d(21.91, 13, 20.27)
    }

    Breakable {
        body: map.model_84
        target: "bottom_file_1"
        globalname: "c2a2b1cab2side2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.47, 12.37, 19.84)
        maxs: Qt.vector3d(21.69, 13.32, 20.06)
    }

    Breakable {
        body: map.model_85
        target: "bottom_file_1"
        globalname: "c2a2b1cab2side1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.69, 12.37, 20.06)
        maxs: Qt.vector3d(21.91, 13.32, 20.28)
    }

    Breakable {
        body: map.model_86
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.47, 12.37, 20.06)
        maxs: Qt.vector3d(21.69, 13.32, 20.28)
    }

    Breakable {
        body: map.model_87
        targetname: "bottom_file_1"
        globalname: "c2a2b1cab2part3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.48, 12.37, 19.84)
        maxs: Qt.vector3d(21.91, 12.68, 20.27)
    }

    Breakable {
        body: map.model_88
        targetname: "top_file_1"
        globalname: "c2a2b1cab2part1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.49, 13.01, 19.84)
        maxs: Qt.vector3d(21.91, 13.32, 20.26)
    }

    Breakable {
        body: map.model_89
        target: "top_file_1"
        globalname: "c2a2b1cab2side3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.48, 13.32, 19.84)
        maxs: Qt.vector3d(21.91, 13.33, 20.27)
    }

    Breakable {
        body: map.model_90
        target: "bottom_file_1"
        globalname: "c2a2b1cab1side2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.84, 12.37, 20.2)
        maxs: Qt.vector3d(22.06, 13.32, 20.42)
    }

    Breakable {
        body: map.model_91
        target: "bottom_file_1"
        globalname: "c2a2b1cab1side1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(22.06, 12.37, 20.42)
        maxs: Qt.vector3d(22.28, 13.32, 20.64)
    }

    Breakable {
        body: map.model_92
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.84, 12.37, 20.42)
        maxs: Qt.vector3d(22.06, 13.32, 20.64)
    }

    Breakable {
        body: map.model_93
        targetname: "bottom_file_1"
        globalname: "c2a2b1cab1part3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.85, 12.37, 20.2)
        maxs: Qt.vector3d(22.28, 12.68, 20.63)
    }

    Breakable {
        body: map.model_94
        targetname: "top_file_1"
        globalname: "c2a2b1cab1part1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.86, 13.01, 20.2)
        maxs: Qt.vector3d(22.28, 13.32, 20.62)
    }

    Breakable {
        body: map.model_95
        target: "top_file_1"
        globalname: "c2a2b1cab1side3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.85, 13.32, 20.2)
        maxs: Qt.vector3d(22.28, 13.33, 20.63)
    }

    Breakable {
        body: map.model_96
        targetname: "middle_file_1"
        globalname: "c2a2b1cab1part2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.85, 12.69, 20.2)
        maxs: Qt.vector3d(22.28, 13, 20.63)
    }

    EnvSound {
        position: Qt.vector3d(-1.52, 1.84, 34.52)
        radius: 0.32
        roomtype: 12
    }

    AlienSlave {
        position: Qt.vector3d(13, 10.6, 28.24)
        eulerRotation: Qt.vector3d(0, -87, 0)
    }

    AlienSlave {
        position: Qt.vector3d(13.8, 10.6, 27.72)
        eulerRotation: Qt.vector3d(0, -87, 0)
    }

    AlienSlave {
        position: Qt.vector3d(15.12, 10.84, 20.68)
        eulerRotation: Qt.vector3d(0, -161, 0)
    }

    Headcrab {
        position: Qt.vector3d(10.28, 12.4, 33.08)
        eulerRotation: Qt.vector3d(0, -87, 0)
        spawnflags: 3
    }

    Headcrab {
        position: Qt.vector3d(7.76, 13.04, 33.08)
        eulerRotation: Qt.vector3d(0, -87, 0)
        spawnflags: 3
    }

    HealthCharger {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(8.36, 3.96, 36.52)
        maxs: Qt.vector3d(8.44, 4.44, 36.84)
    }

    Healthkit {
        position: Qt.vector3d(27.4, 12.92, 22.92)
    }

    HumanGrunt {
        position: Qt.vector3d(23.8, 12.48, 17.04)
        eulerRotation: Qt.vector3d(0, 174, 0)
        spawnflags: 3
    }

    AlienSlave {
        position: Qt.vector3d(27.88, 12.48, 11.24)
        eulerRotation: Qt.vector3d(0, 22, 0)
    }

    AlienSlave {
        position: Qt.vector3d(28.52, 12.48, 12.24)
        eulerRotation: Qt.vector3d(0, 22, 0)
    }

    AlienSlave {
        position: Qt.vector3d(27.76, 12.48, 13.32)
        eulerRotation: Qt.vector3d(0, 22, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(23.76, 12.48, 6.12)
        eulerRotation: Qt.vector3d(0, -150, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(13.84, 10.52, 34.52)
        eulerRotation: Qt.vector3d(0, 95, 0)
        weapons: 5
        spawnflags: 1
    }

    RotatingDoor {
        body: map.model_98
        targetname: "blocktrack"
        position: Qt.vector3d(14.44, 10.94, 23.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 25
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        spawnflags: 610
    }

    RotatingDoor {
        body: map.model_99
        targetname: "blocktrack"
        position: Qt.vector3d(24.44, 10.94, 25.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 25
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        spawnflags: 608
    }

    PathTrack {
        targetname: "train8a"
        target: "train8"
        position: Qt.vector3d(15.8, 10.28, 24.4)
    }

    PathTrack {
        targetname: "train9b1"
        target: "train9b"
        position: Qt.vector3d(23.08, 10.28, 27.04)
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(24.04, 10.9, 27.32)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    Tank {
        body: map.model_100
        targetname: "biggun"
        target: "siloguardgunwav"
        position: Qt.vector3d(25.26, 10.85, 27.37)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 120
        yawrange: 75
        pitchrate: 120
        pitchrange: 5
        firerate: 10
        spritescale: 0.5
        bullet_damage: 12
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 1
        barrel: 0.75
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 32
        mins: Qt.vector3d(-0.24, -0.07, -0.75)
        maxs: Qt.vector3d(0.24, 0.18, 0.23)
    }

    TankControls {
        brush: map.model_101
        target: "biggun"
        mins: Qt.vector3d(25.49, 10.2, 26.96)
        maxs: Qt.vector3d(25.57, 11.36, 27.76)
    }

    Shooter {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(25.09, 10.72, 27.19)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        speed: 1
        variance: 0.15
        life: 1
        shot: Shell {
            hull: Qt.resolvedUrl("../Assets/models/shell/meshes/studio_0_mesh.mesh")

            Assets.Shell {}
        }
    }

    Healthkit {
        position: Qt.vector3d(25.61, 10.47, 28.08)
    }

    Button {
        body: map.model_102
        target: "liftgatesmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.45
        lip: -0.06
        wait: 2
        sounds: 9
        spawnflags: 32
        mins: Qt.vector3d(13.43, 11.06, 20.21)
        maxs: Qt.vector3d(13.53, 11.08, 20.27)
    }

    MultiManager {
        targetname: "liftgatesmm"
        position: Qt.vector3d(13.3, 10.98, 20.23)
        targets: [{ name: "train9b", delay: 0 }, { name: "train8", delay: 0 }, { name: "blocktrack", delay: 0 }]
    }

    Button {
        body: map.model_103
        target: "liftgatesmm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.45
        lip: -0.06
        wait: 2
        sounds: 9
        spawnflags: 32
        mins: Qt.vector3d(24.91, 11.06, 25.05)
        maxs: Qt.vector3d(25.01, 11.08, 25.11)
    }

    MultiManager {
        targetname: "liftgatesmm2"
        position: Qt.vector3d(24.78, 10.98, 25.06)
        targets: [{ name: "train9b", delay: 0 }, { name: "train8", delay: 0 }, { name: "blocktrack", delay: 0 }]
    }

    Breakable {
        body: map.model_104
        targetname: "gruntboard"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(13.52, 10.44, 33.6)
        maxs: Qt.vector3d(14.24, 10.48, 35.44)
    }

    TrackTrain {
        body: map.model_105
        targetname: "train"
        target: "z3trackend6"
        globalname: "zone3train1"
        position: Qt.vector3d(36.66, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.3
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    Breakable {
        body: map.model_106
        globalname: "c2a2b1book4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.04, 12.42, 18.44)
        maxs: Qt.vector3d(21.2, 12.6, 18.6)
    }

    Trigger {
        body: map.model_107
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(11.24, 11.17, 33.48)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.93, 10.87, 33.48)
        source: "decals/_scorch1.png"
    }

    Spark {
        targetname: "gvsftrackswitchmm"
        position: Qt.vector3d(11.48, 10.96, 33.56)
    }

    Spark {
        targetname: "gvsftrackswitchmm"
        position: Qt.vector3d(11.44, 11.44, 33.6)
    }

    Water {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#0a1302"
        fogDensity: 0.0375
        mins: Qt.vector3d(-4.88, -0.12, 28.2)
        maxs: Qt.vector3d(-3.12, 0.6, 32.44)
    }

    Trigger {
        body: map.model_110
    }

    Wall {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
