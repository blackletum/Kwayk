import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Apprehension"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a3a/maps/lightmap.png")
    }

    Assets.C2a3a_map {
        id: map
    }

    Assets.C2a3a_map_hull0 {
        id: hull
    }

    Assets.C2a3a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a3a/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#0d1006"
        fogDensity: 0.2525
    }

    Illusionary {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Player {
        id: player
        position: Qt.vector3d(-9.04, 8.88, -21.68)
        eulerRotation: Qt.vector3d(0, 130, 0)
    }

    RotatingDoor {
        body: map.model_4
        position: Qt.vector3d(-0.86, 5.84, 1.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 3
        stopsnd: 6
    }

    Illusionary {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    RotatingDoor {
        body: map.model_19
        targetname: "bentdoorblock"
        position: Qt.vector3d(1.86, 5.8, -7)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 75
        speed: 25
        wait: -1
        dmg: 1000
        movesnd: 9
        stopsnd: 4
        master: "dooropener"
        spawnflags: 416
    }

    RotatingDoor {
        body: map.model_20
        targetname: "bentdoor"
        position: Qt.vector3d(1.46, 6.16, -6.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 100
        speed: 25
        wait: -1
        movesnd: 9
        spawnflags: 2
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "dooropener"
        position: Qt.vector3d(1.96, 5.88, -7.12)
        targets: [{ name: "bentdoor", delay: 3 }, { name: "bentdoorblock", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_22
        target: "dooropener"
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

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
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
        rendermode: 2
        renderamt: 64
    }

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Illusionary {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Spark {
        position: Qt.vector3d(-7.12, 9.96, -21.74)
        maxDelay: 3
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TrackTrain {
        body: map.model_49
        targetname: "sharkcage"
        target: "cagetrack1"
        position: Qt.vector3d(-8, 9.35, -15.35)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        spawnflags: 3
        renderamt: 255
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_51
        mins: Qt.vector3d(-9.68, 8.48, -8.66)
        maxs: Qt.vector3d(-9.04, 11.94, -8.48)
    }

    Door {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(-15.64, 8.6, -14.12)
        maxs: Qt.vector3d(-15.56, 9.56, -13.48)
    }

    Illusionary {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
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

    Illusionary {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_65
        targetname: "catwalk"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 4
        mins: Qt.vector3d(-14.44, 8.4, -14.28)
        maxs: Qt.vector3d(-6.72, 8.48, -13.32)
    }

    Wall {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Friction {
        body: map.model_74
        modifier: 5
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-5.92, 8.48, -17.08)
        maxs: Qt.vector3d(-4.96, 8.52, -14.92)
    }

    Friction {
        body: map.model_75
        modifier: 5
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-5.92, 8.48, -14.76)
        maxs: Qt.vector3d(-4.96, 8.52, -12.02)
    }

    InfoLandmark {
        targetname: "c2a3/a"
        position: Qt.vector3d(-0.52, 5.24, 6.08)
    }

    ChangeLevelTrigger {
        body: map.model_76
        nextMap: "c2a3"
        landmark: "c2a3/a"
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c2a3a/b"
        position: Qt.vector3d(-17.52, 8.72, -15.44)
    }

    ChangeLevelTrigger {
        body: map.model_77
        nextMap: "c2a3b"
        landmark: "c2a3a/b"
        spawnflags: 1
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bubbles {
        body: map.model_82
        density: 2
        frequency: 5
        mins: Qt.vector3d(-0.06, 5.08, 2.42)
        maxs: Qt.vector3d(0.2, 6.38, 2.62)
    }

    Bubbles {
        body: map.model_83
        density: 2
        frequency: 5
        mins: Qt.vector3d(1.02, 5.08, 0.64)
        maxs: Qt.vector3d(1.28, 6.38, 0.84)
    }

    Bubbles {
        body: map.model_84
        density: 2
        frequency: 5
        mins: Qt.vector3d(3.04, 3.72, -5.44)
        maxs: Qt.vector3d(3.4, 7.12, -5.12)
    }

    Bubbles {
        body: map.model_85
        density: 2
        frequency: 5
        mins: Qt.vector3d(-8.26, 4.4, -14.08)
        maxs: Qt.vector3d(-8, 8.14, -13.62)
    }

    Bubbles {
        body: map.model_86
        density: 2
        frequency: 5
        mins: Qt.vector3d(-10.24, 3.69, -18.38)
        maxs: Qt.vector3d(-9.56, 8.14, -17.58)
    }

    Bubbles {
        body: map.model_87
        targetname: "airtank"
        density: 2
        frequency: 5
        mins: Qt.vector3d(-13.04, 4.96, -12.08)
        maxs: Qt.vector3d(-12.72, 8.14, -11.76)
    }

    EnvSound {
        position: Qt.vector3d(-8.24, 8.88, -19.16)
        radius: 5.12
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-9, 8.88, -11.32)
        radius: 5.12
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-15.2, 8.88, -13.08)
        radius: 5.12
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(-19.36, 7.52, -11.04)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-16.12, 8.88, -13.2)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-16.12, 9.48, -14.92)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-9.72, 8.88, -10.2)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-9.44, 12.2, -7.24)
        radius: 5.12
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-8.2, 13.2, -11.6)
        radius: 5.12
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-8.24, 13.8, -12.56)
        radius: 5.12
        roomtype: 25
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.92, 12.2, -8.92)
        message: "Ambience/dronemachine2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.92, 12.2, -7.28)
        message: "Ambience/computalk1.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.88, 12.2, -10.56)
        message: "Ambience/computalk2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(0.64, 6.64, 1.4)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(0.72, 7.24, -5.76)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(3.12, 7.24, -5.32)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-4, 8.56, -16.28)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-10.28, 9.08, -21.84)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-6.08, 9.08, -20.08)
        radius: 5.12
        roomtype: 23
    }

    MomentaryDoor {
        body: map.model_88
        targetname: "cagedoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.6
        lip: 0
        movesnd: 6
        stopsnd: 2
        mins: Qt.vector3d(-12.48, 4.96, -11.74)
        maxs: Qt.vector3d(-11.16, 6.24, -11.68)
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MomentaryRotatingButton {
        body: map.model_97
        target: "cagedoor"
        position: Qt.vector3d(-12.96, 5.28, -11.85)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 1800
        speed: 150
        returnspeed: 200
        sounds: 21
        spawnflags: 80
        mins: Qt.vector3d(-0.11, -0.11, -0.01)
        maxs: Qt.vector3d(0.11, 0.11, 0.01)
    }

    Leech {
        position: Qt.vector3d(0.72, 5.76, -3.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Leech {
        position: Qt.vector3d(-3.92, 5.56, -3.44)
        eulerRotation: Qt.vector3d(0, 174, 0)
    }

    Leech {
        position: Qt.vector3d(1.36, 5.56, 1.96)
        eulerRotation: Qt.vector3d(0, 84, 0)
    }

    Leech {
        position: Qt.vector3d(1.12, 5.56, 1.2)
        eulerRotation: Qt.vector3d(0, 84, 0)
    }

    Leech {
        position: Qt.vector3d(4.2, 5.76, -3.68)
        eulerRotation: Qt.vector3d(0, 75, 0)
    }

    Leech {
        position: Qt.vector3d(-4, 7.18, -11.4)
        eulerRotation: Qt.vector3d(0, 170, 0)
    }

    Leech {
        position: Qt.vector3d(0.76, 5.76, -7.04)
        eulerRotation: Qt.vector3d(0, -177, 0)
    }

    PathTrack {
        targetname: "cagetrack1"
        target: "cagetrack2"
        position: Qt.vector3d(-7.99, 9.35, -15.35)
    }

    PathTrack {
        targetname: "cagetrack2"
        target: "cagetrack3"
        position: Qt.vector3d(-8, 8.16, -15.35)
        message: "splash"
        speed: 2.5
    }

    PathTrack {
        targetname: "cagetrack3"
        target: "cagetrack4"
        position: Qt.vector3d(-7.87, 7.72, -15.35)
    }

    PathTrack {
        targetname: "cagetrack4"
        target: "cagetrack5"
        position: Qt.vector3d(-7.72, 7.42, -15.35)
    }

    PathTrack {
        targetname: "cagetrack5"
        target: "cagetrack6"
        position: Qt.vector3d(-7.55, 7.07, -15.35)
    }

    PathTrack {
        targetname: "cagetrack6"
        target: "cagetrack7"
        position: Qt.vector3d(-7.23, 6.62, -15.35)
    }

    PathTrack {
        targetname: "cagetrack7"
        target: "cagetrack8"
        position: Qt.vector3d(-6.86, 6.03, -15.35)
    }

    PathTrack {
        targetname: "cagetrack8"
        target: "cagetrack9"
        position: Qt.vector3d(-6.6, 5.4, -15.35)
    }

    PathTrack {
        targetname: "cagetrack9"
        target: "cagetrack10"
        position: Qt.vector3d(-6.58, 4.94, -15.35)
        message: "cagebubbles"
    }

    PathTrack {
        targetname: "cagetrack10"
        position: Qt.vector3d(-6.53, 3.91, -15.35)
        netname: "sharkcagestop"
    }

    OnceTrigger {
        body: map.model_98
        target: "sharkcagemm"
        delay: 1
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

    Wall {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Bubbles {
        body: map.model_106
        density: 2
        frequency: 5
        mins: Qt.vector3d(0.06, 5.8, -4.14)
        maxs: Qt.vector3d(0.32, 7.14, -3.68)
    }

    Illusionary {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    MultiManager {
        targetname: "ickyjumpmm"
        position: Qt.vector3d(-9.36, 8.56, -19.28)
        targets: [{ name: "catwalk", delay: 0.4 }, { name: "ickyjump", delay: 0 }]
    }

    Scientist {
        targetname: "talker"
        position: Qt.vector3d(-7.2, 12, -7.68)
        eulerRotation: Qt.vector3d(0, 62, 0)
        modelBody: 2
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_108
        target: "talktome"
    }

    ScriptedSentence {
        targetname: "talktome"
        position: Qt.vector3d(-7.2, 12, -7.28)
        entity: "talker"
        sentence: "!sc_icky"
        duration: 3
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 17.4
        spawnflags: 5
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.52, 8.88, -17.84)
        message: "Ambience/drips.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    Barnacle {
        position: Qt.vector3d(-6.08, 12.64, -12.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-5.36, 12.64, -15.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-6.56, 12.64, -18.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-10.32, 12.64, -13.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-10.48, 12.64, -17.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-11.36, 10.56, -13.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-14, 10.56, -13.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    CrossbowItem {
        position: Qt.vector3d(-7.92, 10.25, -15.77)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    HealthCharger {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-8.92, 12.26, -10.56)
        maxs: Qt.vector3d(-8.84, 12.74, -10.24)
    }

    ArmorCharger {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-8.92, 12.26, -10.08)
        maxs: Qt.vector3d(-8.84, 12.74, -9.76)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(2.94, 5.8, -8.36)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(3.4, 5.8, -8.34)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(3.42, 5.8, -7.9)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(2.92, 5.8, -7.9)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(4.24, 5.8, -6.26)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(4.24, 5.8, -5.64)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(3.74, 5.8, -5.64)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(3.72, 5.8, -6.24)
    }

    InfoDecal {
        position: Qt.vector3d(1.44, 6.31, -5.63)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.44, 6.25, -4.59)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.36, 6.33, -5.62)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.36, 6.31, -4.52)
        source: "decals/_break1.png"
    }

    Leech {
        position: Qt.vector3d(0.58, 5.56, 0.8)
        eulerRotation: Qt.vector3d(0, 84, 0)
    }

    Leech {
        position: Qt.vector3d(0.86, 5.56, 1.14)
        eulerRotation: Qt.vector3d(0, 84, 0)
    }

    Leech {
        position: Qt.vector3d(-0.02, 5.56, 1.4)
        eulerRotation: Qt.vector3d(0, 84, 0)
    }

    Leech {
        position: Qt.vector3d(-0.48, 5.56, 2.12)
        eulerRotation: Qt.vector3d(0, 84, 0)
    }

    ArmorCharger {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-8.48, 11.92, -14.4)
        maxs: Qt.vector3d(-7.52, 12, -13.92)
    }

    Illusionary {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Illusionary {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-11.52, 4.96, -10.96)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-12.24, 4.96, -10.96)
    }

    Breakable {
        body: map.model_122
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        spawnflags: 386
        mins: Qt.vector3d(0.42, 5.76, -2.78)
        maxs: Qt.vector3d(1.06, 5.8, -2.14)
    }

    Breakable {
        body: map.model_123
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        spawnflags: 386
        mins: Qt.vector3d(2.9, 5.76, -5.62)
        maxs: Qt.vector3d(3.54, 5.8, -4.98)
    }

    Scientist {
        targetname: "ickyjumpsci"
        position: Qt.vector3d(-9.28, 8.48, -13.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Ichthyosaur {
        targetname: "icky"
        position: Qt.vector3d(-9.28, 7.92, -14.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 132
    }

    ScriptedSequence {
        targetname: "ickyjump"
        position: Qt.vector3d(-9.28, 7.84, -13.84)
        entity: "icky"
        play: "new_ickyjump"
        idle: "idle"
        moveTo: 4
        radius: 5.12
        angle: 270
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "ickyjump"
        position: Qt.vector3d(-9.28, 8.48, -13.84)
        entity: "ickyjumpsci"
        play: "ickyjump_sci"
        idle: "pondering2"
        moveTo: 4
        radius: 5.12
        angle: 270
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_124
        target: "ickyjumpmm"
    }

    Trigger {
        body: map.model_125
    }

    Trigger {
        body: map.model_126
    }

    Trigger {
        body: map.model_127
    }

    RelayTrigger {
        targetname: "gib"
        target: "makegib"
        position: Qt.vector3d(-9.2, 8.84, -13.04)
        triggerstate: 1
        killtarget: "ickyjumpsci"
    }

    GibShooter {
        targetname: "makegib"
        position: Qt.vector3d(-9.46, 7.78, -13.32)
        movedir: Qt.vector3d(0, -1, 0)
        count: 8
        speed: 2
        variance: 0.15
        life: 6
    }

    AmbientGeneric {
        targetname: "scream"
        position: Qt.vector3d(-9.88, 8.8, -18.2)
        message: "scientist/scream01.WAV"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "iscream"
        position: Qt.vector3d(-10.16, 8.8, -18.96)
        message: "ichy/ichy_attack1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    MultiManager {
        targetname: "ickyjumpmm"
        position: Qt.vector3d(-10.32, 8.88, -19.92)
        targets: [{ name: "suspense", delay: 0.5 }, { name: "ickyjump", delay: 0.2 }]
    }

    MusicTrigger {
        body: map.model_128
        targetname: "suspense"
        health: 7
    }

    MonsterClip {
        body: map.model_129
    }

    MonsterClip {
        body: map.model_130
    }

    MonsterClip {
        body: map.model_131
    }

    MonsterClip {
        body: map.model_132
    }

    MultipleTrigger {
        body: map.model_133
        targetname: "eatmeicky"
        target: "eatmerelay"
        wait: 10
    }

    RelayTrigger {
        targetname: "eatmerelay"
        target: "icky"
        position: Qt.vector3d(-11.92, 5.68, -12.08)
        triggerstate: 1
    }

    MultipleTrigger {
        body: map.model_134
        target: "donteatmerelay"
        wait: 0
    }

    RelayTrigger {
        targetname: "donteatmerelay"
        target: "icky"
        position: Qt.vector3d(-11.68, 5.68, -12.08)
    }

    MultipleTrigger {
        body: map.model_135
        target: "donteatmerelay"
        wait: 0
    }

    Bubbles {
        body: map.model_136
        targetname: "cagebubbles"
        density: 2
        frequency: 5
        spawnflags: 1
        mins: Qt.vector3d(-7.32, 3.72, -15.9)
        maxs: Qt.vector3d(-6.24, 8.14, -14.84)
    }

    MultipleTrigger {
        body: map.model_137
        targetname: "cagebubbles"
        target: "eatmerelay"
        wait: 10
        spawnflags: 1
    }

    MultiManager {
        targetname: "sharkcagemm"
        position: Qt.vector3d(-8.8, 10, -15.28)
        targets: [{ name: "sharkcage", delay: 0.2 }, { name: "sharkcagesound", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "sharkcagesound"
        position: Qt.vector3d(-8, 10.16, -15.2)
        message: "debris/bustmetal1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "splash"
        position: Qt.vector3d(-8, 8.16, -15.6)
        message: "PLAYER/pl_slosh1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "splash"
        position: Qt.vector3d(-8.32, 8.16, -15.36)
        message: "PLAYER/pl_slosh2.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "splash"
        position: Qt.vector3d(-8, 8.16, -15.12)
        message: "PLAYER/pl_slosh3.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "splash"
        position: Qt.vector3d(-7.76, 8.16, -15.36)
        message: "PLAYER/pl_slosh4.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "sharkcagestop"
        position: Qt.vector3d(-6.56, 4.48, -15.36)
        message: "debris/bustmetal1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }
}
