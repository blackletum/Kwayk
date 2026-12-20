import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Apprehension"
    chaptertitle: "C2A3TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a3/maps/lightmap.png")
    }

    Assets.C2a3_map {
        id: map
    }

    Assets.C2a3_map_hull0 {
        id: hull
    }

    Assets.C2a3_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a3/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#0d1006"
        fogDensity: 0.2525
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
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
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Breakable {
        body: map.model_10
        targetname: "catwalk"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(0.99, 10.6, 12.42)
        maxs: Qt.vector3d(6.8, 10.76, 14.8)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_12
        targetname: "cagedoor"
        position: Qt.vector3d(3.77, 7.03, 10.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 9
        stopsnd: 8
        spawnflags: 384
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
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_18
        targetname: "lock"
        target: "cagedoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(3.76, 6.82, 11.66)
        maxs: Qt.vector3d(3.92, 7.02, 11.72)
    }

    Spark {
        position: Qt.vector3d(9.7, 11.56, 5.24)
        maxDelay: 2
        spawnflags: 64
    }

    Pushable {
        body: map.model_19
        mins: Qt.vector3d(-0.24, -0.29, -0.24)
        maxs: Qt.vector3d(0.24, 0.29, 0.24)
    }

    Pushable {
        body: map.model_20
        mins: Qt.vector3d(-0.24, -0.29, -0.24)
        maxs: Qt.vector3d(0.24, 0.29, 0.24)
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_23
        mins: Qt.vector3d(-0.29, -0.22, -0.21)
        maxs: Qt.vector3d(0.29, 0.22, 0.21)
    }

    Illusionary {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Player {
        id: player
        position: Qt.vector3d(-14.88, 16.08, -0.4)
        eulerRotation: Qt.vector3d(0, -176, 0)
    }

    PathTrack {
        targetname: "leavetrack1"
        target: "leavetrack1a"
        position: Qt.vector3d(2, 15.12, -1.2)
        message: "first"
    }

    PathTrack {
        targetname: "track03"
        target: "track04"
        position: Qt.vector3d(3.15, 15.18, 1.79)
    }

    PathTrack {
        targetname: "track04"
        target: "track05"
        position: Qt.vector3d(3.78, 15.24, 4.14)
        message: "second"
    }

    PathTrack {
        targetname: "track05"
        target: "track05a"
        position: Qt.vector3d(3.74, 15.24, 4.98)
        message: "tunneldoor"
    }

    PathTrack {
        targetname: "track06"
        target: "track07"
        position: Qt.vector3d(4.2, 15.52, 7.84)
    }

    PathTrack {
        targetname: "track07"
        target: "track08"
        position: Qt.vector3d(4.18, 15.64, 8.96)
    }

    PathTrack {
        targetname: "track08"
        target: "track09"
        position: Qt.vector3d(4.24, 15.6, 10)
        message: "jumperkiller"
    }

    PathTrack {
        targetname: "track09"
        target: "track10"
        position: Qt.vector3d(4.24, 15.32, 10.96)
    }

    PathTrack {
        targetname: "track10"
        target: "track11"
        position: Qt.vector3d(4.24, 14.76, 11.68)
    }

    PathTrack {
        targetname: "track11"
        target: "track12"
        position: Qt.vector3d(4.24, 13.84, 12.44)
    }

    PathTrack {
        targetname: "track12"
        target: "track13"
        position: Qt.vector3d(4.24, 12.04, 13.12)
        message: "catwalk"
    }

    PathTrack {
        targetname: "track13"
        target: "track14"
        position: Qt.vector3d(4.24, 9.92, 13.64)
    }

    PathTrack {
        targetname: "track14"
        target: "track15"
        position: Qt.vector3d(4.24, 8.72, 13.96)
    }

    PathTrack {
        targetname: "track15"
        target: "trackend"
        position: Qt.vector3d(4.24, 8.16, 14)
        message: "breaklock"
    }

    PathTrack {
        targetname: "trackend"
        position: Qt.vector3d(4.24, 7.64, 14)
    }

    PathTrack {
        targetname: "track05a"
        target: "track06"
        position: Qt.vector3d(4.14, 15.36, 6.6)
        message: "trainrailing"
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Breakable {
        body: map.model_37
        targetname: "tunneldoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(2.92, 15.24, 6.36)
        maxs: Qt.vector3d(4.84, 16.8, 6.44)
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

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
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
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_50
        targetname: "trainrailing"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(2.76, 15.24, 7.74)
        maxs: Qt.vector3d(5, 15.56, 7.76)
    }

    RotatingDoor {
        body: map.model_51
        targetname: "cagedoor"
        position: Qt.vector3d(3.91, 7.03, 10.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 384
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    FloatingBarrel {
        body: map.model_55
        mins: Qt.vector3d(-0.28, -0.32, -0.28)
        maxs: Qt.vector3d(0.28, 0.32, 0.28)
    }

    ChangeLevelTrigger {
        body: map.model_56
        nextMap: "c2a3a"
        landmark: "c2a3/a"
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c2a3/a"
        position: Qt.vector3d(-0.52, 5.24, 6.08)
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    AmbientGeneric {
        targetname: "tunneldoor"
        position: Qt.vector3d(4.4, 15.24, 6.72)
        message: "weapons/explode5.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "tunneldoor"
        position: Qt.vector3d(3.64, 15.24, 6.72)
        message: "weapons/explode4.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "tunneldoor"
        position: Qt.vector3d(3.04, 15.24, 6.72)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "second"
        position: Qt.vector3d(4.2, 15.24, 4.4)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "catwalk"
        position: Qt.vector3d(3.04, 11.08, 14)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "catwalk"
        position: Qt.vector3d(3.88, 11.08, 14.2)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "diver1"
        position: Qt.vector3d(2.58, 15.24, -1.12)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 56
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bubbles {
        body: map.model_64
        targetname: "bubbles"
        density: 5
        frequency: 10
        mins: Qt.vector3d(2.86, 6.42, 13.42)
        maxs: Qt.vector3d(4.26, 10.32, 14.42)
    }

    Bubbles {
        body: map.model_65
        targetname: "cagedoor"
        density: 1
        frequency: 2
        mins: Qt.vector3d(3.72, 6.8, 11.66)
        maxs: Qt.vector3d(3.98, 10.32, 11.9)
    }

    Bubbles {
        body: map.model_66
        targetname: "bubbles"
        density: 2
        frequency: 3
        mins: Qt.vector3d(1.02, 6.21, 10.82)
        maxs: Qt.vector3d(1.28, 10.32, 11.06)
    }

    Bubbles {
        body: map.model_67
        targetname: "bubbles"
        density: 2
        frequency: 5
        mins: Qt.vector3d(3.04, 6.26, 8.94)
        maxs: Qt.vector3d(3.8, 10.32, 9.4)
    }

    Bubbles {
        body: map.model_68
        targetname: "bubbles"
        density: 5
        frequency: 10
        mins: Qt.vector3d(4.6, 6.2, 8.28)
        maxs: Qt.vector3d(5.36, 10.32, 9.44)
    }

    EnvSound {
        position: Qt.vector3d(1.92, 15.24, 4.16)
        radius: 5.12
        roomtype: 7
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(2.32, 15.24, 6.88)
        radius: 5.12
        roomtype: 25
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(4.04, 11.08, 14.52)
        radius: 5.12
        roomtype: 25
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(4.04, 10.04, 15.28)
        radius: 2.56
        roomtype: 23
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(-1.64, 11.08, 9.4)
        radius: 2.56
        roomtype: 23
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(0.16, 11.08, 10.96)
        radius: 5.12
        roomtype: 25
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(2.84, 7.88, 17.96)
        radius: 2.56
        roomtype: 23
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(2.88, 7.72, 20.32)
        radius: 2.56
        roomtype: 23
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(8.44, 11.08, 10.68)
        radius: 2.56
        roomtype: 23
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(7.72, 12.28, 11.16)
        radius: 5.12
        roomtype: 25
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(8.44, 13.2, 10.68)
        radius: 2.56
        roomtype: 23
        spawnflags: 56
    }

    EnvSound {
        position: Qt.vector3d(9.4, 11.92, 6.6)
        radius: 2.56
        roomtype: 23
        spawnflags: 56
    }

    Leech {
        position: Qt.vector3d(5.4, 7.2, 9.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(1.92, 7.2, 9.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(1.8, 7.2, 11.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(4.44, 7.2, 5.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(0.92, 5.72, 5.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathTrack {
        targetname: "z1track7"
        target: "z1track8"
        position: Qt.vector3d(-21.69, 15.08, 2.12)
    }

    PathTrack {
        targetname: "z1track8"
        target: "z1track9"
        position: Qt.vector3d(-21.05, 15.08, 0.84)
    }

    PathTrack {
        targetname: "z1track9"
        target: "z1track10"
        position: Qt.vector3d(-19.77, 15.08, 0.2)
    }

    PathTrack {
        targetname: "tracks08"
        target: "z1track8"
        position: Qt.vector3d(-21.69, 15.08, 2.12)
    }

    InfoLandmark {
        targetname: "c2a2/3"
        position: Qt.vector3d(-16.69, 15.96, 0.2)
    }

    PathTrack {
        targetname: "z1track12"
        target: "z1track13"
        position: Qt.vector3d(-11.69, 15.08, -1.72)
    }

    PathTrack {
        targetname: "z1track11"
        target: "z1track12"
        position: Qt.vector3d(-12.33, 15.08, -0.44)
    }

    PathTrack {
        targetname: "z1track10"
        target: "z1track11"
        position: Qt.vector3d(-13.61, 15.08, 0.2)
    }

    PathTrack {
        targetname: "z1track13"
        target: "z1track14"
        position: Qt.vector3d(-11.69, 15.08, -8)
    }

    PathTrack {
        targetname: "z1track14"
        target: "z1track15"
        position: Qt.vector3d(-11.05, 15.08, -9.28)
    }

    PathTrack {
        targetname: "z1track15"
        target: "z1track16"
        position: Qt.vector3d(-9.77, 15.08, -9.92)
        speed: 4
        spawnflags: 8
    }

    PathTrack {
        targetname: "z1track16"
        target: "z1track17"
        position: Qt.vector3d(-7.37, 15.08, -9.92)
    }

    Breakable {
        body: map.model_69
        targetname: "trackbreak"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(1.36, 14.88, -1.83)
        maxs: Qt.vector3d(3.59, 14.92, 0.4)
    }

    Breakable {
        body: map.model_70
        targetname: "trackbreak"
        target: "brokenrail"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(2.03, 14.92, -1.16)
        maxs: Qt.vector3d(3.2, 15.08, 0.01)
    }

    PathTrack {
        targetname: "z1track17"
        target: "firegrunt1"
        position: Qt.vector3d(-6.08, 15.08, -9.28)
        message: "beam1"
        speed: 5
        spawnflags: 8
    }

    PathTrack {
        targetname: "breaktrigger"
        target: "firegrunt2"
        position: Qt.vector3d(-2.48, 15.08, -5.68)
        message: "trackbreak"
    }

    WallToggle {
        body: map.model_71
        targetname: "brokenrail"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(2.03, 14.92, -1.16)
        maxs: Qt.vector3d(2.47, 15.3, -0.46)
    }

    PathTrack {
        targetname: "leavetrack2"
        target: "leavetrack3"
        position: Qt.vector3d(2.43, 15.36, -0.33)
    }

    PathTrack {
        targetname: "leavetrack3"
        target: "track03"
        position: Qt.vector3d(2.72, 15.41, 0.5)
    }

    Spark {
        targetname: "first"
        position: Qt.vector3d(2.01, 15.13, -0.93)
        spawnflags: 56
    }

    Spark {
        targetname: "first"
        position: Qt.vector3d(2.9, 15.13, -0.03)
        spawnflags: 56
    }

    ChangeLevelTrigger {
        body: map.model_72
        nextMap: "c2a2g"
        landmark: "c2a2/3"
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HurtTrigger {
        body: map.model_74
        dmg: 150
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_75
        dmg: 150
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_76
        dmg: 150
        damagetype: 256
    }

    ScriptedSequence {
        targetname: "diver2"
        position: Qt.vector3d(4.72, 15.24, 4.08)
        entity: "divera"
        play: "divecover"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 98
    }

    ScriptedSequence {
        targetname: "diver1"
        position: Qt.vector3d(2.72, 15.24, 3.72)
        entity: "diverb"
        play: "divecover"
        moveTo: 2
        radius: 5.12
        angle: 35
        spawnflags: 98
    }

    HumanGrunt {
        targetname: "divera"
        position: Qt.vector3d(4.16, 15.24, 4.81)
        eulerRotation: Qt.vector3d(0, 103, 0)
        spawnflags: 131
    }

    HumanGrunt {
        targetname: "diverb"
        position: Qt.vector3d(3.64, 15.24, 4.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 131
    }

    PathTrack {
        targetname: "firegrunt1"
        target: "firebeam"
        position: Qt.vector3d(-3.76, 15.08, -6.96)
        message: "diver1"
    }

    PathTrack {
        targetname: "firegrunt2"
        target: "leavetrack1"
        position: Qt.vector3d(-1.84, 15.08, -5.04)
        message: "diver2"
    }

    PathTrack {
        targetname: "leavetrack1a"
        target: "leavetrack2"
        position: Qt.vector3d(2.4, 15.36, -0.8)
    }

    PathTrack {
        targetname: "firebeam"
        target: "breaktrigger"
        position: Qt.vector3d(-3.6, 15.08, -6.8)
        message: "beam2"
    }

    Leech {
        position: Qt.vector3d(4.96, 7.2, 5)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(3.24, 7.2, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(2.22, 7.2, 12.22)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(3.22, 7.2, 12.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(4.02, 7.2, 12.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(5.34, 7.2, 12.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(6.02, 7.2, 11.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(4.94, 7.2, 11.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(4.8, 7.2, 12.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(3.96, 7.2, 10)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(5.7, 7.2, 9.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(5.52, 7.2, 8.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(3.58, 7.2, 7.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-0.2, 5.72, 5.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-0.84, 5.72, 5.86)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "diver1"
        position: Qt.vector3d(2.36, 15.24, -1.08)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "diver1"
        position: Qt.vector3d(2.4, 15.24, -0.48)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    FloatingBarrel {
        body: map.model_77
        mins: Qt.vector3d(-0.28, -0.32, -0.28)
        maxs: Qt.vector3d(0.28, 0.32, 0.28)
    }

    FloatingBarrel {
        body: map.model_78
        mins: Qt.vector3d(-0.28, -0.32, -0.28)
        maxs: Qt.vector3d(0.28, 0.32, 0.28)
    }

    FloatingBarrel {
        body: map.model_79
        mins: Qt.vector3d(-0.28, -0.32, -0.28)
        maxs: Qt.vector3d(0.28, 0.32, 0.28)
    }

    TrackTrain {
        body: map.model_80
        targetname: "crashtrain"
        target: "z1track11"
        globalname: "c2a1_train"
        position: Qt.vector3d(-0.64, -0.08, -2.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        height: 0.16
        wheels: 1
        dmg: 1000
        sounds: 1
        volume: 10
    }

    TrainControls {
        body: map.model_81
        target: "crashtrain"
        position: Qt.vector3d(-0.64, 0.24, -1.34)
    }

    Zombie {
        targetname: "hungryzombie"
        position: Qt.vector3d(9.84, 10.76, 5.82)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    ScriptedSequence {
        targetname: "eater"
        position: Qt.vector3d(10.08, 10.76, 5.1)
        entity: "hungryzombie"
        play: "eatbodystand"
        idle: "eatbody"
        moveTo: 4
        radius: 5.12
        angle: 127
        spawnflags: 2
    }

    HumanGruntDead {
        position: Qt.vector3d(9.76, 10.76, 5.26)
        eulerRotation: Qt.vector3d(0, 45, 0)
        pose: 1
    }

    OnceTrigger {
        body: map.model_82
        target: "eatermm"
    }

    Illusionary {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HealthCharger {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(8.8, 13.32, 9.16)
        maxs: Qt.vector3d(9.12, 13.8, 9.24)
    }

    HumanGrunt {
        position: Qt.vector3d(4.28, 15.25, 5.9)
        eulerRotation: Qt.vector3d(0, -80, 0)
    }

    WallToggle {
        body: map.model_87
        targetname: "wall1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(2.12, 7.88, 19.28)
        maxs: Qt.vector3d(4.36, 8.2, 22.56)
    }

    WallToggle {
        body: map.model_88
        targetname: "wall1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(2.12, 7.7, 19.28)
        maxs: Qt.vector3d(4.36, 8.2, 22.56)
    }

    PathCorner {
        targetname: "pile2"
        position: Qt.vector3d(3.38, 6.82, 20.76)
    }

    PathCorner {
        targetname: "pile1"
        target: "pile2"
        position: Qt.vector3d(3.38, 5.54, 20.76)
    }

    Train {
        body: map.model_89
        targetname: "caveinpile"
        target: "pile1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.48
        mins: Qt.vector3d(2.16, 4.74, 18.94)
        maxs: Qt.vector3d(4.6, 6.36, 22.56)
    }

    OnceTrigger {
        body: map.model_90
        target: "cavein"
    }

    MultiManager {
        targetname: "cavein"
        position: Qt.vector3d(3.26, 7.88, 17.96)
        targets: [{ name: "caveindebris", delay: 0 }, { name: "pouring#1", delay: 5 }, { name: "pouring", delay: 0 }, { name: "caveincloud2#1", delay: 10 }, { name: "caveincloud1#1", delay: 8 }, { name: "caveincloud2", delay: 0 }, { name: "caveincloud1", delay: 1 }, { name: "caveinshake", delay: 0 }, { name: "caveinclunk", delay: 0 }, { name: "pour", delay: 0 }, { name: "caveinpile", delay: 0.8 }, { name: "wall1b", delay: 0 }, { name: "wall1a", delay: 0 }]
        spawnflags: 56
    }

    PlatRot {
        body: map.model_91
        targetname: "pour"
        position: Qt.vector3d(3.42, 13.35, 20.74)
        eulerRotation: Qt.vector3d(0, 0, 0)
        height: 7
        rotationAngle: 4
        volume: 0.85
        spawnflags: 1
        mins: Qt.vector3d(-0.18, -5.39, -0.18)
        maxs: Qt.vector3d(0.06, 0.73, 0.18)
    }

    AmbientGeneric {
        targetname: "caveinclunk"
        position: Qt.vector3d(2.88, 7.72, 20.04)
        message: "debris/bustconcrete1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "caveinshake"
        position: Qt.vector3d(3.16, 7.72, 20.32)
        amplitude: 6
        frequency: 128
        duration: 7
        radius: 5
        spawnflags: 56
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_95
        mins: Qt.vector3d(-2.64, 13.28, 3.52)
        maxs: Qt.vector3d(-2.6, 15.36, 3.84)
    }

    Illusionary {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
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
        rendermode: 1
        renderamt: 0
    }

    Light {
        targetname: "medkitlite1"
        position: Qt.vector3d(8.96, 13.56, 8.96)
        style: 32
    }

    Illusionary {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    AmbientGeneric {
        targetname: "caveinclunk"
        position: Qt.vector3d(3.16, 7.72, 20.04)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 56
    }

    Mp5clipItem {
        position: Qt.vector3d(-1.32, 10.76, 10.74)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 131
    }

    Mp5clipItem {
        position: Qt.vector3d(10.34, 13, 11.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 131
    }

    Pushable {
        body: map.model_104
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Sprite {
        targetname: "caveincloud1"
        position: Qt.vector3d(2.72, 6.48, 20.08)
        source: "sprites/steam1.png"
        frameCount: 16
        spriteScale: 4
        framerate: 9
        rendermode: 5
        renderamt: 128
        rendercolor: "#31251e"
    }

    Sprite {
        targetname: "caveincloud2"
        position: Qt.vector3d(3.4, 7.6, 20.64)
        source: "sprites/steam1.png"
        frameCount: 16
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#49372c"
    }

    Sprite {
        targetname: "caveincloud2"
        position: Qt.vector3d(3.2, 7.28, 20.48)
        source: "sprites/steam1.png"
        frameCount: 16
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#49372c"
    }

    Sprite {
        targetname: "caveincloud1"
        position: Qt.vector3d(3.28, 6.72, 19.52)
        source: "sprites/steam1.png"
        frameCount: 16
        spriteScale: 5
        framerate: 6
        rendermode: 5
        renderamt: 128
        rendercolor: "#31251e"
    }

    Sprite {
        targetname: "caveincloud1"
        position: Qt.vector3d(3.68, 6.48, 19.84)
        source: "sprites/steam1.png"
        frameCount: 16
        spriteScale: 3
        framerate: 8
        rendermode: 5
        renderamt: 128
        rendercolor: "#31251e"
    }

    Sprite {
        targetname: "caveincloud1"
        position: Qt.vector3d(3.92, 6.72, 20.24)
        source: "sprites/steam1.png"
        frameCount: 16
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#31251e"
    }

    Sprite {
        targetname: "caveincloud1"
        position: Qt.vector3d(3.44, 7.2, 19.84)
        source: "sprites/steam1.png"
        frameCount: 16
        spriteScale: 5
        framerate: 6
        rendermode: 5
        renderamt: 128
        rendercolor: "#31251e"
    }

    AmbientGeneric {
        targetname: "pouring"
        position: Qt.vector3d(3.04, 7.72, 18)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 24
    }

    Breakable {
        body: map.model_105
        targetname: "caveindebris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.56, 7.76, 20)
        maxs: Qt.vector3d(4, 7.92, 21.6)
    }

    Breakable {
        body: map.model_106
        targetname: "caveindebris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.56, 7.68, 20)
        maxs: Qt.vector3d(4, 7.84, 21.6)
    }

    RotatingDoor {
        body: map.model_107
        position: Qt.vector3d(0.44, 15.72, 3.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 10
        stopsnd: 8
        spawnflags: 32
    }

    HumanGruntDead {
        position: Qt.vector3d(9.36, 11.89, 4.81)
        eulerRotation: Qt.vector3d(0, 180, 0)
        pose: 2
        modelBody: 3
    }

    ScriptedSequence {
        targetname: "eater2"
        position: Qt.vector3d(9.6, 11.88, 5.04)
        entity: "hungryzombie2"
        play: "eatbodystand"
        idle: "eatbody"
        moveTo: 4
        radius: 5.12
        angle: 39
        spawnflags: 2
    }

    Zombie {
        targetname: "hungryzombie2"
        position: Qt.vector3d(9.44, 11.88, 5.52)
        eulerRotation: Qt.vector3d(0, 138, 0)
    }

    InfoDecal {
        position: Qt.vector3d(9.45, 11.88, 5.01)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.09, 10.76, 5.43)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.11, 10.76, 5.94)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.5, 10.76, 5.29)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.02, 11.88, 5.19)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.95, 11.88, 4.88)
        source: "decals/_blood1.png"
    }

    MultiManager {
        targetname: "eatermm"
        position: Qt.vector3d(10.52, 11.36, 5.44)
        targets: [{ name: "eater2", delay: 1.5 }, { name: "eatme", delay: 0 }, { name: "eater", delay: 0 }]
    }

    Trigger {
        body: map.model_108
    }

    GlockclipItem {
        position: Qt.vector3d(10.24, 10.76, 4.88)
        delay: 23
        spawnflags: 1
    }

    GlockclipItem {
        position: Qt.vector3d(8.84, 10.76, 4.92)
        delay: 23
        spawnflags: 1
    }

    Mp5grenadesItem {
        position: Qt.vector3d(8.44, 10.76, 5.32)
        delay: 23
        spawnflags: 1
    }

    MusicTrigger {
        body: map.model_109
        targetname: "music"
        health: 15
    }

    Bubbles {
        body: map.model_110
        targetname: "caveindebris"
        density: 5
        frequency: 5
        spawnflags: 1
        mins: Qt.vector3d(2.96, 6.36, 20.24)
        maxs: Qt.vector3d(3.68, 8.2, 21.24)
    }

    Bubbles {
        body: map.model_111
        targetname: "bubbles"
        density: 2
        frequency: 3
        mins: Qt.vector3d(-1.7, 8.52, 9.72)
        maxs: Qt.vector3d(-1.44, 10.32, 9.96)
    }

    RotatingDoor {
        body: map.model_112
        position: Qt.vector3d(-3.08, 9, 3.78)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 10
        stopsnd: 8
        spawnflags: 32
    }

    RotatingDoor {
        body: map.model_113
        position: Qt.vector3d(-2.92, 9, 10.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 10
        stopsnd: 8
        spawnflags: 32
    }

    Ladder {
        brush: map.model_114
        mins: Qt.vector3d(-2.33, 8.54, 2.94)
        maxs: Qt.vector3d(-1.25, 11.53, 4.52)
    }

    Pushable {
        body: map.model_115
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    BuckshotItem {
        position: Qt.vector3d(-2.56, 10.72, 4)
    }

    Pushable {
        body: map.model_116
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_117
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    EnvSound {
        position: Qt.vector3d(-21.68, 15.96, 2.56)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-21.68, 16, 3)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    MultiManager {
        targetname: "breaklock"
        position: Qt.vector3d(4.24, 9.12, 13.28)
        targets: [{ name: "lock", delay: 150 }]
    }
}
