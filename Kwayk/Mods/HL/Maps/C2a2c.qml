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
        value: Qt.resolvedUrl("../Assets/maps/c2a2c/maps/lightmap.png")
    }

    Assets.C2a2c_map {
        id: map
    }

    Assets.C2a2c_map_hull0 {
        id: hull
    }

    Assets.C2a2c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2c/meshes/solid_0_hull0_mesh.mesh")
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

    Illusionary {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    PathTrack {
        targetname: "train19"
        target: "train20"
        position: Qt.vector3d(8.08, 10.28, 4.88)
        altpath: "z3trackend2"
    }

    Illusionary {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanGrunt {
        position: Qt.vector3d(14.64, 10.48, 1.44)
        eulerRotation: Qt.vector3d(0, -158, 0)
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

    Player {
        id: player
        position: Qt.vector3d(25.8, 10.84, 13)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_23
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_24
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    ChangeLevelTrigger {
        body: map.model_25
        nextMap: "c2a2b1"
        landmark: "c2a2b1c2a2c"
    }

    InfoLandmark {
        targetname: "c2a2b1c2a2c"
        position: Qt.vector3d(22.08, 11.16, 14.56)
    }

    InfoLandmark {
        targetname: "c2a2b1c2a2c-2"
        position: Qt.vector3d(26.24, 12.92, 18.72)
    }

    ChangeLevelTrigger {
        body: map.model_26
        nextMap: "c2a2b1"
        landmark: "c2a2b1c2a2c-2"
    }

    PathTrack {
        targetname: "train8"
        target: "train9"
        position: Qt.vector3d(15.8, 10.28, 22.6)
    }

    PathTrack {
        targetname: "train9"
        target: "train10"
        position: Qt.vector3d(18.2, 10.28, 20.12)
    }

    PathTrack {
        targetname: "train9b"
        target: "train10"
        position: Qt.vector3d(23.08, 10.28, 24.92)
        altpath: "z3trackend2"
    }

    EnvSound {
        position: Qt.vector3d(23.88, 11, 14.52)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(25.92, 11, 4.16)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(25.92, 11, 3.2)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(19.08, 11, 0.6)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(19.08, 11, 1.56)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(27.44, 13, 17.28)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(28.96, 13, 15.4)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(28.96, 13, 9.76)
        radius: 0.32
        roomtype: 17
    }

    HurtTrigger {
        body: map.model_27
        dmg: 20
        damagetype: 256
    }

    PathTrack {
        targetname: "train23"
        target: "train24"
        position: Qt.vector3d(4.24, 10.28, 12.48)
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(4.24, 10.68, 6.92)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(4.24, 10.68, 7.48)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(4.24, 10.68, 7.88)
        radius: 0.32
        roomtype: 4
    }

    PathTrack {
        targetname: "train20"
        target: "train21"
        position: Qt.vector3d(6.16, 10.28, 4.88)
        altpath: "z2track5a"
    }

    PathTrack {
        targetname: "train21"
        target: "train22"
        position: Qt.vector3d(4.88, 10.28, 5.52)
    }

    PathTrack {
        targetname: "train22"
        target: "train23"
        position: Qt.vector3d(4.24, 10.28, 6.8)
    }

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_33
        nextMap: "c2a2d"
        landmark: "c2a2cc2a2d"
    }

    InfoLandmark {
        targetname: "c2a2cc2a2d"
        position: Qt.vector3d(4.2, 10.76, 8.88)
    }

    Pushable {
        body: map.model_34
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Cockroach {
        position: Qt.vector3d(22.4, 10.48, -2.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(22.24, 10.48, -2.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(22.16, 10.48, -2.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.44, 9.36, 0.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGruntDead {
        position: Qt.vector3d(11.8, 9.32, 0.44)
        eulerRotation: Qt.vector3d(0, -19, 0)
    }

    Cockroach {
        position: Qt.vector3d(11.68, 9.36, 1.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(10.28, 9.36, 2.64)
        eulerRotation: Qt.vector3d(0, -20, 0)
        spawnflags: 3
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(22.96, 10.4, -2.86)
        maxs: Qt.vector3d(23.6, 10.42, -2.36)
    }

    Illusionary {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_37
        mins: Qt.vector3d(23.52, 9.32, -2.76)
        maxs: Qt.vector3d(23.56, 10.36, -2.44)
    }

    SatchelItem {
        position: Qt.vector3d(10.8, 9.44, 0.48)
    }

    SatchelItem {
        position: Qt.vector3d(12.4, 9.44, 0.68)
    }

    Breakable {
        body: map.model_38
        globalname: "c2a2b1table"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(26.84, 12.37, 22.32)
        maxs: Qt.vector3d(27.48, 12.78, 23.52)
    }

    Mp5clipItem {
        position: Qt.vector3d(27.16, 12.92, 22.56)
    }

    Breakable {
        body: map.model_39
        target: "xxx"
        globalname: "c2a2b1radio"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 6
        mins: Qt.vector3d(28.48, 12.68, 23.16)
        maxs: Qt.vector3d(28.72, 13.62, 23.48)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_41
        globalname: "c2a2b1box2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.36, 12.68, 14.2)
        maxs: Qt.vector3d(31.58, 12.84, 14.42)
    }

    Breakable {
        body: map.model_42
        globalname: "c2a2b1box3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.22, 12.92, 14.18)
        maxs: Qt.vector3d(31.48, 13.08, 14.44)
    }

    Breakable {
        body: map.model_43
        globalname: "c2a2b1box1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(30.8, 12.36, 14.48)
        maxs: Qt.vector3d(31.08, 12.52, 14.76)
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_45
        globalname: "c2a2b1box5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.36, 12.68, 12.4)
        maxs: Qt.vector3d(31.58, 12.84, 12.62)
    }

    Breakable {
        body: map.model_46
        globalname: "c2a2b1box6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(30.76, 12.68, 12.4)
        maxs: Qt.vector3d(31.06, 12.84, 12.62)
    }

    Breakable {
        body: map.model_47
        globalname: "c2a2b1box4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(30.84, 12.44, 12.34)
        maxs: Qt.vector3d(31.12, 12.6, 12.62)
    }

    Wall {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_49
        globalname: "c2a2b1box8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.32, 12.68, 10.4)
        maxs: Qt.vector3d(31.54, 12.84, 10.62)
    }

    Breakable {
        body: map.model_50
        globalname: "c2a2b1box9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(31.18, 12.92, 10.38)
        maxs: Qt.vector3d(31.44, 13.08, 10.64)
    }

    Breakable {
        body: map.model_51
        globalname: "c2a2b1box7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(30.76, 12.44, 10.38)
        maxs: Qt.vector3d(31.04, 12.6, 10.66)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_53
        globalname: "c2a2b1box14"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.74, 12.68, 13.38)
        maxs: Qt.vector3d(29.96, 12.84, 13.6)
    }

    Breakable {
        body: map.model_54
        globalname: "c2a2b1box13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.74, 12.68, 13.9)
        maxs: Qt.vector3d(29.96, 12.84, 14.2)
    }

    Breakable {
        body: map.model_55
        globalname: "c2a2b1box15"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(29.64, 12.36, 12.44)
        maxs: Qt.vector3d(29.92, 12.52, 12.72)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_57
        globalname: "c2a2b1box11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.78, 12.68, 11.46)
        maxs: Qt.vector3d(30, 12.84, 11.76)
    }

    Breakable {
        body: map.model_58
        globalname: "c2a2b1box10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(29.76, 12.92, 11.04)
        maxs: Qt.vector3d(30.02, 13.08, 11.3)
    }

    Pushable {
        body: map.model_59
        mins: Qt.vector3d(-0.22, -0.27, -0.21)
        maxs: Qt.vector3d(0.22, 0.27, 0.21)
    }

    Breakable {
        body: map.model_60
        globalname: "c2a2b1trash"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        mins: Qt.vector3d(23.6, 12.36, 20.12)
        maxs: Qt.vector3d(23.96, 12.92, 20.48)
    }

    Breakable {
        body: map.model_61
        globalname: "c2a2b1book1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(20.88, 12.62, 19.16)
        maxs: Qt.vector3d(21.04, 12.8, 19.32)
    }

    Breakable {
        body: map.model_62
        globalname: "c2a2b1book2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(20.88, 12.62, 18.44)
        maxs: Qt.vector3d(21.04, 12.8, 18.76)
    }

    Breakable {
        body: map.model_63
        globalname: "c2a2b1book4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.04, 12.42, 18.44)
        maxs: Qt.vector3d(21.2, 12.6, 18.6)
    }

    Breakable {
        body: map.model_64
        globalname: "c2a2b1book3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(21.04, 12.42, 18.84)
        maxs: Qt.vector3d(21.2, 12.6, 19.32)
    }

    Breakable {
        body: map.model_65
        targetname: "middle_file_1"
        globalname: "c2a2b1cab2part2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.48, 12.69, 19.84)
        maxs: Qt.vector3d(21.91, 13, 20.27)
    }

    Breakable {
        body: map.model_66
        target: "bottom_file_1"
        globalname: "c2a2b1cab2side2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.47, 12.37, 19.84)
        maxs: Qt.vector3d(21.69, 13.32, 20.06)
    }

    Breakable {
        body: map.model_67
        target: "bottom_file_1"
        globalname: "c2a2b1cab2side1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.69, 12.37, 20.06)
        maxs: Qt.vector3d(21.91, 13.32, 20.28)
    }

    Breakable {
        body: map.model_68
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.47, 12.37, 20.06)
        maxs: Qt.vector3d(21.69, 13.32, 20.28)
    }

    Breakable {
        body: map.model_69
        targetname: "bottom_file_1"
        globalname: "c2a2b1cab2part3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.48, 12.37, 19.84)
        maxs: Qt.vector3d(21.91, 12.68, 20.27)
    }

    Breakable {
        body: map.model_70
        targetname: "top_file_1"
        globalname: "c2a2b1cab2part1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.49, 13.01, 19.84)
        maxs: Qt.vector3d(21.91, 13.32, 20.26)
    }

    Breakable {
        body: map.model_71
        target: "top_file_1"
        globalname: "c2a2b1cab2side3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.48, 13.32, 19.84)
        maxs: Qt.vector3d(21.91, 13.33, 20.27)
    }

    Breakable {
        body: map.model_72
        target: "bottom_file_1"
        globalname: "c2a2b1cab1side2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.84, 12.37, 20.2)
        maxs: Qt.vector3d(22.06, 13.32, 20.42)
    }

    Breakable {
        body: map.model_73
        target: "bottom_file_1"
        globalname: "c2a2b1cab1side1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(22.06, 12.37, 20.42)
        maxs: Qt.vector3d(22.28, 13.32, 20.64)
    }

    Breakable {
        body: map.model_74
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.84, 12.37, 20.42)
        maxs: Qt.vector3d(22.06, 13.32, 20.64)
    }

    Breakable {
        body: map.model_75
        targetname: "bottom_file_1"
        globalname: "c2a2b1cab1part3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.85, 12.37, 20.2)
        maxs: Qt.vector3d(22.28, 12.68, 20.63)
    }

    Breakable {
        body: map.model_76
        targetname: "top_file_1"
        globalname: "c2a2b1cab1part1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.86, 13.01, 20.2)
        maxs: Qt.vector3d(22.28, 13.32, 20.62)
    }

    Breakable {
        body: map.model_77
        target: "top_file_1"
        globalname: "c2a2b1cab1side3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(21.85, 13.32, 20.2)
        maxs: Qt.vector3d(22.28, 13.33, 20.63)
    }

    Breakable {
        body: map.model_78
        targetname: "middle_file_1"
        globalname: "c2a2b1cab1part2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(21.85, 12.69, 20.2)
        maxs: Qt.vector3d(22.28, 13, 20.63)
    }

    Breakable {
        body: map.model_79
        globalname: "c2a2b1book7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(23.28, 13.02, 16.72)
        maxs: Qt.vector3d(23.48, 13.18, 16.88)
    }

    Breakable {
        body: map.model_80
        globalname: "c2a2b1book6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(23.04, 13.02, 16.72)
        maxs: Qt.vector3d(23.28, 13.18, 16.88)
    }

    Breakable {
        body: map.model_81
        globalname: "c2a2b1book5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(22.84, 13.02, 16.72)
        maxs: Qt.vector3d(23.04, 13.18, 16.88)
    }

    Breakable {
        body: map.model_82
        globalname: "c2a2b1book9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(22.84, 12.82, 16.72)
        maxs: Qt.vector3d(23.08, 12.98, 16.88)
    }

    Breakable {
        body: map.model_83
        globalname: "c2a2b1book8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.6, 12.82, 16.72)
        maxs: Qt.vector3d(22.84, 12.98, 16.88)
    }

    Breakable {
        body: map.model_84
        globalname: "c2a2b1book10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(23.32, 12.82, 16.72)
        maxs: Qt.vector3d(23.48, 12.98, 16.88)
    }

    Breakable {
        body: map.model_85
        globalname: "c2a2b1book11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.6, 12.62, 16.72)
        maxs: Qt.vector3d(22.76, 12.78, 16.88)
    }

    Breakable {
        body: map.model_86
        globalname: "c2a2b1book12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(23.16, 12.62, 16.72)
        maxs: Qt.vector3d(23.48, 12.78, 16.88)
    }

    Breakable {
        body: map.model_87
        globalname: "c2a2b1book13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.6, 12.42, 16.72)
        maxs: Qt.vector3d(22.92, 12.58, 16.88)
    }

    Breakable {
        body: map.model_88
        globalname: "c2a2b1book14"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(22.92, 12.42, 16.72)
        maxs: Qt.vector3d(23.2, 12.58, 16.88)
    }

    Breakable {
        body: map.model_89
        globalname: "c2a2b1book15"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(23.2, 12.42, 16.72)
        maxs: Qt.vector3d(23.48, 12.58, 16.88)
    }

    TripmineMine {
        position: Qt.vector3d(24.96, 10.84, 9.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(24.96, 10.84, 10.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(16.84, 10.48, 2.76)
        eulerRotation: Qt.vector3d(0, 158, 0)
        weapons: 10
    }

    AlienSlave {
        position: Qt.vector3d(16.2, 10.48, 7.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AlienSlave {
        position: Qt.vector3d(14.56, 10.48, 7.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AlienSlave {
        position: Qt.vector3d(15.52, 10.48, 6.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AlienSlave {
        position: Qt.vector3d(9.6, 10.48, 2)
        eulerRotation: Qt.vector3d(0, -61, 0)
    }

    AlienSlave {
        position: Qt.vector3d(10.08, 10.48, 2.72)
        eulerRotation: Qt.vector3d(0, -61, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(11.88, 10.48, 1)
        eulerRotation: Qt.vector3d(0, 102, 0)
    }

    TrackTrain {
        body: map.model_90
        targetname: "train"
        target: "train19"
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

    Trigger {
        body: map.model_91
    }

    Healthkit {
        position: Qt.vector3d(13.16, 9.44, 0.32)
    }

    Healthkit {
        position: Qt.vector3d(14.96, 9.44, 2.76)
    }
}
