import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Apprehension"
    skyname: "2desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a3d/maps/lightmap.png")
    }

    Assets.C2a3d_map {
        id: map
    }

    Assets.C2a3d_map_hull0 {
        id: hull
    }

    Assets.C2a3d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a3d/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(13.36, 2.4, -12.32)
        eulerRotation: Qt.vector3d(0, -176, 0)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_2
        mins: Qt.vector3d(-4.32, 3.6, -28.46)
        maxs: Qt.vector3d(-3.84, 7.16, -28.32)
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    EnvSound {
        position: Qt.vector3d(-4.08, 6, -28.12)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(12.48, 8.04, 0.96)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(9.88, 8.12, -4.72)
        radius: 2.56
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(4.12, 8.12, -4.76)
        radius: 2.56
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(9.92, 8.16, 9.76)
        radius: 2.56
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(4, 8.16, 9.8)
        radius: 2.56
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(6.2, 8.16, 7.76)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(4.72, 8.16, -3.76)
        radius: 2.56
        roomtype: 25
    }

    Pushable {
        body: map.model_4
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_5
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    RotatingDoor {
        body: map.model_6
        position: Qt.vector3d(6.04, 8.52, -8.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 4
        stopsnd: 4
        spawnflags: 512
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

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-12, -155, 0)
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

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_22
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_23
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnobject: 11
        mins: Qt.vector3d(10.72, 7.88, 0.56)
        maxs: Qt.vector3d(11.68, 9.16, 1.52)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnobject: 17
        mins: Qt.vector3d(6.8, 7.88, 2.34)
        maxs: Qt.vector3d(7.76, 9.16, 3.3)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnobject: 1
        mins: Qt.vector3d(4.8, 7.88, 0.08)
        maxs: Qt.vector3d(5.76, 9.16, 1.04)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnobject: 17
        mins: Qt.vector3d(4.72, 7.88, 2.04)
        maxs: Qt.vector3d(5.68, 9.16, 3)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(6.2, 9.76, 3.71)
        maxs: Qt.vector3d(7.16, 11.04, 4.67)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(7.31, 9.76, -0.48)
        maxs: Qt.vector3d(8.27, 11.04, 0.48)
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

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanAssassin {
        position: Qt.vector3d(9.44, 7.92, -6.4)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    HumanAssassin {
        position: Qt.vector3d(3.04, 7.92, -6.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MomentaryDoor {
        body: map.model_42
        targetname: "assassinexit"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(7.52, 7.88, 9.44)
        maxs: Qt.vector3d(10.4, 10.38, 9.6)
    }

    MomentaryDoor {
        body: map.model_43
        targetname: "assassinexit"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(1.6, 7.88, 9.44)
        maxs: Qt.vector3d(4.48, 10.38, 9.6)
    }

    Illusionary {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderamt: 255
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderamt: 255
    }

    HumanAssassin {
        position: Qt.vector3d(7.76, 10.28, 1.76)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    MomentaryRotatingButton {
        body: map.model_53
        target: "assassinexit"
        position: Qt.vector3d(12.82, 10, 1.94)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 25
        returnspeed: 0
        sounds: 21
        spawnflags: 128
        mins: Qt.vector3d(-0.02, -0.06, -0.06)
        maxs: Qt.vector3d(0.02, 0.06, 0.3)
    }

    InfoDecal {
        position: Qt.vector3d(12.9, 10.1, 1.93)
        source: "decals/_rotatescrape.png"
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Glow {
        position: Qt.vector3d(8.08, 9.58, 0.68)
        source: "sprites/yelflare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(8.08, 9.58, 3.16)
        source: "sprites/yelflare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(4.72, 9.58, 3.16)
        source: "sprites/yelflare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(4.72, 9.58, 0.68)
        source: "sprites/yelflare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(8.08, 9.52, 0.68)
        source: "sprites/moths.png"
        frameCount: 21
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_56
        mins: Qt.vector3d(-4.32, 1.68, -26.02)
        maxs: Qt.vector3d(-3.84, 3.6, -25.88)
    }

    Illusionary {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_59
        mins: Qt.vector3d(-4.32, 1.68, -26.12)
        maxs: Qt.vector3d(-3.84, 3.44, -26.04)
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rotating {
        body: map.model_61
        position: Qt.vector3d(9.01, 3.98, -15.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_62
        position: Qt.vector3d(9.01, 3.98, -15.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Rotating {
        body: map.model_63
        position: Qt.vector3d(4.67, 3.98, -15.07)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_64
        position: Qt.vector3d(4.67, 3.98, -15.07)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Rotating {
        body: map.model_65
        position: Qt.vector3d(-0.07, 3.98, -15.06)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_66
        position: Qt.vector3d(-0.07, 3.98, -15.06)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Rotating {
        body: map.model_67
        position: Qt.vector3d(-3.86, 3.98, -17.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_68
        position: Qt.vector3d(-3.86, 3.98, -17.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pushable {
        body: map.model_72
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_73
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_74
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_75
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_76
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_77
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Breakable {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 7
        spawnflags: 256
        mins: Qt.vector3d(4, 1.68, -14.4)
        maxs: Qt.vector3d(5.28, 2.8, -13.76)
    }

    Breakable {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(5.92, 1.68, -14.4)
        maxs: Qt.vector3d(7.2, 2.8, -13.76)
    }

    Breakable {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(5.46, 1.68, -15.84)
        maxs: Qt.vector3d(6.1, 2.8, -15.2)
    }

    Breakable {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(2.34, 1.68, -15.84)
        maxs: Qt.vector3d(2.98, 2.8, -15.2)
    }

    Breakable {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1, 1.68, -15.84)
        maxs: Qt.vector3d(1.64, 2.8, -15.2)
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.88, 2.3, -23.58)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.84, 2.3, -13.6)
        message: "/Ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Train {
        body: map.model_84
        targetname: "freightlift"
        target: "liftdown"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        movesnd: 6
        stopsnd: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(11.56, 1.72, -13)
        maxs: Qt.vector3d(14.36, 3.8, -11.6)
    }

    PathCorner {
        targetname: "liftdown"
        target: "liftup"
        position: Qt.vector3d(12.96, 2.76, -12.3)
        spawnflags: 1
    }

    PathCorner {
        targetname: "liftup"
        target: "liftdown"
        position: Qt.vector3d(12.96, 8.84, -12.3)
        spawnflags: 1
    }

    Button {
        body: map.model_85
        target: "freightlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(13.44, 2.12, -11.52)
        maxs: Qt.vector3d(13.6, 2.36, -11.44)
    }

    Button {
        body: map.model_86
        target: "freightlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(13.44, 8.32, -13.2)
        maxs: Qt.vector3d(13.6, 8.56, -13.12)
    }

    Rotating {
        body: map.model_87
        position: Qt.vector3d(13.01, 3.98, -15.07)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Rotating {
        body: map.model_88
        position: Qt.vector3d(13.01, 3.98, -15.07)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Breakable {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(11.2, 7.88, -9.28)
        maxs: Qt.vector3d(11.84, 9, -8.64)
    }

    Breakable {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 9
        spawnflags: 256
        mins: Qt.vector3d(11.2, 7.88, -10.24)
        maxs: Qt.vector3d(11.84, 9, -9.6)
    }

    Breakable {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(14.08, 7.88, -9.52)
        maxs: Qt.vector3d(14.72, 9, -8.24)
    }

    InfoLandmark {
        targetname: "c2a3cd"
        position: Qt.vector3d(-3.44, 1.76, -18.08)
        spawnflags: 4
    }

    ChangeLevelTrigger {
        body: map.model_92
        nextMap: "c2a3c"
        landmark: "c2a3cd"
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.92, 2.3, -17.8)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.48, 2.3, -14.68)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(0.64, 2.3, -14.76)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(5.6, 2.3, -14.8)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(10.36, 2.3, -14.8)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(13, 2.3, -13.28)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(13, 5.48, -12.48)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(12.96, 8.8, -12.24)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    EnvSound {
        position: Qt.vector3d(10.92, 8.12, -3.76)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(7.44, 8.12, -3.68)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(1.44, 8.16, -3.76)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(11.24, 8.12, 0)
        radius: 2.56
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(11.28, 8.12, 3.48)
        radius: 2.56
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(11.16, 8.12, -1.12)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(11.16, 8.12, 4.48)
        radius: 2.56
        roomtype: 25
    }

    ArmorCharger {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(14.64, 8.2, 1.92)
        maxs: Qt.vector3d(14.72, 8.68, 2.24)
    }

    HealthCharger {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(14.64, 8.2, 1.28)
        maxs: Qt.vector3d(14.72, 8.68, 1.6)
    }

    HealthCharger {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(4.48, 8.2, -4.8)
        maxs: Qt.vector3d(4.56, 8.68, -4.48)
    }

    Sprite {
        position: Qt.vector3d(8.04, 9.52, 3.16)
        source: "sprites/moths.png"
        frameCount: 21
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(4.72, 9.52, 3.16)
        source: "sprites/moths.png"
        frameCount: 21
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(4.72, 9.52, 0.68)
        source: "sprites/moths.png"
        frameCount: 21
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    Wall {
        body: map.model_98
        targetname: "ambush_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 33
    }

    HealthCharger {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(5.92, 8.2, 21.52)
        maxs: Qt.vector3d(6.24, 8.68, 21.6)
    }

    OnceTrigger {
        body: map.model_100
        target: "ambush_mm"
    }

    MultiManager {
        targetname: "ambush_mm"
        position: Qt.vector3d(5.28, 7.96, 18.64)
        targets: [{ name: "ambush_teleportms", delay: 0 }, { name: "gonebabygone", delay: 0 }, { name: "ambush_sounds", delay: 0 }, { name: "gotodrag", delay: 12 }, { name: "ambush_lightclick", delay: 0 }]
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportDestination {
        targetname: "ambush_target"
        position: Qt.vector3d(6.64, 8.08, 23.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "ambush_lightclick"
        position: Qt.vector3d(6.88, 9.2, 23.92)
        message: "Buttons/lightswitch2.wav"
        soundLength: 0.1
        health: 10
        spawnflags: 33
    }

    ChangeLevelTrigger {
        body: map.model_102
        targetname: "gotodrag"
        nextMap: "c2a3e"
        landmark: "c2a3de"
        changetarget: "wottadrag"
        spawnflags: 3
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_106
        globalname: "c2a3barrel6"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_107
        globalname: "c2a3barrel5"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_108
        globalname: "c2a3barrel7"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_109
        globalname: "c2a3barrel8"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_110
        globalname: "c2a3barrel10"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_111
        globalname: "c2a3barrel9"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Breakable {
        body: map.model_112
        globalname: "c2a3crate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-5.12, 1.68, -19.34)
        maxs: Qt.vector3d(-4.48, 2.8, -18.7)
    }

    Breakable {
        body: map.model_113
        globalname: "c2a3crate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-5.12, 1.68, -17.22)
        maxs: Qt.vector3d(-4.48, 2.8, -15.94)
    }

    Pushable {
        body: map.model_114
        globalname: "c2a3barrel2"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_115
        globalname: "c2a3barrel1"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_116
        globalname: "c2a3barrel3"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_117
        globalname: "c2a3barrel4"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    TransitionTrigger {
        body: map.model_118
        targetname: "c2a3cd"
    }

    Wall {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "ambush_sounds"
        position: Qt.vector3d(6.48, 9.2, 24.72)
        targets: [{ name: "amb2", delay: 0 }, { name: "amb1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "amb1"
        position: Qt.vector3d(6.48, 9.2, 24.32)
        message: "hgrunt/c2a3_ambush_fx.wav"
        soundLength: 9.2
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "amb2"
        position: Qt.vector3d(6.48, 9.2, 24)
        message: "hgrunt/c2a3_ambush_vox.wav"
        soundLength: 10.7
        health: 10
        spawnflags: 33
    }

    AlienSlave {
        position: Qt.vector3d(9.92, 2, -15.16)
        eulerRotation: Qt.vector3d(0, 95, 0)
    }

    AlienSlave {
        position: Qt.vector3d(8.6, 2, -14.32)
        eulerRotation: Qt.vector3d(0, 95, 0)
    }

    Light {
        targetname: "smtele_light01"
        position: Qt.vector3d(9.92, 2.4, -14.32)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(9.92, 2.4, -14.32)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "smtele_sprite01b"
        position: Qt.vector3d(9.92, 2.4, -14.32)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "slave-in1"
        position: Qt.vector3d(10, 2.4, -14.56)
        targets: [{ name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_spawner01", delay: 0 }, { name: "smtele_light01", delay: 0 }, { name: "smtele_light01#1", delay: 1 }, { name: "smtele_spawner01#1", delay: 1 }, { name: "smtele_beams01#1", delay: 1 }, { name: "smtele_beams01", delay: 0 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sound01a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner01"
        position: Qt.vector3d(9.92, 1.96, -14.32)
        eulerRotation: Qt.vector3d(0, 79, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 3
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(9.92, 2.4, -14.32)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(9.92, 2.4, -14.32)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(9.92, 2.4, -14.32)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams03"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1
        rendercolor: "#c5f3a9"
        spawnflags: 6
    }

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(1.72, 2.4, -14.68)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(1.72, 2.4, -14.68)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "smtele_sprite03b"
        position: Qt.vector3d(1.72, 2.4, -14.68)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "slave-in3"
        position: Qt.vector3d(1.8, 2.4, -14.92)
        targets: [{ name: "smtele_beams03#1", delay: 1 }, { name: "smtele_beams03", delay: 0 }, { name: "smtele_spawner03#1", delay: 1 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_spawner03", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sound03a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner03"
        position: Qt.vector3d(1.72, 1.96, -14.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 3
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(1.72, 2.4, -14.68)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(1.72, 2.4, -14.68)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(1.72, 2.4, -14.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams03"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1
        rendercolor: "#c5f3a9"
        spawnflags: 6
    }

    OnceTrigger {
        body: map.model_120
        target: "slavesmm"
    }

    MultiManager {
        targetname: "slavesmm"
        position: Qt.vector3d(10, 2.4, -13.84)
        targets: [{ name: "slave-in4", delay: 4 }, { name: "slave-in2", delay: 1 }, { name: "slave-in1", delay: 0 }, { name: "slave-in5", delay: 5 }, { name: "slave-in3", delay: 0 }]
    }

    Wall {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c2a3de"
        position: Qt.vector3d(6.08, 7.96, 23.36)
    }

    WeaponStrip {
        targetname: "gonebabygone"
        position: Qt.vector3d(5.04, 7.96, 18.72)
    }

    TeleportTrigger {
        body: map.model_122
        targetname: "ambush_teleport"
        target: "ambush_target"
        master: "ambush_teleportms"
    }

    MultiSource {
        targetname: "ambush_teleportms"
        position: Qt.vector3d(4.72, 7.96, 18.72)
    }

    Glow {
        position: Qt.vector3d(10.8, 9.16, 9.08)
        source: "sprites/yelflare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(1.2, 9.16, 9.08)
        source: "sprites/yelflare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    PathCorner {
        targetname: "liftup"
        target: "liftdown"
        position: Qt.vector3d(12.96, 8.84, -12.3)
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(13, 9.44, -7.92)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    EnvSound {
        position: Qt.vector3d(11.96, 8.12, -4.64)
        radius: 2.56
        roomtype: 23
    }

    Barney {
        targetname: "victim"
        position: Qt.vector3d(12.24, 7.88, -9.76)
        eulerRotation: Qt.vector3d(0, -10, 0)
        triggerCondition: 2
        triggerTarget: "noscript"
        spawnflags: 16
    }

    ScriptedSequence {
        targetname: "die"
        position: Qt.vector3d(12.24, 7.88, -9.76)
        entity: "victim"
        play: "assassinated"
        radius: 5.12
        angle: 350
        spawnflags: 8
    }

    OnceTrigger {
        body: map.model_123
        target: "assassmm"
    }

    ScriptedSentence {
        targetname: "assassspeak"
        position: Qt.vector3d(12.24, 7.88, -9.6)
        entity: "victim"
        sentence: "!BA_ASSN"
        listener: "player"
        duration: 6
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 5.3
        spawnflags: 5
    }

    MultiManager {
        targetname: "assassmm"
        position: Qt.vector3d(12.52, 8.16, -10.52)
        targets: [{ name: "suspense", delay: 4.5 }, { name: "die", delay: 4.1 }, { name: "assassspeak", delay: 0 }]
    }

    InfoDecal {
        targetname: "blood2"
        position: Qt.vector3d(11.84, 8.17, -10.07)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        targetname: "blood1"
        position: Qt.vector3d(11.95, 7.88, -10.44)
        source: "decals/_blood3.png"
    }

    RelayTrigger {
        targetname: "noscript"
        position: Qt.vector3d(12.6, 8.16, -9.68)
        triggerstate: 1
        killtarget: "die"
        spawnflags: 1
    }

    Mp5clipItem {
        position: Qt.vector3d(5.4, 8.48, -7.04)
    }

    Mp5clipItem {
        position: Qt.vector3d(5.4, 8.48, -6.6)
    }

    MusicTarget {
        targetname: "suspense"
        position: Qt.vector3d(12.8, 8.16, -10.48)
        health: 16
        spawnflags: 1
    }
}
