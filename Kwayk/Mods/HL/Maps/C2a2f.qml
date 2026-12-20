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
        value: Qt.resolvedUrl("../Assets/maps/c2a2f/maps/lightmap.png")
    }

    Assets.C2a2f_map {
        id: map
    }

    Assets.C2a2f_map_hull0 {
        id: hull
    }

    Assets.C2a2f_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2f/meshes/solid_0_hull0_mesh.mesh")
    }

    PathTrack {
        targetname: "timetrain10"
        target: "timetrain11"
        position: Qt.vector3d(20.32, -2.08, 13.32)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "timetrain9"
        target: "timetrain10"
        position: Qt.vector3d(21.6, -2.08, 13.96)
    }

    PathTrack {
        targetname: "timetrain8"
        target: "timetrain9"
        position: Qt.vector3d(22.24, -2.08, 15.24)
        spawnflags: 1
    }

    PathTrack {
        targetname: "timetrain11"
        target: "timetrain12"
        position: Qt.vector3d(17.24, -2.08, 13.32)
    }

    Player {
        id: player
        position: Qt.vector3d(18.8, -1.52, 30)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathTrack {
        targetname: "timetrain12"
        target: "timetrain13"
        position: Qt.vector3d(4.52, 1.76, 13.32)
    }

    PathTrack {
        targetname: "timetrain19"
        target: "timetrain20"
        position: Qt.vector3d(1.32, 1.76, 30)
    }

    PathTrack {
        targetname: "timetrain16"
        target: "timetrain17"
        position: Qt.vector3d(-0.6, 1.76, 15.24)
        altpath: "z2track2a"
    }

    PathTrack {
        targetname: "timetrain15"
        target: "timetrain16"
        position: Qt.vector3d(0.04, 1.76, 13.96)
    }

    PathTrack {
        targetname: "timetrain13"
        target: "timetrain15"
        position: Qt.vector3d(1.32, 1.76, 13.32)
    }

    PathTrack {
        targetname: "timetrain18"
        target: "timetrain19"
        position: Qt.vector3d(0.04, 1.76, 29.36)
    }

    PathTrack {
        targetname: "timetrain17"
        target: "timetrain18"
        position: Qt.vector3d(-0.6, 1.76, 28.08)
    }

    PathTrack {
        targetname: "timetrain25"
        target: "timetrain26"
        position: Qt.vector3d(20.32, 1.76, 8.32)
    }

    PathTrack {
        targetname: "timetrain24"
        target: "timetrain25"
        position: Qt.vector3d(21.6, 1.76, 8.96)
    }

    PathTrack {
        targetname: "timetrain23"
        target: "timetrain24"
        position: Qt.vector3d(22.24, 1.76, 10.24)
        message: "electricmm"
    }

    PathTrack {
        targetname: "timetrain22"
        target: "timetrain23"
        position: Qt.vector3d(22.24, 1.76, 28.08)
    }

    PathTrack {
        targetname: "timetrain21"
        target: "timetrain22"
        position: Qt.vector3d(21.6, 1.76, 29.36)
    }

    PathTrack {
        targetname: "timetrain20"
        target: "timetrain21"
        position: Qt.vector3d(20.32, 1.76, 30)
    }

    PathTrack {
        targetname: "timetrain26"
        target: "timetrain27"
        position: Qt.vector3d(1.32, 1.76, 8.32)
        altpath: "timetrainb1"
    }

    PathTrack {
        targetname: "timetrain27"
        target: "timetrain28"
        position: Qt.vector3d(0.04, 1.76, 8.96)
    }

    PathTrack {
        targetname: "timetrain28"
        target: "timetrain17"
        position: Qt.vector3d(-0.6, 1.76, 10.24)
    }

    PathTrack {
        targetname: "timetrainb1"
        target: "timetrainb2"
        position: Qt.vector3d(-3.48, 1.76, 8.32)
    }

    PathTrack {
        targetname: "timetrainb2"
        target: "timetrainb3"
        position: Qt.vector3d(-4.76, 1.76, 7.68)
    }

    PathTrack {
        targetname: "timetrainb3"
        target: "timetrainb4"
        position: Qt.vector3d(-5.4, 1.76, 6.4)
    }

    InfoLandmark {
        targetname: "c2a2ec2a2f"
        position: Qt.vector3d(14.04, -1.64, 30)
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c2a2e"
        landmark: "c2a2ec2a2f"
    }

    PathCorner {
        targetname: "z5crateway-a1"
        target: "z5crateway-a2"
        position: Qt.vector3d(27.32, -0.14, 23.43)
    }

    Train {
        body: map.model_2
        target: "z5crateway-a1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(21.68, -1.2, 23.02)
        maxs: Qt.vector3d(22.8, 0.94, 23.82)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PathCorner {
        targetname: "z5crateway-a2"
        target: "z5crateway-a3"
        position: Qt.vector3d(27.32, 2.92, 23.43)
    }

    PathTrack {
        targetname: "timetrain5"
        target: "timetrain6"
        position: Qt.vector3d(20.32, -2.08, 30)
    }

    PathTrack {
        targetname: "timetrain6"
        target: "timetrain7"
        position: Qt.vector3d(21.6, -2.08, 29.36)
    }

    PathTrack {
        targetname: "timetrain7"
        target: "timetrain8a"
        position: Qt.vector3d(22.24, -2.08, 28.08)
    }

    PathCorner {
        targetname: "z5crateway-a3"
        target: "z5crateway-a4"
        position: Qt.vector3d(29.56, 2.92, 23.43)
    }

    PathCorner {
        targetname: "z5crateway-c1"
        target: "z5crateway-c2"
        position: Qt.vector3d(3.84, 3.74, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-c2"
        target: "z5crateway-c3"
        position: Qt.vector3d(3.84, 6.76, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-c3"
        target: "z5crateway-c4"
        position: Qt.vector3d(6.08, 6.76, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-b1"
        target: "z5crateway-b2"
        position: Qt.vector3d(18.28, -0.14, 19.67)
    }

    PathCorner {
        targetname: "z5crateway-b2"
        target: "z5crateway-b3"
        position: Qt.vector3d(18.28, 2.92, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-b3"
        target: "z5crateway-b4"
        position: Qt.vector3d(16.04, 2.92, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-a6"
        target: "z5crateway-a6a"
        position: Qt.vector3d(18.28, -0.14, 23.43)
    }

    PathCorner {
        targetname: "z5crateway-a5"
        target: "z5crateway-a6"
        position: Qt.vector3d(18.28, 2.92, 23.43)
    }

    PathCorner {
        targetname: "z5crateway-a4"
        target: "z5crateway-a5"
        position: Qt.vector3d(16.04, 2.92, 23.43)
        spawnflags: 2
    }

    PathCorner {
        targetname: "z5crateway-b6"
        target: "z5crateway-b6a"
        position: Qt.vector3d(27.32, -0.14, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-b5"
        target: "z5crateway-b6"
        position: Qt.vector3d(27.32, 2.92, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-b4"
        target: "z5crateway-b5"
        position: Qt.vector3d(29.56, 2.92, 19.71)
        spawnflags: 2
    }

    PathCorner {
        targetname: "z5crateway-c6"
        target: "z5crateway-c6a"
        position: Qt.vector3d(-4.72, 3.74, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-c5"
        target: "z5crateway-c6"
        position: Qt.vector3d(-4.72, 6.76, 19.71)
    }

    PathCorner {
        targetname: "z5crateway-c4"
        target: "z5crateway-c5"
        position: Qt.vector3d(-6.96, 6.76, 19.71)
        spawnflags: 2
    }

    PathCorner {
        targetname: "z5crateway-d4"
        target: "z5crateway-d5"
        position: Qt.vector3d(6.12, 6.76, 23.44)
        spawnflags: 2
    }

    PathCorner {
        targetname: "z5crateway-d6"
        target: "z5crateway-d6a"
        position: Qt.vector3d(3.88, 3.74, 23.44)
    }

    PathCorner {
        targetname: "z5crateway-d5"
        target: "z5crateway-d6"
        position: Qt.vector3d(3.88, 6.76, 23.44)
    }

    PathCorner {
        targetname: "z5crateway-d1"
        target: "z5crateway-d2"
        position: Qt.vector3d(-4.68, 3.74, 23.44)
    }

    PathCorner {
        targetname: "z5crateway-d2"
        target: "z5crateway-d3"
        position: Qt.vector3d(-4.68, 6.76, 23.44)
    }

    PathCorner {
        targetname: "z5crateway-d3"
        target: "z5crateway-d4"
        position: Qt.vector3d(-6.92, 6.76, 23.44)
    }

    Train {
        body: map.model_4
        target: "z5crateway-a3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(19.96, -1.2, 23)
        maxs: Qt.vector3d(21.08, 0.94, 23.8)
    }

    Train {
        body: map.model_5
        target: "z5crateway-a5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(17.72, 1.86, 23)
        maxs: Qt.vector3d(18.84, 4, 23.8)
    }

    Train {
        body: map.model_6
        target: "z5crateway-b1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(21.64, -1.2, 19.26)
        maxs: Qt.vector3d(22.76, 0.94, 20.06)
    }

    Train {
        body: map.model_7
        target: "z5crateway-b3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(19.92, -1.2, 19.24)
        maxs: Qt.vector3d(21.04, 0.94, 20.04)
    }

    Train {
        body: map.model_8
        target: "z5crateway-b5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(17.68, 1.86, 19.24)
        maxs: Qt.vector3d(18.8, 4, 20.04)
    }

    Train {
        body: map.model_9
        target: "z5crateway-d1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-1.36, 2.64, 23.02)
        maxs: Qt.vector3d(-0.24, 4.78, 23.82)
    }

    Train {
        body: map.model_10
        target: "z5crateway-d3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-3.08, 2.64, 23)
        maxs: Qt.vector3d(-1.96, 4.78, 23.8)
    }

    Train {
        body: map.model_11
        target: "z5crateway-d5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-5.32, 5.7, 23)
        maxs: Qt.vector3d(-4.2, 7.84, 23.8)
    }

    Train {
        body: map.model_12
        target: "z5crateway-c5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-5.32, 5.7, 19.3)
        maxs: Qt.vector3d(-4.2, 7.84, 20.1)
    }

    Train {
        body: map.model_13
        target: "z5crateway-c3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-3.08, 2.64, 19.3)
        maxs: Qt.vector3d(-1.96, 4.78, 20.1)
    }

    Train {
        body: map.model_14
        target: "z5crateway-c1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-1.36, 2.64, 19.28)
        maxs: Qt.vector3d(-0.24, 4.78, 20.08)
    }

    Laser {
        targetname: "laser1"
        position: Qt.vector3d(15.84, 2.86, 7.24)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "flood2a"
        damage: 50
        width: 20
        noiseAmplitude: 300
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 113
    }

    Laser {
        targetname: "laser2"
        position: Qt.vector3d(5.32, 2.84, 7.24)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "flood1a"
        damage: 50
        width: 20
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 113
    }

    PathTrack {
        targetname: "flood1atr1"
        target: "flood1atr2"
        position: Qt.vector3d(6.52, 2.56, 9.04)
    }

    PathTrack {
        targetname: "flood2b"
        position: Qt.vector3d(15.92, 2.88, 7.2)
    }

    PathTrack {
        targetname: "flood1b"
        position: Qt.vector3d(5.38, 2.34, 7.22)
    }

    PathTrack {
        targetname: "flood2atr1"
        target: "flood2atr2"
        position: Qt.vector3d(12.88, 2.36, 9)
    }

    Spark {
        position: Qt.vector3d(15.88, 2.16, 7.24)
    }

    Spark {
        position: Qt.vector3d(15.88, 2.88, 7.2)
    }

    Spark {
        position: Qt.vector3d(5.36, 2.88, 7.24)
    }

    Spark {
        position: Qt.vector3d(5.36, 2.32, 7.24)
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

    PathTrack {
        targetname: "flood2atr2"
        target: "flood2atr1"
        position: Qt.vector3d(15.24, 2.8, 9)
    }

    Train {
        body: map.model_21
        targetname: "flood2a"
        target: "flood2atr1"
        position: Qt.vector3d(12.42, 2.82, 9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.2
        spawnflags: 8
        rendermode: 4
        renderamt: 0
        mins: Qt.vector3d(-0.1, -0.14, -0.08)
        maxs: Qt.vector3d(0.1, 0.14, 0.08)
    }

    PathTrack {
        targetname: "flood1atr2"
        target: "flood1atr1"
        position: Qt.vector3d(9.4, 2.56, 9.04)
    }

    Train {
        body: map.model_22
        targetname: "flood1a"
        target: "flood1atr1"
        position: Qt.vector3d(6.26, 2.58, 9.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.2
        spawnflags: 8
        rendermode: 4
        renderamt: 0
        mins: Qt.vector3d(-0.1, -0.14, -0.08)
        maxs: Qt.vector3d(0.1, 0.14, 0.08)
    }

    OnceTrigger {
        body: map.model_23
        target: "lasermm"
    }

    Train {
        body: map.model_24
        target: "z5crateway-c4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(1, 2.64, 19.28)
        maxs: Qt.vector3d(2.12, 4.78, 20.08)
    }

    Train {
        body: map.model_25
        target: "z5crateway-d4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(0.96, 2.64, 23)
        maxs: Qt.vector3d(2.08, 4.78, 23.8)
    }

    Train {
        body: map.model_26
        target: "z5crateway-a4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(24.56, -1.2, 23)
        maxs: Qt.vector3d(25.68, 0.94, 23.8)
    }

    MultiManager {
        targetname: "timetrack1switchmm"
        position: Qt.vector3d(2.84, 3.04, 7.36)
        targets: [{ name: "timetrain26", delay: 0 }]
    }

    PathCorner {
        targetname: "z5crateway-a6a"
        target: "z5crateway-a6b"
        position: Qt.vector3d(19.64, -0.14, 23.41)
    }

    PathCorner {
        targetname: "z5crateway-a6b"
        target: "z5crateway-a1"
        position: Qt.vector3d(23.2, -0.14, 23.41)
    }

    Train {
        body: map.model_27
        target: "z5crateway-a6a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(22.28, -1.2, 24)
        maxs: Qt.vector3d(23.4, 0.94, 24.8)
    }

    Train {
        body: map.model_28
        target: "z5crateway-b6b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(22.24, -1.2, 20.36)
        maxs: Qt.vector3d(23.36, 0.94, 21.16)
    }

    Train {
        body: map.model_29
        target: "z5crateway-b6a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(20.96, -1.2, 20.36)
        maxs: Qt.vector3d(22.08, 0.94, 21.16)
    }

    PathCorner {
        targetname: "z5crateway-b6a"
        target: "z5crateway-b6b"
        position: Qt.vector3d(24.04, -0.14, 19.69)
    }

    PathCorner {
        targetname: "z5crateway-b6b"
        target: "z5crateway-b1"
        position: Qt.vector3d(21.32, -0.14, 19.69)
    }

    PathCorner {
        targetname: "z5crateway-c6a"
        target: "z5crateway-c6b"
        position: Qt.vector3d(-3.44, 3.74, 19.72)
    }

    PathCorner {
        targetname: "z5crateway-c6b"
        target: "z5crateway-c1"
        position: Qt.vector3d(0.08, 3.74, 19.72)
    }

    Train {
        body: map.model_30
        target: "z5crateway-c6a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-1.64, 2.64, 20.2)
        maxs: Qt.vector3d(-0.52, 4.78, 21)
    }

    Train {
        body: map.model_31
        target: "z5crateway-c6b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-0.36, 2.64, 20.2)
        maxs: Qt.vector3d(0.76, 4.78, 21)
    }

    PathCorner {
        targetname: "z5crateway-d6a"
        target: "z5crateway-d6b"
        position: Qt.vector3d(2.2, 3.74, 23.44)
    }

    PathCorner {
        targetname: "z5crateway-d6b"
        target: "z5crateway-d1"
        position: Qt.vector3d(-0.52, 3.74, 23.44)
    }

    Train {
        body: map.model_32
        target: "z5crateway-d6a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-1.52, 2.64, 22.04)
        maxs: Qt.vector3d(-0.4, 4.78, 22.84)
    }

    Train {
        body: map.model_33
        target: "z5crateway-d6b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.8
        dmg: 80
        stopsnd: 4
        mins: Qt.vector3d(-0.32, 2.64, 22.04)
        maxs: Qt.vector3d(0.8, 4.78, 22.84)
    }

    RotatingButton {
        body: map.model_34
        targetname: "timetrack1switch"
        target: "timetrack1switchmm"
        position: Qt.vector3d(2.73, 2.54, 7.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
        distance: 180
        speed: 125
        wait: -1
        health: 2
        sounds: 24
        spawnflags: 416
        mins: Qt.vector3d(-0.12, -0.38, -0.03)
        maxs: Qt.vector3d(0.12, 0.38, 0.03)
    }

    EnvSound {
        position: Qt.vector3d(17.8, -1.24, 30)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(22.24, -1.12, 25.16)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(22.24, -1.12, 25.68)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(22.24, -1.12, 26.28)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(22.24, -1.12, 17.84)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(22.24, -1.12, 17.32)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(22.24, -1.12, 16.72)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-0.6, 2.72, 17.32)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.6, 2.72, 16.8)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-0.6, 2.72, 16.2)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-0.6, 2.72, 27.08)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.6, 2.72, 26.48)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-0.6, 2.72, 25.96)
        radius: 0.32
        roomtype: 4
    }

    HurtTrigger {
        body: map.model_35
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_36
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_37
        dmg: 20
        damagetype: 256
    }

    InfoDecal {
        position: Qt.vector3d(-7.32, 4.04, -4.69)
        source: "decals/_large%23s2.png"
    }

    PathTrack {
        targetname: "c2a2clinkliftbottom"
        position: Qt.vector3d(-5.4, -4.08, -4.64)
        netname: "c2a2clinkliftmm"
    }

    PathTrack {
        targetname: "c2a2clinklifttop"
        target: "endtrain8"
        position: Qt.vector3d(-5.4, 1.76, -4.64)
    }

    PathTrack {
        targetname: "timetrainb4"
        position: Qt.vector3d(-5.4, 1.76, -2.68)
    }

    EnvSound {
        position: Qt.vector3d(-5.4, 2.44, -0.04)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.4, 2.44, -0.6)
        message: "ambience/wind2.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-5.4, 2.44, -1)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-2.52, 2.48, -2.96)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(4.16, -1.12, 38.4)
        message: "ambience/rotormachine.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(4.16, -1.12, 36.88)
        message: "ambience/rotormachine.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Illusionary {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PathTrack {
        targetname: "timetrain4"
        target: "timetrain5"
        position: Qt.vector3d(9.56, -2.08, 30)
    }

    Ladder {
        brush: map.model_39
        mins: Qt.vector3d(-2.62, -3.92, -1.72)
        maxs: Qt.vector3d(-2.3, 3.2, -1.68)
    }

    Illusionary {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_41
        nextMap: "c2a2g"
        landmark: "c2a2fc2a2g"
    }

    InfoLandmark {
        targetname: "c2a2fc2a2g"
        position: Qt.vector3d(-2.48, -0.16, -2.12)
    }

    ChangeLevelTrigger {
        body: map.model_42
        nextMap: "c2a2g"
        landmark: "c2a2fc2a2g2"
    }

    InfoLandmark {
        targetname: "c2a2fc2a2g2"
        position: Qt.vector3d(-5.4, -0.12, -4.64)
    }

    AmbientGeneric {
        position: Qt.vector3d(22.24, -1.4, 23.44)
        message: "plats/freightmove2.wav"
        looped: true
        health: 6
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(22.2, -1.4, 19.68)
        message: "plats/freightmove2.wav"
        looped: true
        health: 6
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.8, 2.32, 19.68)
        message: "plats/freightmove2.wav"
        looped: true
        health: 6
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.8, 2.32, 23.44)
        message: "plats/freightmove2.wav"
        looped: true
        health: 6
        spawnflags: 8
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(-1.68, 2.52, 24.04)
        source: "sprites/laserbeam.png"
        lightningStart: "beam01a"
        lightningEnd: "beam01b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam01b"
        position: Qt.vector3d(-1.68, 2.28, 17.56)
    }

    MultipleTrigger {
        body: map.model_43
        target: "c2a2d_relay01"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(-1.68, 2.28, 25.32)
    }

    AmbientGeneric {
        targetname: "c2a2d_relay01"
        position: Qt.vector3d(-1.66, 2.48, 24.36)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c2a2d_relay01"
        target: "c2a2d_turret01"
        position: Qt.vector3d(-1.66, 2.48, 24.56)
        triggerstate: 1
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(0.72, 1.96, 25.96)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(0.76, 1.96, 17.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    InfoTarget {
        targetname: "beam02b"
        position: Qt.vector3d(0.82, 2.28, 17.56)
    }

    MultipleTrigger {
        body: map.model_44
        target: "c2a2d_relay01"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam02a"
        position: Qt.vector3d(0.82, 2.28, 25.32)
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(0.8, 2.52, 24.04)
        source: "sprites/laserbeam.png"
        lightningStart: "beam02a"
        lightningEnd: "beam02b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    HumanGrunt {
        position: Qt.vector3d(23.08, 1.94, 30.84)
        eulerRotation: Qt.vector3d(0, 88, 0)
        triggerCondition: 4
        triggerTarget: "trackguardrocket"
        spawnflags: 16
    }

    TankRocket {
        body: map.model_45
        targetname: "trackguardrocket"
        target: "trackguardrocketsound"
        position: Qt.vector3d(22.4, 2.53, 30.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 20
        yawrange: 30
        pitchrate: 0
        pitchrange: 0
        firerate: 1
        spritescale: 3
        bullet_damage: 0
        persistence: 1
        yawtolerance: 5
        pitchtolerance: 15
        firespread: 2
        barrel: 0.52
        spritesmoke: "sprites/steam1.png"
        smokeFrames: 16
        spawnflags: 3
        mins: Qt.vector3d(-0.18, -0.2, -0.41)
        maxs: Qt.vector3d(0.15, 0.27, 0.24)
    }

    MultiManager {
        targetname: "lasermm"
        position: Qt.vector3d(8.68, 2.8, 8)
        targets: [{ name: "zap2", delay: 1.5 }, { name: "zap1", delay: 0 }, { name: "lasermm2", delay: 3.5 }, { name: "laser1#1", delay: 1.5 }, { name: "laser1", delay: 0 }, { name: "laser2#1", delay: 2.5 }, { name: "laser2", delay: 1 }]
    }

    MultiManager {
        targetname: "lasermm2"
        position: Qt.vector3d(8.68, 2.8, 7.8)
        targets: [{ name: "zap2", delay: 3 }, { name: "zap1", delay: 1 }, { name: "lasermm", delay: 3.5 }, { name: "laser1#1", delay: 1.5 }, { name: "laser1", delay: 0 }, { name: "laser2#1", delay: 2.5 }, { name: "laser2", delay: 1 }]
    }

    InfoDecal {
        position: Qt.vector3d(-7.32, 2.55, -4.63)
        source: "decals/_c2a2_a.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.32, -3.26, -4.64)
        source: "decals/_c2a2_b.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.39, -3.55, -4.21)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.67, -3.72, -3.64)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.58, -4.4, -3.97)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.78, -3.78, -4.48)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.8, -4.4, -4.47)
        source: "decals/_scorch1.png"
    }

    OnceTrigger {
        body: map.model_46
        target: "flood1a"
    }

    OnceTrigger {
        body: map.model_47
        target: "flood2a"
    }

    Breakable {
        body: map.model_48
        targetname: "breakbox"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(23.92, -1.92, 17.88)
        maxs: Qt.vector3d(24.56, -0.8, 18.52)
    }

    Breakable {
        body: map.model_49
        targetname: "breakbox"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(23.28, -1.92, 17.88)
        maxs: Qt.vector3d(23.92, -0.8, 18.52)
    }

    HumanGrunt {
        position: Qt.vector3d(24.24, -1.8, 17.48)
        eulerRotation: Qt.vector3d(0, 123, 0)
        weapons: 5
        spawnflags: 2
    }

    HumanGrunt {
        position: Qt.vector3d(24, -1.8, 16.88)
        eulerRotation: Qt.vector3d(0, 123, 0)
        weapons: 5
        spawnflags: 2
    }

    Button {
        body: map.model_50
        target: "liftgatesmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.45
        lip: -0.05
        wait: -1
        sounds: 9
        mins: Qt.vector3d(24.13, -1.38, 15.32)
        maxs: Qt.vector3d(24.23, -1.36, 15.38)
    }

    MultiManager {
        targetname: "liftgatesmm"
        position: Qt.vector3d(24, -1.46, 15.34)
        targets: [{ name: "timetrain8", delay: 0 }, { name: "timetrain8a", delay: 0 }, { name: "blocktrack2", delay: 0 }]
    }

    RotatingDoor {
        body: map.model_51
        targetname: "blocktrack2"
        position: Qt.vector3d(21.04, -1.38, 17.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 25
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        spawnflags: 610
    }

    PathTrack {
        targetname: "timetrain8a"
        target: "timetrain8b"
        position: Qt.vector3d(22.24, -2.08, 24.32)
    }

    PathTrack {
        targetname: "timetrain8b"
        target: "timetrain8"
        position: Qt.vector3d(22.24, -2.08, 18.96)
    }

    OnceTrigger {
        body: map.model_52
        target: "trap1mm"
    }

    MultiManager {
        targetname: "trap1mm"
        position: Qt.vector3d(22.28, 0.6, 22.32)
        targets: [{ name: "breakbox", delay: 1 }, { name: "timetrain8a", delay: 0 }]
    }

    InfoTarget {
        targetname: "beam01b"
        position: Qt.vector3d(-3, -3.72, -1.76)
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(-2.8, -3.48, -1.76)
        source: "sprites/laserbeam.png"
        lightningStart: "beam01a"
        lightningEnd: "beam01b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "c2a2d_relay01"
        position: Qt.vector3d(-2.48, -3.52, -1.78)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c2a2d_relay01"
        target: "c2a2d_turret01"
        position: Qt.vector3d(-2.28, -3.52, -1.78)
        triggerstate: 1
    }

    MultipleTrigger {
        body: map.model_53
        target: "c2a2d_relay01"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(-1.52, -3.72, -1.76)
    }

    TrackTrain {
        body: map.model_54
        targetname: "z3train1"
        target: "timetrain5"
        globalname: "zone3train3"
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
        body: map.model_55
    }

    Trigger {
        body: map.model_56
    }

    AmbientGeneric {
        targetname: "zap2"
        position: Qt.vector3d(5.32, 2.36, 7.52)
        message: "debris/zap7.wav"
        soundLength: 4
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "zap1"
        position: Qt.vector3d(15.88, 2.36, 7.52)
        message: "debris/zap5.wav"
        soundLength: 3.2
        health: 10
        spawnflags: 50
    }

    TripmineMine {
        position: Qt.vector3d(-3.16, -3.72, -1.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-3.16, -3.24, -1.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-3.16, -2.8, -1.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
