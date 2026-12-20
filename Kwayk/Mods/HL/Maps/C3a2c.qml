import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Lambda Core"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c3a2c/maps/lightmap.png")
    }

    Assets.C3a2c_map {
        id: map
    }

    Assets.C3a2c_map_hull0 {
        id: hull
    }

    Assets.C3a2c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a2c/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-8.32, -21.12, -4.8)
        eulerRotation: Qt.vector3d(0, -177, 0)
    }

    Door {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 5
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(6.52, -7.68, -0.48)
        maxs: Qt.vector3d(6.6, -6.72, 0.48)
    }

    ChangeLevelTrigger {
        body: map.model_2
        nextMap: "c3a2d"
        landmark: "c3a2_cd"
    }

    InfoLandmark {
        targetname: "c3a2_cd"
        position: Qt.vector3d(6.8, -7.6, -0.48)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_4
        mins: Qt.vector3d(-2.76, -16.64, -12.56)
        maxs: Qt.vector3d(-2.44, -13.28, -12.52)
    }

    MonsterMaker {
        position: Qt.vector3d(-5.92, -13.2, -12.32)
        eulerRotation: Qt.vector3d(0, 135, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 1
        delay: 2
    }

    MonsterMaker {
        position: Qt.vector3d(-7.84, -13.12, -12.32)
        eulerRotation: Qt.vector3d(0, 172, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 1
        delay: 2
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_6
        mins: Qt.vector3d(9.84, -17.88, 2.32)
        maxs: Qt.vector3d(9.88, -13.28, 2.64)
    }

    Button {
        body: map.model_7
        target: "nothing"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0.02
        wait: 3
        sounds: 2
        spawnflags: 64
        mins: Qt.vector3d(-9.12, -21.32, -1.16)
        maxs: Qt.vector3d(-9.1, -21.2, -1.08)
    }

    ChangeLevelTrigger {
        body: map.model_8
        nextMap: "c3a2b"
        landmark: "c3a2_bc"
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 36
    }

    Button {
        body: map.model_10
        target: "nothing"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0.02
        wait: 3
        sounds: 2
        spawnflags: 65
        mins: Qt.vector3d(-9.12, -13.64, -1.16)
        maxs: Qt.vector3d(-9.1, -13.52, -1.08)
    }

    InfoLandmark {
        targetname: "c3a2_bc"
        position: Qt.vector3d(-8.8, -21.68, -5.28)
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

    TeleportTrigger {
        body: map.model_14
        target: "d01a"
    }

    TeleportTrigger {
        body: map.model_15
        target: "d07a"
    }

    TeleportTrigger {
        body: map.model_16
        target: "d06a"
    }

    TeleportDestination {
        targetname: "d07b"
        position: Qt.vector3d(-17.52, -14.8, -11.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportDestination {
        targetname: "d01b"
        position: Qt.vector3d(2.28, -13.48, 1.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportDestination {
        targetname: "d06b"
        position: Qt.vector3d(-1.28, -9.84, -2.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportTrigger {
        body: map.model_17
        target: "d00a"
    }

    TeleportTrigger {
        body: map.model_18
        target: "d05a"
    }

    TeleportTrigger {
        body: map.model_19
        target: "d00a"
    }

    TeleportTrigger {
        body: map.model_20
        target: "d02a"
    }

    TeleportTrigger {
        body: map.model_21
        target: "d03a"
    }

    TeleportTrigger {
        body: map.model_22
        target: "d04a"
    }

    TeleportDestination {
        targetname: "d04b"
        position: Qt.vector3d(-1.4, -7.12, 2.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportTrigger {
        body: map.model_23
        target: "d08a"
    }

    TeleportTrigger {
        body: map.model_24
        target: "d09a"
    }

    TeleportDestination {
        targetname: "d00b"
        position: Qt.vector3d(5.6, -13.52, 0.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(-0.96, -13.6, -12.32)
        eulerRotation: Qt.vector3d(0, 115, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 4
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-10.24, -15.4, -11.52)
        maxs: Qt.vector3d(-7.76, -15.36, -10.4)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 4
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-10.24, -15.4, -12.64)
        maxs: Qt.vector3d(-7.76, -15.36, -11.68)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 4
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-7.6, -15.4, -11.52)
        maxs: Qt.vector3d(-5.12, -15.36, -10.4)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 4
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-7.6, -15.4, -10.24)
        maxs: Qt.vector3d(-5.12, -15.36, -9.28)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 4
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-4.96, -15.4, -11.52)
        maxs: Qt.vector3d(-2.4, -15.36, -10.4)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rotating {
        body: map.model_35
        position: Qt.vector3d(0, -14.72, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        fanfriction: 20
        dmg: 300
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_36
        position: Qt.vector3d(0, -10.88, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        fanfriction: 20
        volume: 8
        spawnflags: 515
    }

    MonsterMaker {
        position: Qt.vector3d(-15.52, -13.2, -9.6)
        eulerRotation: Qt.vector3d(0, 172, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 1
        delay: 2
    }

    MonsterMaker {
        position: Qt.vector3d(-12.56, -13.28, -9.6)
        eulerRotation: Qt.vector3d(0, 172, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 1
        delay: 2
    }

    Rotating {
        body: map.model_37
        position: Qt.vector3d(0, -8.32, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-7.52, -19.2, 4.72)
        maxs: Qt.vector3d(-6.56, -19.12, 5.44)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-7.52, -19.2, 3.84)
        maxs: Qt.vector3d(-6.56, -19.12, 4.56)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-9.44, -19.2, 3.84)
        maxs: Qt.vector3d(-7.68, -19.12, 4.56)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-9.44, -23.12, 3.84)
        maxs: Qt.vector3d(-7.68, -23.04, 4.56)
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-7.52, -23.12, 3.84)
        maxs: Qt.vector3d(-6.56, -23.04, 4.56)
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-7.52, -23.12, 4.72)
        maxs: Qt.vector3d(-6.56, -23.04, 5.44)
    }

    Breakable {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-9.44, -25.68, 3.84)
        maxs: Qt.vector3d(-7.68, -25.6, 4.56)
    }

    TeleportDestination {
        targetname: "d03b"
        position: Qt.vector3d(-8.56, -17.88, 4.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportTrigger {
        body: map.model_46
        target: "d00a"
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

    Ladder {
        brush: map.model_50
        mins: Qt.vector3d(9.48, -15.36, -10.36)
        maxs: Qt.vector3d(9.8, -13.12, -10.32)
    }

    Door {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(4.96, -14.08, -13.92)
        maxs: Qt.vector3d(5.04, -13.12, -13.28)
    }

    Ladder {
        brush: map.model_52
        mins: Qt.vector3d(-9.36, -15.36, 3.96)
        maxs: Qt.vector3d(-9.32, -13.12, 4.28)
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
        spawnflags: 2
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_57
        mins: Qt.vector3d(-5.72, -14.08, 5.72)
        maxs: Qt.vector3d(-5.68, -9.28, 6.04)
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        lip: 0.08
        wait: 5
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(-9.04, -10.24, 2.12)
        maxs: Qt.vector3d(-8.4, -9.28, 2.2)
    }

    Door {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        lip: 0.08
        wait: 5
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(-7.68, -10.24, -2.36)
        maxs: Qt.vector3d(-7.04, -9.28, -2.28)
    }

    TeleportDestination {
        targetname: "d02b"
        position: Qt.vector3d(-8, -9.88, 5.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportTrigger {
        body: map.model_62
        target: "d00a"
    }

    Scientist {
        position: Qt.vector3d(-8.64, -10.1, 2.88)
        eulerRotation: Qt.vector3d(0, 177, 0)
        spawnflags: 4
    }

    Door {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(-8.8, -21.76, 2.04)
        maxs: Qt.vector3d(-7.84, -20.8, 2.12)
    }

    Door {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(-8.8, -14.08, 2.04)
        maxs: Qt.vector3d(-7.84, -13.12, 2.12)
    }

    Breakable {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-7.48, -13.68, -4.24)
        maxs: Qt.vector3d(-7.4, -13.12, -3.76)
    }

    Door {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 5
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-7.48, -14.08, -6.16)
        maxs: Qt.vector3d(-7.4, -13.12, -5.52)
    }

    Door {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 5
        stopsnd: 5
        spawnflags: 33
        mins: Qt.vector3d(2.8, -14.08, -10.12)
        maxs: Qt.vector3d(3.76, -13.12, -10.04)
    }

    TeleportTrigger {
        body: map.model_68
        target: "d_testa"
    }

    Breakable {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(2.36, -13.6, -13.08)
        maxs: Qt.vector3d(2.44, -13.12, -12.36)
    }

    Door {
        body: map.model_70
        targetname: "c3a2_lab104a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: -0.04
        wait: 5
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(2.38, -14.04, -11.16)
        maxs: Qt.vector3d(2.42, -13.16, -10.64)
    }

    Door {
        body: map.model_71
        targetname: "c3a2_lab104b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: -0.04
        wait: 5
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(2.38, -14.04, -13.68)
        maxs: Qt.vector3d(2.42, -13.16, -13.16)
    }

    Barney {
        position: Qt.vector3d(-6.84, -13.96, -4.4)
        eulerRotation: Qt.vector3d(0, 126, 0)
        spawnflags: 4
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.56, -11.88, 5.24)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 7
        volstart: 1
        fadein: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.56, -18.96, 4.88)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 7
        volstart: 1
        fadein: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.56, -29.52, 4.88)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 7
        volstart: 1
        fadein: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.48, -15.88, -10.8)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 6
        volstart: 1
        fadein: 2
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(7.4, -14.88, -12.12)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-8.44, -21.32, -0.32)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-10.04, -21.32, -0.32)
        radius: 1.28
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-10.04, -13.68, -0.32)
        radius: 1.28
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-8.44, -13.68, -0.32)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-8.2, -13.68, 4.44)
        radius: 1.28
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-8.32, -21.32, 2.32)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(7.2, -13.64, 0)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(5.88, -13.64, 0)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(3.28, -13.64, -9.32)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(3.28, -13.64, -10.64)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(4.8, -13.64, -13.16)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(5.28, -13.64, -13.16)
        radius: 1.28
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-7.68, -21.32, -5.44)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-7.16, -21.32, -5.44)
        radius: 1.28
        roomtype: 2
    }

    HurtTrigger {
        body: map.model_73
        dmg: 20
        damagetype: 262144
        mins: Qt.vector3d(-9.2, -16.56, -12.16)
        maxs: Qt.vector3d(-8, -15.6, -11.44)
    }

    HurtTrigger {
        body: map.model_74
        dmg: 20
        damagetype: 262144
        mins: Qt.vector3d(-6.16, -16.56, -10.48)
        maxs: Qt.vector3d(-4.88, -15.6, -9.6)
    }

    HurtTrigger {
        body: map.model_75
        dmg: 20
        damagetype: 262144
        mins: Qt.vector3d(-4.24, -16.56, -12.4)
        maxs: Qt.vector3d(-2.8, -15.6, -11.36)
    }

    TeleportTrigger {
        body: map.model_76
        target: "d00a"
    }

    HurtTrigger {
        body: map.model_77
        dmg: 20
        damagetype: 262144
        mins: Qt.vector3d(-9.44, -30.4, 4)
        maxs: Qt.vector3d(-7.84, -29.44, 4.64)
    }

    InfoLandmark {
        targetname: "c3a2_cb"
        position: Qt.vector3d(9.44, -14, -14.88)
    }

    InfoLandmark {
        targetname: "c3a2_bc2"
        position: Qt.vector3d(9.44, -14, -16)
    }

    ChangeLevelTrigger {
        body: map.model_78
        nextMap: "c3a2b"
        landmark: "c3a2_bc2"
    }

    ChangeLevelTrigger {
        body: map.model_79
        nextMap: "c3a2f"
        landmark: "c3a2_cf"
    }

    InfoLandmark {
        targetname: "c3a2_cf"
        position: Qt.vector3d(9.84, -17.84, 2.8)
    }

    InfoLandmark {
        targetname: "c3a2_fc"
        position: Qt.vector3d(10.56, -14, -16)
    }

    ChangeLevelTrigger {
        body: map.model_80
        nextMap: "c3a2d"
        landmark: "c3a2_fc"
    }

    HurtTrigger {
        body: map.model_81
        dmg: 20
        damagetype: 262144
        mins: Qt.vector3d(-9.24, -21.6, 4.04)
        maxs: Qt.vector3d(-7.88, -20.64, 4.68)
    }

    Wall {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_84
        mins: Qt.vector3d(5.1, -15.36, -2.48)
        maxs: Qt.vector3d(5.42, -12.96, -2.44)
    }

    AmbientGeneric {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(8.93, -13.24, -8.12)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    Breakable {
        body: map.model_85
        target: "c3a2c_mon04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(4.56, -13.2, -12.64)
        maxs: Qt.vector3d(4.82, -12.88, -12.16)
    }

    Breakable {
        body: map.model_86
        target: "c3a2c_mon05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(4.56, -13.2, -11.68)
        maxs: Qt.vector3d(4.82, -12.88, -11.2)
    }

    Breakable {
        body: map.model_87
        target: "c3a2c_mon06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(4.56, -13.2, -11.2)
        maxs: Qt.vector3d(4.82, -12.88, -10.72)
    }

    Breakable {
        body: map.model_88
        target: "c3a2c_mon07"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(4.56, -13.2, -13.12)
        maxs: Qt.vector3d(4.82, -12.88, -12.64)
    }

    Spark {
        targetname: "c3a2c_mon07"
        position: Qt.vector3d(4.68, -13.04, -12.88)
        maxDelay: 10
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2c_mon04"
        position: Qt.vector3d(4.68, -13.04, -12.42)
        maxDelay: 13
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2c_mon05"
        position: Qt.vector3d(4.68, -13.04, -11.44)
        maxDelay: 15
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2c_mon06"
        position: Qt.vector3d(4.68, -13.04, -10.96)
        maxDelay: 20
        spawnflags: 32
    }

    Breakable {
        body: map.model_89
        target: "c3a2c_mon01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(-6.24, -13.2, -3.96)
        maxs: Qt.vector3d(-5.98, -12.88, -3.48)
    }

    Breakable {
        body: map.model_90
        target: "c3a2c_mon02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(-6.24, -13.2, -4.44)
        maxs: Qt.vector3d(-5.98, -12.88, -3.96)
    }

    Breakable {
        body: map.model_91
        target: "c3a2c_mon03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(-6.24, -13.2, -4.92)
        maxs: Qt.vector3d(-5.98, -12.88, -4.44)
    }

    Spark {
        targetname: "c3a2c_mon01"
        position: Qt.vector3d(-6.12, -13.04, -3.72)
        maxDelay: 10
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2c_mon02"
        position: Qt.vector3d(-6.12, -13.04, -4.2)
        maxDelay: 15
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2c_mon03"
        position: Qt.vector3d(-6.12, -13.04, -4.68)
        maxDelay: 8
        spawnflags: 32
    }

    Light {
        targetname: "c3a2c_mon02"
        position: Qt.vector3d(-6.16, -13.06, -3.96)
        style: 32
    }

    Light {
        targetname: "c3a2c_mon05"
        position: Qt.vector3d(4.66, -13.06, -11.44)
        style: 33
    }

    Light {
        targetname: "c3a2c_mon07"
        position: Qt.vector3d(4.6, -13.06, -12.64)
        style: 34
    }

    Light {
        targetname: "c3a2c_mon03"
        position: Qt.vector3d(-6.16, -13.06, -4.44)
        style: 35
    }

    Light {
        targetname: "c3a2c_mon06"
        position: Qt.vector3d(4.66, -13.06, -10.96)
        style: 36
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 5
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(6.52, -14.08, -0.48)
        maxs: Qt.vector3d(6.6, -13.12, 0.48)
    }

    HurtTrigger {
        body: map.model_94
        targetname: "c3a2_steam02"
        dmg: 60
        damagetype: 8
        spawnflags: 2
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        position: Qt.vector3d(0.32, -13.76, 0.14)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-0.24, -13.76, 0.24)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(0, -13.76, -0.36)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-0.36, -9.92, 0)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(0.24, -9.92, -0.24)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(0.14, -9.92, 0.34)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-0.24, -7.36, -0.26)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Beam {
        targetname: "c3a2_badone"
        position: Qt.vector3d(0, -7.36, 1.02)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_badone"
        life: 0.25
        strikeTime: -0.25
        boltWidth: 32
        noiseAmplitude: 64
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 1
        rendercolor: "#c80000"
        spawnflags: 37
    }

    Sprite {
        position: Qt.vector3d(0.3, -7.36, -0.14)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(1.2, -13.48, -11.12)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(1.2, -13.48, -13.2)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(5.6, -13.52, 0.96)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(3.68, -13.48, 2.08)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-7.44, -9.64, 0.36)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-8, -9.64, 5.92)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-8.56, -30.12, 4.2)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-17.52, -14.76, -11.2)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-1.08, -13.48, -11.4)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    TeleportDestination {
        targetname: "d05b"
        position: Qt.vector3d(8.68, -16.28, -12.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        position: Qt.vector3d(8.68, -16.04, -12.72)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(5.92, -16.04, -12.88)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(4.52, -7.12, -3.16)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(4.36, -7.12, 0)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(2.28, -13.44, 1.48)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-1.28, -9.8, -2.36)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(-1.4, -7.08, 2.44)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
    }

    AmbientGeneric {
        position: Qt.vector3d(0, -13.22, 0)
        message: "ambience/zapmachine.wav"
        looped: true
        health: 2
        volstart: 2
        spawnflags: 8
    }

    Door {
        body: map.model_100
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-6.6, -10.24, -0.48)
        maxs: Qt.vector3d(-6.52, -9.28, 0.48)
    }

    Door {
        body: map.model_101
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-1.92, -14.08, -10.06)
        maxs: Qt.vector3d(-0.96, -13.12, -10.04)
    }

    Door {
        body: map.model_102
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-1.92, -14.08, -10.12)
        maxs: Qt.vector3d(-0.96, -13.12, -10.1)
    }

    Door {
        body: map.model_103
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(6.8, -14.08, -5.8)
        maxs: Qt.vector3d(7.76, -13.12, -5.76)
    }

    Door {
        body: map.model_104
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        mins: Qt.vector3d(12.28, -14.08, -4.96)
        maxs: Qt.vector3d(12.32, -13.12, -4)
    }

    AmbientGeneric {
        position: Qt.vector3d(0, -13.38, 0)
        message: "ambience/alien_builder.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 8
    }

    Sprite {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(8.93, -13.72, -8.12)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(8.93, -13.5, -8.12)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(8.93, -13.34, -8.12)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-7.52, -13.69, -5.11)
        source: "decals/_scorch1.png"
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.28, -21.12, -4.8)
        message: "ambience/zapmachine.wav"
        looped: true
        health: 4
        volstart: 4
        spawnflags: 2
    }

    BuckshotItem {
        position: Qt.vector3d(-9.16, -20.88, 3.4)
        eulerRotation: Qt.vector3d(0, -50, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(-9.16, -21.32, 3)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(-9.16, -13.24, 2.56)
        eulerRotation: Qt.vector3d(0, -50, 0)
    }

    PythonAmmoItem {
        position: Qt.vector3d(-9.16, -21.32, 2.6)
        eulerRotation: Qt.vector3d(0, -115, 0)
    }

    Healthkit {
        position: Qt.vector3d(-9.16, -13.68, 3.08)
    }

    Healthkit {
        position: Qt.vector3d(-9.16, -13.2, 3.08)
    }

    Healthkit {
        position: Qt.vector3d(-9.16, -14.08, 2.64)
    }

    PythonAmmoItem {
        position: Qt.vector3d(-9.16, -21.32, 3.4)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Battery {
        position: Qt.vector3d(-9.16, -20.88, 3)
    }

    Battery {
        position: Qt.vector3d(-9.12, -9.36, 6.8)
        eulerRotation: Qt.vector3d(0, -59, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(-8.72, -9.36, 6.8)
        eulerRotation: Qt.vector3d(0, -80, 0)
    }

    Battery {
        position: Qt.vector3d(-8.72, -9.84, 6.8)
        eulerRotation: Qt.vector3d(0, 38, 0)
    }

    Healthkit {
        position: Qt.vector3d(-8.28, -9.84, 6.8)
    }

    Healthkit {
        position: Qt.vector3d(-9.12, -9.84, 6.8)
    }

    Battery {
        position: Qt.vector3d(-8.92, -10.24, 6.8)
        eulerRotation: Qt.vector3d(0, -67, 0)
    }

    Healthkit {
        position: Qt.vector3d(-7.92, -9.36, 0.12)
    }

    Healthkit {
        position: Qt.vector3d(-7.92, -9.84, -0.44)
    }

    Healthkit {
        position: Qt.vector3d(-7.92, -9.84, -1.88)
    }

    Battery {
        position: Qt.vector3d(-7.92, -9.84, -1.44)
        eulerRotation: Qt.vector3d(0, -144, 0)
    }

    Battery {
        position: Qt.vector3d(-7.92, -9.36, -1.68)
        eulerRotation: Qt.vector3d(0, -67, 0)
    }

    Healthkit {
        position: Qt.vector3d(7.4, -16.24, -13.84)
    }

    Healthkit {
        position: Qt.vector3d(7.96, -16.24, -13.84)
    }

    Battery {
        position: Qt.vector3d(8.68, -16.24, -13.84)
        eulerRotation: Qt.vector3d(0, 133, 0)
    }

    Battery {
        position: Qt.vector3d(9.48, -16.24, -13.84)
        eulerRotation: Qt.vector3d(0, -141, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(9.08, -16.24, -13.84)
        eulerRotation: Qt.vector3d(0, -143, 0)
    }

    PythonAmmoItem {
        position: Qt.vector3d(9.48, -15.8, -13.84)
        eulerRotation: Qt.vector3d(0, 138, 0)
    }

    SatchelItem {
        position: Qt.vector3d(8.84, -15.8, -13.84)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    SatchelItem {
        position: Qt.vector3d(7.64, -16.64, -13.84)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    HealthCharger {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-6.08, -13.76, -5.76)
        maxs: Qt.vector3d(-6, -13.28, -5.44)
    }

    Light {
        targetname: "smtele_light06"
        position: Qt.vector3d(-9.52, -13.4, -8)
        style: 37
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite06a"
        position: Qt.vector3d(-9.52, -13.4, -8)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "c3a2_06mm"
        position: Qt.vector3d(-9.52, -13.4, -8)
        targets: [{ name: "smtele_sprite06b", delay: 0 }, { name: "smtele_light06", delay: 0 }, { name: "smtele_sound06b", delay: 0.5 }, { name: "smtele_beams06#1", delay: 1 }, { name: "smtele_beams06", delay: 0 }, { name: "smtele_light06#1", delay: 1 }, { name: "smtele_sprite06a", delay: 0 }, { name: "smtele_sound06a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn03"
        target: "c3a2_06mm"
        position: Qt.vector3d(-9.52, -13.88, -8)
        eulerRotation: Qt.vector3d(0, -82, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound06a"
        position: Qt.vector3d(-9.52, -13.4, -8)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound06b"
        position: Qt.vector3d(-9.52, -13.4, -8)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams06"
        position: Qt.vector3d(-9.52, -13.4, -8)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams06"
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
        targetname: "smtele_light05"
        position: Qt.vector3d(-0.76, -13.4, -7.36)
        style: 38
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite05a"
        position: Qt.vector3d(-0.76, -13.4, -7.36)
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
        targetname: "smtele_sprite05b"
        position: Qt.vector3d(-0.76, -13.4, -7.36)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 2
        spawnflags: 2
    }

    MultiManager {
        targetname: "c3a2_05mm"
        position: Qt.vector3d(-0.76, -13.4, -7.36)
        targets: [{ name: "smtele_sound05b", delay: 0.5 }, { name: "smtele_sprite05b", delay: 0 }, { name: "smtele_light05", delay: 0 }, { name: "smtele_beams05#1", delay: 1 }, { name: "smtele_beams05", delay: 0 }, { name: "smtele_light05#1", delay: 1 }, { name: "smtele_sprite05a", delay: 0 }, { name: "smtele_sound05a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn01"
        target: "c3a2_05mm"
        position: Qt.vector3d(-0.76, -13.88, -7.36)
        eulerRotation: Qt.vector3d(0, 74, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound05a"
        position: Qt.vector3d(-0.76, -13.4, -7.36)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound05b"
        position: Qt.vector3d(-0.76, -13.4, -7.36)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams05"
        position: Qt.vector3d(-0.76, -13.4, -7.36)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams05"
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
        targetname: "smtele_light08"
        position: Qt.vector3d(-1.84, -13.44, -8.08)
        style: 39
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite08a"
        position: Qt.vector3d(-1.84, -13.44, -8.08)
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
        targetname: "smtele_sprite08b"
        position: Qt.vector3d(-1.84, -13.44, -8.08)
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
        targetname: "c3a2_08mm"
        position: Qt.vector3d(-1.84, -13.44, -8.08)
        targets: [{ name: "smtele_sprite08b", delay: 0 }, { name: "smtele_sound08b", delay: 0.5 }, { name: "smtele_light08#1", delay: 1 }, { name: "smtele_sprite08a", delay: 0 }, { name: "smtele_beams08", delay: 0 }, { name: "smtele_beams08#1", delay: 1 }, { name: "smtele_light08", delay: 0 }, { name: "smtele_sound08a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn02"
        target: "c3a2_08mm"
        position: Qt.vector3d(-1.84, -13.92, -8.08)
        eulerRotation: Qt.vector3d(0, 80, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound08a"
        position: Qt.vector3d(-1.84, -13.44, -8.08)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound08b"
        position: Qt.vector3d(-1.84, -13.44, -8.08)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams08"
        position: Qt.vector3d(-1.84, -13.44, -8.08)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams08"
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
        body: map.model_106
        target: "c3a2spawn_mm"
    }

    MultiManager {
        targetname: "c3a2spawn_mm"
        position: Qt.vector3d(-6.72, -13.92, -8.56)
        targets: [{ name: "c3a2_spawn02", delay: 7 }, { name: "c3a2_spawn03", delay: 5 }, { name: "c3a2_spawn01", delay: 0 }]
    }

    Sprite {
        position: Qt.vector3d(-8.56, -17.84, 4.2)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Wall {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_108
        mins: Qt.vector3d(-11, -21.68, -0.84)
        maxs: Qt.vector3d(-10.96, -21.28, -0.52)
    }

    Breakable {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-9.22, -21.68, -0.98)
        maxs: Qt.vector3d(-9.18, -20.64, -0.46)
    }

    Wall {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_111
        mins: Qt.vector3d(-11.12, -22.68, -0.84)
        maxs: Qt.vector3d(-11.08, -12, -0.52)
    }

    Sprite {
        position: Qt.vector3d(0, -7.36, 0.84)
        source: "sprites/glow03.png"
        framerate: 40
        rendermode: 5
        renderamt: 255
        rendercolor: "#ff0000"
    }

    Trigger {
        body: map.model_112
    }

    Trigger {
        body: map.model_113
    }

    AmbientGeneric {
        targetname: "tele_sound1"
        position: Qt.vector3d(0.32, -13.4, -10.48)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        volstart: 10
        spawnflags: 49
    }

    Fade {
        targetname: "tele_fade"
        position: Qt.vector3d(0.56, -13.4, -10.48)
        rendercolor: "#00ff00"
        renderamt: 255
        holdtime: 0
        duration: 1
        spawnflags: 1
    }

    TeleportDestination {
        targetname: "d_testa"
        position: Qt.vector3d(0.48, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_114
        target: "tele_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_115
        target: "d_testb"
        delay: 2
        master: "tele_ms"
    }

    TeleportDestination {
        targetname: "d_testb"
        position: Qt.vector3d(1.2, -13.52, -13.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "tele_mm"
        position: Qt.vector3d(1.6, -13.4, -11.6)
        targets: [{ name: "tele_ms#1", delay: 0.3 }, { name: "tele_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele_ms"
        position: Qt.vector3d(1.84, -13.64, -11.6)
    }

    TeleportDestination {
        targetname: "d01a"
        position: Qt.vector3d(1.6, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_116
        target: "tele01_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_117
        target: "d01b"
        delay: 2
        master: "tele01_ms"
    }

    MultiSource {
        targetname: "tele02_ms"
        position: Qt.vector3d(4.36, -13.64, 2.48)
    }

    MultiManager {
        targetname: "tele02_mm"
        position: Qt.vector3d(4.12, -13.64, 2.48)
        targets: [{ name: "tele02_ms#1", delay: 0.3 }, { name: "tele02_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele03_ms"
        position: Qt.vector3d(4.36, -13.64, 2.24)
    }

    MultiManager {
        targetname: "tele03_mm"
        position: Qt.vector3d(4.12, -13.64, 2.24)
        targets: [{ name: "tele03_ms#1", delay: 0.3 }, { name: "tele03_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele04_ms"
        position: Qt.vector3d(4.36, -13.64, 2)
    }

    MultiManager {
        targetname: "tele04_mm"
        position: Qt.vector3d(4.12, -13.64, 2)
        targets: [{ name: "tele04_ms#1", delay: 0.3 }, { name: "tele04_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele05_ms"
        position: Qt.vector3d(4.36, -13.64, 1.76)
    }

    MultiManager {
        targetname: "tele05_mm"
        position: Qt.vector3d(4.12, -13.64, 1.76)
        targets: [{ name: "tele05_ms#1", delay: 0.3 }, { name: "tele05_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele06_ms"
        position: Qt.vector3d(4.36, -13.64, 1.52)
    }

    MultiManager {
        targetname: "tele06_mm"
        position: Qt.vector3d(4.12, -13.64, 1.52)
        targets: [{ name: "tele06_ms#1", delay: 0.3 }, { name: "tele06_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiManager {
        targetname: "tele07_mm"
        position: Qt.vector3d(4.12, -13.64, 1.28)
        targets: [{ name: "tele07_ms#1", delay: 0.3 }, { name: "tele07_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele07_ms"
        position: Qt.vector3d(4.36, -13.64, 1.28)
    }

    MultiManager {
        targetname: "tele08_mm"
        position: Qt.vector3d(4.12, -13.64, 1.04)
        targets: [{ name: "tele08_ms#1", delay: 0.3 }, { name: "tele08_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele08_ms"
        position: Qt.vector3d(4.36, -13.64, 1.04)
    }

    TeleportDestination {
        targetname: "d02a"
        position: Qt.vector3d(2.72, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_118
        target: "tele02_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_119
        target: "d02b"
        delay: 2
        master: "tele02_ms"
    }

    TeleportDestination {
        targetname: "d03a"
        position: Qt.vector3d(3.84, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_120
        target: "tele03_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_121
        target: "d03b"
        delay: 2
        master: "tele03_ms"
    }

    TeleportDestination {
        targetname: "d04a"
        position: Qt.vector3d(4.96, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_122
        target: "tele04_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_123
        target: "d04b"
        delay: 2
        master: "tele04_ms"
    }

    TeleportDestination {
        targetname: "d05a"
        position: Qt.vector3d(6.08, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_124
        target: "tele05_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_125
        target: "d05b"
        delay: 2
        master: "tele05_ms"
    }

    TeleportDestination {
        targetname: "d06a"
        position: Qt.vector3d(7.2, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_126
        target: "tele06_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_127
        target: "d06b"
        delay: 2
        master: "tele06_ms"
    }

    TeleportDestination {
        targetname: "d07a"
        position: Qt.vector3d(8.32, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_128
        target: "tele07_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_129
        target: "d07b"
        delay: 2
        master: "tele07_ms"
    }

    TeleportDestination {
        targetname: "d08a"
        position: Qt.vector3d(9.44, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportDestination {
        targetname: "d00a"
        position: Qt.vector3d(0.48, -14.08, -16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_130
        target: "tele00_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_131
        target: "d00b"
        delay: 2
        master: "tele00_ms"
    }

    MultiManager {
        targetname: "tele01_mm"
        position: Qt.vector3d(4.12, -13.64, 2.72)
        targets: [{ name: "tele01_ms#1", delay: 0.3 }, { name: "tele01_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele01_ms"
        position: Qt.vector3d(4.36, -13.64, 2.72)
    }

    MultiManager {
        targetname: "tele00_mm"
        position: Qt.vector3d(4.12, -13.64, 2.96)
        targets: [{ name: "tele00_ms#1", delay: 0.3 }, { name: "tele00_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele00_ms"
        position: Qt.vector3d(4.36, -13.64, 2.96)
    }

    ChangeLevelTrigger {
        body: map.model_132
        nextMap: "c3a2b"
        landmark: "c3a2_cb"
    }

    MultiManager {
        targetname: "tele09_mm"
        position: Qt.vector3d(4.12, -13.64, 0.82)
        targets: [{ name: "tele09_ms#1", delay: 0.3 }, { name: "tele09_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele09_ms"
        position: Qt.vector3d(4.36, -13.64, 0.82)
    }

    InfoLandmark {
        targetname: "c3a2_cf2"
        position: Qt.vector3d(10.56, -14, -14.88)
    }

    TeleportDestination {
        targetname: "d09a"
        position: Qt.vector3d(10.56, -14.08, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_133
        nextMap: "c3a2f"
        landmark: "c3a2_cf2"
    }

    MultiManager {
        targetname: "tele10_mm"
        position: Qt.vector3d(4.8, -13.64, 2.64)
        targets: [{ name: "tele10_ms#1", delay: 0.3 }, { name: "tele10_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele10_ms"
        position: Qt.vector3d(5.04, -13.64, 2.64)
    }

    MultiManager {
        targetname: "tele11_mm"
        position: Qt.vector3d(4.8, -13.64, 2.4)
        targets: [{ name: "tele11_ms#1", delay: 0.3 }, { name: "tele11_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    MultiSource {
        targetname: "tele11_ms"
        position: Qt.vector3d(5.04, -13.64, 2.4)
    }

    MultipleTrigger {
        body: map.model_134
        target: "tele10_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_135
        target: "d10b"
        delay: 2
        master: "tele10_ms"
    }

    TeleportDestination {
        targetname: "d10b"
        position: Qt.vector3d(4.36, -7.12, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_136
        target: "tele11_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_137
        target: "d00b"
        delay: 2
        master: "tele11_ms"
    }

    MultipleTrigger {
        body: map.model_138
        target: "c3a2_lab104a"
        wait: 10
    }

    MultipleTrigger {
        body: map.model_139
        target: "c3a2_lab104b"
        wait: 10
    }

    Door {
        body: map.model_140
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.24, -7.96, 0.59)
        maxs: Qt.vector3d(0.24, -6.74, 0.64)
    }

    Door {
        body: map.model_141
        targetname: "c3a2_lab104a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        lockedSound: 2
        mins: Qt.vector3d(2.36, -14.08, -11.2)
        maxs: Qt.vector3d(2.44, -13.12, -10.6)
    }

    Door {
        body: map.model_142
        targetname: "c3a2_lab104b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        lockedSound: 2
        mins: Qt.vector3d(2.36, -14.08, -13.72)
        maxs: Qt.vector3d(2.44, -13.12, -13.12)
    }

    InfoDecal {
        position: Qt.vector3d(-8.38, -14.08, -0.1)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.95, -14.08, 0.56)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.12, -13.43, -1.15)
        source: "decals/_scorch1.png"
    }

    Trigger {
        body: map.model_143
    }

    ScriptedSequence {
        targetname: "gman_tele"
        target: "vanish"
        position: Qt.vector3d(-1.08, -14.08, -11.4)
        entity: "teleg"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_144
        target: "gman_tele"
    }

    RelayTrigger {
        targetname: "vanish"
        target: "tele_gman"
        position: Qt.vector3d(-1.04, -13.72, -11)
        triggerstate: 1
        killtarget: "teleg"
    }

    GMan {
        targetname: "teleg"
        position: Qt.vector3d(-2.2, -14.08, -11.4)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    TeleportDestination {
        targetname: "dxx"
        position: Qt.vector3d(6.64, -14.08, 6.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_145
        target: "telexx_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_146
        target: "dxx"
    }

    MultiManager {
        targetname: "telexx_mm"
        position: Qt.vector3d(6.52, -13.64, 6.72)
        targets: [{ name: "telexx_loadsave", delay: 2 }, { name: "telexx_hurt", delay: 0 }, { name: "telexx_sound", delay: 0 }, { name: "telexx_fade", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "telexx_sound"
        position: Qt.vector3d(6.52, -13.4, 6.4)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        volstart: 10
        spawnflags: 49
    }

    Fade {
        targetname: "telexx_fade"
        position: Qt.vector3d(6.76, -13.4, 6.4)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 5
        duration: 0.5
    }

    HurtTrigger {
        body: map.model_147
        targetname: "telexx_hurt"
        dmg: 100
        damagetype: 1024
        spawnflags: 2
    }

    LoadSaved {
        targetname: "telexx_loadsave"
        position: Qt.vector3d(6.8, -13.56, 6.72)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 0
        loadtime: 0
    }

    Wall {
        body: map.model_148
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "c3a2_rumbles"
        position: Qt.vector3d(-10.64, -14.08, 0.16)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        volstart: 10
        spawnflags: 49
    }

    Shake {
        targetname: "c3a2_rumbles"
        position: Qt.vector3d(-10.64, -14.04, -0.08)
        amplitude: 2
        frequency: 2.5
        duration: 5
        radius: 5
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_150
        target: "c3a2_rumbles"
        delay: 2
    }

    Scientist {
        position: Qt.vector3d(-8.96, -10.1, 3.2)
        eulerRotation: Qt.vector3d(0, -109, 0)
        modelBody: 2
        spawnflags: 4
    }

    Scientist {
        position: Qt.vector3d(-8, -10.1, 3.44)
        eulerRotation: Qt.vector3d(0, 133, 0)
        modelBody: 1
        spawnflags: 4
    }

    MonsterClip {
        body: map.model_151
    }

    HandgrenadeItem {
        position: Qt.vector3d(-2, -13.68, -10.64)
        eulerRotation: Qt.vector3d(0, 103, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-1.68, -13.68, -10.48)
        eulerRotation: Qt.vector3d(0, -78, 0)
    }

    Light {
        targetname: "smtele_light04"
        position: Qt.vector3d(8.05, -13.4, -8.54)
        style: 40
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite04a"
        position: Qt.vector3d(8.05, -13.4, -8.54)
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
        targetname: "smtele_sprite04b"
        position: Qt.vector3d(8.05, -13.4, -8.54)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 2
        spawnflags: 2
    }

    MultiManager {
        targetname: "c3a2_04mm"
        position: Qt.vector3d(8.05, -13.4, -8.54)
        targets: [{ name: "smtele_beams04", delay: 0 }, { name: "smtele_sprite04a", delay: 0 }, { name: "smtele_sound04b", delay: 0.5 }, { name: "smtele_sprite04b", delay: 0 }, { name: "smtele_light04", delay: 0 }, { name: "smtele_beams04#1", delay: 1 }, { name: "smtele_light04#1", delay: 1 }, { name: "smtele_sound04a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn04"
        target: "c3a2_04mm"
        position: Qt.vector3d(8.05, -13.88, -8.54)
        eulerRotation: Qt.vector3d(0, 103, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound04a"
        position: Qt.vector3d(8.05, -13.4, -8.54)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound04b"
        position: Qt.vector3d(8.05, -13.4, -8.54)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams04"
        position: Qt.vector3d(8.05, -13.4, -8.54)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams04"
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
        body: map.model_152
        target: "c3a2spawn2_mm"
    }

    RotatingButton {
        body: map.model_153
        target: "c3a2_steam02"
        position: Qt.vector3d(8.93, -13.31, -8.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 40
        wait: 10
        sounds: 21
        mins: Qt.vector3d(-0.11, -0.04, -0.11)
        maxs: Qt.vector3d(0.11, 0.03, 0.11)
    }

    AlienGrunt {
        position: Qt.vector3d(10.59, -13.82, -5.07)
        eulerRotation: Qt.vector3d(0, 12, 0)
    }

    OnceTrigger {
        body: map.model_154
        target: "c3a2_rumbles"
        delay: 2
    }

    RotatingButton {
        body: map.model_155
        target: "c3a2_steam02"
        position: Qt.vector3d(6.01, -13.31, -8.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 40
        wait: 10
        sounds: 21
        spawnflags: 32
        mins: Qt.vector3d(-0.11, -0.04, -0.11)
        maxs: Qt.vector3d(0.11, 0.03, 0.11)
    }

    Light {
        targetname: "smtele_light07"
        position: Qt.vector3d(10.56, -13.4, -7.2)
        style: 41
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite07a"
        position: Qt.vector3d(10.56, -13.4, -7.2)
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
        targetname: "smtele_sprite07b"
        position: Qt.vector3d(10.56, -13.4, -7.2)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 2
        spawnflags: 2
    }

    MultiManager {
        targetname: "c3a2_07mm"
        position: Qt.vector3d(10.56, -13.4, -7.2)
        targets: [{ name: "smtele_beams07", delay: 0 }, { name: "smtele_sprite07a", delay: 0 }, { name: "smtele_sound07b", delay: 0.5 }, { name: "smtele_sprite07b", delay: 0 }, { name: "smtele_light07", delay: 0 }, { name: "smtele_beams07#1", delay: 1 }, { name: "smtele_light07#1", delay: 1 }, { name: "smtele_sound07a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn07"
        target: "c3a2_07mm"
        position: Qt.vector3d(10.56, -13.88, -7.2)
        eulerRotation: Qt.vector3d(0, 95, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound07a"
        position: Qt.vector3d(10.56, -13.4, -7.2)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound07b"
        position: Qt.vector3d(10.56, -13.4, -7.2)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams07"
        position: Qt.vector3d(10.56, -13.4, -7.2)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams07"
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

    AlienGrunt {
        position: Qt.vector3d(10.71, -13.82, -1.62)
        eulerRotation: Qt.vector3d(0, -5, 0)
    }

    MultiManager {
        targetname: "c3a2spawn2_mm"
        position: Qt.vector3d(7.36, -13.92, -8.64)
        targets: [{ name: "c3a2_spawn07", delay: 0 }, { name: "c3a2_spawn04", delay: 1 }]
    }

    MonsterClip {
        body: map.model_156
    }

    MonsterClip {
        body: map.model_157
    }

    Battery {
        position: Qt.vector3d(-9.16, -21.74, 3.4)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    PythonAmmoItem {
        position: Qt.vector3d(-9.16, -21.74, 3.04)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-9.16, -21.74, 2.66)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Battery {
        position: Qt.vector3d(-9.16, -20.88, 2.6)
        eulerRotation: Qt.vector3d(0, -133, 0)
    }

    AmbientGeneric {
        targetname: "tele_gman"
        position: Qt.vector3d(-1.24, -13.4, -11)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 5
        volstart: 5
        spawnflags: 49
    }

    RotatingButton {
        body: map.model_158
        target: "c3a2_steam02"
        position: Qt.vector3d(-2.93, -13.49, -9.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 40
        wait: 2
        sounds: 21
        spawnflags: 96
        mins: Qt.vector3d(-0.11, -0.11, -0.04)
        maxs: Qt.vector3d(0.11, 0.11, 0.04)
    }

    AmbientGeneric {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(6.01, -13.24, -8.12)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    Sprite {
        position: Qt.vector3d(6.01, -13.34, -8.12)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(6.01, -13.5, -8.12)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(6.01, -13.72, -8.12)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    HurtTrigger {
        body: map.model_159
        targetname: "c3a2_steam02"
        dmg: 60
        damagetype: 8
        spawnflags: 2
    }

    Water {
        body: map.model_160
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        mins: Qt.vector3d(-9.12, -16.64, -12.04)
        maxs: Qt.vector3d(-8.04, -16.63, -11.36)
    }

    Water {
        body: map.model_161
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        mins: Qt.vector3d(-6.08, -16.64, -10.52)
        maxs: Qt.vector3d(-4.96, -16.63, -9.72)
    }

    Water {
        body: map.model_162
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        mins: Qt.vector3d(-4.12, -16.64, -12.36)
        maxs: Qt.vector3d(-2.92, -16.63, -11.36)
    }
}
