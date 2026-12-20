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

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a5g/maps/lightmap.png")
    }

    Assets.C2a5g_map {
        id: map
    }

    Assets.C2a5g_map_hull0 {
        id: hull
    }

    Assets.C2a5g_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5g/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 35, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-4.99, -15.46, -0.64)
        source: "decals/_crack2.png"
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

    InfoDecal {
        position: Qt.vector3d(-16.83, -19.28, -22.72)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.82, -19.28, -24)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.63, -19.28, -22.72)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.62, -19.28, -24)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.43, -19.28, -24)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.17, -19.28, -22.72)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.16, -19.28, -24)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.97, -19.28, -22.72)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.96, -19.28, -24)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.77, -19.28, -24)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.77, -19.28, -22.72)
        source: "decals/_tire1.png"
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderamt: 255
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-18.42, -19.28, -22.72)
        source: "decals/_tire1.png"
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c2a5g/c3a1"
        position: Qt.vector3d(-25.01, -18.81, -26.24)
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

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_19
        nextMap: "c3a1"
        landmark: "c2a5g/c3a1"
    }

    RotatingDoor {
        body: map.model_20
        targetname: "girder"
        position: Qt.vector3d(-30.09, -15.42, 2.73)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 43
        speed: 75
        wait: -1
        dmg: 1000
        spawnflags: 144
    }

    OnceTrigger {
        body: map.model_21
        target: "ceiling_cave1"
    }

    Breakable {
        body: map.model_22
        targetname: "wall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-30.32, -16.16, -0.43)
        maxs: Qt.vector3d(-29.84, -15.12, -0.2)
    }

    Breakable {
        body: map.model_23
        targetname: "ceiling2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-30.32, -15.54, 0.49)
        maxs: Qt.vector3d(-29.77, -15.31, 2.76)
    }

    Breakable {
        body: map.model_24
        targetname: "ceiling1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-30.32, -15.54, -0.2)
        maxs: Qt.vector3d(-29.77, -15.31, 1.06)
    }

    Breakable {
        body: map.model_25
        targetname: "ceiling3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(-29.91, -15.46, 0.84)
        maxs: Qt.vector3d(-29.68, -15.28, 2.21)
    }

    Breakable {
        body: map.model_26
        targetname: "ceiling4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-30.32, -15.54, 1.53)
        maxs: Qt.vector3d(-30.08, -15.33, 2.2)
    }

    InfoDecal {
        targetname: "crack3"
        position: Qt.vector3d(-30.05, -15.73, -0.56)
        source: "decals/_crack2.png"
    }

    Breakable {
        body: map.model_27
        targetname: "ceiling_cave2"
        target: "ceiling_cave2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-32.52, -15.8, -2.76)
        maxs: Qt.vector3d(-31.37, -15.4, -1.8)
    }

    OnceTrigger {
        body: map.model_28
        target: "ceiling_cave2"
    }

    Breakable {
        body: map.model_29
        targetname: "ceiling_cave2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 4
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(-33.28, -15.84, -3.08)
        maxs: Qt.vector3d(-32.79, -15.46, -2.68)
    }

    Breakable {
        body: map.model_30
        targetname: "ceiling_cave2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 4
        delay: 6
        spawnflags: 1
        mins: Qt.vector3d(-33.28, -16.7, -14.72)
        maxs: Qt.vector3d(-32, -15.7, -8.32)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Shake {
        targetname: "ceiling_cave2"
        position: Qt.vector3d(-31.44, -17.04, -5.84)
        amplitude: 8
        frequency: 60
        duration: 1
        radius: 5
    }

    Shake {
        targetname: "ceiling_cave2a"
        position: Qt.vector3d(-32.56, -17.52, -11.76)
        amplitude: 16
        frequency: 200
        duration: 3
        radius: 5
        spawnflags: 1
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(30.06, -17.04, -4.96)
        source: "decals/_capsn.png"
    }

    InfoDecal {
        position: Qt.vector3d(29.82, -17.04, -4.96)
        source: "decals/_capso.png"
    }

    InfoDecal {
        position: Qt.vector3d(29.26, -17.04, -4.96)
        source: "decals/_capsp.png"
    }

    InfoDecal {
        position: Qt.vector3d(29.02, -17.04, -4.96)
        source: "decals/_capsa.png"
    }

    InfoDecal {
        position: Qt.vector3d(28.78, -17.04, -4.96)
        source: "decals/_capsr.png"
    }

    InfoDecal {
        position: Qt.vector3d(28.54, -17.04, -4.96)
        source: "decals/_capsk.png"
    }

    InfoDecal {
        position: Qt.vector3d(28.3, -17.04, -4.96)
        source: "decals/_capsi.png"
    }

    InfoDecal {
        position: Qt.vector3d(28.06, -17.04, -4.96)
        source: "decals/_capsn.png"
    }

    InfoDecal {
        position: Qt.vector3d(27.82, -17.04, -4.96)
        source: "decals/_capsg.png"
    }

    InfoDecal {
        position: Qt.vector3d(25.42, -17.04, -4.96)
        source: "decals/_capsn.png"
    }

    InfoDecal {
        position: Qt.vector3d(25.18, -17.04, -4.96)
        source: "decals/_capso.png"
    }

    InfoDecal {
        position: Qt.vector3d(24.62, -17.04, -4.96)
        source: "decals/_capsp.png"
    }

    InfoDecal {
        position: Qt.vector3d(24.38, -17.04, -4.96)
        source: "decals/_capsa.png"
    }

    InfoDecal {
        position: Qt.vector3d(24.14, -17.04, -4.96)
        source: "decals/_capsr.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.9, -17.04, -4.96)
        source: "decals/_capsk.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.66, -17.04, -4.96)
        source: "decals/_capsi.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.42, -17.04, -4.96)
        source: "decals/_capsn.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.18, -17.04, -4.96)
        source: "decals/_capsg.png"
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(24.96, -17.6, -9.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_45
        targetname: "dumpster"
        target: "dumpster_shatter_sound"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 5
        spawnflags: 1
        mins: Qt.vector3d(27, -18.2, -5.76)
        maxs: Qt.vector3d(27.48, -17.56, -5.43)
    }

    MonsterClip {
        body: map.model_46
    }

    MonsterClip {
        body: map.model_47
    }

    MonsterClip {
        body: map.model_48
    }

    MonsterClip {
        body: map.model_49
    }

    MonsterClip {
        body: map.model_50
    }

    MonsterClip {
        body: map.model_51
    }

    ChangeLevelTrigger {
        body: map.model_52
        nextMap: "c2a5f"
        landmark: "c2a5ftog"
    }

    InfoLandmark {
        targetname: "c2a5ftog"
        position: Qt.vector3d(23.2, -17.16, -11.38)
    }

    RotatingDoor {
        body: map.model_53
        targetname: "powerbox_shards"
        position: Qt.vector3d(-23.74, -17.04, -12.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        spawnflags: 146
        rendermode: 4
        renderamt: 255
    }

    WallToggle {
        body: map.model_54
        targetname: "powerbox_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-25.28, -17.04, -13.58)
        maxs: Qt.vector3d(-24.32, -16.67, -11.34)
    }

    WallToggle {
        body: map.model_55
        targetname: "powerbox_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-25.28, -17.04, -13.58)
        maxs: Qt.vector3d(-24.32, -15.84, -11.34)
    }

    Breakable {
        body: map.model_56
        target: "powerbox_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-25.28, -15.83, -13.58)
        maxs: Qt.vector3d(-24.32, -15.76, -11.34)
    }

    AmbientGeneric {
        targetname: "pod_sound_1"
        position: Qt.vector3d(-7.65, -16.44, -8.88)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    MomentaryDoor {
        body: map.model_57
        targetname: "bar2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.15
        lip: 0.96
        movesnd: 1
        stopsnd: 6
        rendermode: 5
        renderamt: 96
        mins: Qt.vector3d(-15.66, -13.38, -11)
        maxs: Qt.vector3d(-15.56, -13.37, -9.9)
    }

    Wall {
        body: map.model_58
        targetname: "table"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MomentaryDoor {
        body: map.model_59
        targetname: "bar1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.15
        lip: 1.1
        movesnd: 1
        stopsnd: 6
        rendermode: 5
        renderamt: 96
        mins: Qt.vector3d(-16.52, -13.38, -10)
        maxs: Qt.vector3d(-15.56, -13.37, -9.9)
    }

    MomentaryRotatingButton {
        body: map.model_60
        targetname: "xcontroller"
        target: "bar1"
        position: Qt.vector3d(-15.37, -13.4, -10.81)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 22
        returnspeed: 0
        sounds: 3
        spawnflags: 128
        mins: Qt.vector3d(-0.01, -0.04, -0.04)
        maxs: Qt.vector3d(0.01, 0.05, 0.05)
    }

    MomentaryRotatingButton {
        body: map.model_61
        targetname: "ycontroller"
        target: "bar2"
        position: Qt.vector3d(-15.34, -13.41, -10.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
        distance: 90
        speed: 22
        returnspeed: 0
        sounds: 3
        spawnflags: 64
        mins: Qt.vector3d(-0.07, -0.03, -0.01)
        maxs: Qt.vector3d(0.02, 0.06, 0.01)
    }

    Button {
        body: map.model_62
        targetname: "table"
        target: "mortars"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-15.39, -13.42, -10.47)
        maxs: Qt.vector3d(-15.35, -13.38, -10.43)
    }

    MortarField {
        body: map.model_63
        targetname: "mortars"
        control: 2
        count: 6
        spread: 0.96
        xController: "xcontroller"
        yController: "ycontroller"
        mins: Qt.vector3d(-29.94, -0.8, -20.03)
        maxs: Qt.vector3d(-4.16, -0.48, 5.3)
    }

    AmbientGeneric {
        targetname: "radio1"
        position: Qt.vector3d(-15.79, -13.44, -11.32)
        message: "hgrunt/c2a5_hg_lebuz.wav"
        soundLength: 19.3
        health: 10
        spawnflags: 49
    }

    WallToggle {
        body: map.model_64
        targetname: "wall_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-27.84, -17.04, -5.92)
        maxs: Qt.vector3d(-20.56, -14.4, -5.78)
    }

    Shooter {
        targetname: "wall_shards"
        position: Qt.vector3d(-23.06, -14.89, -5.95)
        movedir: Qt.vector3d(0.4695, 0, -0.8829)
        count: 6
        speed: 3.5
        variance: 0.5
        life: 1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "wall_shards"
        position: Qt.vector3d(-25.12, -14.89, -5.94)
        movedir: Qt.vector3d(0.4695, 0, -0.8829)
        count: 6
        speed: 3.5
        variance: 0.5
        life: 1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "wall_shards"
        position: Qt.vector3d(-24.21, -16.36, -5.94)
        movedir: Qt.vector3d(0.0523, 0, -0.9986)
        count: 6
        speed: 3.5
        variance: 0.5
        life: 1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    WallToggle {
        body: map.model_65
        targetname: "wall_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-27.84, -17.04, -5.92)
        maxs: Qt.vector3d(-20.56, -14.4, -5.78)
    }

    WallToggle {
        body: map.model_66
        targetname: "wall_shards2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-20.14, -17.04, -5.28)
        maxs: Qt.vector3d(-20, -14.4, -0.44)
    }

    WallToggle {
        body: map.model_67
        targetname: "wall_shards2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-20.14, -17.04, -5.28)
        maxs: Qt.vector3d(-20, -14.4, -0.44)
    }

    Shooter {
        targetname: "wall_shards2"
        position: Qt.vector3d(-19.99, -16.37, -3.16)
        movedir: Qt.vector3d(0.0523, 0, -0.9986)
        count: 6
        speed: 3.5
        variance: 0.5
        life: 1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "wall_shards2"
        position: Qt.vector3d(-19.98, -14.9, -1.05)
        movedir: Qt.vector3d(0.4695, 0, -0.8829)
        count: 6
        speed: 3.5
        variance: 0.5
        life: 1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_68
        target: "wall_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-27.84, -17.04, -5.78)
        maxs: Qt.vector3d(-20.56, -17.03, -5.06)
    }

    Breakable {
        body: map.model_69
        target: "wall_shards2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-20.7, -17.04, -4.76)
        maxs: Qt.vector3d(-20.14, -17.03, -0.48)
    }

    Breakable {
        body: map.model_70
        target: "wall_shards3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-20.7, -17.04, 0.16)
        maxs: Qt.vector3d(-20.14, -17.03, 2.92)
    }

    WallToggle {
        body: map.model_71
        targetname: "wall_shards3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-20.11, -17.04, -0.44)
        maxs: Qt.vector3d(-20.04, -14.4, 2.92)
    }

    WallToggle {
        body: map.model_72
        targetname: "wall_shards3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-20.11, -17.04, 2.38)
        maxs: Qt.vector3d(-20.04, -14.61, 2.92)
    }

    WallToggle {
        body: map.model_73
        targetname: "bunkerdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-28.16, -17.04, -0.2)
        maxs: Qt.vector3d(-25.6, -15.28, 2.76)
    }

    Breakable {
        body: map.model_74
        target: "bunkerdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-27.38, -15.82, -0.2)
        maxs: Qt.vector3d(-25.84, -15.76, 2.76)
    }

    MultiManager {
        targetname: "powerbox_shards"
        position: Qt.vector3d(-24.9, -14.78, -14.82)
        targets: [{ name: "tower_exposion_sprite", delay: 0 }, { name: "tower_boom", delay: 0 }, { name: "tower_shake", delay: 0 }, { name: "tower_flash", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "tower_boom"
        position: Qt.vector3d(-23.86, -15.26, -14.58)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "tower_shake"
        position: Qt.vector3d(-24.18, -15.26, -14.58)
        amplitude: 16
        frequency: 255
        duration: 5
        radius: 5
        spawnflags: 1
    }

    Fade {
        targetname: "tower_flash"
        position: Qt.vector3d(-24.18, -15.26, -14.26)
        rendercolor: "#ffffff"
        renderamt: 255
        holdtime: 0
        duration: 0.3
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "tower_boom"
        position: Qt.vector3d(-23.86, -15.26, -15.22)
        message: "ambience/rocketrumble1.wav"
        looped: true
        health: 10
        fadeout: 50
        spawnflags: 49
    }

    Sprite {
        targetname: "tower_exposion_sprite"
        position: Qt.vector3d(-23.5, -14.24, -12.35)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    HumanGruntDead {
        position: Qt.vector3d(-14.7, -13.6, -11.14)
        eulerRotation: Qt.vector3d(0, 54, 0)
        modelBody: 3
    }

    OnceTrigger {
        body: map.model_75
        target: "radio1"
    }

    WallToggle {
        body: map.model_76
        targetname: "wall_shards3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-20, -17.2, -0.44)
        maxs: Qt.vector3d(-19.85, -17.04, 2.92)
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Healthkit {
        position: Qt.vector3d(-15.04, -13.6, -10.75)
    }

    Healthkit {
        position: Qt.vector3d(-15.48, -13.6, -11.67)
    }

    Healthkit {
        position: Qt.vector3d(-14.82, -13.6, -9.91)
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_79
        mins: Qt.vector3d(-17.02, -20.4, -1.23)
        maxs: Qt.vector3d(-15.95, -17.04, -0.5)
    }

    RelayTrigger {
        targetname: "radio1"
        target: "garg_break1"
        position: Qt.vector3d(-14.88, -13.38, -12.23)
        delay: 19
    }

    ScriptedSequence {
        targetname: "garg_break2"
        target: "garg_break3_relay"
        position: Qt.vector3d(-9.04, -17.05, -2.24)
        entity: "terror"
        play: "bust"
        moveTo: 2
        radius: 5.12
        angle: 90
        spawnflags: 64
    }

    ScriptedSequence {
        targetname: "garg_break1"
        target: "garg_break_mm"
        position: Qt.vector3d(-9.04, -17.05, -2.24)
        entity: "terror"
        moveTo: 2
        radius: 5.12
        angle: 90
        spawnflags: 64
    }

    MultiManager {
        targetname: "garg_break_mm"
        position: Qt.vector3d(-9.06, -16.68, -2.8)
        targets: [{ name: "garg_door_gibs", delay: 1 }, { name: "garg_break2", delay: 0 }, { name: "garg_door", delay: 1 }]
    }

    Door {
        body: map.model_80
        targetname: "garg_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 99.99
        lip: 0
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-10.37, -18.56, -4)
        maxs: Qt.vector3d(-10.05, -14.4, -0.64)
    }

    WallToggle {
        body: map.model_81
        targetname: "garg_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-10.37, -17.04, -4)
        maxs: Qt.vector3d(-10.05, -14.4, -0.64)
    }

    Healthkit {
        position: Qt.vector3d(-8.47, -17.04, -6.1)
    }

    BarneyDead {
        position: Qt.vector3d(-7.69, -17.04, -5.57)
        eulerRotation: Qt.vector3d(0, 54, 0)
        pose: 1
    }

    Healthkit {
        position: Qt.vector3d(-8.03, -17.04, -5.18)
    }

    Healthkit {
        position: Qt.vector3d(-7.81, -17.04, -4.34)
    }

    AutoTrigger {
        target: "garg_door"
        position: Qt.vector3d(-11.72, -16.48, 0.2)
        delay: 5
        spawnflags: 1
    }

    Breakable {
        body: map.model_82
        targetname: "garg_door_gibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.38, -15.19, -4)
        maxs: Qt.vector3d(-10.37, -14.4, -0.64)
    }

    Door {
        body: map.model_83
        targetname: "pod_pop_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-14.4, -16.84, -13.92)
        maxs: Qt.vector3d(-12.48, -16.51, -12)
    }

    PushTrigger {
        brush: map.model_84
        target: "pod_push_2"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 20
        mins: Qt.vector3d(-14.4, -17.04, -13.92)
        maxs: Qt.vector3d(-12.48, -15.4, -12)
    }

    MultiManager {
        targetname: "pod_push_mm2"
        position: Qt.vector3d(-14.79, -16.8, -14.12)
        targets: [{ name: "pod_sound_2", delay: 0 }, { name: "pod_pop_2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "pod_sound_2"
        position: Qt.vector3d(-13.44, -16.44, -12.96)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    ScriptedSequence {
        targetname: "garg_break3"
        position: Qt.vector3d(-11.86, -17.05, -2.34)
        entity: "garg"
        moveTo: 1
        radius: 5.12
        angle: 90
        spawnflags: 64
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultipleTrigger {
        body: map.model_87
        target: "pod_push_mm2"
        wait: 2
    }

    MonsterClip {
        body: map.model_88
    }

    Door {
        body: map.model_89
        targetname: "pod_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-8.61, -16.84, -9.84)
        maxs: Qt.vector3d(-6.69, -16.51, -7.92)
    }

    PushTrigger {
        brush: map.model_90
        target: "pod_push_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 20
        mins: Qt.vector3d(-8.61, -17.04, -9.84)
        maxs: Qt.vector3d(-6.69, -15.4, -7.92)
    }

    MultiManager {
        targetname: "pod_push_mm1"
        position: Qt.vector3d(-9, -16.8, -10.04)
        targets: [{ name: "pod_sound_1", delay: 0 }, { name: "pod_pop_1", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_91
        target: "pod_push_mm1"
        wait: 2
    }

    MonsterClip {
        body: map.model_92
    }

    Speaker {
        position: Qt.vector3d(-14.08, -12.88, -8.72)
        health: 10
        phrases: [
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.5 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.6 },
            { record: "ambience/distantmortar3.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.15 },
            { record: "ambience/rifle2.wav", length: 1.8, volume: 0.2 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.1 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.1 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.3 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.15 },
            { record: "ambience/biggun1.wav", length: 1.1, volume: 0.2 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.6 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.3 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.1 },
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.15 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-8.16, -12.88, -1.36)
        health: 10
        phrases: [
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.5 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.6 },
            { record: "ambience/distantmortar3.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.15 },
            { record: "ambience/rifle2.wav", length: 1.8, volume: 0.2 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.1 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.1 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.3 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.15 },
            { record: "ambience/biggun1.wav", length: 1.1, volume: 0.2 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.6 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.3 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.1 },
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.15 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-25.76, -12.88, -7.6)
        health: 10
        phrases: [
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.5 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.6 },
            { record: "ambience/distantmortar3.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.15 },
            { record: "ambience/rifle2.wav", length: 1.8, volume: 0.2 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.1 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.1 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.3 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.15 },
            { record: "ambience/biggun1.wav", length: 1.1, volume: 0.2 },
            { record: "ambience/distantmortar1.wav", length: 2.1, volume: 0.6 },
            { record: "ambience/distantmortar2.wav", length: 1.9, volume: 0.3 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.1 },
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.15 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.1 }
        ]
    }

    MultiManager {
        targetname: "ceiling_cave1"
        position: Qt.vector3d(-28.72, -16.04, -0.04)
        targets: [{ name: "beamshake", delay: 3 }, { name: "ceiling4", delay: 2 }, { name: "impact", delay: 3 }, { name: "crack3", delay: 2 }, { name: "wall1", delay: 2 }, { name: "girder", delay: 2 }, { name: "ceiling3", delay: 2 }, { name: "ceiling2", delay: 1 }, { name: "crack2", delay: 1 }, { name: "ceiling1", delay: 0 }, { name: "crack1", delay: 0 }]
    }

    InfoDecal {
        targetname: "crack2"
        position: Qt.vector3d(-29.52, -15.43, 2.2)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        targetname: "crack1"
        position: Qt.vector3d(-30.41, -15.54, 0.91)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        targetname: "crack1"
        position: Qt.vector3d(-29.7, -15.45, 0.85)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        targetname: "crack2"
        position: Qt.vector3d(-30.41, -15.54, 1.83)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        targetname: "crack3"
        position: Qt.vector3d(-30.13, -16.17, -0.2)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        targetname: "impact"
        position: Qt.vector3d(-30.03, -17.49, 0.43)
        source: "decals/_crack4.png"
    }

    Shake {
        targetname: "beamshake"
        position: Qt.vector3d(-29.52, -16.8, 0.04)
        amplitude: 8
        frequency: 80
        duration: 1
        radius: 5
    }

    Door {
        body: map.model_93
        targetname: "push"
        target: "car_grunt_smash_sound"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.5
        lip: 2.4
        wait: -1
        dmg: 1000
        mins: Qt.vector3d(30.74, -18.24, -8.22)
        maxs: Qt.vector3d(33.28, -17.2, -7.06)
    }

    OnceTrigger {
        body: map.model_94
        target: "pushcar"
    }

    RotatingDoor {
        body: map.model_95
        targetname: "kick"
        target: "dumpster"
        position: Qt.vector3d(29.09, -17.56, -5.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 75
        speed: 200
        wait: -1
        dmg: 1000
        spawnflags: 16
    }

    RotatingDoor {
        body: map.model_96
        targetname: "roll"
        target: "car_flip_sound"
        position: Qt.vector3d(16.32, -18.24, -13.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 200
        wait: -1
        dmg: 1000
        spawnflags: 82
    }

    ScriptedSequence {
        targetname: "pushcar"
        target: "kickcar"
        position: Qt.vector3d(31.9, -18.24, -6.32)
        entity: "terror"
        play: "pushcar"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "kickcar"
        position: Qt.vector3d(30.62, -18.24, -6.96)
        entity: "terror"
        play: "kickcar"
        moveTo: 1
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "rollcar"
        position: Qt.vector3d(17.18, -18.24, -10.88)
        entity: "terror"
        play: "rollcar"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_97
        target: "rollcar"
    }

    AmbientGeneric {
        targetname: "step1"
        position: Qt.vector3d(31.34, -17.68, -6.24)
        message: "garg/gar_step1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "step2"
        position: Qt.vector3d(31.34, -17.68, -6.52)
        message: "garg/gar_step2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "stomp"
        position: Qt.vector3d(30.1, -17.68, -6.88)
        message: "garg/gar_stomp1.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "stomp1"
        position: Qt.vector3d(16.78, -16.96, -12.8)
        message: "garg/gar_stomp1.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "roar1"
        position: Qt.vector3d(30.1, -17.52, -7.08)
        message: "garg/gar_alert2.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "roar2"
        position: Qt.vector3d(31.1, -17.52, -6.4)
        message: "garg/gar_alert3.wav"
        soundLength: 2.1
        health: 10
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "roar3"
        position: Qt.vector3d(17.1, -17.52, -11.52)
        message: "garg/gar_alert1.wav"
        soundLength: 3.6
        health: 10
        spawnflags: 40
    }

    Gargantua {
        targetname: "terror"
        position: Qt.vector3d(31.32, -18.24, -1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    HumanGrunt {
        position: Qt.vector3d(31.54, -18.14, -8.88)
        eulerRotation: Qt.vector3d(0, -85, 0)
        spawnflags: 16
    }

    HumanGrunt {
        position: Qt.vector3d(32.94, -18.14, -8.88)
        eulerRotation: Qt.vector3d(0, 86, 0)
        spawnflags: 16
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    WallToggle {
        body: map.model_99
        targetname: "powerbox_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-24.2, -17.04, -13.44)
        maxs: Qt.vector3d(-23.32, -16.32, -12.64)
    }

    Trigger {
        body: map.model_100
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

    MortarField {
        body: map.model_106
        targetname: "random_mortar"
        count: 3
        spread: 1.8
        mins: Qt.vector3d(-29.94, -1.12, -20.02)
        maxs: Qt.vector3d(-4.16, -0.8, 5.31)
    }

    OnceTrigger {
        body: map.model_107
        target: "random_mortar_mm"
        master: "bunkerdoor_ms"
    }

    MultiSource {
        targetname: "bunkerdoor_ms"
        position: Qt.vector3d(-26.04, -16.08, -1.04)
    }

    Light {
        targetname: "fallspot2"
        position: Qt.vector3d(-20.28, -17.04, -25.76)
        style: 32
    }

    LightSpot {
        targetname: "fallspot2"
        position: Qt.vector3d(-20.28, -17.16, -25.76)
        style: 32
    }

    LightSpot {
        targetname: "fallspot1"
        position: Qt.vector3d(-17, -17.16, -25.76)
        style: 33
    }

    Light {
        targetname: "fallspot1"
        position: Qt.vector3d(-17, -17.04, -25.76)
        style: 33
    }

    InfoDecal {
        position: Qt.vector3d(-9.33, -12.71, -16.16)
        source: "decals/_c2a5g.png"
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RelayTrigger {
        targetname: "bunkerdoor"
        target: "bunkerdoor_ms"
        position: Qt.vector3d(-25.75, -16.07, -1.22)
        triggerstate: 1
    }

    MultiManager {
        targetname: "random_mortar_mm"
        position: Qt.vector3d(-25.99, -16.06, -1.64)
        targets: [{ name: "random_mortar_loop", delay: 4 }, { name: "random_mortar", delay: 0 }]
    }

    MusicTrigger {
        body: map.model_110
        targetname: "pushcar"
        health: 13
    }

    AmbientGeneric {
        targetname: "dumpster_shatter_sound"
        position: Qt.vector3d(27.4, -17.87, -5.9)
        message: "debris/bustglass2.wav"
        soundLength: 1
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "dumpster_shatter_sound"
        position: Qt.vector3d(27.09, -17.87, -5.91)
        message: "debris/metal5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "car_grunt_smash_sound"
        position: Qt.vector3d(30.57, -17.87, -9.27)
        message: "debris/metal5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "car_grunt_smash_sound"
        position: Qt.vector3d(30.88, -17.87, -9.26)
        message: "debris/bustglass2.wav"
        soundLength: 1
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "car_flip_sound"
        position: Qt.vector3d(15.73, -17.87, -13.25)
        message: "debris/metal5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "car_flip_sound"
        position: Qt.vector3d(15.72, -17.87, -12.94)
        message: "debris/bustglass2.wav"
        soundLength: 1
        health: 10
        spawnflags: 56
    }

    MultiManager {
        targetname: "random_mortar_loop"
        position: Qt.vector3d(-25.72, -16.06, -1.64)
        targets: [{ name: "random_mortar_mm", delay: 0 }]
    }

    RelayTrigger {
        targetname: "garg_break3_relay"
        target: "garg_break3"
        position: Qt.vector3d(-9.12, -16.64, -1.44)
        delay: 2
    }

    MonsterClip {
        body: map.model_111
    }

    MonsterClip {
        body: map.model_112
    }

    MonsterClip {
        body: map.model_113
    }
}
