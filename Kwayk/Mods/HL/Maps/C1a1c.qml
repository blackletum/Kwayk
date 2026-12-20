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
        value: Qt.resolvedUrl("../Assets/maps/c1a1c/maps/lightmap.png")
    }

    Assets.C1a1c_map {
        id: map
    }

    Assets.C1a1c_map_hull0 {
        id: hull
    }

    Assets.C1a1c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a1c/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
    }

    AmbientGeneric {
        position: Qt.vector3d(11.68, -27.04, -5.44)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 10
    }

    AmbientGeneric {
        targetname: "hwind1"
        position: Qt.vector3d(37.84, -1.28, -5.44)
        message: "ambience/wind1.wav"
        looped: true
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        position: Qt.vector3d(2, -26.32, 5.76)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(6.4, -26.64, 2.4)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "star1"
        position: Qt.vector3d(-1.04, -26.16, 12.32)
        message: "ambience/labmoan.wav"
        looped: true
        health: 8
        spawnflags: 18
    }

    AmbientGeneric {
        position: Qt.vector3d(9.92, -27.04, -4.8)
        message: "ambience/drips.wav"
        looped: true
        health: 6
    }

    EnvSound {
        position: Qt.vector3d(29.36, -3.04, -5.44)
        radius: 4
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(35.28, -1.04, -2.4)
        radius: 2.56
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-0.96, -25.44, 12.32)
        radius: 2.56
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-4.8, -29.92, 26.08)
        radius: 5
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(3.92, -25.92, 12.24)
        radius: 3.5
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(4, -25.44, 8.32)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(7.2, -25.44, 4.96)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(12.16, -25.92, 4.8)
        radius: 3.5
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(12.32, -25.44, 0.8)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(12.8, -26.72, -5.44)
        radius: 4
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(8.72, -27.36, -5.84)
        radius: 4
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-8.64, -25.44, 12.32)
        radius: 2.56
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(35.28, -0.96, -3)
        radius: 2.56
        roomtype: 18
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 12
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(10.96, -27.35, -0.68)
        maxs: Qt.vector3d(11, -26.39, 0.28)
    }

    Door {
        body: map.model_2
        targetname: "pl"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.16
        movesnd: 3
        stopsnd: 3
        mins: Qt.vector3d(38.16, -1.12, -5.92)
        maxs: Qt.vector3d(38.24, -0.16, -4.96)
    }

    RotatingDoor {
        body: map.model_3
        position: Qt.vector3d(-7.48, -29.9, 25.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 9
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(8.52, -28.62, -7.02)
        maxs: Qt.vector3d(8.84, -27.37, -6.99)
    }

    Rotating {
        body: map.model_6
        position: Qt.vector3d(-4.47, -27.21, 21.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 70
        spawnflags: 1
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_7
        position: Qt.vector3d(-4.47, -27.21, 18.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Rotating {
        body: map.model_8
        position: Qt.vector3d(-4.43, -27.21, 4.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_9
        position: Qt.vector3d(-4.43, -27.21, 4.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Rotating {
        body: map.model_10
        position: Qt.vector3d(-4.47, -27.21, 21.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 70
        spawnflags: 1
    }

    Rotating {
        body: map.model_11
        position: Qt.vector3d(-3.79, -28.17, 27.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 70
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_12
        position: Qt.vector3d(-3.79, -28.17, 27.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 70
        spawnflags: 3
    }

    Rotating {
        body: map.model_13
        position: Qt.vector3d(-6.91, -28.17, 27.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 70
        spawnflags: 1
    }

    Rotating {
        body: map.model_14
        position: Qt.vector3d(-6.91, -28.17, 27.97)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 70
        spawnflags: 1
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_15
        position: Qt.vector3d(-4.47, -27.21, 18.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Train {
        body: map.model_16
        targetname: "pl"
        target: "plat1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 200
        movesnd: 2
        stopsnd: 3
        mins: Qt.vector3d(30.72, -3.16, -6.88)
        maxs: Qt.vector3d(33.12, -2.54, -4)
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

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c1a1bc"
        position: Qt.vector3d(31.38, -2.48, 0.88)
    }

    InfoLandmark {
        targetname: "c1a1c/d"
        position: Qt.vector3d(-11.64, -28.56, 10.88)
    }

    Player {
        id: player
        position: Qt.vector3d(31.68, -2.08, 0.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Barnacle {
        position: Qt.vector3d(-5.2, -27.28, 5.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-3.48, -27.36, 19.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-1.76, -22.88, 14.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bullsquid {
        position: Qt.vector3d(-8.54, -29.88, 7.5)
        eulerRotation: Qt.vector3d(0, -172, 0)
    }

    MultiManager {
        targetname: "hvent"
        position: Qt.vector3d(37.84, -2.08, -5.76)
        targets: [{ name: "hv1", delay: 0 }]
    }

    PathCorner {
        targetname: "plat2"
        position: Qt.vector3d(12.96, -27.62, -5.44)
        wait: -1
    }

    PathCorner {
        targetname: "plat1"
        target: "plat2"
        position: Qt.vector3d(31.96, -2.81, -5.44)
    }

    MusicTrigger {
        body: map.model_23
        health: 6
    }

    ChangeLevelTrigger {
        body: map.model_24
        nextMap: "c1a1b"
        landmark: "c1a1bc"
    }

    OnceTrigger {
        body: map.model_25
        target: "2teleport_mm1"
    }

    PushTrigger {
        brush: map.model_26
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.3
        mins: Qt.vector3d(-6.56, -35.36, 6.72)
        maxs: Qt.vector3d(-2.4, -32.64, 20.64)
    }

    PushTrigger {
        brush: map.model_27
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.2
        mins: Qt.vector3d(-9.12, -31.52, 26.88)
        maxs: Qt.vector3d(-2.56, -31.2, 28.96)
    }

    PushTrigger {
        brush: map.model_28
        movedir: Qt.vector3d(0.3907, 0, 0.9205)
        speed: 0.1
        mins: Qt.vector3d(-6.08, -31.52, -0.32)
        maxs: Qt.vector3d(-2.24, -31.2, 0.96)
    }

    PushTrigger {
        brush: map.model_29
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.2
        mins: Qt.vector3d(-6.56, -32, 0.96)
        maxs: Qt.vector3d(-2.56, -31.28, 26.88)
    }

    MonsterMaker {
        targetname: "hck1"
        position: Qt.vector3d(34.16, -2.12, -4.24)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 4
        maxLiveChildren: 2
        delay: 3
        spawnflags: 2
    }

    PushTrigger {
        brush: map.model_30
        targetname: "pusha"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2
        spawnflags: 2
        mins: Qt.vector3d(32.88, -2.48, -6.8)
        maxs: Qt.vector3d(34.24, -2.4, -4.08)
    }

    MonsterMaker {
        targetname: "hck2"
        position: Qt.vector3d(34.16, -2.12, -6.48)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 5
        maxLiveChildren: 2
        delay: 3
        spawnflags: 2
    }

    MultiManager {
        targetname: "scr"
        position: Qt.vector3d(34.56, -1.44, -1.92)
        targets: [{ name: "scr2c", delay: 60 }, { name: "scr2a", delay: 4 }, { name: "scr1a", delay: 0 }]
    }

    MultiManager {
        targetname: "h_v"
        position: Qt.vector3d(37.84, -2.08, -6.16)
        targets: [{ name: "hsq", delay: 10 }, { name: "scr1d", delay: 2 }, { name: "hvent", delay: 0 }]
    }

    Rotating {
        body: map.model_31
        position: Qt.vector3d(-4.32, -36, 12.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 160
        fanfriction: 20
        message: "ambience/industrial4.wav"
        looped: true
        volume: 10
        spawnflags: 311
    }

    Rotating {
        body: map.model_32
        position: Qt.vector3d(-4.32, -36, 12.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 160
        fanfriction: 20
        volume: 10
        spawnflags: 53
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rotating {
        body: map.model_34
        position: Qt.vector3d(3.76, -29.68, -6.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        fanfriction: 20
        volume: 8
        spawnflags: 55
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(3.76, -29.68, -5.84)
        message: "ambience/industrial1.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    PushTrigger {
        brush: map.model_36
        targetname: "psh_1"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.1
        spawnflags: 2
        mins: Qt.vector3d(2.72, -30.2, -6.72)
        maxs: Qt.vector3d(4.8, -29.2, -4.8)
    }

    HurtTrigger {
        body: map.model_37
        targetname: "psh_1"
        dmg: 150
        damagetype: 1
    }

    PushTrigger {
        brush: map.model_38
        targetname: "psh_1"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 2
        mins: Qt.vector3d(5.28, -30.56, -7.04)
        maxs: Qt.vector3d(10.72, -27.96, -4.8)
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.32, -36.8, 12.32)
        message: "ambience/pumper.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "hsq"
        position: Qt.vector3d(38.88, -0.8, -5.44)
        message: "ambience/squirm2.wav"
        looped: true
        health: 9
        spawnflags: 20
    }

    MultiManager {
        targetname: "hcrabber"
        position: Qt.vector3d(37.84, -2.08, -6.56)
        targets: [{ name: "pusha", delay: 5 }, { name: "hck1", delay: 5 }, { name: "hck5", delay: 28 }, { name: "hck4", delay: 27 }, { name: "hck3", delay: 13 }, { name: "hck2", delay: 10 }]
    }

    MonsterMaker {
        targetname: "hck3"
        position: Qt.vector3d(34, -2.12, -5.83)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 4
        maxLiveChildren: 2
        delay: 3
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "hck4"
        position: Qt.vector3d(33.68, -1.08, -6.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 5
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "hck5"
        position: Qt.vector3d(33.68, -1.08, -4.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 4
        maxLiveChildren: 2
        delay: 3
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_39
        target: "hcrabber"
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.8, -28.64, 28)
        message: "ambience/drips.wav"
        looped: true
        health: 5
        volstart: 7
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.48, -29.92, 7.2)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.48, -29.92, 17.44)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_42
        position: Qt.vector3d(-9.05, -29.92, 9.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 10
    }

    ChangeLevelTrigger {
        body: map.model_43
        nextMap: "c1a1d"
        landmark: "c1a1c/d"
    }

    RotatingDoor {
        body: map.model_44
        position: Qt.vector3d(-0.57, -29.92, 11.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: 4
        movesnd: 9
    }

    EnvSound {
        position: Qt.vector3d(-9.44, -29.28, 9.52)
        radius: 2.56
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-8.8, -29.28, 9.52)
        radius: 2.56
        roomtype: 19
    }

    Ladder {
        brush: map.model_45
        mins: Qt.vector3d(0.3, -30.04, 9.72)
        maxs: Qt.vector3d(0.34, -27.3, 10.12)
    }

    RotatingDoor {
        body: map.model_46
        position: Qt.vector3d(2.96, -26.88, 9.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        movesnd: 9
        lockedSound: 12
        unlockedSound: 13
    }

    PushTrigger {
        brush: map.model_47
        targetname: "psh_1"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.1
        spawnflags: 2
        mins: Qt.vector3d(4.8, -30.4, -6.72)
        maxs: Qt.vector3d(5.28, -29.68, -4.8)
    }

    PushTrigger {
        brush: map.model_48
        targetname: "psh_1"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.1
        spawnflags: 2
        mins: Qt.vector3d(4.96, -29.2, -6.72)
        maxs: Qt.vector3d(5.28, -28.08, -4.8)
    }

    InfoDecal {
        position: Qt.vector3d(3.07, -27, 8.26)
        source: "decals/_ding2.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.97, -27, 8.14)
        source: "decals/_ding2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.02, -26.88, 8.08)
        source: "decals/_ding5.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.92, -26.98, 8.2)
        source: "decals/_ding2.png"
    }

    TransitionTrigger {
        body: map.model_49
        targetname: "c1a1b/c"
    }

    Breakable {
        body: map.model_50
        target: "top"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 12
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(9.76, -27.35, 0.24)
        maxs: Qt.vector3d(10.96, -26.39, 0.28)
    }

    Breakable {
        body: map.model_51
        target: "hbox1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(9.76, -27.35, -0.64)
        maxs: Qt.vector3d(10.96, -27.31, 0.24)
    }

    Pushable {
        body: map.model_52
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_53
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_54
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_55
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_56
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_57
        globalname: "b2"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_58
        globalname: "b1"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_59
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_60
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_61
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_62
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_63
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    HealthCharger {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-2.24, -29.92, 1.6)
        maxs: Qt.vector3d(-1.92, -29.44, 1.68)
    }

    HealthCharger {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(7.68, -27.02, -7.64)
        maxs: Qt.vector3d(7.76, -26.54, -7.32)
    }

    Headcrab {
        position: Qt.vector3d(38.48, -0.8, -5.2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Headcrab {
        position: Qt.vector3d(38.48, -0.8, -5.68)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Rotating {
        body: map.model_66
        position: Qt.vector3d(38.99, -0.4, -5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 400
        fanfriction: 45
        sounds: 4
        looped: true
        volume: 3
        spawnflags: 11
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderfx: 8
    }

    PushTrigger {
        brush: map.model_68
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        mins: Qt.vector3d(37.52, -1.12, -5.92)
        maxs: Qt.vector3d(39.6, -0.16, -4.96)
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(32.64, -2.5, 0.88)
        message: "ambience/waterfall3.wav"
        looped: true
        health: 3
    }

    Illusionary {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 110
    }

    Train {
        body: map.model_71
        targetname: "zombie_floor_grate"
        target: "zombie_grate1"
        globalname: "c1a1b_zombie_vent1"
        position: Qt.vector3d(28.48, -2.62, 2.14)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.32
        spawnflags: 8
        mins: Qt.vector3d(-0.24, -0.02, -0.24)
        maxs: Qt.vector3d(0.24, 0.02, 0.24)
    }

    PathCorner {
        targetname: "zombie_grate1"
        target: "zombie_grate2"
        position: Qt.vector3d(28.48, -2.62, 2.14)
    }

    PathCorner {
        targetname: "zombie_grate2"
        target: "zombie_grate3"
        position: Qt.vector3d(28.48, -2.55, 2.14)
    }

    PathCorner {
        targetname: "zombie_grate3"
        position: Qt.vector3d(27.91, -2.55, 2.14)
    }

    PathCorner {
        targetname: "escape_floor_grate"
        target: "escape_floor_grate2"
        position: Qt.vector3d(30.12, -2.62, 0.88)
    }

    Train {
        body: map.model_72
        targetname: "floor_grate2"
        target: "escape_floor_grate"
        globalname: "c1a1b_floor_vent1"
        position: Qt.vector3d(30.12, -2.62, 0.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.32
        dmg: 500
        mins: Qt.vector3d(-0.24, -0.02, -0.24)
        maxs: Qt.vector3d(0.24, 0.02, 0.24)
    }

    PathCorner {
        targetname: "escape_floor_grate2"
        target: "escape_floor_grate3"
        position: Qt.vector3d(30.12, -2.55, 0.88)
    }

    PathCorner {
        targetname: "escape_floor_grate3"
        position: Qt.vector3d(29.55, -2.55, 0.88)
    }

    Water {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        spawnflags: 8
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(27.04, -4.62, 0)
        maxs: Qt.vector3d(32.06, -2.63, 2.12)
    }

    OnceTrigger {
        body: map.model_74
        target: "squid_catwalk_start"
    }

    Door {
        body: map.model_75
        targetname: "squid_catwalk_2"
        target: "squid_catwalk_env2"
        position: Qt.vector3d(4, -27.43, 8.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3.3
        lip: -1.5
        wait: -1
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.88, -2.76, -2.79)
        maxs: Qt.vector3d(0.88, 0.04, 0.01)
    }

    Render {
        targetname: "squid_catwalk_env"
        target: "squid_catwalk_2"
        position: Qt.vector3d(5.51, -27.43, 7.42)
        rendermode: 4
        renderamt: 255
        renderfx: 0
        rendercolor: "#000000"
    }

    RelayTrigger {
        targetname: "squid_catwalk_env"
        target: "squid_catwalk_2"
        position: Qt.vector3d(5.95, -27.43, 7.42)
        killtarget: "squid_catwalk"
    }

    Breakable {
        body: map.model_76
        targetname: "squid_catwalk"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.13, -27.5, 8.34)
        maxs: Qt.vector3d(4.85, -27.46, 8.49)
    }

    RotatingDoor {
        body: map.model_77
        targetname: "squid_catwalk_bend"
        position: Qt.vector3d(7.36, -27.44, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 20
        speed: 200
        wait: -1
        spawnflags: 66
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_78
        targetname: "squid_catwalk"
        target: "squid_catwalk_env"
        position: Qt.vector3d(4, -27.44, 8.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 45
        speed: 200
        wait: -1
        spawnflags: 152
        rendermode: 4
        renderamt: 255
    }

    MultiManager {
        targetname: "squid_catwalk_start"
        position: Qt.vector3d(3.52, -26.68, 7.9)
        targets: [{ name: "teleport_mm1", delay: 0 }, { name: "squid_catwalk_rumble1", delay: 1.2 }, { name: "squid_catwalk", delay: 1.2 }]
    }

    HurtTrigger {
        body: map.model_79
        dmg: 200
        damagetype: 1
    }

    OnceTrigger {
        body: map.model_80
        target: "squid_catwalk_bend"
    }

    Breakable {
        body: map.model_81
        targetname: "squid_catwalk_bend"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.17, -27.52, 4.12)
        maxs: Qt.vector3d(7.41, -27.46, 4.2)
    }

    Shake {
        targetname: "squid_catwalk_rumble1"
        position: Qt.vector3d(4.02, -27.04, 7.84)
        amplitude: 4
        frequency: 50
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Breakable {
        body: map.model_82
        targetname: "squid_catwalk_bend"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(7.18, -27.49, 4.09)
        maxs: Qt.vector3d(7.35, -27.45, 5.81)
    }

    Shake {
        targetname: "squid_catwalk_bend"
        position: Qt.vector3d(6.8, -27.04, 4.98)
        amplitude: 4
        frequency: 50
        duration: 1
        radius: 5
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "squid_catwalk_env2"
        target: "finalrest_debris"
        position: Qt.vector3d(5.93, -32.05, 8.08)
        killtarget: "squid_catwalk_2"
    }

    Render {
        targetname: "squid_catwalk_env2"
        target: "squid_catwalk_finalrest"
        position: Qt.vector3d(5.49, -32.05, 8.08)
        rendermode: 4
        renderamt: 255
        renderfx: 0
        rendercolor: "#000000"
    }

    Wall {
        body: map.model_83
        targetname: "squid_catwalk_finalrest"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_84
        targetname: "finalrest_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.06, -33.21, 5.02)
        maxs: Qt.vector3d(4.94, -32.83, 8.55)
    }

    Shake {
        targetname: "squid_catwalk_finalrest"
        position: Qt.vector3d(5.49, -32.04, 7.82)
        amplitude: 4
        frequency: 50
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Wall {
        body: map.model_85
        targetname: "squid_catwalk_nogibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(1.26, -25.78, 7.77)
        maxs: Qt.vector3d(1.28, -25.28, 8.41)
    }

    Breakable {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(3.49, -25.8, 9.61)
        maxs: Qt.vector3d(4.4, -25.68, 10.25)
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Friction {
        body: map.model_93
        modifier: 0
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(14.08, -27.36, -7.36)
        maxs: Qt.vector3d(33.12, -2.56, -3.52)
    }

    RotatingButton {
        body: map.model_94
        target: "pl"
        position: Qt.vector3d(28.96, -1.9, -5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 30
        speed: 50
        wait: -1
        spawnflags: 98
        mins: Qt.vector3d(-0.02, -0.01, -0.02)
        maxs: Qt.vector3d(0.21, 0.69, 0.02)
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(3.85, -25.55, 6.29)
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
        position: Qt.vector3d(3.85, -25.57, 6.29)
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
        position: Qt.vector3d(3.85, -25.55, 6.29)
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
        position: Qt.vector3d(3.85, -25.55, 6.29)
    }

    InfoTarget {
        targetname: "atarget2"
        position: Qt.vector3d(3.51, -25.55, 6.29)
    }

    InfoTarget {
        targetname: "btarget2"
        position: Qt.vector3d(3.56, -25.55, 6.12)
    }

    InfoTarget {
        targetname: "ctarget2"
        position: Qt.vector3d(3.68, -25.55, 6)
    }

    InfoTarget {
        targetname: "dtarget2"
        position: Qt.vector3d(3.85, -25.55, 5.95)
    }

    InfoTarget {
        targetname: "etarget2"
        position: Qt.vector3d(4.02, -25.55, 6)
    }

    InfoTarget {
        targetname: "ftarget2"
        position: Qt.vector3d(4.14, -25.55, 6.12)
    }

    InfoTarget {
        targetname: "gtarget2"
        position: Qt.vector3d(4.19, -25.55, 6.29)
    }

    InfoTarget {
        targetname: "htarget2"
        position: Qt.vector3d(4.14, -25.55, 6.46)
    }

    InfoTarget {
        targetname: "itarget2"
        position: Qt.vector3d(4.02, -25.55, 6.58)
    }

    InfoTarget {
        targetname: "jtarget2"
        position: Qt.vector3d(3.85, -25.55, 6.63)
    }

    InfoTarget {
        targetname: "ktarget2"
        position: Qt.vector3d(3.68, -25.55, 6.58)
    }

    InfoTarget {
        targetname: "ltarget2"
        position: Qt.vector3d(3.56, -25.55, 6.46)
    }

    MultiManager {
        targetname: "teleport_mm1"
        position: Qt.vector3d(4.38, -25.51, 6.27)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "teleport_spawner", delay: 0.5 }, { name: "tele_sprite2", delay: 0 }, { name: "tele_sprite1", delay: 0 }, { name: "teleport_beam_chaos#1", delay: 1 }, { name: "teleport_beam_chaos", delay: 0 }, { name: "teleport_beams#1", delay: 1 }, { name: "teleport_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport_spawner"
        position: Qt.vector3d(3.86, -25.57, 6.29)
        eulerRotation: Qt.vector3d(0, -66, 0)
        monstertype: "monster_bullchicken"
        monsterComponent: Bullsquid {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(3.85, -25.37, 6.29)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(3.85, -25.21, 6.29)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(3.48, -25.4, 5.66)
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
        position: Qt.vector3d(3.81, -25.4, 5.66)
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
        position: Qt.vector3d(4.14, -25.4, 5.66)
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
        position: Qt.vector3d(4.46, -25.4, 5.66)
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
        position: Qt.vector3d(3.47, -25.4, 5.66)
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
        position: Qt.vector3d(3.8, -25.4, 5.66)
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
        position: Qt.vector3d(4.13, -25.4, 5.66)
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
        position: Qt.vector3d(4.45, -25.4, 5.66)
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
        position: Qt.vector3d(3.47, -25.4, 5.66)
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
        position: Qt.vector3d(3.8, -25.4, 5.66)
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
        position: Qt.vector3d(4.13, -25.4, 5.66)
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
        position: Qt.vector3d(4.46, -25.4, 5.66)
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

    InfoDecal {
        position: Qt.vector3d(-8.88, -30.4, 23.55)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.32, -30.4, 24.19)
        source: "decals/_bigblood1.png"
    }

    EnvSound {
        position: Qt.vector3d(-8.48, -29.92, 26.72)
        radius: 5
        roomtype: 17
    }

    HealthCharger {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-8.72, -30.11, 23.36)
        maxs: Qt.vector3d(-8.4, -29.63, 23.44)
    }

    InfoDecal {
        position: Qt.vector3d(-8.62, -30.22, 23.46)
        source: "decals/_blood5.png"
    }

    Ladder {
        brush: map.model_96
        mins: Qt.vector3d(-9.07, -31.48, 25.32)
        maxs: Qt.vector3d(-8.79, -30.42, 25.36)
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pushable {
        body: map.model_98
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    MonsterMaker {
        targetname: "squid_fodder_1"
        position: Qt.vector3d(-8.56, -29.92, 17.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    OnceTrigger {
        body: map.model_99
        target: "squid_fodder_1"
    }

    Barnacle {
        position: Qt.vector3d(-2.63, -27.66, 19.22)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-4.68, -27.21, 19.21)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-6.08, -27.55, 18.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_100
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_101
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_102
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Barnacle {
        position: Qt.vector3d(-4.74, -22.88, 11.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MonsterMaker {
        targetname: "squid_fodder_1"
        position: Qt.vector3d(-7.08, -29.92, 14.64)
        eulerRotation: Qt.vector3d(0, -30, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "squid_fodder_1"
        position: Qt.vector3d(-8.16, -29.92, 13.76)
        eulerRotation: Qt.vector3d(0, 16, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "squid_fodder_1"
        position: Qt.vector3d(-6.88, -29.92, 11.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Pushable {
        body: map.model_103
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_104
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_105
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_106
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_107
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    RotatingDoor {
        body: map.model_108
        position: Qt.vector3d(-10.56, -26.88, 11.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        movesnd: 9
        lockedSound: 12
        unlockedSound: 13
    }

    ChangeLevelTrigger {
        body: map.model_109
        nextMap: "c1a1d"
        landmark: "c1a1dtoc1a1c"
    }

    InfoLandmark {
        targetname: "c1a1dtoc1a1c"
        position: Qt.vector3d(-14.07, -26.04, 10.86)
    }

    EnvSound {
        position: Qt.vector3d(-12.92, -27, 15.12)
        radius: 2.56
        roomtype: 8
    }

    InfoLandmark {
        targetname: "a1a2"
        position: Qt.vector3d(-14.04, -26.72, 15.08)
    }

    Button {
        body: map.model_110
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(-14.54, -26.96, 14.2)
        maxs: Qt.vector3d(-14.52, -26.8, 14.28)
    }

    Door {
        body: map.model_111
        targetname: "startele1"
        target: "button_lock"
        netname: "eledoordelaymm"
        globalname: "c1a2_trans_ele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-14.44, -27.36, 15.12)
        maxs: Qt.vector3d(-14.4, -26.4, 15.76)
    }

    Door {
        body: map.model_112
        targetname: "startele1"
        globalname: "c1a2_trans_ele2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-14.44, -27.36, 14.48)
        maxs: Qt.vector3d(-14.4, -26.4, 15.12)
    }

    Button {
        body: map.model_113
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        master: "button_lock"
        spawnflags: 1
        mins: Qt.vector3d(-14.32, -26.96, 15.93)
        maxs: Qt.vector3d(-14.3, -26.8, 16.01)
    }

    TransitionTrigger {
        body: map.model_114
        targetname: "a1a2"
    }

    ChangeLevelTrigger {
        body: map.model_115
        targetname: "changetoc1a2"
        nextMap: "c1a2"
        landmark: "a1a2"
        changetarget: "elestartmm"
        changedelay: 1
    }

    MultiManager {
        targetname: "elestartmm"
        position: Qt.vector3d(-13.43, -26.27, 16.26)
        targets: [{ name: "startele1", delay: 8.5 }, { name: "eleding", delay: 7 }, { name: "elestartsound#1", delay: 6 }, { name: "elescreenshake#1", delay: 6 }, { name: "elemovesound#1", delay: 6 }, { name: "elestartsound", delay: 1 }, { name: "elescreenshake", delay: 1 }, { name: "elemovesound", delay: 1.5 }]
    }

    AmbientGeneric {
        targetname: "elestartsound"
        position: Qt.vector3d(-14.05, -26.28, 16.27)
        message: "plats/talkstop1.wav"
        soundLength: 1
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "elemovesound"
        position: Qt.vector3d(-14.05, -26.46, 16.27)
        message: "plats/elevmove2.wav"
        looped: true
        health: 8
        spawnflags: 18
    }

    Shake {
        targetname: "elescreenshake"
        position: Qt.vector3d(-14.05, -26.95, 16.27)
        amplitude: 2
        frequency: 1
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "eleding"
        position: Qt.vector3d(-14.19, -26.11, 15.11)
        message: "plats/elevbell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    MultiManager {
        targetname: "eledoordelaymm"
        position: Qt.vector3d(-14.14, -26.12, 15.52)
        targets: [{ name: "changetoc1a2", delay: 1 }]
    }

    BarneyDead {
        position: Qt.vector3d(29.39, -1.92, -7.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(29.57, -1.91, -6.97)
    }

    GlockclipItem {
        position: Qt.vector3d(29.32, -1.79, -7.7)
    }

    InfoDecal {
        position: Qt.vector3d(29.54, -1.92, -7.39)
        source: "decals/_bigblood1.png"
    }

    Sprite {
        targetname: "2tele_sprite1"
        position: Qt.vector3d(10.27, -26.02, -0.23)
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
        targetname: "2teleport_beam_chaos"
        position: Qt.vector3d(10.27, -26.04, -0.23)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2teleport_beam_chaos"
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
        targetname: "2tele_sprite2"
        position: Qt.vector3d(10.27, -26.02, -0.23)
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
        targetname: "2center"
        position: Qt.vector3d(10.27, -26.02, -0.23)
    }

    InfoTarget {
        targetname: "a_2target2"
        position: Qt.vector3d(9.93, -26.02, -0.23)
    }

    InfoTarget {
        targetname: "b_2target2"
        position: Qt.vector3d(9.98, -26.02, -0.4)
    }

    InfoTarget {
        targetname: "c_2target2"
        position: Qt.vector3d(10.1, -26.02, -0.52)
    }

    InfoTarget {
        targetname: "d_2target2"
        position: Qt.vector3d(10.27, -26.02, -0.57)
    }

    InfoTarget {
        targetname: "e_2target2"
        position: Qt.vector3d(10.44, -26.02, -0.52)
    }

    InfoTarget {
        targetname: "f_2target2"
        position: Qt.vector3d(10.56, -26.02, -0.4)
    }

    InfoTarget {
        targetname: "g_2target2"
        position: Qt.vector3d(10.61, -26.02, -0.23)
    }

    InfoTarget {
        targetname: "h_2target2"
        position: Qt.vector3d(10.56, -26.02, -0.06)
    }

    InfoTarget {
        targetname: "i_2target2"
        position: Qt.vector3d(10.44, -26.02, 0.06)
    }

    InfoTarget {
        targetname: "j_2target2"
        position: Qt.vector3d(10.27, -26.02, 0.11)
    }

    InfoTarget {
        targetname: "k_2target2"
        position: Qt.vector3d(10.1, -26.02, 0.06)
    }

    InfoTarget {
        targetname: "l_2target2"
        position: Qt.vector3d(9.98, -26.02, -0.06)
    }

    MultiManager {
        targetname: "2teleport_mm1"
        position: Qt.vector3d(10.8, -25.98, -0.25)
        targets: [{ name: "2teleport_sound2", delay: 0.5 }, { name: "2teleport_sound", delay: 0 }, { name: "2teleport_spawner", delay: 0.5 }, { name: "2tele_sprite2", delay: 0 }, { name: "2tele_sprite1", delay: 0 }, { name: "2teleport_beam_chaos#1", delay: 1 }, { name: "2teleport_beam_chaos", delay: 0 }, { name: "2teleport_beams#1", delay: 1 }, { name: "2teleport_beams", delay: 0 }]
    }

    InfoTarget {
        targetname: "houndeye_teleport_dest"
        position: Qt.vector3d(10.27, -26.3, -0.23)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    AmbientGeneric {
        targetname: "2teleport_sound"
        position: Qt.vector3d(10.27, -25.84, -0.23)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "2teleport_sound2"
        position: Qt.vector3d(10.27, -25.68, -0.23)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(9.9, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "a_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.23, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "b_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.56, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "c_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.88, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "d_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(9.89, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "e_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.22, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "f_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.55, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "g_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.87, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "h_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(9.89, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "i_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.22, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "j_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.55, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "k_2target2"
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
        targetname: "2teleport_beams"
        position: Qt.vector3d(10.88, -25.87, -0.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "l_2target2"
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

    Pendulum {
        body: map.model_116
        position: Qt.vector3d(12.32, -25.7, 1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_117
        position: Qt.vector3d(12.32, -25.7, 4.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_118
        position: Qt.vector3d(12.32, -25.69, 2.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 65
    }

    Glow {
        position: Qt.vector3d(12.32, -25.88, 1.44)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(12.32, -25.88, 4.08)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Pendulum {
        body: map.model_119
        position: Qt.vector3d(-0.08, -25.7, 12.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Glow {
        position: Qt.vector3d(2.56, -25.88, 12.32)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-0.08, -25.88, 12.32)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Pendulum {
        body: map.model_120
        position: Qt.vector3d(4, -25.7, 8.81)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_121
        position: Qt.vector3d(4, -25.7, 11.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Glow {
        position: Qt.vector3d(4, -25.88, 8.81)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(4, -25.88, 11.45)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Breakable {
        body: map.model_122
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 12
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(9.76, -27.35, -0.68)
        maxs: Qt.vector3d(10.96, -26.39, -0.64)
    }

    Breakable {
        body: map.model_123
        targetname: "top"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(9.76, -26.42, -0.64)
        maxs: Qt.vector3d(10.96, -26.39, 0.24)
    }

    Breakable {
        body: map.model_124
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 12
        material: 1
        mins: Qt.vector3d(9.72, -27.35, -0.68)
        maxs: Qt.vector3d(9.76, -26.39, 0.28)
    }

    OnceTrigger {
        body: map.model_125
        target: "squid_fodder_1"
    }

    Illusionary {
        body: map.model_126
        // stands for the clip brush
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_127
        // stands for the clip brush
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_128
        // stands for the clip brush
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Houndeye {
        position: Qt.vector3d(14.52, -37.76, 10.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 2
        triggerTarget: "top"
    }

    Breakable {
        body: map.model_129
        targetname: "2teleport_spawner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(13.54, -37.9, 9.46)
        maxs: Qt.vector3d(15.54, -37.82, 11.16)
    }

    TeleportTrigger {
        body: map.model_130
        target: "houndeye_teleport_dest"
        spawnflags: 3
    }

    Wall {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_132
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(0.52, -25.78, 9.61)
        maxs: Qt.vector3d(1.08, -25.77, 9.65)
    }

    Breakable {
        body: map.model_134
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(0.52, -25.78, 9.73)
        maxs: Qt.vector3d(1.08, -25.77, 9.78)
    }

    Breakable {
        body: map.model_135
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(0.52, -25.78, 9.9)
        maxs: Qt.vector3d(1.08, -25.77, 9.95)
    }

    Breakable {
        body: map.model_136
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(0.52, -25.78, 10.08)
        maxs: Qt.vector3d(1.08, -25.77, 10.13)
    }

    Breakable {
        body: map.model_137
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(0.52, -25.78, 10.2)
        maxs: Qt.vector3d(1.08, -25.77, 10.24)
    }

    MultiSource {
        targetname: "button_lock"
        position: Qt.vector3d(-14.23, -26.76, 16.11)
    }

    Trigger {
        body: map.model_138
    }

    HealthCharger {
        body: map.model_139
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(14.96, -24.87, -2.38)
        maxs: Qt.vector3d(15.04, -24.39, -2.06)
    }

    Trigger {
        body: map.model_140
    }

    Trigger {
        body: map.model_141
    }

    Illusionary {
        body: map.model_142
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_143
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_144
        targetname: "squid_catwalk"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4.07, -27.52, 4.96)
        maxs: Qt.vector3d(4.21, -27.46, 5.08)
    }

    RelayTrigger {
        targetname: "squid_catwalk"
        position: Qt.vector3d(2.84, -27.48, 4.46)
        killtarget: "squid_catwalk_nogibs"
    }

    Breakable {
        body: map.model_145
        targetname: "squid_catwalk"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4.66, -27.52, 5.58)
        maxs: Qt.vector3d(4.8, -27.46, 5.7)
    }

    Breakable {
        body: map.model_146
        targetname: "squid_catwalk"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.36, -27.52, 4.28)
        maxs: Qt.vector3d(3.5, -27.46, 4.4)
    }

    Rotating {
        body: map.model_147
        position: Qt.vector3d(12.32, -29.64, -5.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 160
        fanfriction: 20
        message: "ambience/industrial4.wav"
        looped: true
        volume: 10
        spawnflags: 299
    }

    Rotating {
        body: map.model_148
        position: Qt.vector3d(12.32, -29.64, -5.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 160
        fanfriction: 20
        volume: 10
        spawnflags: 41
    }

    AmbientGeneric {
        position: Qt.vector3d(12.32, -30.44, -5.6)
        message: "ambience/pumper.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Glow {
        position: Qt.vector3d(10.88, -25.88, 4.95)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(8.24, -25.88, 4.95)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-10.4, -25.88, 12.31)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-13.04, -25.88, 12.31)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-15.58, -25.88, 13.2)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-15.58, -25.88, 15.84)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Battery {
        position: Qt.vector3d(2.67, -27.12, 12.05)
    }

    Trigger {
        body: map.model_149
    }

    Trigger {
        body: map.model_150
    }

}
