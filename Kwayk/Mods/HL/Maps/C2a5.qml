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
    chaptertitle: "C2A5TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a5/maps/lightmap.png")
    }

    Assets.C2a5_map {
        id: map
    }

    Assets.C2a5_map_hull0 {
        id: hull
    }

    Assets.C2a5_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
    }

    Player {
        id: player
        position: Qt.vector3d(-6.08, 0.96, -18.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-65, 45, 0)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 180
        renderfx: 4
    }

    Ladder {
        brush: map.model_2
        mins: Qt.vector3d(-9.04, -5.28, 9.67)
        maxs: Qt.vector3d(-8.72, 0, 9.7)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-15.6, 2.96, -20.96)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-13.6, 2.96, -17.92)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-10, 2.96, -17)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-6.24, 2.96, -17)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "valve_1"
        position: Qt.vector3d(-9.84, 0.88, 11.6)
        targets: [{ name: "turbines", delay: 0 }, { name: "turbine_wav", delay: 0 }, { name: "suck_1", delay: 0 }, { name: "valve_2", delay: 0 }, { name: "rise_1", delay: 0 }, { name: "green_1", delay: 0 }, { name: "red_1", delay: 0 }]
    }

    Light {
        targetname: "red_1"
        position: Qt.vector3d(-9.84, 0.6, 11.52)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "green_1"
        position: Qt.vector3d(-9.84, 0.6, 11.7)
        style: 33
    }

    Door {
        body: map.model_4
        targetname: "turbines"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 10
        lip: 0
        wait: -1
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-0.4, -13.6, 4.64)
        maxs: Qt.vector3d(0, -12, 8.8)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ichthyosaur {
        position: Qt.vector3d(-4.8, -11.2, 3.36)
        eulerRotation: Qt.vector3d(0, 147, 0)
        spawnflags: 4
    }

    Button {
        body: map.model_6
        target: "valve_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.74
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-9.92, 0, 11.36)
        maxs: Qt.vector3d(-9.74, 0.72, 11.84)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-65, 45, 0)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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
        rendermode: 4
        renderamt: 255
    }

    PushTrigger {
        brush: map.model_24
        movedir: Qt.vector3d(1, 0, 0)
        speed: 5.5
        mins: Qt.vector3d(-0.64, -13.52, 4.96)
        maxs: Qt.vector3d(5.44, -12.16, 5.92)
    }

    PushTrigger {
        brush: map.model_25
        movedir: Qt.vector3d(1, 0, 0)
        speed: 5.5
        mins: Qt.vector3d(-0.64, -13.52, 7.52)
        maxs: Qt.vector3d(5.44, -12.16, 8.48)
    }

    PathCorner {
        targetname: "ick"
        target: "ick01"
        position: Qt.vector3d(-24.62, -3.87, 12.91)
    }

    PathCorner {
        targetname: "ick01"
        target: "ick02"
        position: Qt.vector3d(-21.95, -3.87, 7.58)
    }

    PathCorner {
        targetname: "ick02"
        target: "ick03"
        position: Qt.vector3d(-22.87, -3.87, 15.23)
    }

    PathCorner {
        targetname: "ick03"
        target: "ick04"
        position: Qt.vector3d(-17.42, -3.87, 5.2)
    }

    PathCorner {
        targetname: "ick04"
        target: "ick"
        position: Qt.vector3d(-17.13, -3.87, 13.53)
    }

    InfoDecal {
        position: Qt.vector3d(2.55, 0.32, -17.12)
        source: "decals/_crack2.png"
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-65, 45, 0)
    }

    ChangeLevelTrigger {
        body: map.model_26
        nextMap: "c2a4g"
        landmark: "c2a4gc2a5"
    }

    InfoLandmark {
        targetname: "c2a4gc2a5"
        position: Qt.vector3d(-4.56, 2.48, -18.48)
    }

    Door {
        body: map.model_27
        targetname: "g_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        lip: 0.16
        wait: 1
        movesnd: 6
        stopsnd: 7
        spawnflags: 4
        mins: Qt.vector3d(-5.08, 0.32, -19.36)
        maxs: Qt.vector3d(-4.84, 2.08, -18.48)
    }

    Door {
        body: map.model_28
        targetname: "g_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        lip: 0.16
        wait: 1
        movesnd: 6
        stopsnd: 7
        spawnflags: 4
        mins: Qt.vector3d(-5.08, 0.32, -18.48)
        maxs: Qt.vector3d(-4.84, 2.08, -17.6)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_30
        mins: Qt.vector3d(32.56, -13.12, -7.36)
        maxs: Qt.vector3d(32.78, -11.52, -7.14)
    }

    EnvSound {
        position: Qt.vector3d(33.84, -10, -9.36)
        radius: 2.56
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(33.84, -10, -10.96)
        radius: 2.56
        roomtype: 22
    }

    Water {
        body: map.model_31
        targetname: "rise_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: -0.32
        wait: -1
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        spawnflags: 1
        renderamt: 120
        rendercolor: "#052319"
        mins: Qt.vector3d(-0.32, -14.08, -2.88)
        maxs: Qt.vector3d(14.08, -12.8, 16.64)
    }

    Water {
        body: map.model_32
        targetname: "rise_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: -0.32
        wait: -1
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        spawnflags: 1
        renderamt: 120
        rendercolor: "#052319"
        mins: Qt.vector3d(14.08, -14.08, -5.44)
        maxs: Qt.vector3d(27.52, -12.8, 11.52)
    }

    Water {
        body: map.model_33
        targetname: "rise_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: -0.32
        wait: -1
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        spawnflags: 1
        renderamt: 120
        rendercolor: "#052319"
        mins: Qt.vector3d(27.52, -14.08, -14.4)
        maxs: Qt.vector3d(34.24, -12.8, 5.12)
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

    Illusionary {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Friction {
        body: map.model_40
        modifier: 0
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.12, -12, -2.88)
        maxs: Qt.vector3d(8, -1.44, 15.36)
    }

    PushTrigger {
        brush: map.model_41
        targetname: "suck_1"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(5.6, -13.52, 0.48)
        maxs: Qt.vector3d(20.64, -12.64, 13.92)
    }

    PushTrigger {
        brush: map.model_42
        targetname: "suck_1"
        movedir: Qt.vector3d(0.7071, 0, -0.7071)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(20.48, -13.52, -1.44)
        maxs: Qt.vector3d(27.52, -12.64, 7.52)
    }

    PushTrigger {
        brush: map.model_43
        targetname: "suck_1"
        movedir: Qt.vector3d(0.7071, 0, -0.7071)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(27.52, -13.52, -7.04)
        maxs: Qt.vector3d(32.96, -12.64, 1.92)
    }

    PushTrigger {
        brush: map.model_44
        targetname: "suck_1"
        movedir: Qt.vector3d(0.7071, 0, -0.7071)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(27.52, -13.52, -9.28)
        maxs: Qt.vector3d(32.8, -12.64, -7.04)
    }

    Friction {
        body: map.model_45
        modifier: 0
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8, -12, -2.88)
        maxs: Qt.vector3d(14.08, -1.44, 0.8)
    }

    Friction {
        body: map.model_46
        modifier: 0
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8, -12, 11.04)
        maxs: Qt.vector3d(11.52, -1.44, 15.04)
    }

    Bubbles {
        body: map.model_47
        density: 5
        frequency: 1
        angle: -1
        mins: Qt.vector3d(-8.96, -14.08, 4.8)
        maxs: Qt.vector3d(-8, -3.68, 5.6)
    }

    EnvSound {
        position: Qt.vector3d(-3.04, 2.24, -18.56)
        radius: 2.56
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-5.76, 2.24, -18.56)
        radius: 2.56
        roomtype: 21
    }

    ScientistDead {
        position: Qt.vector3d(9.6, -12.32, 2.4)
        eulerRotation: Qt.vector3d(0, 90, 0)
        pose: 1
        modelBody: 1
    }

    InfoDecal {
        position: Qt.vector3d(9.76, -12.4, 2.48)
        source: "decals/_blood2.png"
    }

    Battery {
        position: Qt.vector3d(10.64, -12.16, 2.8)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    EnvSound {
        position: Qt.vector3d(35.08, -10.64, -9.36)
        radius: 1.28
        roomtype: 5
    }

    InfoLandmark {
        targetname: "c2a5-c2a5w"
        position: Qt.vector3d(36.24, -10.8, -14.08)
    }

    ChangeLevelTrigger {
        body: map.model_48
        nextMap: "c2a5w"
        landmark: "c2a5-c2a5w"
    }

    EnvSound {
        position: Qt.vector3d(35.08, -10.64, -10.96)
        radius: 1.28
        roomtype: 5
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-65, 45, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-65, 45, 0)
    }

    Apache {
        targetname: "apache"
        target: "ap1"
        position: Qt.vector3d(29.76, 7.68, -3.2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 6
    }

    PathCorner {
        targetname: "ap1"
        target: "ap2"
        position: Qt.vector3d(23.04, 8.32, 6.4)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    PathCorner {
        targetname: "ap2"
        target: "ap1"
        position: Qt.vector3d(-23.04, 8.32, 10.24)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSequence {
        targetname: "sci_5"
        position: Qt.vector3d(11.04, 0.32, -12.56)
        entity: "meat"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 64
    }

    HumanGrunt {
        netname: "gruntsquad_fueldepot"
        position: Qt.vector3d(-3.19, 0.64, -16.79)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 4
    }

    HumanGrunt {
        netname: "gruntsquad_fueldepot"
        position: Qt.vector3d(-3.2, 0.32, -20.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
        weapons: 10
        spawnflags: 4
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

    ExplosiveBarrel {
        body: map.model_51
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_52
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_53
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_54
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_55
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_56
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_57
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_58
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-65, 45, 0)
    }

    ExplosiveBarrel {
        body: map.model_59
        damage: 150
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Sprite {
        targetname: "expl2 _sprite_5"
        position: Qt.vector3d(1.52, 4.96, -16.48)
        source: "sprites/stmbal1.png"
        frameCount: 20
        framerate: 10
        rendermode: 5
        renderamt: 250
        rendercolor: "#000000"
        spawnflags: 2
    }

    Healthkit {
        position: Qt.vector3d(3.92, 0.32, -17.44)
    }

    ExplosiveBarrel {
        body: map.model_71
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_72
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_73
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_74
        damage: 150
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Sprite {
        targetname: "expl4 _sprite_5"
        position: Qt.vector3d(6.32, 4.96, -15.84)
        source: "sprites/stmbal1.png"
        frameCount: 20
        framerate: 10
        rendermode: 5
        renderamt: 250
        rendercolor: "#000000"
        spawnflags: 2
    }

    HumanGrunt {
        netname: "gruntsquad_fueldepot"
        position: Qt.vector3d(11.52, 0.32, -9.28)
        eulerRotation: Qt.vector3d(0, 30, 0)
        spawnflags: 32
    }

    HumanGrunt {
        netname: "gruntsquad_fueldepot"
        position: Qt.vector3d(12.32, 0.32, -8.64)
        eulerRotation: Qt.vector3d(0, 30, 0)
        weapons: 5
    }

    MonsterClip {
        body: map.model_86
    }

    Breakable {
        body: map.model_87
        globalname: "c2a4g_crate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-10.24, 0.32, -17.92)
        maxs: Qt.vector3d(-9.6, 0.8, -17.28)
    }

    Breakable {
        body: map.model_88
        globalname: "c2a4g_crate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-9.6, 0.32, -18.08)
        maxs: Qt.vector3d(-8.96, 1.28, -17.44)
    }

    Breakable {
        body: map.model_89
        globalname: "c2a4g_crate3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-8.96, 0.32, -17.92)
        maxs: Qt.vector3d(-8.32, 1.28, -17.28)
    }

    Breakable {
        body: map.model_90
        globalname: "c2a4g_crate4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 13
        spawnflags: 256
        mins: Qt.vector3d(-8.32, 0.32, -18.08)
        maxs: Qt.vector3d(-7.68, 0.8, -17.44)
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ExplosiveBarrel {
        body: map.model_92
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_93
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_94
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_95
        damage: 150
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_107
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Trigger {
        body: map.model_108
    }

    Wall {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_110
        target: "jump_2"
        wait: 4
        master: "jump_2"
        spawnflags: 2
    }

    Breakable {
        body: map.model_111
        targetname: "artillery_deploy3_expl"
        globalname: "c2a4g_crate4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-0.64, -0.64, -7.04)
        maxs: Qt.vector3d(0, 0.32, -6.4)
    }

    Breakable {
        body: map.model_112
        targetname: "artillery_deploy3_expl"
        globalname: "c2a4g_crate4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(0, -0.64, -7.52)
        maxs: Qt.vector3d(0.64, -0.16, -6.88)
    }

    Breakable {
        body: map.model_113
        targetname: "artillery_deploy3_expl"
        globalname: "c2a4g_crate4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-1.28, -0.64, -7.04)
        maxs: Qt.vector3d(-0.64, -0.16, -6.4)
    }

    MultipleTrigger {
        body: map.model_114
        targetname: "mortar_triggers"
        target: "artillery_deploy1_mm"
        wait: 6
        delay: 1
    }

    MultiManager {
        targetname: "artillery_deploy1_mm"
        position: Qt.vector3d(6.08, 2.56, -7.36)
        targets: [{ name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_deploy1_expl", delay: 2 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "artillery_wav"
        position: Qt.vector3d(-0.8, 0.12, 16.64)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 49
    }

    Explosion {
        targetname: "artillery_deploy1_expl"
        position: Qt.vector3d(5.44, 2.24, -7.2)
        magnitude: 100
    }

    Sprite {
        targetname: "artillery_shotexpl_sprite"
        position: Qt.vector3d(-1.12, 0.12, 16.96)
        source: "sprites/muz8.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "artillery_wav"
        position: Qt.vector3d(-0.96, 0.12, 16.96)
        message: "weapons/sbarrel1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Sprite {
        targetname: "artillery_shotexpl"
        position: Qt.vector3d(-1.12, 0.24, 16.96)
        source: "sprites/stmbal1.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultipleTrigger {
        body: map.model_115
        targetname: "mortar_triggers"
        target: "artillery_deploy2_mm"
        wait: 6
        delay: 2
    }

    Explosion {
        targetname: "artillery_deploy2_expl"
        position: Qt.vector3d(5.6, 0, -3.84)
        magnitude: 100
    }

    MultiManager {
        targetname: "artillery_deploy2_mm"
        position: Qt.vector3d(6.24, 2.72, -4)
        targets: [{ name: "artillery_deploy2_expl", delay: 2 }, { name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_116
        targetname: "mortar_triggers"
        target: "artillery_deploy3_mm"
        wait: 7
        delay: 1.5
    }

    Explosion {
        targetname: "artillery_deploy3_expl"
        position: Qt.vector3d(0.24, 0, -6.56)
        magnitude: 100
    }

    Sprite {
        targetname: "artillery_deploy3_expl"
        position: Qt.vector3d(0.24, 0.32, -6.56)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "artillery_deploy3_mm"
        position: Qt.vector3d(0.88, 2.72, -6.72)
        targets: [{ name: "artillery_deploy3_expl", delay: 2 }, { name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_117
        targetname: "mortar_triggers"
        target: "artillery_deploy4_mm"
        wait: 4
    }

    MultiManager {
        targetname: "artillery_deploy4_mm"
        position: Qt.vector3d(1.28, 2.72, -0.08)
        targets: [{ name: "artillery_deploy4_expl", delay: 1.8 }, { name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_118
        targetname: "mortar_triggers"
        target: "artillery_deploy5_mm"
        wait: 4
    }

    Explosion {
        targetname: "artillery_deploy5_expl"
        position: Qt.vector3d(0.16, -0.32, 2.48)
        magnitude: 100
    }

    MultiManager {
        targetname: "artillery_deploy5_mm"
        position: Qt.vector3d(0.48, 2.72, 2.32)
        targets: [{ name: "artillery_deploy5_expl", delay: 1.6 }, { name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_119
        targetname: "mortar_triggers"
        target: "artillery_deploy6_mm"
        wait: 4
    }

    Explosion {
        targetname: "artillery_deploy6_expl"
        position: Qt.vector3d(-0.32, -0.32, 5.6)
        magnitude: 100
    }

    MultiManager {
        targetname: "artillery_deploy6_mm"
        position: Qt.vector3d(0, 2.72, 5.44)
        targets: [{ name: "artillery_deploy6_expl", delay: 1.4 }, { name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_120
        targetname: "mortar_triggers"
        target: "artillery_deploy7_mm"
        wait: 4
    }

    MultipleTrigger {
        body: map.model_121
        targetname: "mortar_triggers"
        target: "artillery_deploy8 _mm"
        wait: 4
    }

    Explosion {
        targetname: "artillery_deploy7_expl"
        position: Qt.vector3d(0, -0.32, 10.24)
        magnitude: 100
    }

    MultiManager {
        targetname: "artillery_deploy7_mm"
        position: Qt.vector3d(0.32, 2.72, 10.08)
        targets: [{ name: "artillery_deploy7_expl", delay: 1 }, { name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    Explosion {
        targetname: "artillery_deploy4_expl"
        position: Qt.vector3d(0.64, -0.32, 0.08)
        magnitude: 100
    }

    Explosion {
        targetname: "artillery_deploy8_expl"
        position: Qt.vector3d(0.8, -0.32, 13.12)
        magnitude: 100
    }

    MultiManager {
        targetname: "artillery_deploy8_mm"
        position: Qt.vector3d(1.12, 2.72, 12.96)
        targets: [{ name: "artillery_deploy8_expl", delay: 0.8 }, { name: "artillery_shotexpl_sprite#1", delay: 0.05 }, { name: "artillery_shotexpl_sprite", delay: 0 }, { name: "artillery_wav", delay: 0 }, { name: "artillery_shotexpl", delay: 0 }]
    }

    HumanGrunt {
        targetname: "grunt_bridgerunner"
        position: Qt.vector3d(-9.52, 0, 11.84)
        eulerRotation: Qt.vector3d(0, -112, 0)
        spawnflags: 128
    }

    AlienSlave {
        targetname: "slave_bridgerunner"
        position: Qt.vector3d(-9.52, 0, 11.2)
        eulerRotation: Qt.vector3d(0, -112, 0)
        spawnflags: 128
    }

    ScriptedSequence {
        targetname: "slave_bridgerunner_seqa"
        target: "slave_bridgerunner_seqb"
        position: Qt.vector3d(-8.88, 0, 11.52)
        entity: "slave_bridgerunner"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 248
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "grunt_bridgerunner_seqa"
        target: "grunt_bridgerunner_seqb"
        position: Qt.vector3d(-8.88, 0, 12.16)
        entity: "grunt_bridgerunner"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 248
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "grunt_bridgerunner_seqc"
        position: Qt.vector3d(0.96, -0.64, 17.44)
        entity: "grunt_bridgerunner"
        moveTo: 2
        radius: 5.12
        angle: 356
        spawnflags: 98
    }

    ScriptedSequence {
        targetname: "grunt_bridgerunner_seqb"
        target: "bridgebreak_mm"
        position: Qt.vector3d(-2.72, -0.48, 13.6)
        entity: "grunt_bridgerunner"
        play: "drop_grenade"
        moveTo: 2
        radius: 5.12
        angle: 248
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "slave_bridgerunner_seqb"
        position: Qt.vector3d(-3.04, -0.44, 13.28)
        entity: "slave_bridgerunner"
        moveTo: 2
        radius: 5.12
        angle: 248
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_122
        target: "apache"
    }

    MultiManager {
        targetname: "bridgebreak_mm"
        position: Qt.vector3d(-2.72, 0, 13.28)
        targets: [{ name: "killslaverelay", delay: 1.8 }, { name: "bridgebreak_pain#1", delay: 2 }, { name: "bridgebreak_pain", delay: 1.8 }, { name: "bridgebreak_expl4", delay: 2.1 }, { name: "bridgebreak_expl3", delay: 2 }, { name: "bridgebreak_expl2", delay: 1.9 }, { name: "bridgebreak_expl1", delay: 1.8 }, { name: "bridgebreak_break_relay", delay: 2 }, { name: "grunt_bridgerunner_seqc", delay: 0 }]
    }

    Wall {
        body: map.model_123
        targetname: "bridgebreak_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_124
        targetname: "bridgebreak_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_125
        targetname: "bridgebreak_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 4
        renderamt: 255
    }

    RelayTrigger {
        targetname: "bridgebreak_break_relay"
        target: "bridgebreak_breakable"
        position: Qt.vector3d(-2.72, 0, 12.96)
        triggerstate: 1
        killtarget: "bridgebreak_break"
    }

    Breakable {
        body: map.model_126
        targetname: "bridgebreak_breakable"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.04, -1.12, 11.12)
        maxs: Qt.vector3d(-1.92, 0, 14.4)
    }

    Explosion {
        targetname: "bridgebreak_expl1"
        position: Qt.vector3d(-3.84, 0.64, 12.96)
        magnitude: 200
    }

    Explosion {
        targetname: "bridgebreak_expl2"
        position: Qt.vector3d(-4.64, 0.8, 12.64)
        magnitude: 200
    }

    Explosion {
        targetname: "bridgebreak_expl3"
        position: Qt.vector3d(-5.44, 0.96, 12.32)
        magnitude: 200
    }

    Explosion {
        targetname: "bridgebreak_expl4"
        position: Qt.vector3d(-6.4, 0.96, 12)
        magnitude: 200
    }

    HurtTrigger {
        body: map.model_127
        targetname: "bridgebreak_pain"
        dmg: 100000
        spawnflags: 2
    }

    Wall {
        body: map.model_128
        targetname: "bridgebreak_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_129
        targetname: "mortarpit_breakable"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-2.56, 0.24, 16.8)
        maxs: Qt.vector3d(-0.64, 0.4, 18.88)
    }

    Breakable {
        body: map.model_130
        target: "mortarpit_breakable_relay"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 1
        mins: Qt.vector3d(-2.08, -0.08, 17.12)
        maxs: Qt.vector3d(-1.12, 0.32, 18)
    }

    RelayTrigger {
        targetname: "mortarpit_breakable_relay"
        target: "mortarpit_breakable"
        position: Qt.vector3d(-1.28, 0.16, 16.64)
        triggerstate: 1
        killtarget: "mortar_triggers"
    }

    AmbientGeneric {
        targetname: "turbine_wav"
        position: Qt.vector3d(-9.44, 1.04, 11.6)
        message: "ambience/industrial4.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "turbine_wav"
        position: Qt.vector3d(-9.6, 1.04, 11.6)
        message: "plats/bigstop1.wav"
        soundLength: 2.2
        health: 10
        spawnflags: 49
    }

    MomentaryDoor {
        body: map.model_131
        targetname: "turbine_doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.1
        lip: 0.24
        stopsnd: 6
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-3.36, -11.92, 4.64)
        maxs: Qt.vector3d(-1.76, -11.76, 8.8)
    }

    MomentaryRotatingButton {
        body: map.model_132
        target: "turbine_doors"
        position: Qt.vector3d(-2.88, -10.93, 6.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 360
        speed: 35
        returnspeed: 45
        spawnflags: 144
        mins: Qt.vector3d(-0.02, -0.11, -0.11)
        maxs: Qt.vector3d(0, 0.11, 0.11)
    }

    Rotating {
        body: map.model_133
        targetname: "turbines"
        position: Qt.vector3d(-1.34, -12.8, 5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 550
        fanfriction: 20
        sounds: 2
        looped: true
        volume: 10
        spawnflags: 569
    }

    Rotating {
        body: map.model_134
        targetname: "turbines"
        position: Qt.vector3d(-1.34, -12.8, 8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 600
        fanfriction: 20
        sounds: 2
        looped: true
        volume: 10
        spawnflags: 569
    }

    Explosion {
        targetname: "mortarpit_breakable"
        position: Qt.vector3d(-1.12, 0.96, 18.56)
        magnitude: 350
    }

    Explosion {
        targetname: "mortarpit_breakable"
        position: Qt.vector3d(-2.24, 0.96, 17.28)
        magnitude: 350
    }

    Breakable {
        body: map.model_135
        targetname: "mortarpit_breakable"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        mins: Qt.vector3d(-2.56, -0.64, 16.8)
        maxs: Qt.vector3d(-0.48, 0.72, 18.88)
    }

    InfoDecal {
        position: Qt.vector3d(-1.49, -0.36, 18.88)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.45, -0.53, 18.88)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.36, -0.64, 17.72)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.08, -0.64, 17.42)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.9, -0.64, 18.38)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.56, 0.1, 17.51)
        source: "decals/_scorch2.png"
    }

    Explosion {
        targetname: "mortarpit_breakable"
        position: Qt.vector3d(-0.32, 0.32, 17.76)
        magnitude: 350
    }

    Explosion {
        targetname: "mortarpit_breakable"
        position: Qt.vector3d(-1.6, 0.32, 16.48)
        magnitude: 350
    }

    Trigger {
        body: map.model_136
    }

    Trigger {
        body: map.model_137
    }

    OnceTrigger {
        body: map.model_138
        target: "bridgerunner_seqs"
    }

    HealthCharger {
        body: map.model_139
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-9.04, 0.32, 10.56)
        maxs: Qt.vector3d(-8.72, 0.8, 10.64)
    }

    Healthkit {
        position: Qt.vector3d(4.32, 0.32, -16.8)
    }

    Illusionary {
        body: map.model_140
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_141
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MonsterClip {
        body: map.model_142
    }

    MonsterClip {
        body: map.model_143
    }

    Button {
        body: map.model_144
        target: "g_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 2
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-5.48, 0.64, -17.52)
        maxs: Qt.vector3d(-5.44, 0.88, -17.36)
    }

    Button {
        body: map.model_145
        target: "g_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 2
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-3.36, 0.64, -17.2)
        maxs: Qt.vector3d(-3.32, 0.88, -17.04)
    }

    MultiManager {
        targetname: "bridgerunner_seqs"
        position: Qt.vector3d(3.84, 1.76, -3.2)
        targets: [{ name: "slave_bridgerunner_seqa", delay: 4 }, { name: "grunt_bridgerunner_seqa", delay: 0 }]
    }

    Illusionary {
        body: map.model_146
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_147
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_148
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_150
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_151
    }

    Door {
        body: map.model_152
        targetname: "unopenable"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        lockedSound: 2
        spawnflags: 512
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.64, -0.64, 19.28)
        maxs: Qt.vector3d(2.88, 1.28, 19.36)
    }

    Healthkit {
        position: Qt.vector3d(4.32, 0.32, -17.28)
    }

    Healthkit {
        position: Qt.vector3d(3.36, 0.32, -20.32)
    }

    RelayTrigger {
        targetname: "killslaverelay"
        position: Qt.vector3d(-2.72, 0, 12.64)
        triggerstate: 1
        killtarget: "slave_bridgerunner"
    }

    ExplosiveBarrel {
        body: map.model_153
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

}
