import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Apprehension"
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a3b/maps/lightmap.png")
    }

    Assets.C2a3b_map {
        id: map
    }

    Assets.C2a3b_map_hull0 {
        id: hull
    }

    Assets.C2a3b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a3b/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#0d1006"
        fogDensity: 0.2525
    }

    Player {
        id: player
        position: Qt.vector3d(-16.25, 9.53, -15.07)
        eulerRotation: Qt.vector3d(0, 26, 0)
    }

    Door {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(-15.64, 10.12, -18.24)
        maxs: Qt.vector3d(-15.56, 11.08, -17.6)
    }

    Illusionary {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathCorner {
        targetname: "down2"
        target: "up2"
        position: Qt.vector3d(-22.42, 8.24, -2.3)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "up2"
        target: "down2"
        position: Qt.vector3d(-22.42, 9.46, -2.3)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Train {
        body: map.model_4
        targetname: "generator"
        target: "up1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.24
        dmg: 10000
        mins: Qt.vector3d(-23.2, 8.94, -6.52)
        maxs: Qt.vector3d(-21.64, 11.42, -4.96)
    }

    PathCorner {
        targetname: "down1"
        target: "up1"
        position: Qt.vector3d(-22.42, 8.24, -5.74)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "up1"
        target: "down1"
        position: Qt.vector3d(-22.42, 9.46, -5.74)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "down3"
        target: "up3"
        position: Qt.vector3d(-22.42, 8.24, 1.14)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "up3"
        target: "down3"
        position: Qt.vector3d(-22.42, 9.46, 1.14)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "down5"
        target: "up5"
        position: Qt.vector3d(-22.42, 13.2, -2.3)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "up5"
        target: "down5"
        position: Qt.vector3d(-22.42, 11.98, -2.3)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "down6"
        target: "up6"
        position: Qt.vector3d(-22.42, 13.2, -5.74)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "up6"
        target: "down6"
        position: Qt.vector3d(-22.42, 11.98, -5.74)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "down4"
        target: "up4"
        position: Qt.vector3d(-22.42, 13.2, 1.14)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "up4"
        target: "down4"
        position: Qt.vector3d(-22.42, 11.98, 1.14)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(-27.34, 8.24, -10.14)
        maxs: Qt.vector3d(-27.16, 10.36, -9.22)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Train {
        body: map.model_8
        targetname: "generator"
        target: "down2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.24
        dmg: 10000
        mins: Qt.vector3d(-23.2, 8.94, -3.08)
        maxs: Qt.vector3d(-21.64, 11.42, -1.52)
    }

    Train {
        body: map.model_9
        targetname: "generator"
        target: "up3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.24
        dmg: 10000
        mins: Qt.vector3d(-23.2, 8.94, 0.36)
        maxs: Qt.vector3d(-21.64, 11.42, 1.92)
    }

    Train {
        body: map.model_10
        targetname: "generator"
        target: "up4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.24
        dmg: 10000
        mins: Qt.vector3d(-23.2, 10.02, 0.36)
        maxs: Qt.vector3d(-21.64, 12.5, 1.92)
    }

    Train {
        body: map.model_11
        targetname: "generator"
        target: "down5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.24
        dmg: 10000
        mins: Qt.vector3d(-23.2, 10.02, -3.08)
        maxs: Qt.vector3d(-21.64, 12.5, -1.52)
    }

    Train {
        body: map.model_12
        targetname: "generator"
        target: "up6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.24
        dmg: 10000
        mins: Qt.vector3d(-23.2, 10.02, -6.52)
        maxs: Qt.vector3d(-21.64, 12.5, -4.96)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_15
        nextMap: "c2a3a"
        landmark: "c2a3a/b"
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c2a3a/b"
        position: Qt.vector3d(-17.52, 8.72, -15.44)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_18
        target: "slave-in1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        delay: 1.5
        spawnflags: 6
        mins: Qt.vector3d(-20.54, 8.34, -30)
        maxs: Qt.vector3d(-18.48, 8.52, -29.08)
    }

    Friction {
        body: map.model_19
        modifier: 20
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-18.44, 8.48, -23.42)
        maxs: Qt.vector3d(-16.78, 8.5, -20.78)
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

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_25
        target: "Piston"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.06
        wait: -1
        sounds: 3
        spawnflags: 1
        mins: Qt.vector3d(-23.74, 10.8, -8.16)
        maxs: Qt.vector3d(-23.42, 10.98, -7.84)
    }

    Light {
        targetname: "buttonlight"
        position: Qt.vector3d(-23.58, 10.92, -8.16)
        style: 32
        spawnflags: 1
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

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Friction {
        body: map.model_29
        modifier: 20
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-18.1, 8.48, -30.02)
        maxs: Qt.vector3d(-16.78, 8.5, -27.36)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_31
        mins: Qt.vector3d(-16.92, 5.6, -30.4)
        maxs: Qt.vector3d(-16.86, 8.96, -30.08)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HurtTrigger {
        body: map.model_33
        dmg: 200
        damagetype: 256
    }

    Spark {
        position: Qt.vector3d(-20.4, 9.34, -18.54)
        maxDelay: 1
    }

    Friction {
        body: map.model_34
        modifier: 20
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-23.02, 8.48, -23.48)
        maxs: Qt.vector3d(-21.92, 8.5, -19.84)
    }

    RotatingButton {
        body: map.model_35
        target: "grate_door"
        position: Qt.vector3d(-22.35, 6.15, -18.11)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 25
        wait: -1
        sounds: 21
        master: "lock"
        spawnflags: 64
        mins: Qt.vector3d(-1.15, -0.07, -0.03)
        maxs: Qt.vector3d(0.05, 0.05, 0.01)
    }

    RotatingDoor {
        body: map.model_36
        targetname: "grate_door"
        position: Qt.vector3d(-23.35, 6.09, -18.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 25
        wait: -1
        movesnd: 1
        stopsnd: 6
        master: "lock"
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_37
        target: "lock"
    }

    MultiSource {
        targetname: "lock"
        position: Qt.vector3d(-23.76, 5.84, -17.84)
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

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_45
        nextMap: "c2a3c"
        landmark: "c2a3b/c"
    }

    InfoLandmark {
        targetname: "c2a3b/c"
        position: Qt.vector3d(-21.44, 11.24, 6.98)
    }

    Illusionary {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Ichthyosaur {
        position: Qt.vector3d(-21.64, 6.64, -25.36)
        eulerRotation: Qt.vector3d(0, -128, 0)
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-16.12, 9.48, -14.92)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-13.28, 10.2, -16.68)
        radius: 5.12
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-17.48, 8.96, -16.44)
        radius: 5.12
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-18.2, 8.96, -21.32)
        radius: 5.12
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-19.44, 8.96, -22.56)
        radius: 5.12
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(-21.4, 8.96, -16.4)
        radius: 5.12
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(-20.56, 8.96, -15.24)
        radius: 5.12
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-24.08, 7.36, -15.48)
        radius: 5.12
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-21.52, 7.36, -12.36)
        radius: 5.12
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-22.68, 8.76, -9.84)
        radius: 5.12
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-24.52, 8.68, -7.16)
        radius: 5.12
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-26.16, 8.68, -8.32)
        radius: 1.28
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-26.16, 10.68, -9.8)
        radius: 1.28
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-24.52, 11.76, -8.76)
        radius: 5.12
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-19.8, 11.76, -8.8)
        radius: 5.12
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-18.6, 10.68, -9.56)
        radius: 1.28
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-24.44, 11.32, 9.12)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-21.88, 11.56, 7.4)
        radius: 5.12
        roomtype: 23
    }

    MultiManager {
        targetname: "Piston"
        position: Qt.vector3d(-23.38, 10.92, -8.16)
        targets: [{ name: "sumptrigger", delay: 5 }, { name: "generatornoise1", delay: 5 }, { name: "generator", delay: 5 }, { name: "alarmoff", delay: 5 }, { name: "alarmon", delay: 0 }, { name: "buttonlight", delay: 0 }]
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "alarm"
        position: Qt.vector3d(-23.38, 10.92, -7.92)
        message: "Ambience/bigwarning.wav"
        looped: true
        health: 10
        fadeout: 60
        spawnflags: 24
    }

    MultiManager {
        targetname: "alarmon"
        position: Qt.vector3d(-23.14, 10.92, -8.16)
        targets: [{ name: "alarm", delay: 0 }]
        spawnflags: 1
    }

    MultiManager {
        targetname: "alarmoff"
        position: Qt.vector3d(-23.14, 10.92, -7.92)
        targets: [{ name: "alarm", delay: 0 }]
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "generatornoise1"
        position: Qt.vector3d(-23.6, 10.92, -5.72)
        message: "Ambience/industrial4.wav"
        looped: true
        health: 10
        fadein: 50
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "generatornoise1"
        position: Qt.vector3d(-23.56, 10.92, -2.28)
        message: "Ambience/industrial4.wav"
        looped: true
        health: 10
        fadein: 50
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "generatornoise1"
        position: Qt.vector3d(-23.56, 10.96, 1.12)
        message: "Ambience/industrial4.wav"
        looped: true
        health: 10
        fadein: 50
        spawnflags: 24
    }

    Ladder {
        brush: map.model_48
        mins: Qt.vector3d(-19.86, 9.6, 4.12)
        maxs: Qt.vector3d(-19.54, 10.96, 4.16)
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Leech {
        position: Qt.vector3d(-22.48, 6.64, -16.96)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-25.88, 6.64, -14.48)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-21.28, 7.2, -12.96)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Pushable {
        body: map.model_64
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_65
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(-15.32, 8.49, -18.4)
        maxs: Qt.vector3d(-15.08, 8.81, -18.16)
    }

    Bullsquid {
        targetname: "bootsy"
        position: Qt.vector3d(-20.24, 8.24, -3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "newsquidmm"
    }

    Leech {
        position: Qt.vector3d(-21.84, 6.64, -17.04)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-21.04, 6.64, -16.64)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-23.2, 6.64, -15.04)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-25.36, 6.64, -14.72)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-25.68, 6.64, -13.6)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-24.88, 6.64, -12.4)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-25.84, 6.64, -12.56)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-21.6, 7.2, -13.44)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-20.8, 7.2, -13.52)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    Leech {
        position: Qt.vector3d(-21.04, 7.2, -12.48)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-20.24, 8.72, -16.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-17.44, 8.72, -10.72)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-17.84, 8.72, -10.72)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Ladder {
        brush: map.model_67
        mins: Qt.vector3d(-23.36, 6.72, -10.12)
        maxs: Qt.vector3d(-23.12, 8.28, -9.2)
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
        rendermode: 4
        renderamt: 255
    }

    Barnacle {
        position: Qt.vector3d(-13.94, 11.68, -14.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-11.76, 11.68, -16.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-14.26, 11.68, -16.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-12.78, 11.68, -16.42)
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

    Illusionary {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(-23.68, 9.16, -29.52)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(-23.68, 9.16, -29.52)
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
        position: Qt.vector3d(-23.68, 9.16, -29.52)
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
        position: Qt.vector3d(-23.6, 9.16, -29.76)
        targets: [{ name: "smtele_beams03#1", delay: 1 }, { name: "smtele_beams03", delay: 0 }, { name: "smtele_spawner03#1", delay: 1 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_spawner03", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sound03a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner03"
        position: Qt.vector3d(-23.68, 8.72, -29.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(-23.68, 9.16, -29.52)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(-23.68, 9.16, -29.52)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(-23.68, 9.16, -29.52)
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

    Illusionary {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    OnceTrigger {
        body: map.model_80
        target: "icky-in1"
        delay: 3
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(-22.4, 3.84, -26.56)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(-22.4, 3.84, -26.56)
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
        targetname: "smtele_sprite02b"
        position: Qt.vector3d(-22.4, 3.84, -26.56)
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
        targetname: "icky-in1"
        position: Qt.vector3d(-22.32, 3.84, -26.32)
        targets: [{ name: "smtele_light02", delay: 0 }, { name: "smtele_beams02#1", delay: 1 }, { name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_spawner02#1", delay: 1 }, { name: "smtele_sprite02b", delay: 0 }, { name: "smtele_beams02", delay: 0 }, { name: "smtele_light02#1", delay: 1 }, { name: "smtele_spawner02", delay: 0 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sound02a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner02"
        target: "mm03_flash"
        position: Qt.vector3d(-22.4, 3.4, -26.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_ichthyosaur"
        monsterComponent: Ichthyosaur {}
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 2
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(-22.4, 3.84, -26.56)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(-22.4, 3.84, -26.56)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(-22.4, 3.84, -26.56)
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

    Illusionary {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoTarget {
        targetname: "zap1"
        position: Qt.vector3d(-20.38, 9.36, -18.54)
    }

    InfoTarget {
        targetname: "zap2"
        position: Qt.vector3d(-20.38, 10.68, -18.54)
    }

    Beam {
        position: Qt.vector3d(-20.4, 9.96, -18.54)
        source: "sprites/laserbeam.png"
        lightningStart: "zap1"
        lightningEnd: "zap2"
        life: 0.2
        strikeTime: 0.2
        boltWidth: 25
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 180
        radius: 1.28
        rendercolor: "#645bff"
        spawnflags: 36
    }

    Door {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0
        wait: -1
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(-18.08, 8.6, -11.96)
        maxs: Qt.vector3d(-17.44, 9.56, -11.88)
    }

    OnceTrigger {
        body: map.model_85
        target: "boxtop"
    }

    Breakable {
        body: map.model_86
        targetname: "boxtop"
        target: "vorts"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(-13.96, 9.14, -17.56)
        maxs: Qt.vector3d(-13, 9.76, -16.6)
    }

    Barnacle {
        position: Qt.vector3d(-14.14, 11.68, -18.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-13.14, 11.68, -18.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-13.96, 8.48, -17.56)
        maxs: Qt.vector3d(-13.92, 9.54, -16.6)
    }

    Breakable {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-13.92, 8.48, -17.56)
        maxs: Qt.vector3d(-13.04, 9.56, -17.52)
    }

    Breakable {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-13.92, 8.48, -17.52)
        maxs: Qt.vector3d(-13.04, 8.52, -16.64)
    }

    Breakable {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-13.04, 8.48, -17.56)
        maxs: Qt.vector3d(-13, 9.6, -16.6)
    }

    Breakable {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-13.92, 8.48, -16.64)
        maxs: Qt.vector3d(-13.04, 9.6, -16.6)
    }

    Trigger {
        body: map.model_92
    }

    OnceTrigger {
        body: map.model_93
        target: "newcrabmm"
    }

    Light {
        targetname: "smtele_light01"
        position: Qt.vector3d(-22.88, 10.84, 3.6)
        style: 35
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(-22.88, 10.84, 3.6)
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
        position: Qt.vector3d(-22.88, 10.84, 3.6)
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
        targetname: "newcrabmm"
        position: Qt.vector3d(-22.8, 10.84, 3.36)
        targets: [{ name: "smtele_light01#1", delay: 1 }, { name: "smtele_light01", delay: 0 }, { name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_spawner01", delay: 0 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_beams01", delay: 0 }, { name: "smtele_beams01#1", delay: 1 }, { name: "smtele_sound01a", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(-22.88, 10.84, 3.6)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(-22.88, 10.84, 3.6)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(-22.88, 10.84, 3.6)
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

    MonsterMaker {
        targetname: "smtele_spawner01"
        position: Qt.vector3d(-22.88, 10.52, 3.6)
        eulerRotation: Qt.vector3d(0, 52, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
        spawnflags: 2
    }

    Pushable {
        body: map.model_94
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_95
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-18.24, 9, -10.88)
    }

    Mp5clipItem {
        position: Qt.vector3d(-18.28, 9, -11.4)
    }

    HealthCharger {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-23.76, 11.88, 8.56)
        maxs: Qt.vector3d(-23.68, 12.36, 8.88)
    }

    BuckshotItem {
        position: Qt.vector3d(-13.44, 8.56, -17.12)
    }

    BuckshotItem {
        position: Qt.vector3d(-13.44, 9.77, -17.12)
    }

    Illusionary {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Trigger {
        body: map.model_98
    }

    OnceTrigger {
        body: map.model_99
        target: "gman"
    }

    GMan {
        targetname: "gman1"
        position: Qt.vector3d(-20.96, 10.36, 3.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "gman"
        position: Qt.vector3d(-26.34, 10.36, 3.52)
        entity: "gman1"
        play: "idle01"
        moveTo: 1
        radius: 5.12
        angle: 271
        killtarget: "gman1"
    }

    Light {
        targetname: "smtele_light04"
        position: Qt.vector3d(-20.54, 8.72, 0.24)
        style: 36
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite04a"
        position: Qt.vector3d(-20.54, 8.72, 0.24)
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
        position: Qt.vector3d(-20.54, 8.72, 0.24)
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
        targetname: "newsquidmm"
        position: Qt.vector3d(-20.46, 8.72, 0)
        targets: [{ name: "smtele_sound04b", delay: 2.5 }, { name: "smtele_light04#1", delay: 3 }, { name: "smtele_light04", delay: 2 }, { name: "smtele_spawner04", delay: 2 }, { name: "smtele_sprite04a", delay: 2 }, { name: "smtele_sprite04b", delay: 2 }, { name: "smtele_beams04", delay: 2 }, { name: "smtele_beams04#1", delay: 3 }, { name: "smtele_sound04a", delay: 2 }]
    }

    AmbientGeneric {
        targetname: "smtele_sound04a"
        position: Qt.vector3d(-20.54, 8.72, 0.24)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound04b"
        position: Qt.vector3d(-20.54, 8.72, 0.24)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams04"
        position: Qt.vector3d(-20.54, 8.72, 0.24)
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

    MonsterMaker {
        targetname: "smtele_spawner04"
        position: Qt.vector3d(-20.54, 8.4, 0.24)
        eulerRotation: Qt.vector3d(0, -16, 0)
        monstertype: "monster_bullchicken"
        monsterComponent: Bullsquid {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
        spawnflags: 2
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_102
    }

    HealthCharger {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-26.24, 10.68, 9.48)
        maxs: Qt.vector3d(-25.92, 11.16, 9.56)
    }

    OnceTrigger {
        body: map.model_104
        target: "newvortmm"
    }

    Light {
        targetname: "smtele_light06"
        position: Qt.vector3d(-25.92, 10.92, 5.76)
        style: 37
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite06a"
        position: Qt.vector3d(-25.92, 10.92, 5.76)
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
        targetname: "smtele_sprite06b"
        position: Qt.vector3d(-25.92, 10.92, 5.76)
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
        targetname: "newvortmm"
        position: Qt.vector3d(-25.84, 10.92, 5.52)
        targets: [{ name: "smtele_sprite06b", delay: 0 }, { name: "smtele_beams06#1", delay: 1 }, { name: "smtele_sprite06a", delay: 0 }, { name: "smtele_spawner06", delay: 0 }, { name: "smtele_light06", delay: 0 }, { name: "smtele_light06#1", delay: 1 }, { name: "smtele_sound06b", delay: 0.5 }, { name: "smtele_beams06", delay: 0 }, { name: "smtele_sound06a", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "smtele_sound06a"
        position: Qt.vector3d(-25.92, 10.92, 5.76)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound06b"
        position: Qt.vector3d(-25.92, 10.92, 5.76)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams06"
        position: Qt.vector3d(-25.92, 10.92, 5.76)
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

    MonsterMaker {
        targetname: "smtele_spawner06"
        position: Qt.vector3d(-25.92, 10.6, 5.76)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_bullchicken"
        monsterComponent: Bullsquid {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Illusionary {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Light {
        targetname: "smtele_lightvort1"
        position: Qt.vector3d(-17.12, 9.16, -17.84)
        style: 38
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_spritevort1a"
        position: Qt.vector3d(-17.12, 9.16, -17.84)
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
        targetname: "smtele_spritevort1b"
        position: Qt.vector3d(-17.12, 9.16, -17.84)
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
        targetname: "vorts"
        position: Qt.vector3d(-17.04, 9.16, -18.08)
        targets: [{ name: "smtele_lightvort1", delay: 0 }, { name: "smtele_spritevort1b", delay: 0 }, { name: "smtele_soundvort1b", delay: 0.5 }, { name: "smtele_spawnervort1#1", delay: 1 }, { name: "smtele_beamsvort1#1", delay: 1 }, { name: "smtele_beamsvort1", delay: 0 }, { name: "smtele_lightvort1#1", delay: 1 }, { name: "smtele_vort1", delay: 0 }, { name: "smtele_spritevort1a", delay: 0 }, { name: "smtele_soundvort1a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_vort1"
        position: Qt.vector3d(-17.12, 8.72, -17.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_soundvort1a"
        position: Qt.vector3d(-17.12, 9.16, -17.84)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_soundvort1b"
        position: Qt.vector3d(-17.12, 9.16, -17.84)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beamsvort1"
        position: Qt.vector3d(-17.12, 9.16, -17.84)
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
        targetname: "smtele_lightvort1"
        position: Qt.vector3d(-11.68, 9.88, -14.88)
        style: 38
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_spritevort1a"
        position: Qt.vector3d(-11.68, 9.88, -14.88)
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
        targetname: "smtele_spritevort1b"
        position: Qt.vector3d(-11.68, 9.88, -14.88)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "smtele_vort1"
        position: Qt.vector3d(-11.68, 9.44, -14.88)
        eulerRotation: Qt.vector3d(0, 27, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_soundvort1a"
        position: Qt.vector3d(-11.68, 9.88, -14.88)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_soundvort1b"
        position: Qt.vector3d(-11.68, 9.88, -14.88)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beamsvort1"
        position: Qt.vector3d(-11.68, 9.88, -14.88)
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

    Illusionary {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderamt: 255
    }

    MonsterClip {
        body: map.model_107
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_110
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_111
        mins: Qt.vector3d(-0.4, -0.24, -0.24)
        maxs: Qt.vector3d(0.4, 0.24, 0.24)
    }

    Pushable {
        body: map.model_112
        mins: Qt.vector3d(-0.2, -0.16, -0.2)
        maxs: Qt.vector3d(0.2, 0.16, 0.2)
    }

    Illusionary {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_117
        targetname: "wontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        lockedSound: 12
        master: "idontexist"
        mins: Qt.vector3d(-25.06, 10.36, -2.54)
        maxs: Qt.vector3d(-25, 11.32, -2.06)
    }

    Wall {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    SatchelItem {
        position: Qt.vector3d(-24.62, 10.36, -2.12)
    }

    SatchelItem {
        position: Qt.vector3d(-24.62, 10.36, -2.52)
    }
}
