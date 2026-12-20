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
        value: Qt.resolvedUrl("../Assets/maps/c1a4e/maps/lightmap.png")
    }

    Assets.C1a4e_map {
        id: map
    }

    Assets.C1a4e_map_hull0 {
        id: hull
    }

    Assets.C1a4e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4e/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
    }

    Rotating {
        body: map.model_1
        targetname: "silofan"
        position: Qt.vector3d(-3.36, -18.15, -15.03)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 600
        fanfriction: 0.8
        dmg: 200
        sounds: 5
        looped: true
        volume: 2
        spawnflags: 146
    }

    Ladder {
        brush: map.model_2
        mins: Qt.vector3d(-0.24, -20.38, -15.2)
        maxs: Qt.vector3d(0.38, -18.4, -14.88)
    }

    PushTrigger {
        brush: map.model_3
        targetname: "silofan"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 15
        spawnflags: 2
        mins: Qt.vector3d(-6.14, -18.9, -18.32)
        maxs: Qt.vector3d(-0.31, 2.4, -11.76)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_6
        mins: Qt.vector3d(-7.2, -17.28, -15.2)
        maxs: Qt.vector3d(-7.18, -10.28, -14.88)
    }

    Ladder {
        brush: map.model_7
        mins: Qt.vector3d(0.3, -18.4, -15.2)
        maxs: Qt.vector3d(0.36, -16.16, -14.88)
    }

    HurtTrigger {
        body: map.model_8
        dmg: 9999
        damagetype: 32
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    EnvSound {
        position: Qt.vector3d(-3.94, -11.18, -18.36)
        radius: 1.28
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(-2.26, -11.18, -18.28)
        radius: 1.28
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(-3.39, 1.16, -15.02)
        radius: 1.28
        roomtype: 10
    }

    InfoLandmark {
        targetname: "c1a4dtoe"
        position: Qt.vector3d(-9.86, 3.44, -14.25)
    }

    ChangeLevelTrigger {
        body: map.model_11
        nextMap: "c1a4d"
        landmark: "c1a4dtoe"
    }

    Breakable {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-7.57, 2.4, -13.28)
        maxs: Qt.vector3d(-7.55, 2.9, -11.92)
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.22, 3.44, -15.44)
        message: "ambience/pounder.wav"
        looped: true
        health: 2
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
        position: Qt.vector3d(-9.72, 3.44, -13.96)
        message: "ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    Breakable {
        body: map.model_13
        globalname: "c1a4e_board5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.63, 2.44, -16.58)
        maxs: Qt.vector3d(-8.59, 2.58, -15.22)
    }

    Breakable {
        body: map.model_14
        globalname: "c1a4e_board2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.7, 2.38, -16.65)
        maxs: Qt.vector3d(-8.66, 3.44, -15.59)
    }

    Breakable {
        body: map.model_15
        globalname: "c1a4e_board4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.74, 2.64, -16.58)
        maxs: Qt.vector3d(-8.7, 2.78, -15.22)
    }

    Breakable {
        body: map.model_16
        globalname: "c1a4e_board3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.7, 2.84, -16.58)
        maxs: Qt.vector3d(-8.66, 2.98, -15.22)
    }

    Breakable {
        body: map.model_17
        globalname: "c1a4e_board1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.54, 2.38, -16.63)
        maxs: Qt.vector3d(-8.5, 3.44, -15.57)
    }

    Breakable {
        body: map.model_18
        globalname: "c1a4e_board8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.7, 3.14, -16.58)
        maxs: Qt.vector3d(-8.66, 3.28, -15.22)
    }

    Breakable {
        body: map.model_19
        globalname: "c1a4e_board7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-9, 2.38, -16.28)
        maxs: Qt.vector3d(-8.96, 3.44, -15.22)
    }

    Breakable {
        body: map.model_20
        globalname: "c1a4e_board6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-8.84, 2.38, -16.63)
        maxs: Qt.vector3d(-8.8, 3.44, -15.57)
    }

    Headcrab {
        position: Qt.vector3d(-10.02, 2.44, -13.28)
        eulerRotation: Qt.vector3d(0, -98, 0)
    }

    Headcrab {
        position: Qt.vector3d(-6.64, 2.46, -15.86)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    PushTrigger {
        brush: map.model_21
        targetname: "silofan"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 4
        spawnflags: 2
        mins: Qt.vector3d(-7.13, -17.28, -19.12)
        maxs: Qt.vector3d(0.72, -3.8, -10.96)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PushTrigger {
        brush: map.model_23
        targetname: "silofan"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 8
        spawnflags: 2
        mins: Qt.vector3d(-5.31, 2.4, -17.01)
        maxs: Qt.vector3d(-1.32, 3.98, -13.07)
    }

    Cockroach {
        position: Qt.vector3d(-10.36, 2.5, -13.71)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.43, 2.5, -13.62)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.47, 2.5, -13.73)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.55, 2.5, -13.61)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.56, 2.5, -13.74)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.54, 2.5, -13.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.46, 2.5, -13.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.32, 2.5, -13.86)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-9.28, 2.5, -16.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-9.42, 2.5, -16.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-9.5, 2.5, -16.37)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-9.43, 2.5, -16.21)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "silofan"
        position: Qt.vector3d(-3.36, 1.88, -15.05)
        message: "ambience/wind1.wav"
        looped: true
        health: 4
        preset: 4
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "silofan"
        position: Qt.vector3d(-3.4, -12.22, -15.05)
        message: "ambience/wind1.wav"
        looped: true
        health: 5
        preset: 4
        spawnflags: 4
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-4.12, 2.9, -13.23)
        maxs: Qt.vector3d(-2.62, 3.98, -13.06)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-4.47, 2.28, -17.42)
        maxs: Qt.vector3d(-4.23, 2.36, -13.06)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-3.16, 2.28, -17.34)
        maxs: Qt.vector3d(-2.92, 2.36, -12.98)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-5, 2.28, -17.32)
        maxs: Qt.vector3d(-4.76, 2.36, -12.96)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-1.91, 2.28, -17.38)
        maxs: Qt.vector3d(-1.67, 2.36, -13.02)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-2.57, 2.37, -17.36)
        maxs: Qt.vector3d(-2.07, 2.45, -12.99)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-4.61, 2.37, -17.14)
        maxs: Qt.vector3d(-3.25, 2.45, -12.86)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-5.63, 2.2, -16.74)
        maxs: Qt.vector3d(-1.27, 2.28, -16.5)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-5.58, 2.2, -13.75)
        maxs: Qt.vector3d(-1.22, 2.28, -13.51)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-5.55, 2.2, -16.18)
        maxs: Qt.vector3d(-1.19, 2.28, -15.94)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-5.51, 2.2, -15.87)
        maxs: Qt.vector3d(-1.23, 2.28, -14.51)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-5.43, 2.2, -15.03)
        maxs: Qt.vector3d(-1.15, 2.28, -13.67)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-3.7, 2.28, -17.32)
        maxs: Qt.vector3d(-3.46, 2.36, -12.96)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-3.01, 2.37, -17.36)
        maxs: Qt.vector3d(-2.51, 2.45, -12.99)
    }

    Illusionary {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    EnvSound {
        position: Qt.vector3d(-2.26, -11.18, -19.8)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(-4.54, -11.18, -19.76)
        radius: 1.28
    }

    Button {
        body: map.model_39
        target: "ladderdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.03
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-1.28, -11.04, -20.42)
        maxs: Qt.vector3d(-1.12, -10.88, -20.41)
    }

    Button {
        body: map.model_40
        target: "ladderdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.03
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-2.08, -11.04, -20.42)
        maxs: Qt.vector3d(-1.92, -10.88, -20.41)
    }

    AmbientGeneric {
        position: Qt.vector3d(4.04, -12.28, -18.12)
        message: "ambience/wind2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Door {
        body: map.model_41
        targetname: "ladderdoor"
        globalname: "c1a4e_trans_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-1.76, -11.3, -20.21)
        maxs: Qt.vector3d(-1.68, -10.3, -19.51)
    }

    ChangeLevelTrigger {
        body: map.model_42
        nextMap: "c1a4d"
        landmark: "c1a4dtoc1a4e"
    }

    InfoLandmark {
        targetname: "c1a4dtoc1a4e"
        position: Qt.vector3d(2.56, -10.68, -19.74)
    }

    Illusionary {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_45
        mins: Qt.vector3d(4.53, -12.74, -18.3)
        maxs: Qt.vector3d(4.55, -11.38, -17.98)
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Headcrab {
        position: Qt.vector3d(-3.52, 3.05, -12.35)
        eulerRotation: Qt.vector3d(0, 86, 0)
    }

    Zombie {
        position: Qt.vector3d(-2.76, -10.91, -19.82)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(-3.34, -10.91, -19.54)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    AmbientGeneric {
        targetname: "silofan"
        position: Qt.vector3d(-3.4, -12.52, -15.05)
        message: "ambience/wind1.wav"
        looped: true
        health: 5
        preset: 4
        spawnflags: 24
    }

    Button {
        body: map.model_48
        target: "silofan"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 15
        sounds: 1
        spawnflags: 1
        mins: Qt.vector3d(-2.8, -20.18, -15.1)
        maxs: Qt.vector3d(-2.68, -19.92, -14.95)
    }

    Player {
        id: player
    }
}
