import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Surface Tension"
    skyname: "desert"
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a5f/maps/lightmap.png")
    }

    Assets.C2a5f_map {
        id: map
    }

    Assets.C2a5f_map_hull0 {
        id: hull
    }

    Assets.C2a5f_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5f/meshes/solid_0_hull0_mesh.mesh")
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_2
        mins: Qt.vector3d(4.08, -18.08, 2.88)
        maxs: Qt.vector3d(4.16, -14.24, 3.2)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 262
        mins: Qt.vector3d(0, -17.8, 4.88)
        maxs: Qt.vector3d(3.2, -17.6, 5.04)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-14, -11.92, 0.64)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 3
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-12.8, -14.52, -3.92)
        message: "/Ambience/industrial4.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    ShotgunItem {
        position: Qt.vector3d(-1.52, -17.44, 4.24)
        eulerRotation: Qt.vector3d(0, -1, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.56, -13.24, -0.64)
        message: "/Ambience/industrial4.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    HumanGrunt {
        netname: "first squad"
        position: Qt.vector3d(-1.48, -14.24, -0.84)
        eulerRotation: Qt.vector3d(0, 171, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-11.36, -16.56, -7.12)
        eulerRotation: Qt.vector3d(0, -5, 0)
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

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 35, 0)
    }

    InfoDecal {
        position: Qt.vector3d(15.56, -18.08, 3.43)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.34, -15.28, -0.76)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.28, -15.28, -6.82)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.3, -18.08, 0.36)
        source: "decals/_scorch1.png"
    }

    TripmineMine {
        position: Qt.vector3d(4.8, -17.92, 9.08)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    InfoDecal {
        targetname: "debris_locker"
        position: Qt.vector3d(-1.69, -15.36, 9.99)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.73, -15.36, 5.8)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.53, -18.24, 3.38)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.31, -18.08, 3.52)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.35, -18.24, 5.15)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.99, -17.53, 1)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.96, -17.14, -3.03)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.96, -16.56, -2.56)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.52, -16.26, 5.44)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.44, -15.55, 5.44)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.62, -16.16, 5.44)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.51, -16.99, 3.52)
        source: "decals/_ding10.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.56, -18.12, 2.96)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.19, -18, 2.56)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.89, -17.99, 3.76)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.44, -17.71, -5.27)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.28, -10.19, -6.06)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.27, -11.2, -11.84)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.24, -10.92, -9.7)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.24, -11.35, -10.95)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.43, -10.99, -7.04)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.44, -10.04, -6.49)
        source: "decals/_scorch2.png"
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 35, 0)
    }

    InfoLandmark {
        targetname: "c2a5e/f"
        position: Qt.vector3d(-26.88, -16.88, -5.92)
    }

    ChangeLevelTrigger {
        body: map.model_11
        nextMap: "c2a5e"
        landmark: "c2a5e/f"
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-8.85, -15.36, 5.46)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.86, -15.36, 8.3)
        source: "decals/_scorch3.png"
    }

    MultiManager {
        targetname: "loaderhit"
        position: Qt.vector3d(14.64, -17.73, 4.06)
        targets: [{ name: "loaderhit2", delay: 0 }, { name: "faller", delay: 0.3 }, { name: "boom", delay: 0.3 }, { name: "railing2b", delay: 0.3 }, { name: "catwalk2b", delay: 0.3 }, { name: "railing2a", delay: 0.3 }, { name: "railing2", delay: 0.3 }, { name: "catwalk2", delay: 0.3 }, { name: "catwalk2a", delay: 0.3 }]
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "loaderhit2"
        position: Qt.vector3d(14.38, -17.73, 4.06)
        targets: [{ name: "railing1", delay: 0.3 }, { name: "catwalk1", delay: 0.3 }, { name: "beam1", delay: 0.5 }, { name: "faller2", delay: 0.8 }, { name: "fallingbit3a", delay: 0.8 }, { name: "fallingbit3", delay: 0.3 }, { name: "fallingbit2", delay: 1.3 }, { name: "fallingbit1a", delay: 1.3 }, { name: "fallingbit1", delay: 0.3 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.88, -13.24, -8.24)
        message: "/Ambience/industrial4.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-10.36, -16.44, -11.22)
        eulerRotation: Qt.vector3d(0, -157, 0)
    }

    HealthCharger {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(3.96, -14.96, -10.48)
        maxs: Qt.vector3d(4.04, -14.48, -10.16)
    }

    LightSpot {
        targetname: "sentries"
        position: Qt.vector3d(-12.6, -13.72, -7.64)
        style: 32
    }

    Button {
        body: map.model_16
        target: "carlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 8
        spawnflags: 33
        mins: Qt.vector3d(-6.58, -15.02, 12.94)
        maxs: Qt.vector3d(-6.53, -14.94, 13.02)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_18
        target: "garage_grenades_mm"
        position: Qt.vector3d(-2.6, -14.88, 14.1)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 9
        stopsnd: 8
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RelayTrigger {
        targetname: "sentryrelay"
        target: "sentries"
        position: Qt.vector3d(-10.74, -15.11, -13.93)
        spawnflags: 1
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 35, 0)
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_26
        targetname: "light_shaft_9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_27
        targetname: "light_shaft_8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_28
        targetname: "light_shaft_7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_29
        targetname: "light_shaft_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_30
        targetname: "light_shaft_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_32
        targetname: "light_shaft_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_33
        targetname: "light_shaft_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_34
        targetname: "light_shaft_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_35
        targetname: "light_shaft_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Render {
        targetname: "light_shaft_env_1"
        target: "light_shaft_1"
        position: Qt.vector3d(-3.06, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_2"
        target: "light_shaft_2"
        position: Qt.vector3d(-3.38, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_3"
        target: "light_shaft_3"
        position: Qt.vector3d(-3.94, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_4"
        target: "light_shaft_4"
        position: Qt.vector3d(-4.64, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_5"
        target: "light_shaft_5"
        position: Qt.vector3d(-5.14, -12.51, 13.47)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_6"
        target: "light_shaft_6"
        position: Qt.vector3d(-5.5, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_7"
        target: "light_shaft_7"
        position: Qt.vector3d(-5.84, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_8"
        target: "light_shaft_8"
        position: Qt.vector3d(-6.18, -12.51, 13.49)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_9"
        target: "light_shaft_9"
        position: Qt.vector3d(-6.45, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_10"
        target: "light_shaft_10"
        position: Qt.vector3d(-6.8, -12.51, 13.47)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_11"
        target: "light_shaft_11"
        position: Qt.vector3d(-7.2, -12.51, 13.47)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "light_shaft_mm"
        position: Qt.vector3d(-9.1, -12.51, 13.46)
        targets: [{ name: "vent_burst_mm", delay: 2.5 }, { name: "light_shaft_env_15", delay: 2.6 }, { name: "light_shaft_env_14", delay: 2.5 }, { name: "light_shaft_env_13", delay: 2.4 }, { name: "light_shaft_env_12", delay: 2.3 }, { name: "light_shaft_env_11", delay: 2.2 }, { name: "light_shaft_env_10", delay: 2.1 }, { name: "light_shaft_env_9", delay: 2 }, { name: "light_shaft_env_8", delay: 1.9 }, { name: "light_shaft_env_7", delay: 1.8 }, { name: "light_shaft_env_6", delay: 1.7 }, { name: "light_shaft_env_5", delay: 1.6 }, { name: "light_shaft_env_4", delay: 1.5 }, { name: "light_shaft_env_3", delay: 0.8 }, { name: "light_shaft_env_2", delay: 0.5 }, { name: "light_shaft_env_1", delay: 0 }]
    }

    Illusionary {
        body: map.model_36
        targetname: "light_shaft_13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_37
        targetname: "light_shaft_12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Render {
        targetname: "light_shaft_env_12"
        target: "light_shaft_12"
        position: Qt.vector3d(-7.52, -12.51, 13.46)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_env_13"
        target: "light_shaft_13"
        position: Qt.vector3d(-7.7, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "light_shaft_env_1"
        position: Qt.vector3d(-3.03, -12.33, 13.75)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_2"
        position: Qt.vector3d(-3.38, -12.33, 13.75)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_3"
        position: Qt.vector3d(-3.99, -12.33, 13.75)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_4"
        position: Qt.vector3d(-4.66, -12.33, 13.72)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_5"
        position: Qt.vector3d(-5.15, -12.33, 13.72)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_6"
        position: Qt.vector3d(-5.55, -12.33, 13.72)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_7"
        position: Qt.vector3d(-5.83, -12.33, 13.73)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_8"
        position: Qt.vector3d(-6.17, -12.33, 13.74)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_9"
        position: Qt.vector3d(-6.45, -12.33, 13.72)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_10"
        position: Qt.vector3d(-6.84, -12.33, 13.73)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_11"
        position: Qt.vector3d(-7.29, -12.33, 13.73)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_12"
        position: Qt.vector3d(-7.47, -12.33, 13.75)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "light_shaft_env_13"
        position: Qt.vector3d(-7.65, -12.33, 13.74)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    Illusionary {
        body: map.model_38
        targetname: "light_shaft_11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_39
        targetname: "light_shaft_10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_40
        targetname: "light_shaft_env_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.12, -12.63, 13.88)
        maxs: Qt.vector3d(-2.96, -12.5, 13.97)
    }

    Breakable {
        body: map.model_41
        targetname: "light_shaft_env_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.47, -12.76, 13.88)
        maxs: Qt.vector3d(-3.31, -12.63, 13.97)
    }

    Breakable {
        body: map.model_42
        targetname: "light_shaft_env_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.09, -12.85, 14.02)
        maxs: Qt.vector3d(-3.93, -12.72, 14.11)
    }

    Breakable {
        body: map.model_43
        targetname: "light_shaft_env_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.76, -12.85, 13.99)
        maxs: Qt.vector3d(-4.6, -12.72, 14.08)
    }

    Breakable {
        body: map.model_44
        targetname: "light_shaft_env_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.21, -12.58, 13.88)
        maxs: Qt.vector3d(-5.05, -12.45, 13.97)
    }

    Breakable {
        body: map.model_45
        targetname: "light_shaft_env_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.58, -12.84, 13.88)
        maxs: Qt.vector3d(-5.42, -12.71, 13.97)
    }

    Breakable {
        body: map.model_46
        targetname: "light_shaft_env_7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.91, -12.84, 13.88)
        maxs: Qt.vector3d(-5.75, -12.71, 13.97)
    }

    Breakable {
        body: map.model_47
        targetname: "light_shaft_env_8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.26, -12.84, 13.88)
        maxs: Qt.vector3d(-6.1, -12.71, 13.97)
    }

    Breakable {
        body: map.model_48
        targetname: "light_shaft_env_9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.51, -12.71, 13.88)
        maxs: Qt.vector3d(-6.35, -12.58, 13.97)
    }

    Breakable {
        body: map.model_49
        targetname: "light_shaft_env_10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.9, -12.71, 13.88)
        maxs: Qt.vector3d(-6.74, -12.58, 13.97)
    }

    Breakable {
        body: map.model_50
        targetname: "light_shaft_env_11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.37, -12.53, 13.88)
        maxs: Qt.vector3d(-7.21, -12.4, 13.97)
    }

    Breakable {
        body: map.model_51
        targetname: "light_shaft_env_12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.7, -12.84, 14.11)
        maxs: Qt.vector3d(-7.54, -12.71, 14.2)
    }

    Breakable {
        body: map.model_52
        targetname: "light_shaft_env_13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.76, -12.84, 13.88)
        maxs: Qt.vector3d(-7.6, -12.71, 13.97)
    }

    Render {
        targetname: "light_shaft_env_14"
        target: "light_shaft_13"
        position: Qt.vector3d(-8.43, -12.51, 13.48)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "light_shaft_env_14"
        position: Qt.vector3d(-8.38, -12.33, 13.74)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    Breakable {
        body: map.model_53
        targetname: "light_shaft_env_14"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.66, -12.84, 14.12)
        maxs: Qt.vector3d(-8.5, -12.71, 14.21)
    }

    Breakable {
        body: map.model_54
        targetname: "light_shaft_env_15"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.72, -12.84, 13.89)
        maxs: Qt.vector3d(-8.56, -12.71, 13.98)
    }

    AmbientGeneric {
        targetname: "light_shaft_env_15"
        position: Qt.vector3d(-8.65, -12.33, 13.72)
        message: "hgrunt/gr_mgun1.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    Render {
        targetname: "light_shaft_env_15"
        target: "light_shaft_13"
        position: Qt.vector3d(-8.7, -12.51, 13.46)
        rendermode: 2
        renderamt: 64
        renderfx: 0
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "light_shaft_env_15"
        position: Qt.vector3d(-8.64, -12.8, 13.93)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_14"
        position: Qt.vector3d(-8.58, -12.8, 14.16)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_13"
        position: Qt.vector3d(-7.68, -12.8, 13.93)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_12"
        position: Qt.vector3d(-7.62, -12.8, 14.15)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_11"
        position: Qt.vector3d(-7.29, -12.46, 13.93)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_10"
        position: Qt.vector3d(-6.83, -12.64, 13.93)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_9"
        position: Qt.vector3d(-6.43, -12.64, 13.92)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_8"
        position: Qt.vector3d(-6.18, -12.82, 13.92)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_7"
        position: Qt.vector3d(-5.83, -12.82, 13.89)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_6"
        position: Qt.vector3d(-5.49, -12.82, 13.93)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_5"
        position: Qt.vector3d(-5.14, -12.51, 13.9)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_4"
        position: Qt.vector3d(-4.68, -12.82, 14.04)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_3"
        position: Qt.vector3d(-3.99, -12.82, 14.06)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_2"
        position: Qt.vector3d(-3.39, -12.7, 13.92)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Sprite {
        targetname: "light_shaft_env_1"
        position: Qt.vector3d(-3.05, -12.56, 13.91)
        source: "sprites/muzzleflash2.png"
        frameCount: 2
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#fcd127"
        spawnflags: 2
    }

    Breakable {
        body: map.model_55
        targetname: "vent_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-10.48, -12.88, 13.84)
        maxs: Qt.vector3d(-8.96, -12.84, 14.64)
    }

    WallToggle {
        body: map.model_56
        targetname: "vent_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-10.48, -12.88, 13.84)
        maxs: Qt.vector3d(-8.96, -12.84, 14.64)
    }

    MultiManager {
        targetname: "vent_burst_mm"
        position: Qt.vector3d(-9.66, -12.69, 13.46)
        targets: [{ name: "light_shaft_fade", delay: 2 }, { name: "vent_shards", delay: 0 }]
    }

    Breakable {
        body: map.model_57
        targetname: "light_shaft_vent"
        target: "light_shaft_voices_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-9.19, -12.7, 13.92)
        maxs: Qt.vector3d(-9.17, -12.44, 14.56)
    }

    HumanGrunt {
        targetname: "talking_vent_grunt"
        position: Qt.vector3d(-3.84, -15.32, 14.2)
        eulerRotation: Qt.vector3d(0, 119, 0)
        spawnflags: 1
    }

    HumanGrunt {
        targetname: "truck_grunt"
        position: Qt.vector3d(-4.82, -15.32, 11.58)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_58
        target: "truck_grunt_script"
    }

    ScriptedSequence {
        targetname: "truck_grunt_script"
        position: Qt.vector3d(-5.93, -15.36, 12.97)
        entity: "truck_grunt"
        play: "frontkick"
        moveTo: 2
        angle: 90
        spawnflags: 64
    }

    Breakable {
        body: map.model_59
        targetname: "grenade_toss_box"
        target: "block_door_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        explodemagnitude: 200
        mins: Qt.vector3d(-1.9, -15.59, 14.34)
        maxs: Qt.vector3d(-1.26, -14.95, 14.98)
    }

    PushTrigger {
        brush: map.model_60
        targetname: "blocked_door_push"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 20
        spawnflags: 3
        mins: Qt.vector3d(-3.98, -15.34, 13.7)
        maxs: Qt.vector3d(-1.34, -14.06, 15.06)
    }

    Shake {
        targetname: "blocked_door_shake"
        position: Qt.vector3d(-2.14, -14.5, 14.4)
        amplitude: 10
        frequency: 50
        duration: 3
        radius: 20
    }

    MultiManager {
        targetname: "block_door_mm"
        position: Qt.vector3d(-2.07, -15.26, 14.73)
        targets: [{ name: "locker_mm", delay: 5 }, { name: "kill_blocked_door_push", delay: 0.5 }, { name: "mortar_ms", delay: 0 }, { name: "debris_wall1", delay: 0.2 }, { name: "debris_door", delay: 0.2 }, { name: "blocked_door_exp4", delay: 0.9 }, { name: "blocked_door_exp3", delay: 0.6 }, { name: "blocked_door_exp2", delay: 0.3 }, { name: "blocked_door_exp1", delay: 0 }, { name: "blocked_door_shake", delay: 0 }, { name: "blocked_door_push", delay: 0 }]
    }

    Explosion {
        targetname: "blocked_door_exp2"
        position: Qt.vector3d(-2.38, -14.86, 14.63)
        magnitude: 200
        spawnflags: 1
    }

    Explosion {
        targetname: "blocked_door_exp3"
        position: Qt.vector3d(-2.35, -14.68, 14.34)
        magnitude: 200
        spawnflags: 1
    }

    Explosion {
        targetname: "blocked_door_exp1"
        position: Qt.vector3d(-2.4, -14.86, 14.09)
        magnitude: 200
        spawnflags: 1
    }

    Explosion {
        targetname: "blocked_door_exp4"
        position: Qt.vector3d(-2.3, -15.07, 14.4)
        magnitude: 200
    }

    RotatingDoor {
        body: map.model_61
        targetname: "debris_door"
        position: Qt.vector3d(-2.55, -13.99, 14.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 45
        speed: 200
        wait: -1
        dmg: 5000
        spawnflags: 80
    }

    Breakable {
        body: map.model_62
        targetname: "debris_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-2.56, -14.01, 13.76)
        maxs: Qt.vector3d(-0.04, -14, 15.04)
    }

    WallToggle {
        body: map.model_63
        targetname: "debris_wall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-2.56, -15.36, 13.68)
        maxs: Qt.vector3d(-1.11, -13.92, 13.76)
    }

    WallToggle {
        body: map.model_64
        targetname: "debris_wall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-2.56, -15.36, 15.04)
        maxs: Qt.vector3d(-0.04, -13.92, 15.12)
    }

    WallToggle {
        body: map.model_65
        targetname: "debris_wall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-2.56, -15.36, 13.68)
        maxs: Qt.vector3d(-0.04, -13.92, 15.12)
    }

    InfoDecal {
        targetname: "debris_wall1"
        position: Qt.vector3d(-0.65, -14.54, 15.04)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        targetname: "debris_wall1"
        position: Qt.vector3d(-2.28, -14.4, 13.76)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "debris_wall1"
        position: Qt.vector3d(-1.17, -14.26, 13.76)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "debris_wall1"
        position: Qt.vector3d(-2.4, -15.36, 14.62)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "debris_wall1"
        position: Qt.vector3d(-2.35, -15.36, 14.11)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "debris_wall1"
        position: Qt.vector3d(-1.84, -14.53, 15.04)
        source: "decals/_scorch3.png"
    }

    WallToggle {
        body: map.model_66
        targetname: "blocked_door_exp2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-1.89, -15.35, 13.8)
        maxs: Qt.vector3d(-0.72, -14.71, 14.29)
    }

    WallToggle {
        body: map.model_67
        targetname: "debris_locker"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-2.84, -14.32, 10.25)
        maxs: Qt.vector3d(-2.56, -12.78, 12.16)
    }

    Breakable {
        body: map.model_68
        targetname: "debris_locker"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-2.64, -14.32, 10.25)
        maxs: Qt.vector3d(-2.56, -12.78, 12.16)
    }

    PushTrigger {
        brush: map.model_69
        targetname: "debris_locker_push"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 20
        spawnflags: 3
        mins: Qt.vector3d(-4.88, -15.33, 10.7)
        maxs: Qt.vector3d(-2.86, -13.57, 12.9)
    }

    Shake {
        targetname: "debris_locker_shake"
        position: Qt.vector3d(-3.08, -13.4, 11.44)
        amplitude: 12
        frequency: 50
        duration: 2
        radius: 10
    }

    Explosion {
        targetname: "debris_locker_exp1"
        position: Qt.vector3d(-2.71, -14.03, 11.23)
        magnitude: 150
    }

    MultiManager {
        targetname: "locker_mm"
        position: Qt.vector3d(-3.29, -13.72, 11.23)
        targets: [{ name: "debris_locker", delay: 0 }, { name: "debris_locker_shake", delay: 0 }, { name: "debris_locker_push", delay: 0 }, { name: "debris_locker_exp2", delay: 0 }, { name: "debris_locker_exp1", delay: 0.4 }]
    }

    Explosion {
        targetname: "debris_locker_exp2"
        position: Qt.vector3d(-2.8, -13.55, 11.23)
        magnitude: 300
        spawnflags: 1
    }

    MultiSource {
        targetname: "mortar_ms"
        position: Qt.vector3d(-2.07, -15.25, 14.91)
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_71
        target: "spawn_fighters_1"
    }

    MonsterMaker {
        targetname: "spawn_fighters_1"
        position: Qt.vector3d(-3.44, -15.2, 7.78)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "spawn_fighters_1"
        position: Qt.vector3d(-12.68, -15.2, 8.18)
        eulerRotation: Qt.vector3d(0, -89, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Breakable {
        body: map.model_72
        target: "snark_spawner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        delay: 2
        spawnflags: 256
        mins: Qt.vector3d(-14.04, -15.32, 9.92)
        maxs: Qt.vector3d(-13.32, -14.76, 9.94)
    }

    MonsterMaker {
        targetname: "spawn_fighters_1"
        position: Qt.vector3d(-5.6, -15.2, 9.3)
        eulerRotation: Qt.vector3d(0, 34, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "spawn_fighters_1"
        position: Qt.vector3d(-13.44, -15.2, 9.18)
        eulerRotation: Qt.vector3d(0, -89, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_75
        targetname: "flame_boiler_door_1"
        position: Qt.vector3d(-5.2, -15.84, -7.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 9
        spawnflags: 48
    }

    OnceTrigger {
        body: map.model_76
        target: "flame_boiler_door_1"
    }

    Illusionary {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_81
        mins: Qt.vector3d(-1.6, -18.08, -0.11)
        maxs: Qt.vector3d(-1.28, -15.84, -0.08)
    }

    Illusionary {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 150
    }

    Sprite {
        position: Qt.vector3d(-3.56, -17.38, -2.47)
        source: "sprites/rjet1.png"
        frameCount: 5
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.56, -17.18, -2.48)
        message: "ambience/burning1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    RotatingDoor {
        body: map.model_84
        targetname: "boiler_door_2"
        position: Qt.vector3d(-3.52, -15.84, -0.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 9
        spawnflags: 18
        rendermode: 2
        renderamt: 0
    }

    Render {
        targetname: "boiler_door_2_on"
        target: "boiler_door_2"
        position: Qt.vector3d(-3.87, -15.83, -0.28)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    RelayTrigger {
        targetname: "boiler_door_2"
        target: "boiler_door_2_wheel"
        position: Qt.vector3d(-3.62, -15.83, -0.45)
        killtarget: "boiler_door_2_off"
    }

    RotatingDoor {
        body: map.model_85
        targetname: "boiler_door_2_off"
        target: "boiler_door_2_on"
        position: Qt.vector3d(-3.32, -15.84, -1.25)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 360
        speed: 150
        wait: -1
        movesnd: 9
        spawnflags: 408
    }

    RotatingDoor {
        body: map.model_86
        targetname: "boiler_door_2_off"
        position: Qt.vector3d(-3.52, -15.84, -0.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 10
    }

    RelayTrigger {
        targetname: "boiler_door_2_on"
        target: "boiler_door_2"
        position: Qt.vector3d(-3.61, -15.83, -0.2)
        killtarget: "boiler_door_2_off"
    }

    Ladder {
        brush: map.model_87
        mins: Qt.vector3d(-4.28, -16.1, -1.44)
        maxs: Qt.vector3d(-4.24, -15.18, -1.12)
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "barney_door2"
        target: "barney_door_open1"
        position: Qt.vector3d(-13.97, -16.64, -11.4)
        entity: "barney1"
        play: "intropush"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "barney_door1"
        target: "barney_door2"
        position: Qt.vector3d(-13.97, -16.64, -11.17)
        entity: "monster_barney"
        moveTo: 1
        radius: 2.5
        angle: 0
        spawnflags: 64
    }

    MultipleTrigger {
        body: map.model_91
        target: "barney_door1"
        wait: 4
    }

    Illusionary {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        targetname: "impaled_grunt"
        position: Qt.vector3d(-8.48, -13.44, -1.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        weapons: 3
        spawnflags: 18
    }

    ScriptedSequence {
        position: Qt.vector3d(-12.01, -11.35, -0.65)
        entity: "impaled_grunt"
        idle: "impaled"
        moveTo: 4
        radius: 5.12
        angle: 305
        spawnflags: 104
    }

    InfoDecal {
        position: Qt.vector3d(-12.01, -11.32, -0.58)
        source: "decals/_bigblood1.png"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_1"
        position: Qt.vector3d(-3, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_2"
        position: Qt.vector3d(-3.32, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_3"
        position: Qt.vector3d(-3.88, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_4"
        position: Qt.vector3d(-4.58, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_5"
        position: Qt.vector3d(-5.08, -12.51, 12.97)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_6"
        position: Qt.vector3d(-5.44, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_7"
        position: Qt.vector3d(-5.78, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_8"
        position: Qt.vector3d(-6.12, -12.51, 12.99)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_9"
        position: Qt.vector3d(-6.39, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_10"
        position: Qt.vector3d(-6.74, -12.51, 12.97)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_11"
        position: Qt.vector3d(-7.14, -12.51, 12.97)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_12"
        position: Qt.vector3d(-7.46, -12.51, 12.96)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_13"
        position: Qt.vector3d(-7.64, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_13"
        position: Qt.vector3d(-8.37, -12.51, 12.98)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "light_shaft_fade"
        target: "light_shaft_13"
        position: Qt.vector3d(-8.64, -12.51, 12.96)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    ScriptedSequence {
        targetname: "bradley_grunts_engage"
        position: Qt.vector3d(13.12, -18.08, -3.32)
        entity: "b"
        moveTo: 2
        angle: 0
        spawnflags: 64
    }

    ScriptedSequence {
        targetname: "bradley_grunts_engage"
        position: Qt.vector3d(13.12, -18.08, -2.36)
        entity: "a"
        moveTo: 2
        angle: 138
        spawnflags: 64
    }

    ScriptedSequence {
        targetname: "bradley_grunts_engage"
        position: Qt.vector3d(13.56, -18.08, -2.88)
        entity: "d"
        moveTo: 2
        angle: 93
        spawnflags: 64
    }

    OnceTrigger {
        body: map.model_93
        target: "start_hangar_war_mm"
    }

    MultiManager {
        targetname: "bradley_mm"
        position: Qt.vector3d(14.7, -17.64, -4.56)
        targets: [{ name: "boommm", delay: 2 }, { name: "loaderhit", delay: 2.1 }, { name: "kill_bradley", delay: 0 }, { name: "grunts_on", delay: 0 }, { name: "bradley_grunts_engage", delay: 2 }, { name: "bradley_door", delay: 0 }]
    }

    Render {
        targetname: "grunts_off"
        target: "a"
        position: Qt.vector3d(13.68, -17.6, -5.28)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_off"
        target: "b"
        position: Qt.vector3d(13.68, -17.6, -5.64)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_off"
        target: "c"
        position: Qt.vector3d(14.08, -17.6, -5.28)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_off"
        target: "d"
        position: Qt.vector3d(14.08, -17.6, -5.64)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_on"
        target: "a"
        position: Qt.vector3d(14.7, -17.6, -5.28)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_on"
        target: "b"
        position: Qt.vector3d(14.7, -17.6, -5.64)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_on"
        target: "c"
        position: Qt.vector3d(15.1, -17.6, -5.28)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_on"
        target: "d"
        position: Qt.vector3d(15.1, -17.6, -5.64)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AutoTrigger {
        target: "grunts_off"
        position: Qt.vector3d(13.9, -17.6, -6.02)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    Render {
        targetname: "grunts_on"
        target: "bradley"
        position: Qt.vector3d(15.74, -17.6, -5.28)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "grunts_on"
        target: "bradley_door"
        position: Qt.vector3d(15.74, -17.6, -5.64)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    RelayTrigger {
        targetname: "kill_bradley"
        position: Qt.vector3d(14.98, -17.63, -4.56)
        killtarget: "incoming_bradley"
    }

    HumanGrunt {
        targetname: "a"
        position: Qt.vector3d(15.76, -17.93, -2.69)
        eulerRotation: Qt.vector3d(0, 90, 0)
        weapons: 1
    }

    HumanGrunt {
        targetname: "b"
        position: Qt.vector3d(15.76, -17.93, -3.11)
        eulerRotation: Qt.vector3d(0, 90, 0)
        triggerCondition: 4
        triggerTarget: "sniper_grunt_script"
    }

    RotatingDoor {
        body: map.model_94
        targetname: "bradley_door"
        position: Qt.vector3d(15.46, -17.95, -2.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 82
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_95
        targetname: "bradley"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Door {
        body: map.model_96
        targetname: "incoming_bradley"
        target: "bradley_mm"
        position: Qt.vector3d(15.46, -17.95, -2.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2
        lip: 8
        wait: 4
        spawnflags: 9
        mins: Qt.vector3d(-0.16, -0.13, -0.64)
        maxs: Qt.vector3d(2.5, 1.1, 0.67)
    }

    WallToggle {
        body: map.model_97
        targetname: "bradley_door_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(16.76, -18.02, -3.76)
        maxs: Qt.vector3d(16.84, -16.64, -2.08)
    }

    MultiManager {
        targetname: "incoming_bradley_mm"
        position: Qt.vector3d(14.42, -17.64, -4.56)
        targets: [{ name: "incoming_bradley", delay: 0 }, { name: "bradley_door_shards", delay: 2 }]
    }

    Breakable {
        body: map.model_98
        targetname: "bradley_door_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(16.76, -18.08, -3.76)
        maxs: Qt.vector3d(16.84, -16.64, -2.08)
    }

    Shooter {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.74, -16.76, -2.22)
        movedir: Qt.vector3d(-0.8572, 0, 0.515)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Catwalkgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.76, -16.74, -3.6)
        movedir: Qt.vector3d(-0.8746, 0, -0.4848)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Catwalkgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.76, -17.94, -3.6)
        movedir: Qt.vector3d(-0.8746, 0, -0.4848)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Catwalkgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.74, -17.96, -2.22)
        movedir: Qt.vector3d(-0.8572, 0, 0.515)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Catwalkgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.16, -16.99, -2.56)
        movedir: Qt.vector3d(-0.6018, 0, 0.7986)
        count: 6
        speed: 3
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Catwalkgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.17, -16.99, -3.21)
        movedir: Qt.vector3d(-0.7547, 0, -0.6561)
        count: 6
        speed: 3
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Catwalkgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(15.94, -16.88, -2.89)
        movedir: Qt.vector3d(-0.9986, 0, -0.0523)
        count: 3
        speed: 6
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Catwalkgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Illusionary {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanGrunt {
        targetname: "retreating_grunt_2"
        position: Qt.vector3d(10.56, -18.08, -6.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        targetname: "retreating_grunt_1"
        position: Qt.vector3d(11.52, -18.08, -3.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AiScriptedSequence {
        targetname: "retreating_grunt_script_1"
        position: Qt.vector3d(12.28, -18.08, 1.8)
        entity: "retreating_grunt_1"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 64
    }

    AiScriptedSequence {
        targetname: "retreating_grunt_script_2"
        position: Qt.vector3d(16.2, -18.08, 4.92)
        entity: "retreating_grunt_2"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 64
    }

    MultiManager {
        targetname: "start_hangar_war_mm"
        position: Qt.vector3d(14.16, -17.64, -4.54)
        targets: [{ name: "bradley_drive_sound", delay: 0 }, { name: "spawn_hangar_aliens", delay: 0 }, { name: "retreating_grunt_script_1", delay: 0 }, { name: "retreating_grunt_script_2", delay: 0 }, { name: "incoming_bradley_mm", delay: 1 }]
    }

    HumanGrunt {
        targetname: "decoy_grunt_1"
        position: Qt.vector3d(1.56, -18.24, -4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AiScriptedSequence {
        targetname: "decoy_grunt_script_1"
        position: Qt.vector3d(0.48, -18.24, -13.6)
        entity: "decoy_grunt_1"
        moveTo: 2
        radius: 5.12
        angle: 183
    }

    MonsterMaker {
        targetname: "decoy_grunt_script_1"
        position: Qt.vector3d(1.56, -18.08, -2.66)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    OnceTrigger {
        body: map.model_104
        target: "decoy_grunt_script_1"
    }

    HumanGrunt {
        position: Qt.vector3d(5.74, -18.24, -9.82)
        eulerRotation: Qt.vector3d(0, 90, 0)
        triggerCondition: 9
        triggerTarget: "slave_reinforcement_script_1"
    }

    HumanGrunt {
        position: Qt.vector3d(6.24, -18.24, -10.24)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    AlienSlave {
        targetname: "slave_reinforcement_1"
        position: Qt.vector3d(-5.92, -17.73, -9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AiScriptedSequence {
        targetname: "slave_reinforcement_script_1"
        position: Qt.vector3d(-0.08, -18.24, -10.72)
        entity: "slave_reinforcement_1"
        moveTo: 2
        angle: 270
    }

    OnceTrigger {
        body: map.model_105
        target: "rooftop_alien_ambush"
    }

    AiScriptedSequence {
        targetname: "rooftop_alien_ambush"
        position: Qt.vector3d(4.5, -13.24, -11.38)
        entity: "rooftop_alien_1"
        moveTo: 2
        angle: 90
    }

    AlienGrunt {
        targetname: "rooftop_alien_1"
        position: Qt.vector3d(7.61, -13.24, -10.28)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Water {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 150
        mins: Qt.vector3d(-5.12, -17.04, -0.56)
        maxs: Qt.vector3d(-4.44, -16.34, 0.64)
    }

    Shooter {
        targetname: "satchel_shooter"
        position: Qt.vector3d(-4.71, -15.75, -7.32)
        movedir: Qt.vector3d(-0.766, 0, 0.6428)
        count: 1
        speed: 1
        life: 1
        shootsounds: 4
        shot: ModelShot {
            hull: Qt.resolvedUrl("../Assets/models/w_satchel/meshes/studio_0_mesh.mesh")
            hitSoundChance: 1 / 3

            Assets.W_satchel {}
        }
    }

    OnceTrigger {
        body: map.model_107
        target: "fire_pipe_mm"
    }

    MultiManager {
        targetname: "fire_pipe_mm"
        position: Qt.vector3d(-4.9, -15.63, -8.22)
        targets: [{ name: "flame_sounds_mm", delay: 3 }, { name: "pipe_detonate_mm", delay: 4 }, { name: "flame_boiler_door_1#1", delay: 1 }, { name: "flame_boiler_door_1", delay: 0 }, { name: "grenade_tosser_script_1", delay: 0 }, { name: "satchel_shooter", delay: 1.3 }]
    }

    ScriptedSequence {
        targetname: "grenade_tosser_script_1"
        target: "grenade_tosser_script_2"
        position: Qt.vector3d(-4.74, -16.48, -8.66)
        entity: "grenade_tosser"
        play: "pipetoss"
        idle: "crouching_idle"
        moveTo: 4
        radius: 5.12
        angle: 180
        spawnflags: 64
    }

    HumanGrunt {
        targetname: "grenade_tosser"
        position: Qt.vector3d(-4.62, -16.48, -9.58)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    MultiManager {
        targetname: "pipe_detonate_mm"
        position: Qt.vector3d(-4.22, -15.62, -8.06)
        targets: [{ name: "pipe_detonate_sprite_mm", delay: 0 }, { name: "pipe_detonate_light_14", delay: 3.7 }, { name: "pipe_detonate_light_13", delay: 3.6 }, { name: "pipe_detonate_light_12", delay: 3.3 }, { name: "pipe_detonate_light_11", delay: 3 }, { name: "pipe_detonate_light_10", delay: 2.7 }, { name: "pipe_detonate_light_9", delay: 2.4 }, { name: "pipe_detonate_light_8", delay: 2.1 }, { name: "pipe_detonate_light_7", delay: 1.8 }, { name: "pipe_detonate_light_6", delay: 1.5 }, { name: "pipe_detonate_light_5", delay: 1.2 }, { name: "pipe_detonate_light_4", delay: 0.9 }, { name: "pipe_detonate_light_3", delay: 0.6 }, { name: "pipe_detonate_light_2", delay: 0.3 }, { name: "pipe_detonate_light_1", delay: 0 }, { name: "pipe_detonate_shake", delay: 0 }]
    }

    Explosion {
        targetname: "initial_explode"
        position: Qt.vector3d(-4.78, -16.16, -6.75)
        magnitude: 100
        spawnflags: 1
    }

    Shake {
        targetname: "pipe_detonate_shake"
        position: Qt.vector3d(-4.18, -15.61, -8.39)
        amplitude: 8
        frequency: 255
        duration: 7
        radius: 5
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_1"
        position: Qt.vector3d(-4.78, -15.87, -6.68)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_2"
        position: Qt.vector3d(-4.78, -15.87, -6.18)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_3"
        position: Qt.vector3d(-4.78, -15.87, -5.68)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_4"
        position: Qt.vector3d(-4.78, -15.87, -5.18)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_5"
        position: Qt.vector3d(-4.78, -15.87, -4.68)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_6"
        position: Qt.vector3d(-4.78, -15.87, -4.18)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_7"
        position: Qt.vector3d(-4.78, -15.87, -3.68)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_8"
        position: Qt.vector3d(-4.78, -15.87, -3.18)
        style: 40
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_9"
        position: Qt.vector3d(-4.78, -15.87, -2.68)
        style: 41
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_10"
        position: Qt.vector3d(-4.78, -15.87, -2.18)
        style: 42
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_11"
        position: Qt.vector3d(-4.78, -15.87, -1.68)
        style: 43
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_12"
        position: Qt.vector3d(-4.78, -15.87, -1.18)
        style: 44
        spawnflags: 1
    }

    Light {
        targetname: "pipe_detonate_light_13"
        position: Qt.vector3d(-4.79, -15.87, -0.27)
        style: 45
        spawnflags: 1
    }

    Sprite {
        targetname: "pipe_detonate_sprite_1"
        position: Qt.vector3d(-4.78, -15.86, -6.67)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_2"
        position: Qt.vector3d(-4.78, -15.86, -6.18)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_3"
        position: Qt.vector3d(-4.78, -15.86, -5.68)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_4"
        position: Qt.vector3d(-4.78, -15.86, -5.18)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_5"
        position: Qt.vector3d(-4.78, -15.86, -4.68)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_6"
        position: Qt.vector3d(-4.78, -15.86, -4.18)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_7"
        position: Qt.vector3d(-4.78, -15.86, -3.68)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_8"
        position: Qt.vector3d(-4.78, -15.86, -3.18)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_9"
        position: Qt.vector3d(-4.78, -15.86, -2.68)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_10"
        position: Qt.vector3d(-4.78, -15.86, -2.18)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_11"
        position: Qt.vector3d(-4.78, -15.86, -1.68)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_12"
        position: Qt.vector3d(-4.78, -15.86, -1.18)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_13"
        position: Qt.vector3d(-4.79, -15.86, -0.38)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "pipe_detonate_sprite_14"
        position: Qt.vector3d(-4.79, -15.04, 0.06)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "pipe_detonate_sprite_mm"
        position: Qt.vector3d(-4.02, -15.62, -7.86)
        targets: [{ name: "pipe_lights_out_mm", delay: 5.6 }, { name: "initial_explode", delay: 0 }, { name: "pipe_detonate_sprite_14", delay: 3.7 }, { name: "pipe_detonate_sprite_13", delay: 3.6 }, { name: "pipe_detonate_sprite_12", delay: 3.3 }, { name: "pipe_detonate_sprite_11", delay: 3 }, { name: "pipe_detonate_sprite_10", delay: 2.7 }, { name: "pipe_detonate_sprite_9", delay: 2.4 }, { name: "pipe_detonate_sprite_8", delay: 2.1 }, { name: "pipe_detonate_sprite_7", delay: 1.8 }, { name: "pipe_detonate_sprite_6", delay: 1.5 }, { name: "pipe_detonate_sprite_5", delay: 1.2 }, { name: "pipe_detonate_sprite_4", delay: 0.9 }, { name: "pipe_detonate_sprite_3", delay: 0.6 }, { name: "pipe_detonate_sprite_2", delay: 0.3 }, { name: "pipe_detonate_sprite_1", delay: 0 }]
    }

    MultiManager {
        targetname: "pipe_lights_out_mm"
        position: Qt.vector3d(-3.68, -15.62, -7.84)
        targets: [{ name: "pipe_detonate_light_14", delay: 0 }, { name: "pipe_detonate_light_13", delay: 0 }, { name: "pipe_detonate_light_12", delay: 0 }, { name: "pipe_detonate_light_11", delay: 0 }, { name: "pipe_detonate_light_10", delay: 0 }, { name: "pipe_detonate_light_9", delay: 0 }, { name: "pipe_detonate_light_8", delay: 0 }, { name: "pipe_detonate_light_7", delay: 0 }, { name: "pipe_detonate_light_6", delay: 0 }, { name: "pipe_detonate_light_5", delay: 0 }, { name: "pipe_detonate_light_4", delay: 0 }, { name: "pipe_detonate_light_3", delay: 0 }, { name: "pipe_detonate_light_2", delay: 0 }, { name: "pipe_detonate_light_1", delay: 0 }]
    }

    HurtTrigger {
        body: map.model_108
        targetname: "pipe_detonate_light_1"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_109
        targetname: "pipe_detonate_light_2"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_110
        targetname: "pipe_detonate_light_3"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_111
        targetname: "pipe_detonate_light_4"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_112
        targetname: "pipe_detonate_light_5"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_113
        targetname: "pipe_detonate_light_6"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_114
        targetname: "pipe_detonate_light_7"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_115
        targetname: "pipe_detonate_light_8"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_116
        targetname: "pipe_detonate_light_9"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_117
        targetname: "pipe_detonate_light_10"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_118
        targetname: "pipe_detonate_light_11"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_119
        targetname: "pipe_detonate_light_12"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_120
        targetname: "pipe_detonate_light_13"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_121
        targetname: "pipe_detonate_light_14"
        dmg: 50
        damagetype: 8
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "grenade_tosser_script_2"
        position: Qt.vector3d(-2.74, -16.48, -9.42)
        entity: "grenade_tosser"
        moveTo: 1
        radius: 5.12
        angle: 113
        spawnflags: 64
    }

    OnceTrigger {
        body: map.model_122
        target: "boiler_crab_spawner"
    }

    HumanGrunt {
        position: Qt.vector3d(-3.39, -18.05, -4.02)
        eulerRotation: Qt.vector3d(0, 132, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-3.05, -18.06, -3.68)
        eulerRotation: Qt.vector3d(0, -161, 0)
    }

    MonsterMaker {
        targetname: "boiler_crab_spawner"
        position: Qt.vector3d(-1.48, -17.24, -1.92)
        eulerRotation: Qt.vector3d(0, 68, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "boiler_crab_spawner"
        position: Qt.vector3d(-1.4, -17.24, -5.24)
        eulerRotation: Qt.vector3d(0, 131, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "boiler_crab_spawner"
        position: Qt.vector3d(-2.48, -17.24, -4.96)
        eulerRotation: Qt.vector3d(0, 135, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "boiler_crab_spawner"
        position: Qt.vector3d(-3.08, -17.24, -6.08)
        eulerRotation: Qt.vector3d(0, 170, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "boiler_crab_spawner"
        position: Qt.vector3d(-4.08, -17.24, -5.24)
        eulerRotation: Qt.vector3d(0, -138, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    HealthCharger {
        body: map.model_123
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-3.48, -17.76, -8.72)
        maxs: Qt.vector3d(-3.16, -17.28, -8.64)
    }

    Barney {
        targetname: "barney1"
        position: Qt.vector3d(-11.09, -14.24, -7.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        triggerCondition: 4
        triggerTarget: "deadend"
        spawnflags: 4
    }

    HealthCharger {
        body: map.model_124
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-9.52, -16.32, -6.34)
        maxs: Qt.vector3d(-9.44, -15.84, -6.02)
    }

    MultipleTrigger {
        body: map.model_125
        target: "barney_gate1"
        wait: 4
    }

    ScriptedSequence {
        targetname: "barney_gate2"
        target: "barney_gate_open1"
        position: Qt.vector3d(-0.83, -18.08, 4.9)
        entity: "barney1"
        play: "intropush"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    ScriptedSequence {
        targetname: "barney_gate1"
        target: "barney_gate2"
        position: Qt.vector3d(-1.06, -18.08, 4.9)
        entity: "monster_barney"
        moveTo: 2
        radius: 3
        angle: 270
        spawnflags: 64
    }

    Illusionary {
        body: map.model_126
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_127
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 2
        spawnflags: 1
        mins: Qt.vector3d(-0.66, -17.68, 4.89)
        maxs: Qt.vector3d(-0.58, -17.59, 4.97)
    }

    WallToggle {
        body: map.model_128
        targetname: "hangar_door_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(4, -15.36, 6.16)
        maxs: Qt.vector3d(5.76, -13.4, 6.24)
    }

    Door {
        body: map.model_129
        targetname: "hangar_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 99.99
        lip: 0
        wait: -1
        spawnflags: 33
        mins: Qt.vector3d(4, -15.36, 6.16)
        maxs: Qt.vector3d(5.76, -13.4, 6.24)
    }

    Shake {
        targetname: "hangar_door_break"
        position: Qt.vector3d(4.51, -14.68, 6.81)
        amplitude: 3
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "hangar_door_break"
        position: Qt.vector3d(4.83, -14.68, 6.41)
        magnitude: 300
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "howie_yowie"
        position: Qt.vector3d(5.66, -14.97, 13.66)
        message: "ambience/biggun3.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 56
    }

    Explosion {
        targetname: "hangar_door_break"
        position: Qt.vector3d(4.83, -14.02, 6.36)
        magnitude: 200
        spawnflags: 2
    }

    Wall {
        body: map.model_130
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_132
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HealthCharger {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-10.48, -15.04, 10.72)
        maxs: Qt.vector3d(-10.4, -14.56, 11.04)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 35, 0)
    }

    Wall {
        body: map.model_134
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_135
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_136
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_137
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_138
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_139
        targetname: "barney_door_open1"
        target: "kill_bustguy"
        position: Qt.vector3d(-14.36, -16.16, -11.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        dmg: -1
        movesnd: 10
        stopsnd: 6
        lockedSound: 12
        unlockedSound: 4
        spawnflags: 530
    }

    Wall {
        body: map.model_140
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_141
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_142
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_143
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_144
        targetname: "barney_gate_open1"
        target: "kill_deadend"
        position: Qt.vector3d(-0.82, -17.6, 5.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        dmg: -1
        movesnd: 1
        stopsnd: 6
        unlockedSound: 4
        spawnflags: 16
    }

    InfoLandmark {
        targetname: "c2a5ftog"
        position: Qt.vector3d(-3.66, -17.16, 7.34)
    }

    ChangeLevelTrigger {
        body: map.model_145
        nextMap: "c2a5g"
        landmark: "c2a5ftog"
    }

    Breakable {
        body: map.model_146
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-5.12, -14.37, -0.56)
        maxs: Qt.vector3d(-4.44, -14.35, 0.64)
    }

    AmbientGeneric {
        targetname: "pod_sound_1"
        position: Qt.vector3d(-11.76, -14.76, -0.72)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_147
        targetname: "pod_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-12.72, -15.16, -1.68)
        maxs: Qt.vector3d(-10.8, -14.83, 0.24)
    }

    PushTrigger {
        brush: map.model_148
        target: "pod_push_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 20
        mins: Qt.vector3d(-12.72, -15.36, -1.68)
        maxs: Qt.vector3d(-10.8, -13.72, 0.24)
    }

    MultiManager {
        targetname: "pod_push_mm1"
        position: Qt.vector3d(-13.11, -15.12, -1.88)
        targets: [{ name: "pod_sound_1", delay: 0 }, { name: "pod_pop_1", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_149
        target: "pod_push_mm1"
        wait: 2
    }

    MonsterClip {
        body: map.model_150
    }

    RelayTrigger {
        targetname: "alien_turret_2_triggerrelays"
        target: "alien_turret_2"
        position: Qt.vector3d(-17.12, -14.36, -1.92)
        triggerstate: 2
        killtarget: "alien_turret_2_triggers"
    }

    AlienSlave {
        position: Qt.vector3d(-13.18, -15.04, -1.86)
        eulerRotation: Qt.vector3d(0, 126, 0)
        triggerCondition: 4
        triggerTarget: "slave_spawner_3_relay"
        spawnflags: 512
    }

    AlienSlave {
        position: Qt.vector3d(-11.58, -15.04, 1.08)
        eulerRotation: Qt.vector3d(0, 95, 0)
        triggerCondition: 4
        triggerTarget: "slave_spawner_2_relay"
        spawnflags: 512
    }

    AlienSlave {
        position: Qt.vector3d(-12.88, -15.04, 0.84)
        eulerRotation: Qt.vector3d(0, 76, 0)
        triggerCondition: 4
        triggerTarget: "slave_spawner_1_relay"
        spawnflags: 512
    }

    Tank {
        body: map.model_151
        targetname: "biggun"
        target: "siloguardgunwav"
        position: Qt.vector3d(-20.97, -16.13, -0.61)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 200
        yawrange: 90
        pitchrate: 120
        pitchrange: 15
        firerate: 16
        spritescale: 0.5
        bullet_damage: 16
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 1
        barrel: 0.75
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 32
        mins: Qt.vector3d(-0.24, -0.07, -0.75)
        maxs: Qt.vector3d(0.24, 0.18, 0.23)
    }

    Player {
        id: player
        position: Qt.vector3d(-26.72, -15.98, -5.28)
        eulerRotation: Qt.vector3d(0, 166, 0)
    }

    TankControls {
        brush: map.model_152
        target: "biggun"
        mins: Qt.vector3d(-21.28, -16.66, -0.94)
        maxs: Qt.vector3d(-21.2, -15.5, -0.28)
    }

    Speaker {
        position: Qt.vector3d(-8.68, -11.92, -0.28)
        health: 5
        phrases: [
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.6 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.6 },
            { record: "ambience/alienflyby1.wav", length: 7.5, volume: 0.6 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.6 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.6 },
            { record: "agrunt/ag_fire1.wav", length: 0.5, volume: 0.4 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.6 }
        ]
    }

    Speaker {
        position: Qt.vector3d(0.88, -14.04, -5.36)
        health: 5
        phrases: [
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.6 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.6 },
            { record: "ambience/alienflyby1.wav", length: 7.5, volume: 0.6 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.6 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.6 },
            { record: "agrunt/ag_fire1.wav", length: 0.5, volume: 0.4 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.6 }
        ]
    }

    GlockclipItem {
        position: Qt.vector3d(-20.96, -16.39, -1.49)
        eulerRotation: Qt.vector3d(0, 40, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(-21.29, -16.39, -1.49)
        eulerRotation: Qt.vector3d(0, 40, 0)
    }

    Wall {
        body: map.model_153
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Healthkit {
        position: Qt.vector3d(-21.56, -16.39, 0.1)
    }

    Healthkit {
        position: Qt.vector3d(-6.95, -14.07, 8.76)
    }

    WallToggle {
        body: map.model_154
        targetname: "snark_vent_wall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-14.04, -13.76, 16.92)
        maxs: Qt.vector3d(-13.28, -13.2, 16.96)
    }

    Breakable {
        body: map.model_155
        targetname: "snark_vent"
        target: "snark_vent_wall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(-14.04, -13.76, 16.92)
        maxs: Qt.vector3d(-13.28, -13.2, 16.96)
    }

    SnarkItem {
        position: Qt.vector3d(-13.45, -13.72, 17.19)
    }

    OnceTrigger {
        body: map.model_156
        target: "snark_vent"
    }

    MonsterMaker {
        targetname: "snark_spawner"
        position: Qt.vector3d(-13.7, -13.6, 15.3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    SnarkItem {
        position: Qt.vector3d(-13.84, -13.72, 17.28)
    }

    SnarkItem {
        position: Qt.vector3d(-13.52, -13.72, 17.58)
    }

    MonsterMaker {
        targetname: "snark_vent_wall"
        position: Qt.vector3d(-13.84, -13.38, 17.59)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 2
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "snark_vent_wall"
        position: Qt.vector3d(-13.48, -13.38, 17.62)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 2
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "snark_vent_wall"
        position: Qt.vector3d(-13.8, -13.38, 17.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 2
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "snark_vent_wall"
        position: Qt.vector3d(-13.44, -13.38, 17.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 2
        maxLiveChildren: 2
        delay: 1
    }

    Light {
        targetname: "snark_vent_wall"
        position: Qt.vector3d(-13.65, -13.49, 17.42)
        style: 46
        spawnflags: 1
    }

    Breakable {
        body: map.model_157
        target: "light_shaft_vent"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 256
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.2, -12.63, 13.92)
        maxs: Qt.vector3d(-9.19, -12.28, 14.56)
    }

    Breakable {
        body: map.model_158
        targetname: "light_shaft_env_15"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-8.67, -12.88, 13.89)
        maxs: Qt.vector3d(-8.61, -12.84, 13.96)
    }

    Breakable {
        body: map.model_159
        targetname: "light_shaft_env_14"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-8.62, -12.88, 14.13)
        maxs: Qt.vector3d(-8.56, -12.84, 14.21)
    }

    MultiManager {
        targetname: "light_shaft_voices_mm"
        position: Qt.vector3d(-9.1, -12.5, 13.21)
        targets: [{ name: "grunt_vent_talk4", delay: 6.5 }, { name: "grunt_vent_talk3", delay: 6 }, { name: "grunt_vent_talk2", delay: 2 }, { name: "grunt_vent_talk1", delay: 0 }, { name: "light_shaft_mm", delay: 3.5 }]
    }

    ScriptedSentence {
        targetname: "grunt_vent_talk1"
        position: Qt.vector3d(-5.46, -14.95, 13.94)
        entity: "truck_grunt"
        sentence: "!HG_CLEAR10"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 5
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "grunt_vent_talk2"
        position: Qt.vector3d(-5.48, -14.95, 13.52)
        entity: "talking_vent_grunt"
        sentence: "!HG_ALERT2"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 5
        spawnflags: 13
    }

    Door {
        body: map.model_160
        targetname: "carlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1.75
        lip: 1.04
        wait: -1
        dmg: 1000
        movesnd: 5
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-9.84, -15.36, 11.36)
        maxs: Qt.vector3d(-8.6, -13.52, 14)
    }

    Wall {
        body: map.model_161
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "garage_grenades_mm"
        position: Qt.vector3d(-3.04, -14.88, 14.72)
        targets: [{ name: "grenade_toss_box", delay: 3 }, { name: "outside_grunt_speak_1", delay: 0 }, { name: "grenade_shooter_sound2", delay: 1 }, { name: "grenade_shooter_sound1", delay: 0.5 }, { name: "garage_grenades", delay: 0 }]
    }

    Shooter {
        targetname: "garage_grenades"
        position: Qt.vector3d(0.48, -14.4, 14.08)
        movedir: Qt.vector3d(-0.9336, 0, 0.3584)
        count: 1
        speed: 4
        life: 1
        shot: ModelShot {
            hull: Qt.resolvedUrl("../Assets/models/grenade/meshes/studio_0_mesh.mesh")
            hitSoundChance: 1 / 3

            Assets.Grenade {}
        }
    }

    Shooter {
        targetname: "garage_grenades"
        position: Qt.vector3d(0.48, -14.72, 14.08)
        movedir: Qt.vector3d(-0.9336, 0, 0.3584)
        count: 1
        speed: 4
        life: 1
        shot: ModelShot {
            hull: Qt.resolvedUrl("../Assets/models/grenade/meshes/studio_0_mesh.mesh")
            hitSoundChance: 1 / 3

            Assets.Grenade {}
        }
    }

    AmbientGeneric {
        targetname: "grenade_shooter_sound1"
        position: Qt.vector3d(-1.12, -15.2, 14.72)
        message: "weapons/g_bounce2.wav"
        soundLength: 0.5
        health: 6
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "grenade_shooter_sound2"
        position: Qt.vector3d(-1.12, -15.2, 14.56)
        message: "weapons/g_bounce2.wav"
        soundLength: 0.5
        health: 6
        spawnflags: 52
    }

    HumanGrunt {
        position: Qt.vector3d(5.76, -15.32, 12)
        eulerRotation: Qt.vector3d(0, 90, 0)
        weapons: 5
        spawnflags: 1
    }

    HumanGrunt {
        position: Qt.vector3d(4.32, -15.32, 10.36)
        eulerRotation: Qt.vector3d(0, 100, 0)
        weapons: 5
        spawnflags: 1
    }

    Door {
        body: map.model_162
        targetname: "carlift2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.1
        wait: -1
        dmg: 1000
        movesnd: 5
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-4.76, -15.36, 11.28)
        maxs: Qt.vector3d(-3.52, -13.61, 13.92)
    }

    Button {
        body: map.model_163
        target: "carlift2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 8
        delay: 2
        spawnflags: 33
        mins: Qt.vector3d(-6.58, -15.02, 11.1)
        maxs: Qt.vector3d(-6.53, -14.94, 11.18)
    }

    TankMortar {
        body: map.model_164
        targetname: "howie"
        target: "howie_yowie"
        position: Qt.vector3d(4.44, -14.97, 14)
        eulerRotation: Qt.vector3d(0, 0, 0)
        yawrate: 20
        yawrange: 90
        pitchrate: 20
        pitchrange: 10
        firerate: 1
        spritescale: 0.75
        bullet_damage: 12
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        firespread: 0
        magnitude: 200
        barrel: 1.44
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 32
        mins: Qt.vector3d(-0.37, -0.24, -1.44)
        maxs: Qt.vector3d(0.38, 0.24, 0.46)
    }

    TankControls {
        brush: map.model_165
        target: "howie"
        mins: Qt.vector3d(4.09, -15.56, 14.46)
        maxs: Qt.vector3d(4.75, -14.4, 14.54)
    }

    MonsterMaker {
        targetname: "hangar_door_break"
        position: Qt.vector3d(10.48, -14.42, 5.36)
        eulerRotation: Qt.vector3d(0, 87, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "hangar_door_break"
        position: Qt.vector3d(12.24, -14.42, 4.88)
        eulerRotation: Qt.vector3d(0, 94, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "hangar_door_break"
        position: Qt.vector3d(13.28, -14.42, 5.68)
        eulerRotation: Qt.vector3d(0, 87, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Breakable {
        body: map.model_166
        target: "hangar_door_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4, -13.98, 6.24)
        maxs: Qt.vector3d(5.76, -13.4, 6.26)
    }

    RelayTrigger {
        targetname: "hangar_door_break"
        target: "hangar_door"
        position: Qt.vector3d(5.62, -14.17, 6.7)
    }

    AutoTrigger {
        target: "hangar_door"
        position: Qt.vector3d(5.62, -14.17, 6.94)
        triggerstate: 1
        delay: 5
        spawnflags: 1
    }

    Shake {
        targetname: "howie_yowie"
        position: Qt.vector3d(4.99, -14.94, 13.84)
        amplitude: 8
        frequency: 40
        duration: 1
        radius: 5
        spawnflags: 1
    }

    MonsterMaker {
        targetname: "spawn_hangar_aliens"
        position: Qt.vector3d(8.95, -17.4, -3.03)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "spawn_hangar_aliens"
        position: Qt.vector3d(5.43, -17.4, 3.85)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "spawn_hangar_aliens"
        position: Qt.vector3d(9.39, -14.85, -8.05)
        eulerRotation: Qt.vector3d(0, -135, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.42, -16.62, -1.85)
        message: "debris/bustmetal2.wav"
        soundLength: 1.2
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "bradley_door_shards"
        position: Qt.vector3d(16.42, -16.62, -1.63)
        message: "weapons/explode4.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "bradley_drive_sound"
        position: Qt.vector3d(16.42, -16.62, -1.36)
        message: "ambience/tankdrivein2.wav"
        soundLength: 9.2
        health: 10
        spawnflags: 56
    }

    Breakable {
        body: map.model_167
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(4.48, -17.6, 4.96)
        maxs: Qt.vector3d(5.12, -16.96, 5.6)
    }

    Breakable {
        body: map.model_168
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(5.28, -17.6, 4.64)
        maxs: Qt.vector3d(5.92, -16.96, 5.28)
    }

    Wall {
        body: map.model_169
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_170
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(7.08, -17.52, 4.52)
        maxs: Qt.vector3d(7.36, -17.36, 4.8)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(6.73, -17.28, 4.67)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(7.07, -17.28, 4.67)
    }

    GaussclipItem {
        position: Qt.vector3d(3.32, -17.45, 8.06)
    }

    GaussclipItem {
        position: Qt.vector3d(3.67, -17.45, 7.86)
    }

    Wall {
        body: map.model_171
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "bustmm"
        position: Qt.vector3d(8.56, -14.56, -14.32)
        targets: [{ name: "grunt_wall_alien", delay: 0 }, { name: "grunt_wall_break", delay: 0 }, { name: "bustwall", delay: 0 }]
    }

    HumanGrunt {
        targetname: "bustguy"
        position: Qt.vector3d(9.32, -15.28, -14.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_172
        targetname: "grunt_wall_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(9.76, -14.98, -15.2)
        maxs: Qt.vector3d(9.88, -13.56, -14.24)
    }

    ScriptedSequence {
        targetname: "bustwall"
        position: Qt.vector3d(9.32, -15.28, -14.72)
        entity: "bustguy"
        play: "bustwall"
        idle: "bustwall"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 8
    }

    OnceTrigger {
        body: map.model_173
        target: "bustmm"
    }

    WallToggle {
        body: map.model_174
        targetname: "grunt_wall_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(9.78, -14.61, -15.35)
        maxs: Qt.vector3d(9.92, -14.02, -14.17)
    }

    MonsterMaker {
        targetname: "grunt_wall_alien"
        position: Qt.vector3d(8.6, -15.13, -14.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "flameburst1"
        position: Qt.vector3d(-4.62, -15.74, -7.05)
        message: "ambience/rocketflame1.wav"
        looped: true
        health: 10
        preset: 2
        spawnflags: 20
    }

    MultiManager {
        targetname: "flame_sounds_mm"
        position: Qt.vector3d(-3.68, -15.74, -8.04)
        targets: [{ name: "flameburst1#1", delay: 7 }, { name: "flameburst1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "flameburst1"
        position: Qt.vector3d(-4.51, -15.74, -7.05)
        message: "ambience/rocketrumble1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "pipe_detonate_sprite_13"
        position: Qt.vector3d(-4.77, -15.8, -0.61)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    LoadSaved {
        targetname: "deadend"
        position: Qt.vector3d(-11.7, -16.15, -8.6)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 10
        duration: 3
        loadtime: 9
    }

    Door {
        body: map.model_175
        targetname: "pod_pop_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(0.74, -18.04, -1.68)
        maxs: Qt.vector3d(2.66, -17.71, 0.24)
    }

    PushTrigger {
        brush: map.model_176
        target: "pod_push_2"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 35
        mins: Qt.vector3d(0.74, -18.24, -1.68)
        maxs: Qt.vector3d(2.66, -16.6, 0.24)
    }

    MultiManager {
        targetname: "pod_push_mm2"
        position: Qt.vector3d(0.35, -18, -1.88)
        targets: [{ name: "pod_sound_2", delay: 0 }, { name: "pod_pop_2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "pod_sound_2"
        position: Qt.vector3d(1.7, -17.64, -0.72)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    MultipleTrigger {
        body: map.model_177
        target: "pod_push_mm2"
        wait: 2
    }

    MonsterClip {
        body: map.model_178
    }

    Breakable {
        body: map.model_179
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-6.93, -14.72, 8.96)
        maxs: Qt.vector3d(-6.29, -14.08, 9.6)
    }

    Breakable {
        body: map.model_180
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-7.64, -14.08, 9.12)
        maxs: Qt.vector3d(-7, -13.44, 9.76)
    }

    Pushable {
        body: map.model_181
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    MonsterMaker {
        targetname: "slave_spawner_3"
        target: "spawner_flash_3"
        position: Qt.vector3d(-12.38, -15.2, 0.92)
        eulerRotation: Qt.vector3d(0, 60, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 5
        maxLiveChildren: 1
        delay: 1
        spawnflags: 8
    }

    MonsterMaker {
        targetname: "slave_spawner_2"
        target: "spawner_flash_2"
        position: Qt.vector3d(-12.18, -15.2, -2.44)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 5
        maxLiveChildren: 1
        delay: 1
        spawnflags: 8
    }

    Healthkit {
        position: Qt.vector3d(-21.96, -16.39, 0.12)
    }

    Healthkit {
        position: Qt.vector3d(-21.54, -16.39, -0.48)
    }

    Healthkit {
        position: Qt.vector3d(-21.63, -16.39, -1.53)
    }

    MonsterMaker {
        targetname: "slave_spawner_1"
        target: "spawner_flash_1"
        position: Qt.vector3d(-13.58, -15.2, -0.66)
        eulerRotation: Qt.vector3d(0, 93, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 5
        maxLiveChildren: 1
        delay: 1
        spawnflags: 8
    }

    RelayTrigger {
        targetname: "slave_spawner_3_relay"
        target: "slave_spawner_3"
        position: Qt.vector3d(-12.58, -15.16, 1.6)
        triggerstate: 1
        delay: 5
    }

    RelayTrigger {
        targetname: "slave_spawner_1_relay"
        target: "slave_spawner_1"
        position: Qt.vector3d(-13.51, -15.16, -0.95)
        triggerstate: 1
        delay: 5
    }

    RelayTrigger {
        targetname: "slave_spawner_2_relay"
        target: "slave_spawner_2"
        position: Qt.vector3d(-12.43, -15.16, -2.73)
        triggerstate: 1
        delay: 5
    }

    Sprite {
        targetname: "tele_sprite3"
        position: Qt.vector3d(-12.39, -14.95, 0.92)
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
        targetname: "tele_sprite3"
        position: Qt.vector3d(-12.39, -14.95, 0.92)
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
        targetname: "spawner_flash_3"
        position: Qt.vector3d(-12.49, -14.91, 0.63)
        targets: [{ name: "teleport_sound3", delay: 0 }, { name: "tele_sprite3", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "teleport_sound3"
        position: Qt.vector3d(-12.39, -14.77, 1.08)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound3"
        position: Qt.vector3d(-12.39, -14.61, 1.24)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(-13.59, -14.95, -0.66)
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
        targetname: "tele_sprite1"
        position: Qt.vector3d(-13.59, -14.95, -0.66)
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
        targetname: "spawner_flash_1"
        position: Qt.vector3d(-13.69, -14.91, -0.95)
        targets: [{ name: "teleport_sound1", delay: 0 }, { name: "tele_sprite1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "teleport_sound1"
        position: Qt.vector3d(-13.59, -14.77, -0.5)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound1"
        position: Qt.vector3d(-13.59, -14.61, -0.34)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Sprite {
        targetname: "tele_sprite2"
        position: Qt.vector3d(-12.17, -14.95, -2.45)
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
        targetname: "tele_sprite2"
        position: Qt.vector3d(-12.17, -14.95, -2.45)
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
        targetname: "spawner_flash_2"
        position: Qt.vector3d(-12.27, -14.91, -2.74)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "tele_sprite2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(-12.17, -14.77, -2.29)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(-12.17, -14.61, -2.13)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    InfoDecal {
        position: Qt.vector3d(-21.55, -16.51, -0.72)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.69, -16.25, -1.02)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.22, -16.16, -0.15)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.57, -16.51, -1.84)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.26, -16.22, -0.85)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.99, -16.08, -0.62)
        source: "decals/_blood1.png"
    }

    Trigger {
        body: map.model_182
    }

    Wall {
        body: map.model_183
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_184
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_185
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RelayTrigger {
        targetname: "kill_blocked_door_push"
        position: Qt.vector3d(-2.84, -14.87, 14.74)
        killtarget: "blocked_door_push"
    }

    Trigger {
        body: map.model_186
    }

    OnceTrigger {
        body: map.model_187
        target: "slave_spawn_outside"
    }

    MonsterMaker {
        targetname: "slave_spawn_outside"
        position: Qt.vector3d(0.12, -17.87, -12.53)
        eulerRotation: Qt.vector3d(0, 84, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
        spawnflags: 8
    }

    MonsterMaker {
        targetname: "slave_spawn_outside"
        position: Qt.vector3d(0.1, -17.87, -14)
        eulerRotation: Qt.vector3d(0, 84, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
        spawnflags: 8
    }

    Wall {
        body: map.model_188
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(2.62, -15.13, 5.6)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.87, -13.97, 5.44)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.91, -12.95, 5.76)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.28, -15.23, 5.76)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.72, -12.45, -8.43)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.14, -11.45, -11.84)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.67, -16.64, -11.87)
        source: "decals/_scorch1.png"
    }

    Battery {
        position: Qt.vector3d(-7.17, -14.85, 15.12)
    }

    Battery {
        position: Qt.vector3d(-8.25, -14.85, 15.12)
        eulerRotation: Qt.vector3d(0, 39, 0)
    }

    Battery {
        position: Qt.vector3d(-7.68, -14.85, 15.12)
        eulerRotation: Qt.vector3d(0, 174, 0)
    }

    Breakable {
        body: map.model_189
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(7.54, -18.24, -12.92)
        maxs: Qt.vector3d(8.32, -16.96, -11.96)
    }

    Breakable {
        body: map.model_190
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(7.58, -18.24, -12.92)
        maxs: Qt.vector3d(8.5, -16.96, -11.96)
    }

    Breakable {
        body: map.model_191
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(7.58, -18.24, -12.88)
        maxs: Qt.vector3d(8.5, -16.96, -11.96)
    }

    Breakable {
        body: map.model_192
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(6.98, -18.24, -11.96)
        maxs: Qt.vector3d(7.62, -17.6, -11.32)
    }

    Breakable {
        body: map.model_193
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.82, -18.24, -11.93)
        maxs: Qt.vector3d(8.46, -17.6, -11.29)
    }

    Breakable {
        body: map.model_194
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.25, -18.24, -13.64)
        maxs: Qt.vector3d(7.89, -17.6, -13)
    }

    ScriptedSequence {
        targetname: "barney_gun_draw"
        position: Qt.vector3d(-11.75, -14.22, -7.95)
        entity: "barney1"
        play: "c3a2_draw"
        moveTo: 5
        radius: 5.12
        angle: 90
    }

    OnceTrigger {
        body: map.model_195
        target: "gun_draw_mm"
    }

    ScriptedSentence {
        targetname: "barney_gun_draw_speak"
        position: Qt.vector3d(-11.13, -13.85, -8.59)
        entity: "barney1"
        sentence: "!BA_ATTACK2"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 0.9
        spawnflags: 5
    }

    MultiManager {
        targetname: "gun_draw_mm"
        position: Qt.vector3d(-11.16, -13.85, -8.29)
        targets: [{ name: "barney_greeting_2", delay: 3 }, { name: "barney_gun_draw", delay: 0 }, { name: "barney_gun_draw_speak", delay: 0 }]
    }

    ScriptedSentence {
        targetname: "barney_greeting_2"
        position: Qt.vector3d(-11.11, -13.85, -9.4)
        entity: "barney1"
        sentence: "!BA_HELLO0"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 0.5
        spawnflags: 5
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(-20.7, -15.96, -0.46)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    MonsterMaker {
        targetname: "hangar_door_break"
        position: Qt.vector3d(4.96, -14.42, 4.95)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    InfoDecal {
        position: Qt.vector3d(-23.35, -16.96, 0.63)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.71, -16.53, -1.09)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.61, -16.27, -1.61)
        source: "decals/_bloodhand2.png"
    }

    Wall {
        body: map.model_196
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RelayTrigger {
        targetname: "kill_deadend"
        position: Qt.vector3d(-1.12, -17.59, 5.57)
        killtarget: "deadend"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "kill_bustguy"
        position: Qt.vector3d(-14.51, -16.15, -10.8)
        killtarget: "bustguy"
    }
}
