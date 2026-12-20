import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Blast Pit"
    chaptertitle: "C1A4TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a4/maps/lightmap.png")
    }

    Assets.C1a4_map {
        id: map
    }

    Assets.C1a4_map_hull0 {
        id: hull
    }

    Assets.C1a4_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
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

    PathTrack {
        targetname: "ridepath2"
        target: "ridepath3"
        position: Qt.vector3d(-29.76, -33.8, 1.64)
        speed: -4.5
    }

    PathTrack {
        targetname: "ridepath3"
        target: "ridepath4"
        position: Qt.vector3d(-29.79, -33.8, -4.84)
        speed: -5
    }

    PathTrack {
        targetname: "ridepath4"
        target: "ridepath5"
        position: Qt.vector3d(-29.21, -33.8, -9.48)
    }

    PathTrack {
        targetname: "ridepath5"
        target: "ridepath6"
        position: Qt.vector3d(-28.53, -33.8, -13.48)
    }

    PathTrack {
        targetname: "ridepath6"
        target: "ridepath7"
        position: Qt.vector3d(-26.87, -33.8, -17.6)
    }

    PathTrack {
        targetname: "ridepath7"
        target: "ridepath8"
        position: Qt.vector3d(-25.56, -33.8, -20.48)
    }

    PathTrack {
        targetname: "ridepath8"
        target: "ridepath9"
        position: Qt.vector3d(-23.12, -33.8, -23.72)
    }

    PathTrack {
        targetname: "ridepath9"
        target: "ridepath10"
        position: Qt.vector3d(-21.08, -33.8, -26.36)
    }

    PathTrack {
        targetname: "ridepath10"
        target: "ridepath11"
        position: Qt.vector3d(-17.52, -33.8, -29.06)
    }

    PathTrack {
        targetname: "ridepath11"
        target: "ridepath12"
        position: Qt.vector3d(-14.72, -33.8, -31.06)
    }

    PathTrack {
        targetname: "ridepath12"
        target: "ridepath13"
        position: Qt.vector3d(-11.12, -33.8, -32.59)
    }

    PathTrack {
        targetname: "ridepath13"
        target: "ridepath14"
        position: Qt.vector3d(-7.68, -33.8, -33.96)
    }

    PathTrack {
        targetname: "ridepath14"
        target: "ridepath15"
        position: Qt.vector3d(-3.04, -33.8, -34.53)
    }

    PathTrack {
        targetname: "ridepath15"
        target: "ridepath16"
        position: Qt.vector3d(-0.08, -33.8, -34.83)
    }

    PathTrack {
        targetname: "ridepath16"
        target: "ridepath17"
        position: Qt.vector3d(3.86, -33.8, -34.27)
    }

    PathTrack {
        targetname: "ridepath17"
        target: "ridepath18"
        position: Qt.vector3d(7.36, -33.8, -33.79)
    }

    PathTrack {
        targetname: "ridepath18"
        target: "ridepath19"
        position: Qt.vector3d(11.24, -33.8, -32.19)
    }

    PathTrack {
        targetname: "ridepath19"
        target: "ridepath20"
        position: Qt.vector3d(14.62, -33.8, -30.83)
    }

    PathTrack {
        targetname: "ridepath20"
        target: "ridepath21"
        position: Qt.vector3d(17.66, -33.8, -28.58)
        speed: 4.5
        spawnflags: 8
    }

    PathTrack {
        targetname: "ridepath21"
        target: "ridepath22"
        position: Qt.vector3d(20.76, -33.8, -26.24)
        speed: 5
    }

    PathTrack {
        targetname: "ridepath22"
        target: "ridepath23"
        position: Qt.vector3d(23.39, -33.8, -22.85)
    }

    PathTrack {
        targetname: "ridepath23"
        target: "ridepath24"
        position: Qt.vector3d(25.12, -33.8, -20.67)
        message: "gatesmash"
        speed: 5.5
    }

    PathTrack {
        targetname: "ridepath25"
        target: "ridepath26"
        position: Qt.vector3d(28.41, -33.8, -13.07)
        message: "horse2"
    }

    PathTrack {
        targetname: "ridepath26"
        target: "ridepath27"
        position: Qt.vector3d(28.7, -33.8, -10.73)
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

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_12
        targetname: "gatesmash"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(24.26, -33.52, -21.3)
        maxs: Qt.vector3d(27.09, -33.36, -19.67)
    }

    AmbientGeneric {
        targetname: "gatesmash"
        position: Qt.vector3d(24.28, -33.94, -19.64)
        message: "ambience/warn3.wav"
        looped: true
        health: 4
        spawnflags: 24
    }

    EnvSound {
        position: Qt.vector3d(28.18, -31.44, -9.44)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(30, -31.44, -9.44)
        radius: 2.56
        roomtype: 18
    }

    Breakable {
        body: map.model_13
        targetname: "horse1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 1
        mins: Qt.vector3d(26.56, -34.08, -15.94)
        maxs: Qt.vector3d(27.32, -33.5, -15.68)
    }

    Breakable {
        body: map.model_14
        targetname: "horse2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 1
        mins: Qt.vector3d(28.96, -34.08, -12)
        maxs: Qt.vector3d(29.72, -33.5, -11.74)
    }

    PathTrack {
        targetname: "ridepath27"
        target: "ridepath28"
        position: Qt.vector3d(29.21, -33.8, -7.59)
        message: "stopbars"
    }

    Player {
        id: player
        position: Qt.vector3d(-29.6, -5.76, 25.76)
        eulerRotation: Qt.vector3d(0, -92, 0)
    }

    PathTrack {
        targetname: "ridepath1"
        target: "ridepath2"
        position: Qt.vector3d(-29.76, -33.8, 9.64)
        message: "houndmm"
        speed: -4
    }

    Ladder {
        brush: map.model_15
        mins: Qt.vector3d(-31.96, -34.08, 15.74)
        maxs: Qt.vector3d(-31.94, -33.12, 16.06)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_18
        targetname: "stopbars"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(29.94, -33.74, -6.09)
        maxs: Qt.vector3d(30.26, -33.44, -5.92)
    }

    PushTrigger {
        brush: map.model_19
        targetname: "stopbars"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 8
        spawnflags: 3
        mins: Qt.vector3d(28.12, -34.04, -9.5)
        maxs: Qt.vector3d(30.6, -31.88, -5.64)
    }

    PushTrigger {
        brush: map.model_20
        targetname: "stopbars"
        movedir: Qt.vector3d(0.1045, 0, 0.9945)
        speed: 8
        spawnflags: 3
        mins: Qt.vector3d(28.12, -32.68, -9.5)
        maxs: Qt.vector3d(30.6, -31.88, -5.64)
    }

    Breakable {
        body: map.model_21
        targetname: "stopbars"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(29.3, -33.74, -6.09)
        maxs: Qt.vector3d(29.62, -33.44, -5.92)
    }

    Door {
        body: map.model_22
        targetname: "liftdoors1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: -1
        movesnd: 3
        stopsnd: 8
        spawnflags: 32
        mins: Qt.vector3d(-32.08, -9.76, 12.56)
        maxs: Qt.vector3d(-28.88, -9.6, 14.4)
    }

    Door {
        body: map.model_23
        targetname: "liftdoors1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        wait: -1
        movesnd: 3
        stopsnd: 8
        spawnflags: 32
        mins: Qt.vector3d(-32.08, -9.76, 14.4)
        maxs: Qt.vector3d(-28.88, -9.6, 16.24)
    }

    Door {
        body: map.model_24
        targetname: "liftdoors2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0
        wait: -1
        stopsnd: 3
        spawnflags: 32
        mins: Qt.vector3d(-32.4, -9.92, 12.56)
        maxs: Qt.vector3d(-30.56, -9.76, 16.24)
    }

    Door {
        body: map.model_25
        targetname: "liftdoors2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0
        wait: -1
        spawnflags: 32
        mins: Qt.vector3d(-30.56, -9.92, 12.56)
        maxs: Qt.vector3d(-28.72, -9.76, 16.24)
    }

    Glow {
        position: Qt.vector3d(-27.54, -3.38, 6.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    EnvSound {
        position: Qt.vector3d(-28.22, -32.64, 10.76)
        radius: 1.28
        roomtype: 18
    }

    AmbientGeneric {
        position: Qt.vector3d(-30.53, -14.44, 14.39)
        message: "ambience/industrial1.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-30.53, -24.12, 14.44)
        message: "ambience/industrial1.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    Glow {
        position: Qt.vector3d(-28.55, -33.25, -1.16)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#beffff"
    }

    Glow {
        position: Qt.vector3d(-28.55, -33.25, 2.68)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#beffff"
    }

    Glow {
        position: Qt.vector3d(-28.55, -33.25, 6.52)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#beffff"
    }

    Glow {
        position: Qt.vector3d(-28.55, -33.25, 10.36)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#beffff"
    }

    Glow {
        position: Qt.vector3d(-28.54, -33.25, -5)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#beffff"
    }

    ScriptedSequence {
        targetname: "hound2c"
        position: Qt.vector3d(-29.54, -34.08, -3.73)
        entity: "runhoundc"
        moveTo: 2
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "hound2b"
        position: Qt.vector3d(-30.71, -34.08, 1.25)
        entity: "runhoundb"
        moveTo: 2
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "hound2d"
        position: Qt.vector3d(-31.87, -34.08, -4.27)
        entity: "runhoundd"
        moveTo: 2
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "hound2a"
        position: Qt.vector3d(-31.67, -34.08, -0.11)
        entity: "runhounda"
        moveTo: 2
        radius: 5.12
        angle: 180
    }

    MultiManager {
        targetname: "hound1_away3"
        position: Qt.vector3d(-27.86, -32.74, 9.67)
        targets: [{ name: "hound1d", delay: 0 }, { name: "hound1c", delay: 0 }, { name: "hound1b", delay: 0 }, { name: "hound1a", delay: 0 }, { name: "hound1", delay: 1.5 }]
    }

    Glow {
        position: Qt.vector3d(-27.03, -30.3, -9.07)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-21.7, -30.3, -21.81)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-9.75, -30.3, -30.68)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(3.63, -30.3, -32.12)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(16.17, -30.3, -26.84)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(24.63, -30.3, -15.95)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(26.62, -30.3, -8.67)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    EnvSound {
        position: Qt.vector3d(30.48, -31.44, -5.36)
        radius: 2.56
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(28.66, -31.44, -5.36)
        radius: 2.56
        roomtype: 10
    }

    Breakable {
        body: map.model_27
        targetname: "break1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(29.49, -34.72, 5.65)
        maxs: Qt.vector3d(30.41, -33.44, 6.61)
    }

    Breakable {
        body: map.model_28
        targetname: "break1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(29.45, -34.72, 5.65)
        maxs: Qt.vector3d(30.07, -33.44, 5.69)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(29.45, -34.72, 5.69)
        maxs: Qt.vector3d(30.23, -33.44, 6.61)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(29.49, -34.72, 5.69)
        maxs: Qt.vector3d(30.37, -34.68, 6.57)
    }

    Breakable {
        body: map.model_31
        targetname: "break2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(30.17, -34.72, 6.79)
        maxs: Qt.vector3d(30.95, -33.44, 7.75)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(29.99, -34.72, 6.79)
        maxs: Qt.vector3d(30.61, -33.44, 6.83)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(29.99, -34.72, 6.83)
        maxs: Qt.vector3d(30.03, -33.44, 7.75)
    }

    Breakable {
        body: map.model_34
        targetname: "break2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(30.03, -34.72, 6.83)
        maxs: Qt.vector3d(30.91, -33.44, 7.75)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(30.03, -34.72, 6.83)
        maxs: Qt.vector3d(30.91, -34.68, 7.71)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(31.4, -34.72, 6)
        maxs: Qt.vector3d(31.44, -33.44, 6.64)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(31.4, -34.72, 5.72)
        maxs: Qt.vector3d(31.44, -33.59, 6.28)
    }

    Breakable {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(30.48, -34.72, 5.48)
        maxs: Qt.vector3d(31.44, -33.85, 5.75)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(30.52, -34.72, 5.72)
        maxs: Qt.vector3d(31.4, -34.68, 6.6)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(30.52, -34.72, 6.6)
        maxs: Qt.vector3d(31.4, -33.44, 6.64)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(30.48, -34.72, 6.5)
        maxs: Qt.vector3d(30.52, -34.49, 6.64)
    }

    OnceTrigger {
        body: map.model_42
        target: "break1"
    }

    OnceTrigger {
        body: map.model_43
        target: "break2"
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Glow {
        position: Qt.vector3d(26.68, -30.3, -4.51)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(25.92, -29.12, 15.92)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    AmbientGeneric {
        position: Qt.vector3d(27.72, -30.38, 16.38)
        message: "ambience/wind1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(27.78, -30.38, 11.1)
        message: "ambience/wind1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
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
        rendermode: 4
        renderamt: 255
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

    Ladder {
        brush: map.model_51
        mins: Qt.vector3d(29.11, -33.53, 16.45)
        maxs: Qt.vector3d(29.14, -31.34, 16.77)
    }

    Breakable {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(27.81, -34.72, 8.34)
        maxs: Qt.vector3d(28.69, -33.98, 9.22)
    }

    Breakable {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(28.21, -34.72, 7.32)
        maxs: Qt.vector3d(29.09, -34.22, 8.2)
    }

    Breakable {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(31.6, -34.72, 9.64)
        maxs: Qt.vector3d(32.48, -34.22, 10.52)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(31.6, -34.72, 11.68)
        maxs: Qt.vector3d(32.48, -33.98, 12.56)
    }

    ChangeLevelTrigger {
        body: map.model_56
        nextMap: "c1a4k"
        landmark: "c1a4toc1a4k"
    }

    InfoLandmark {
        targetname: "c1a4toc1a4k"
        position: Qt.vector3d(23.71, -32.12, 1.36)
    }

    TrackTrain {
        body: map.model_57
        targetname: "twain"
        target: "ridepath1"
        position: Qt.vector3d(8.48, 5.04, -32.61)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        height: 0.4
        wheels: 0.5
        dmg: 1500
        sounds: 6
        volume: 8
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_58
        nextMap: "c1a3"
        landmark: "c1a3toc1a4"
    }

    InfoLandmark {
        targetname: "c1a3toc1a4"
        position: Qt.vector3d(-30.24, -5.34, 25.74)
    }

    EnvSound {
        position: Qt.vector3d(-29.96, -5.64, 18.74)
        radius: 1.28
        roomtype: 1
    }

    Glow {
        position: Qt.vector3d(-29.06, -4.4, 24.88)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-27.46, -4.4, 24.88)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-27.46, -4.4, 26.56)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-31.56, -4.4, 26.52)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-31.56, -4.4, 24.84)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-33.16, -4.4, 24.84)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Breakable {
        body: map.model_59
        target: "top_box3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-31.24, -6.23, 22.29)
        maxs: Qt.vector3d(-30.6, -5.59, 22.93)
    }

    Breakable {
        body: map.model_60
        targetname: "top_box3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-31.24, -5.59, 22.29)
        maxs: Qt.vector3d(-30.6, -4.95, 22.93)
    }

    Breakable {
        body: map.model_61
        targetname: "top_box2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-31.24, -5.59, 21.21)
        maxs: Qt.vector3d(-30.6, -4.95, 21.85)
    }

    Breakable {
        body: map.model_62
        target: "top_box2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-31.24, -6.23, 21.21)
        maxs: Qt.vector3d(-30.6, -5.59, 21.85)
    }

    Breakable {
        body: map.model_63
        targetname: "top_box1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-30, -5.59, 22.25)
        maxs: Qt.vector3d(-29.36, -4.95, 22.89)
    }

    Breakable {
        body: map.model_64
        target: "top_box1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-30, -6.23, 22.25)
        maxs: Qt.vector3d(-29.36, -5.59, 22.89)
    }

    Pushable {
        body: map.model_65
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_66
        target: "top_box4"
        globalname: "c1a4_breakable_8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-28.92, -6.23, 23.41)
        maxs: Qt.vector3d(-28.28, -5.59, 24.05)
    }

    Breakable {
        body: map.model_67
        targetname: "top_box4"
        globalname: "c1a4_breakable_9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-28.92, -5.59, 23.41)
        maxs: Qt.vector3d(-28.28, -4.95, 24.05)
    }

    Breakable {
        body: map.model_68
        target: "top_box5"
        globalname: "c1a4_breakable_10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-28.15, -6.23, 23.15)
        maxs: Qt.vector3d(-27.51, -5.59, 23.79)
    }

    Breakable {
        body: map.model_69
        targetname: "top_box5"
        globalname: "c1a4_breakable_11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-28.15, -5.59, 23.15)
        maxs: Qt.vector3d(-27.51, -4.95, 23.79)
    }

    Breakable {
        body: map.model_70
        globalname: "c1a4_breakable_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-29.14, -6.18, 24.36)
        maxs: Qt.vector3d(-27.38, -6.07, 24.4)
    }

    Breakable {
        body: map.model_71
        globalname: "c1a4_breakable_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-29.14, -5.95, 24.24)
        maxs: Qt.vector3d(-27.38, -5.84, 24.28)
    }

    Breakable {
        body: map.model_72
        globalname: "c1a4_breakable_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-29.14, -5.99, 24.36)
        maxs: Qt.vector3d(-27.38, -5.43, 24.4)
    }

    Breakable {
        body: map.model_73
        globalname: "c1a4_breakable_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-29.14, -5.62, 24.24)
        maxs: Qt.vector3d(-27.38, -4.81, 24.28)
    }

    Breakable {
        body: map.model_74
        globalname: "c1a4_breakable_12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-29.14, -5.62, 24.36)
        maxs: Qt.vector3d(-27.38, -4.81, 24.4)
    }

    Breakable {
        body: map.model_75
        globalname: "c1a4_breakable_7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-29.14, -5.13, 24.36)
        maxs: Qt.vector3d(-27.38, -4.32, 24.4)
    }

    Breakable {
        body: map.model_76
        target: "danger_explosionmm1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(-25.5, -5.52, 11.41)
        maxs: Qt.vector3d(-25.2, -5.08, 11.71)
    }

    Breakable {
        body: map.model_77
        globalname: "c1a4_breakable_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 1
        mins: Qt.vector3d(-28.96, -6.22, 24.43)
        maxs: Qt.vector3d(-28.2, -5.64, 24.69)
    }

    Breakable {
        body: map.model_78
        globalname: "c1a4_breakable_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 1
        mins: Qt.vector3d(-28.13, -6.22, 24.42)
        maxs: Qt.vector3d(-27.37, -5.64, 24.68)
    }

    Headcrab {
        position: Qt.vector3d(-30.75, -4.8, 22.46)
        eulerRotation: Qt.vector3d(0, -80, 0)
    }

    Headcrab {
        position: Qt.vector3d(-30.77, -4.8, 21.39)
        eulerRotation: Qt.vector3d(0, -114, 0)
    }

    Bullsquid {
        position: Qt.vector3d(-29.84, -7.02, 6.07)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    MultiManager {
        targetname: "lift_mm"
        position: Qt.vector3d(-31.22, -9.32, 13.52)
        targets: [{ name: "entry_lift", delay: 0 }, { name: "liftdoors2", delay: 6.5 }, { name: "lift_warn_lights", delay: 0 }, { name: "lift_warn_sound", delay: 0 }, { name: "liftdoors1", delay: 5 }]
    }

    AmbientGeneric {
        targetname: "lift_warn_sound"
        position: Qt.vector3d(-31.94, -8.72, 14.4)
        message: "ambience/bigwarning.wav"
        looped: true
        health: 8
        preset: 15
        spawnflags: 56
    }

    Light {
        targetname: "lift_warn_lights"
        position: Qt.vector3d(-31.8, -9.3, 15.54)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "lift_warn_lights"
        position: Qt.vector3d(-29.14, -9.3, 15.58)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "lift_warn_lights"
        position: Qt.vector3d(-29.14, -9.3, 13.2)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "lift_warn_lights"
        position: Qt.vector3d(-31.85, -9.3, 13.23)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingButton {
        body: map.model_80
        target: "lift_mm"
        position: Qt.vector3d(-27.98, -5.26, 12.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 45
        wait: 0
        sounds: 24
        spawnflags: 160
        mins: Qt.vector3d(-0.01, -0.02, -0.02)
        maxs: Qt.vector3d(0.01, 0.14, 0.04)
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(-28.17, -4.12, 13.16)
        eulerRotation: Qt.vector3d(0, 164, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-28.31, -4.82, 13.16)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 1
        preset: 13
        spawnflags: 2
    }

    Wall {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(-26.64, -5.2, 14.99)
        maxs: Qt.vector3d(-26.42, -5.04, 15.21)
    }

    Breakable {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(-26.38, -5.44, 14.97)
        maxs: Qt.vector3d(-26.1, -5.28, 15.25)
    }

    MultiManager {
        targetname: "burst_door_mm"
        position: Qt.vector3d(-26.9, -5.03, 13.29)
        targets: [{ name: "burst_door_script2", delay: 0 }, { name: "burst_door2", delay: 1.5 }, { name: "burst_door1", delay: 1 }, { name: "burst_door_script1", delay: 0 }]
    }

    Breakable {
        body: map.model_85
        targetname: "burst_door2"
        target: "burst_door2_hinge_on"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-27.23, -5.52, 12.32)
        maxs: Qt.vector3d(-27.15, -4.44, 12.96)
    }

    Pendulum {
        body: map.model_86
        targetname: "burst_door2_hinge"
        position: Qt.vector3d(-27.22, -4.98, 12.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 30
        speed: 10
        spawnflags: 9
        rendermode: 2
        renderamt: 0
    }

    ScriptedSequence {
        targetname: "burst_door_script2"
        position: Qt.vector3d(-26.77, -5.52, 12.55)
        entity: "burst_door_zombie2"
        play: "attack1"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 90
    }

    Zombie {
        targetname: "burst_door_zombie2"
        position: Qt.vector3d(-26.32, -5.5, 12.58)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    OnceTrigger {
        body: map.model_87
        target: "burst_door_mm"
    }

    Render {
        targetname: "burst_door2_hinge_on"
        target: "burst_door2_hinge"
        position: Qt.vector3d(-27.43, -5.36, 12.79)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AmbientGeneric {
        position: Qt.vector3d(-30.39, -3.82, 15.22)
        message: "ambience/wind1.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_89
        targetname: "entry_lift"
        target: "lift_ms"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 2
        lip: 24.75
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-31.78, -9.33, 13.18)
        maxs: Qt.vector3d(-28.88, -8.61, 15.62)
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_91
        target: "lift_mm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 3
        sounds: 9
        lockedSound: 10
        master: "lift_ms"
        spawnflags: 1
        mins: Qt.vector3d(-28.91, -8.44, 14.36)
        maxs: Qt.vector3d(-28.88, -8.32, 14.44)
    }

    MultiSource {
        targetname: "lift_ms"
        position: Qt.vector3d(-29.49, -8.37, 14.38)
    }

    MultiManager {
        targetname: "lift_mm2"
        position: Qt.vector3d(-31.1, -9.32, 13.98)
        targets: [{ name: "entry_lift", delay: 0 }, { name: "liftdoors2", delay: 3.5 }, { name: "lift_warn_sound", delay: 4 }, { name: "liftdoors1", delay: 2 }]
    }

    Glow {
        position: Qt.vector3d(-31.21, -33.25, 16.18)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#beffff"
    }

    Glow {
        position: Qt.vector3d(-32.82, -30.76, 14.41)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    PathTrack {
        targetname: "ridepath28"
        position: Qt.vector3d(29.28, -33.8, -6.72)
    }

    PathTrack {
        targetname: "ridepath24"
        target: "ridepath25"
        position: Qt.vector3d(26.89, -33.8, -16.79)
        message: "horse1"
        speed: 6
    }

    Bullsquid {
        position: Qt.vector3d(30.72, -33.76, 15.68)
        eulerRotation: Qt.vector3d(0, 11, 0)
    }

    Headcrab {
        position: Qt.vector3d(-28, -4.8, 18.08)
        eulerRotation: Qt.vector3d(0, 94, 0)
    }

    Ladder {
        brush: map.model_92
        mins: Qt.vector3d(-31.88, -9.6, 14.32)
        maxs: Qt.vector3d(-31.86, -8.88, 14.64)
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Explosion {
        targetname: "danger_explosion_boom2b"
        position: Qt.vector3d(-26.84, -5.17, 13.24)
        magnitude: 100
    }

    MultiManager {
        targetname: "danger_explosionmm2"
        position: Qt.vector3d(-26.54, -5.08, 13.45)
        targets: [{ name: "kill_explosion_death", delay: 0.5 }, { name: "explosion_death", delay: 0 }, { name: "danger_explosion_boom2b", delay: 0 }, { name: "danger_explosion2b", delay: 0 }]
    }

    Breakable {
        body: map.model_94
        targetname: "danger_explosion_boom3b"
        target: "danger_explosionmm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(-27.06, -5.61, 13.3)
        maxs: Qt.vector3d(-26.78, -4.79, 13.62)
    }

    Breakable {
        body: map.model_95
        targetname: "danger_explosion2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-27.07, -5.49, 13.15)
        maxs: Qt.vector3d(-26.71, -5.41, 13.79)
    }

    Shake {
        targetname: "danger_explosion2b"
        position: Qt.vector3d(-26.31, -5.3, 13.46)
        amplitude: 8
        frequency: 40
        duration: 1
        radius: 20
    }

    Explosion {
        targetname: "danger_explosion_boom2b"
        position: Qt.vector3d(-26.48, -4.48, 13.34)
        magnitude: 200
    }

    Breakable {
        body: map.model_96
        targetname: "danger_explosion2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-26.71, -5.13, 13.27)
        maxs: Qt.vector3d(-26.67, -5.05, 13.67)
    }

    MultiManager {
        targetname: "danger_explosionmm1"
        position: Qt.vector3d(-25.81, -5.08, 11.53)
        targets: [{ name: "danger_explosion_boom1b", delay: 0 }, { name: "danger_explosion1b", delay: 0 }]
    }

    Shake {
        targetname: "danger_explosion1b"
        position: Qt.vector3d(-26.02, -5.3, 11.52)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 20
    }

    Explosion {
        targetname: "danger_explosion_boom1b"
        position: Qt.vector3d(-25.91, -4.35, 11.86)
        magnitude: 200
    }

    Explosion {
        targetname: "danger_explosion_boom1b"
        position: Qt.vector3d(-25.53, -5.17, 11.44)
        magnitude: 100
    }

    CrowbarItem {
        position: Qt.vector3d(-25.39, -5.16, 14.43)
        eulerRotation: Qt.vector3d(0, 48, 0)
    }

    Healthkit {
        position: Qt.vector3d(-25.93, -5.19, 15.11)
    }

    Breakable {
        body: map.model_97
        target: "danger_explosion_boom3b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-27.05, -5.52, 13.9)
        maxs: Qt.vector3d(-26.35, -4.88, 14.76)
    }

    Explosion {
        targetname: "danger_explosion_boom2b"
        position: Qt.vector3d(-25.93, -4.48, 13.9)
        magnitude: 200
    }

    Explosion {
        targetname: "danger_explosion_boom2b"
        position: Qt.vector3d(-25.85, -4.48, 12.79)
        magnitude: 200
    }

    HurtTrigger {
        body: map.model_98
        targetname: "danger_explosionmm2"
        dmg: 20000
        spawnflags: 2
    }

    Breakable {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1000
        material: 2
        mins: Qt.vector3d(-25.41, -5.52, 13.33)
        maxs: Qt.vector3d(-25.15, -4.72, 13.81)
    }

    Breakable {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1000
        material: 2
        mins: Qt.vector3d(-25.59, -5.52, 13.93)
        maxs: Qt.vector3d(-25.15, -5.05, 14.79)
    }

    Shooter {
        targetname: "burst_door2"
        position: Qt.vector3d(-27.28, -4.54, 12.48)
        movedir: Qt.vector3d(-0.9703, 0, -0.2419)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "burst_door2"
        position: Qt.vector3d(-27.28, -5.32, 12.8)
        movedir: Qt.vector3d(-0.6561, 0, 0.7547)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "burst_door2"
        position: Qt.vector3d(-27.26, -4.92, 12.67)
        movedir: Qt.vector3d(-0.9986, 0, -0.0523)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    ScriptedSequence {
        targetname: "hound1_away1"
        target: "hound1_away2"
        position: Qt.vector3d(-27.95, -33.11, 7.46)
        entity: "runhound_away"
        moveTo: 2
        radius: 5.12
        angle: 199
        spawnflags: 64
    }

    Houndeye {
        targetname: "runhound_away"
        position: Qt.vector3d(-27.95, -33.11, 7.46)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    ScriptedSequence {
        targetname: "hound1_away2"
        target: "hound1_away3"
        position: Qt.vector3d(-2.66, -33.11, -32.7)
        entity: "runhound_away"
        moveTo: 2
        radius: 5.12
        angle: 199
    }

    ScriptedSequence {
        targetname: "hound1_away3"
        position: Qt.vector3d(-27.56, -33.11, -8.4)
        entity: "runhound_away"
        moveTo: 2
        radius: 5.12
        angle: 199
    }

    OnceTrigger {
        body: map.model_101
        target: "hound1_away1"
        delay: 2
    }

    ScriptedSequence {
        targetname: "hound1b"
        target: "hound2b"
        position: Qt.vector3d(7, -34.08, -35.29)
        entity: "runhoundb"
        moveTo: 2
        radius: 5.12
        angle: 90
    }

    Houndeye {
        targetname: "runhoundb"
        position: Qt.vector3d(7.36, -34.08, -35.3)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    ScriptedSequence {
        targetname: "hound1c"
        target: "hound2c"
        position: Qt.vector3d(4.52, -34.08, -34.69)
        entity: "runhoundc"
        moveTo: 2
        radius: 5.12
        angle: 90
    }

    Houndeye {
        targetname: "runhoundc"
        position: Qt.vector3d(4.88, -34.08, -34.7)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    ScriptedSequence {
        targetname: "hound1d"
        target: "hound2d"
        position: Qt.vector3d(1.28, -34.08, -35.17)
        entity: "runhoundd"
        moveTo: 2
        radius: 5.12
        angle: 90
    }

    Houndeye {
        targetname: "runhoundd"
        position: Qt.vector3d(1.64, -34.08, -35.18)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    ScriptedSequence {
        targetname: "hound1a"
        target: "hound2a"
        position: Qt.vector3d(-2.8, -34.08, -36.13)
        entity: "runhounda"
        idle: "idle1"
        moveTo: 2
        radius: 5.12
        angle: 90
    }

    Houndeye {
        targetname: "runhounda"
        position: Qt.vector3d(-2.44, -34.08, -36.14)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    RelayTrigger {
        targetname: "kill_explosion_death"
        position: Qt.vector3d(-25.92, -5.28, 13.44)
        triggerstate: 1
        killtarget: "danger_explosionmm2"
    }

    RelayTrigger {
        targetname: "kill_explosion_death"
        position: Qt.vector3d(-25.92, -5.28, 13.26)
        triggerstate: 1
        killtarget: "fade_trigger"
    }

    MultiSource {
        targetname: "explosion_death"
        position: Qt.vector3d(-25.65, -4.88, 13.33)
    }

    Explosion {
        targetname: "danger_explosion_boom3b"
        position: Qt.vector3d(-26.6, -4.48, 13.81)
        magnitude: 200
    }

    Ladder {
        brush: map.model_102
        mins: Qt.vector3d(-32.95, -8.88, 16.96)
        maxs: Qt.vector3d(-32.93, -5.76, 17.28)
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Healthkit {
        position: Qt.vector3d(-32.76, -32.89, 15.36)
    }

    Healthkit {
        position: Qt.vector3d(-32.6, -32.89, 15.92)
    }

    Healthkit {
        position: Qt.vector3d(29.94, -34.64, 6.1)
    }

    Healthkit {
        position: Qt.vector3d(30.47, -34.64, 7.2)
    }

    Bullsquid {
        position: Qt.vector3d(-15.04, -33.49, -33.42)
        eulerRotation: Qt.vector3d(0, 152, 0)
    }

    Headcrab {
        position: Qt.vector3d(-1.8, -32.74, -32.78)
        eulerRotation: Qt.vector3d(0, 71, 0)
    }

    Headcrab {
        position: Qt.vector3d(-0.92, -32.74, -33.24)
        eulerRotation: Qt.vector3d(0, 71, 0)
    }

    Headcrab {
        position: Qt.vector3d(22, -32.74, -21.32)
        eulerRotation: Qt.vector3d(0, 12, 0)
    }

    Trigger {
        body: map.model_104
    }

    HandgrenadeItem {
        position: Qt.vector3d(-25.44, -5.16, 14.08)
        eulerRotation: Qt.vector3d(0, 48, 0)
    }

    Bullsquid {
        position: Qt.vector3d(-2.08, -33.49, -37.28)
        eulerRotation: Qt.vector3d(0, 152, 0)
    }

    Breakable {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(28.87, -34.72, 8.32)
        maxs: Qt.vector3d(29.75, -33.74, 9.2)
    }

    RelayTrigger {
        targetname: "stopbars"
        target: "kill_stopbars_push"
        position: Qt.vector3d(28.65, -33.79, -7.6)
        delay: 0.3
    }

    RelayTrigger {
        targetname: "kill_stopbars_push"
        position: Qt.vector3d(28.65, -33.79, -7.9)
        killtarget: "stopbars"
    }

    MonsterMaker {
        targetname: "spawn_squid"
        position: Qt.vector3d(29.66, -33.36, -7.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_bullchicken"
        monsterComponent: Bullsquid {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    OnceTrigger {
        body: map.model_106
        target: "spawn_squid"
    }

    Wall {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HurtTrigger {
        body: map.model_109
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(24.24, -34.47, 13.92)
        maxs: Qt.vector3d(28.32, -34.31, 18.52)
    }

    HurtTrigger {
        body: map.model_110
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(28.32, -34.47, 13.92)
        maxs: Qt.vector3d(32.5, -34.31, 18.52)
    }

    HurtTrigger {
        body: map.model_111
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(28.32, -34.47, 9.6)
        maxs: Qt.vector3d(32.5, -34.31, 13.92)
    }

    HurtTrigger {
        body: map.model_112
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(24.24, -34.47, 9.6)
        maxs: Qt.vector3d(28.32, -34.31, 13.92)
    }

    HurtTrigger {
        body: map.model_113
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(28.32, -34.47, 0.96)
        maxs: Qt.vector3d(32.5, -34.31, 9.6)
    }

    HurtTrigger {
        body: map.model_114
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(24.24, -34.47, 0.96)
        maxs: Qt.vector3d(28.32, -34.31, 9.6)
    }

    HurtTrigger {
        body: map.model_115
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(24.24, -34.47, -5.84)
        maxs: Qt.vector3d(28.32, -34.31, 0.96)
    }

    HurtTrigger {
        body: map.model_116
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(28.32, -34.47, -5.84)
        maxs: Qt.vector3d(32.5, -34.31, 0.96)
    }

    Breakable {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(27.33, -34.72, 7.32)
        maxs: Qt.vector3d(28.21, -34.34, 8.2)
    }

    Wall {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_119
    }

    Breakable {
        body: map.model_120
        targetname: "danger_explosion2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-27.07, -5.13, 13.15)
        maxs: Qt.vector3d(-26.71, -5.05, 13.79)
    }
}
