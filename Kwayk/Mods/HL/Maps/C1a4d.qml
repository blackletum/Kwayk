import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Blast Pit"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a4d/maps/lightmap.png")
    }

    Assets.C1a4d_map {
        id: map
    }

    Assets.C1a4d_map_hull0 {
        id: hull
    }

    Assets.C1a4d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4d/meshes/solid_0_hull0_mesh.mesh")
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-22.8, 2.04, -19.78)
        maxs: Qt.vector3d(-21.76, 2.08, -18.74)
    }

    Ladder {
        brush: map.model_2
        mins: Qt.vector3d(-22.6, -13.23, -19.46)
        maxs: Qt.vector3d(-22.58, 2.08, -19.04)
    }

    AmbientGeneric {
        position: Qt.vector3d(-22.26, -12.36, -19.22)
        message: "ambience/wind2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    AmbientGeneric {
        position: Qt.vector3d(-16.08, -12.36, -19.22)
        message: "ambience/wind2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(-12.64, -14.72, -26.14)
        maxs: Qt.vector3d(10.74, -13.92, -24.54)
    }

    Illusionary {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    AmbientGeneric {
        position: Qt.vector3d(2.44, -12.36, -25.32)
        message: "ambience/wind2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Water {
        body: map.model_7
        targetname: "water"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0
        wait: 0
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(-39.52, -14.72, -20.06)
        maxs: Qt.vector3d(-12.64, -13.92, -18.46)
    }

    Water {
        body: map.model_8
        targetname: "water"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0
        wait: 0
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(-12.64, -14.72, -24.54)
        maxs: Qt.vector3d(-11.04, -13.92, -14)
    }

    Water {
        body: map.model_9
        targetname: "water"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0
        wait: 0
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(-12.64, -14.72, -14)
        maxs: Qt.vector3d(-7.68, -13.92, -12)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bullsquid {
        position: Qt.vector3d(-33.3, -13.92, -19.26)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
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

    Door {
        body: map.model_17
        targetname: "pumpdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        mins: Qt.vector3d(-11.42, 3.22, -20.27)
        maxs: Qt.vector3d(-11.34, 4.4, -19.57)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_19
        target: "pumpdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.03
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-10.83, 3.44, -20.6)
        maxs: Qt.vector3d(-10.67, 3.6, -20.59)
    }

    AmbientGeneric {
        position: Qt.vector3d(-18.42, 1.45, -18.58)
        message: "ambience/industrial2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-18.44, 1.45, -19.86)
        message: "ambience/industrial2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }

    Light {
        targetname: "fuellight1"
        position: Qt.vector3d(-13.15, 0.98, -20.81)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "oxylight1"
        position: Qt.vector3d(-13.75, 0.98, -20.81)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "oxylight1"
        position: Qt.vector3d(-17.6, 2.66, -18.58)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "fuellight1"
        position: Qt.vector3d(-17.6, 2.66, -19.86)
        style: 32
        spawnflags: 1
    }

    Bubbles {
        body: map.model_22
        targetname: "oxy"
        density: 5
        frequency: 1
        spawnflags: 1
        mins: Qt.vector3d(-18.66, 0.86, -18.68)
        maxs: Qt.vector3d(-18.3, 2.52, -18.48)
    }

    Bubbles {
        body: map.model_23
        targetname: "fuel"
        density: 5
        frequency: 1
        spawnflags: 1
        mins: Qt.vector3d(-18.64, 0.86, -19.98)
        maxs: Qt.vector3d(-18.28, 2.52, -19.78)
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

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    AmbientGeneric {
        position: Qt.vector3d(-15.6, 1.8, -17.54)
        message: "ambience/pounder.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    ChangeLevelTrigger {
        body: map.model_31
        nextMap: "c1a4e"
        landmark: "c1a4dtoe"
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c1a4dtoe"
        position: Qt.vector3d(-9.86, 3.44, -14.25)
    }

    Ladder {
        brush: map.model_34
        mins: Qt.vector3d(-8.54, 0.48, -17.92)
        maxs: Qt.vector3d(-8.52, 2.4, -17.6)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_36
        mins: Qt.vector3d(-10.26, 0.8, -20.08)
        maxs: Qt.vector3d(-10.24, 3.14, -19.76)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_38
        mins: Qt.vector3d(-10.38, 0.8, -20.08)
        maxs: Qt.vector3d(-10.36, 2.24, -19.76)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-7.52, 2.4, -17.76)
        maxs: Qt.vector3d(-7.5, 2.9, -17.08)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-7.52, 2.4, -18.44)
        maxs: Qt.vector3d(-7.5, 2.9, -17.76)
    }

    AmbientGeneric {
        position: Qt.vector3d(-9.72, 3.44, -13.96)
        message: "ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.18, 3.44, -16.8)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.22, 3.44, -15.44)
        message: "ambience/pounder.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    Breakable {
        body: map.model_41
        globalname: "c1a4e_board5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.63, 2.44, -16.58)
        maxs: Qt.vector3d(-8.59, 2.58, -15.22)
    }

    Breakable {
        body: map.model_42
        globalname: "c1a4e_board2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.7, 2.38, -16.65)
        maxs: Qt.vector3d(-8.66, 3.44, -15.59)
    }

    Breakable {
        body: map.model_43
        globalname: "c1a4e_board4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.74, 2.64, -16.58)
        maxs: Qt.vector3d(-8.7, 2.78, -15.22)
    }

    Breakable {
        body: map.model_44
        globalname: "c1a4e_board3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.7, 2.84, -16.58)
        maxs: Qt.vector3d(-8.66, 2.98, -15.22)
    }

    Breakable {
        body: map.model_45
        globalname: "c1a4e_board1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.54, 2.38, -16.63)
        maxs: Qt.vector3d(-8.5, 3.44, -15.57)
    }

    Breakable {
        body: map.model_46
        globalname: "c1a4e_board8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.7, 3.14, -16.58)
        maxs: Qt.vector3d(-8.66, 3.28, -15.22)
    }

    Breakable {
        body: map.model_47
        globalname: "c1a4e_board7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-9, 2.38, -16.28)
        maxs: Qt.vector3d(-8.96, 3.44, -15.22)
    }

    Breakable {
        body: map.model_48
        globalname: "c1a4e_board6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.84, 2.38, -16.63)
        maxs: Qt.vector3d(-8.8, 3.44, -15.57)
    }

    Player {
        id: player
        position: Qt.vector3d(-14.08, 0.9, -20.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_49
        targetname: "fuellight1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    Wall {
        body: map.model_50
        targetname: "oxylight1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    AmbientGeneric {
        targetname: "fuellight1"
        position: Qt.vector3d(-17.97, 1.73, -19.26)
        message: "ambience/pounder.wav"
        looped: true
        health: 1
        preset: 4
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "fuellight1"
        position: Qt.vector3d(-16.82, 1.44, -18.16)
        message: "ambience/pounder.wav"
        looped: true
        health: 1
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "fuellight1"
        position: Qt.vector3d(-15.7, 1.92, -17.78)
        message: "ambience/industrial4.wav"
        looped: true
        health: 1
        preset: 4
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "fuellight1"
        position: Qt.vector3d(-13.14, 1.44, -17.24)
        message: "ambience/pounder.wav"
        looped: true
        health: 2
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "fuellight1"
        position: Qt.vector3d(-17.97, 1.95, -19.84)
        message: "ambience/waterfall3.wav"
        looped: true
        health: 2
        preset: 14
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "oxylight1"
        position: Qt.vector3d(-17.96, 1.95, -18.6)
        message: "ambience/waterfall3.wav"
        looped: true
        health: 2
        preset: 14
        spawnflags: 18
    }

    EnvGlobal {
        targetname: "oxy"
        position: Qt.vector3d(-13.75, 1, -20.63)
        globalstate: "c1a4doxy"
        triggermode: 1
        spawnflags: 1
    }

    EnvGlobal {
        targetname: "fuel"
        position: Qt.vector3d(-13.15, 1, -20.63)
        globalstate: "c1a4dfuel"
        triggermode: 1
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_51
        nextMap: "c1a4b"
        landmark: "c1a4atod"
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }

    Wall {
        body: map.model_54
        targetname: "fuellight1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    Wall {
        body: map.model_55
        targetname: "oxylight1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_57
        target: "fuel"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.05
        lip: 0.09
        wait: -1
        sounds: 8
        mins: Qt.vector3d(-13.48, 0.82, -20.95)
        maxs: Qt.vector3d(-13.44, 0.9, -20.93)
    }

    Button {
        body: map.model_58
        target: "oxy"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.05
        lip: 0.09
        wait: -1
        sounds: 8
        mins: Qt.vector3d(-14.11, 0.82, -20.95)
        maxs: Qt.vector3d(-14.07, 0.9, -20.93)
    }

    AmbientGeneric {
        targetname: "oxysound1"
        position: Qt.vector3d(-14.1, 1.24, -21.06)
        message: "buttons/button5.wav"
        soundLength: 1.1
        health: 3
        spawnflags: 18
    }

    MultiManager {
        targetname: "oxy"
        position: Qt.vector3d(-14.1, 1.08, -21.06)
        targets: [{ name: "oxysound1", delay: 1 }, { name: "oxylight1", delay: 2 }]
    }

    AmbientGeneric {
        targetname: "fuelsound1"
        position: Qt.vector3d(-13.46, 1.24, -21.04)
        message: "buttons/button5.wav"
        soundLength: 1.1
        health: 3
        spawnflags: 18
    }

    MultiManager {
        targetname: "fuel"
        position: Qt.vector3d(-13.46, 1.08, -21.04)
        targets: [{ name: "fuelsound1", delay: 1 }, { name: "fuellight1", delay: 2 }]
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Render {
        targetname: "oxy"
        target: "oxycycler"
        position: Qt.vector3d(-15.75, 1.16, -21.23)
        rendermode: 5
        renderamt: 150
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "fuel"
        target: "fuelcycler"
        position: Qt.vector3d(-15.75, 0.83, -21.23)
        rendermode: 5
        renderamt: 185
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "initialize"
        target: "oxycycler"
        position: Qt.vector3d(-16.37, 1.16, -21.23)
        rendermode: 5
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "initialize"
        target: "fuelcycler"
        position: Qt.vector3d(-16.37, 0.83, -21.23)
        rendermode: 5
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AutoTrigger {
        target: "initialize"
        position: Qt.vector3d(-16.37, 1.45, -21.05)
        triggerstate: 1
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c1a4atod"
        position: Qt.vector3d(-11.72, 4.84, -26.38)
    }

    EnvSound {
        position: Qt.vector3d(-3.86, -11.26, -27)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(-6.14, -11.26, -26.96)
        radius: 1.28
    }

    Button {
        body: map.model_61
        target: "ladderdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.03
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-2.88, -11.12, -27.62)
        maxs: Qt.vector3d(-2.72, -10.96, -27.61)
    }

    Button {
        body: map.model_62
        target: "ladderdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.03
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-3.68, -11.12, -27.62)
        maxs: Qt.vector3d(-3.52, -10.96, -27.61)
    }

    Door {
        body: map.model_63
        targetname: "ladderdoor"
        globalname: "c1a4e_trans_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-3.36, -11.38, -27.41)
        maxs: Qt.vector3d(-3.28, -10.38, -26.71)
    }

    InfoLandmark {
        targetname: "c1a4dtoc1a4e"
        position: Qt.vector3d(0.96, -10.76, -26.94)
    }

    ChangeLevelTrigger {
        body: map.model_64
        nextMap: "c1a4e"
        landmark: "c1a4dtoc1a4e"
    }

    Illusionary {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Ladder {
        brush: map.model_67
        mins: Qt.vector3d(2.93, -12.82, -25.5)
        maxs: Qt.vector3d(2.95, -11.46, -25.18)
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(1.96, -11.5, -25.86)
        maxs: Qt.vector3d(3, -11.46, -24.82)
    }

    Ladder {
        brush: map.model_70
        mins: Qt.vector3d(-19.65, 2.08, -19.4)
        maxs: Qt.vector3d(-19.63, 3.61, -19.08)
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Zombie {
        position: Qt.vector3d(-19.14, 2.1, -18.65)
        eulerRotation: Qt.vector3d(0, 53, 0)
    }

    Zombie {
        position: Qt.vector3d(-19.14, 2.1, -19.83)
        eulerRotation: Qt.vector3d(0, 127, 0)
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(0.64, -10.92, -25.15)
        eulerRotation: Qt.vector3d(0, -130, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(0.95, -10.92, -25.21)
        eulerRotation: Qt.vector3d(0, 104, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(1.26, -10.92, -25.16)
        eulerRotation: Qt.vector3d(0, 35, 0)
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bubbles {
        body: map.model_80
        targetname: "fuel"
        density: 8
        frequency: 0.5
        spawnflags: 1
        mins: Qt.vector3d(-18.64, 0.86, -19.98)
        maxs: Qt.vector3d(-18.28, 2.52, -19.78)
    }

    Bubbles {
        body: map.model_81
        targetname: "oxy"
        density: 5
        frequency: 1
        spawnflags: 1
        mins: Qt.vector3d(-18.66, 0.86, -18.68)
        maxs: Qt.vector3d(-18.3, 2.52, -18.48)
    }

    Bullsquid {
        position: Qt.vector3d(3.02, -14.62, -25.46)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Zombie {
        position: Qt.vector3d(-18.06, 0.9, -20.94)
        eulerRotation: Qt.vector3d(0, -115, 0)
        spawnflags: 2
    }

    Zombie {
        position: Qt.vector3d(-11.73, 0.9, -18.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 2
    }

    Trigger {
        body: map.model_82
    }

    Zombie {
        position: Qt.vector3d(2.42, -10.99, -27.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Zombie {
        position: Qt.vector3d(-15.41, 0.9, -18.33)
        eulerRotation: Qt.vector3d(0, -97, 0)
        spawnflags: 2
    }

    Headcrab {
        position: Qt.vector3d(-12.07, 1.54, -20.92)
        eulerRotation: Qt.vector3d(0, 128, 0)
        spawnflags: 2
    }

    Trigger {
        body: map.model_83
    }

    Wall {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }
}
