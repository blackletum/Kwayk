import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "'We've Got Hostiles'"
    skyname: "dusk"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a3c/maps/lightmap.png")
    }

    Assets.C1a3c_map {
        id: map
    }

    Assets.C1a3c_map_hull0 {
        id: hull
    }

    Assets.C1a3c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a3c/meshes/solid_0_hull0_mesh.mesh")
    }

    Rotating {
        body: map.model_1
        position: Qt.vector3d(9.76, -4.56, 13.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        fanfriction: 20
        sounds: 4
        looped: true
        volume: 10
        spawnflags: 3
    }

    InfoLandmark {
        targetname: "lm_c1a3_c0"
        position: Qt.vector3d(10.32, -3.28, 18.32)
    }

    ChangeLevelTrigger {
        body: map.model_2
        nextMap: "c1a3"
        landmark: "lm_c1a3_c0"
    }

    HurtTrigger {
        body: map.model_3
        dmg: 1000
        damagetype: 4
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(16.04, 1.28, 9.12)
        maxs: Qt.vector3d(16.08, 4.96, 9.44)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_7
        mins: Qt.vector3d(8.56, 1.6, 15.08)
        maxs: Qt.vector3d(8.88, 4.96, 15.12)
    }

    Door {
        body: map.model_8
        targetname: "c1a3c_collapse2_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.2
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(11.08, 1.6, 13.28)
        maxs: Qt.vector3d(11.16, 2.4, 13.92)
    }

    Pushable {
        body: map.model_9
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_10
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_11
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    ChangeLevelTrigger {
        body: map.model_12
        nextMap: "c1a3b"
        landmark: "lm_c1a3_bc"
    }

    InfoLandmark {
        targetname: "lm_c1a3_bc"
        position: Qt.vector3d(16.08, 3.36, 9.68)
    }

    Breakable {
        body: map.model_13
        targetname: "c1a3_debris07"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        mins: Qt.vector3d(9.84, 6.72, 12.84)
        maxs: Qt.vector3d(11.04, 7.36, 12.92)
    }

    Breakable {
        body: map.model_14
        targetname: "c1a3_debris07"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(8.48, 6.72, 12.84)
        maxs: Qt.vector3d(9.68, 7.36, 12.92)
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

    Player {
        id: player
        position: Qt.vector3d(15.36, 1.92, 9.28)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-45, 0, 0)
    }

    OnceTrigger {
        body: map.model_17
        target: "c1a3c_collapse_mm"
    }

    MultiManager {
        targetname: "c1a3c_collapse_mm"
        position: Qt.vector3d(16.6, 6.72, 10.16)
        targets: [{ name: "c1a3_blight01#3", delay: 3.3 }, { name: "c1a3_blight01#2", delay: 3.1 }, { name: "c1a3_blight01#1", delay: 3.2 }, { name: "c1a3_blight01", delay: 3 }, { name: "c1a3_decal01", delay: 3 }, { name: "c1a3_slab02", delay: 3.5 }, { name: "c1a3_slab01", delay: 3.5 }, { name: "c1a3_debris", delay: 3 }, { name: "c1a3_mortarx", delay: 0 }]
    }

    MortarField {
        body: map.model_18
        targetname: "c1a3_mortarx"
        control: 1
        count: 3
        spread: 1.28
        mins: Qt.vector3d(15.64, 8.24, 9.08)
        maxs: Qt.vector3d(16.32, 9.24, 9.48)
    }

    Train {
        body: map.model_19
        targetname: "c1a3_slab01"
        target: "c1a3_d02a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        dmg: 200
        mins: Qt.vector3d(15.88, 5.56, 8.8)
        maxs: Qt.vector3d(16.08, 6.48, 9.76)
    }

    Train {
        body: map.model_20
        targetname: "c1a3_slab02"
        target: "c1a3_d01a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        mins: Qt.vector3d(15.64, 5.64, 8.8)
        maxs: Qt.vector3d(15.84, 6.4, 9.76)
    }

    PathCorner {
        targetname: "c1a3_d01b"
        target: "c1a3_d01a"
        position: Qt.vector3d(15.74, 5.16, 9.28)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d01a"
        target: "c1a3_d01b"
        position: Qt.vector3d(15.74, 6.98, 9.28)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d02b"
        target: "c1a3_d02a"
        position: Qt.vector3d(15.98, 5.42, 9.28)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d02a"
        target: "c1a3_d02b"
        position: Qt.vector3d(15.98, 6.98, 9.28)
        spawnflags: 1
    }

    InfoDecal {
        targetname: "c1a3_decal01"
        position: Qt.vector3d(15.79, 5.18, 9.76)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "c1a3_decal01"
        position: Qt.vector3d(15.99, 4.91, 8.8)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "c1a3_decal01"
        position: Qt.vector3d(16.16, 5.7, 9.1)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "c1a3_decal01"
        position: Qt.vector3d(15.6, 5.28, 9.54)
        source: "decals/_scorch2.png"
    }

    Light {
        targetname: "c1a3_blight01"
        position: Qt.vector3d(15.88, 5.4, 9.28)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Light {
        targetname: "c1a3_blight02"
        position: Qt.vector3d(15.88, 5.6, 9.28)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    MultipleTrigger {
        body: map.model_21
        target: "c1a3_mortarx"
        wait: 15
        delay: 3
    }

    HealthCharger {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(12.48, 1.6, 15.12)
        maxs: Qt.vector3d(12.8, 2.08, 15.2)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_24
        mins: Qt.vector3d(10.24, -3.52, 12.72)
        maxs: Qt.vector3d(10.56, 1.04, 12.76)
    }

    AmbientGeneric {
        position: Qt.vector3d(9.76, -3.56, 13.92)
        message: "ambience/wind1.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(9.76, 5.04, 13.92)
        message: "ambience/wind1.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 4
    }

    MortarField {
        body: map.model_25
        targetname: "c1a3_mortarx2"
        control: 1
        count: 3
        spread: 1.28
        mins: Qt.vector3d(9.12, 7.84, 13.44)
        maxs: Qt.vector3d(10.08, 8.56, 14.4)
    }

    MultiManager {
        targetname: "c1a3c_collapse2_mm"
        position: Qt.vector3d(11.52, 6.72, 11.84)
        targets: [{ name: "c1a3_decal02", delay: 3 }, { name: "c1a3_slab03", delay: 3 }, { name: "c1a3_blades", delay: 4 }, { name: "c1a3_pole02", delay: 5 }, { name: "c1a3_pole01", delay: 3 }, { name: "c1a3_debris07", delay: 5 }, { name: "c1a3_debris06", delay: 4.3 }, { name: "c1a3_debris05", delay: 4 }, { name: "c1a3_debris04", delay: 3.1 }, { name: "c1a3_debris03", delay: 3.2 }, { name: "c1a3_debris02", delay: 3 }, { name: "c1a3_blight03#1", delay: 3.6 }, { name: "c1a3_blight03", delay: 3.1 }, { name: "c1a3_blight04#1", delay: 3.5 }, { name: "c1a3_blight04", delay: 3 }, { name: "c1a3_mortarx2", delay: 0 }]
    }

    Light {
        targetname: "c1a3_blight03"
        position: Qt.vector3d(9.76, 5.44, 13.92)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Light {
        targetname: "c1a3_blight04"
        position: Qt.vector3d(9.76, 5.24, 13.92)
        style: 35
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Train {
        body: map.model_26
        targetname: "c1a3_blades"
        target: "c1a3_d06a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        dmg: 200
        mins: Qt.vector3d(9.07, -1.46, 13.26)
        maxs: Qt.vector3d(10.35, -0.18, 14.63)
    }

    Breakable {
        body: map.model_27
        targetname: "c1a3_debris02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(8.48, 7.52, 12.96)
        maxs: Qt.vector3d(10.04, 7.68, 13.76)
    }

    Breakable {
        body: map.model_28
        targetname: "c1a3_debris03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(8.48, 7.52, 12.96)
        maxs: Qt.vector3d(10.04, 7.68, 14.88)
    }

    Breakable {
        body: map.model_29
        targetname: "c1a3_debris04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(9.84, 7.52, 12.96)
        maxs: Qt.vector3d(11.04, 7.68, 13.76)
    }

    Breakable {
        body: map.model_30
        targetname: "c1a3_debris05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(8.48, 6.4, 12.48)
        maxs: Qt.vector3d(11.04, 6.72, 12.96)
    }

    Breakable {
        body: map.model_31
        targetname: "c1a3_debris06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(8.48, 6.72, 12.48)
        maxs: Qt.vector3d(11.04, 7.68, 12.96)
    }

    Train {
        body: map.model_32
        targetname: "c1a3_pole01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        mins: Qt.vector3d(8.51, 0, 12.7)
        maxs: Qt.vector3d(9.14, 0.08, 13.28)
    }

    Train {
        body: map.model_33
        targetname: "c1a3_pole02"
        target: "c1a3_d04a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        mins: Qt.vector3d(9.71, -1.2, 13.82)
        maxs: Qt.vector3d(10.65, -1.12, 14.76)
    }

    Train {
        body: map.model_34
        targetname: "c1a3_slab03"
        target: "c1a3_d03a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        dmg: 100
        mins: Qt.vector3d(9.8, 7.52, 14.24)
        maxs: Qt.vector3d(11.04, 7.68, 14.88)
    }

    PathCorner {
        targetname: "c1a3_d03a"
        target: "c1a3_d03b"
        position: Qt.vector3d(10.42, 7.6, 14.56)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d03b"
        target: "c1a3_d03a"
        position: Qt.vector3d(10.42, -6, 14.56)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d04a"
        target: "c1a3_d04b"
        position: Qt.vector3d(10.16, 8.72, 14.28)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d04b"
        target: "c1a3_d04a"
        position: Qt.vector3d(10.16, -1.18, 14.28)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d05a"
        target: "c1a3_d05b"
        position: Qt.vector3d(8.82, 7.6, 12.98)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d05b"
        target: "c1a3_d05a"
        position: Qt.vector3d(8.82, 0.1, 12.98)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d06a"
        target: "c1a3_d06b"
        position: Qt.vector3d(9.6, 10.8, 13.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    PathCorner {
        targetname: "c1a3_d06b"
        target: "c1a3_d06a"
        position: Qt.vector3d(9.6, -1.04, 13.88)
        spawnflags: 1
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        mins: Qt.vector3d(9.72, 3.92, 12.64)
        maxs: Qt.vector3d(9.8, 4, 14.96)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 2
        mins: Qt.vector3d(8.48, 3.92, 13.88)
        maxs: Qt.vector3d(10.96, 4, 13.96)
    }

    InfoDecal {
        targetname: "c1a3_decal02"
        position: Qt.vector3d(8.48, 5.23, 14.42)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        targetname: "c1a3_decal02"
        position: Qt.vector3d(8.48, 6.61, 13.25)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        targetname: "c1a3_decal02"
        position: Qt.vector3d(8.48, 6.52, 13.89)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        targetname: "c1a3_decal02"
        position: Qt.vector3d(11.04, 6.87, 13.32)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        targetname: "c1a3_decal02"
        position: Qt.vector3d(11.04, 6.47, 14.6)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        targetname: "c1a3_decal02"
        position: Qt.vector3d(11.04, 6.55, 13.88)
        source: "decals/_scorch3.png"
    }

    OnceTrigger {
        body: map.model_37
        target: "c1a3c_collapse2_mm"
    }

    Spark {
        targetname: "c1a3_blight03"
        position: Qt.vector3d(10.1, 6.16, 13.88)
        spawnflags: 32
    }

    Spark {
        targetname: "c1a3_blight03"
        position: Qt.vector3d(9.5, 6.16, 14.06)
        spawnflags: 32
    }

    Spark {
        targetname: "c1a3_blight03"
        position: Qt.vector3d(9.78, 6.14, 13.62)
        spawnflags: 32
    }

    Spark {
        targetname: "c1a3_blight04"
        position: Qt.vector3d(9.66, 3.96, 13.62)
        spawnflags: 32
    }

    Spark {
        targetname: "c1a3_blight04"
        position: Qt.vector3d(10, 3.82, 14.1)
        spawnflags: 32
    }

    Spark {
        targetname: "c1a3_blight04"
        position: Qt.vector3d(9.6, -0.9, 14.1)
        spawnflags: 32
    }

    Breakable {
        body: map.model_38
        targetname: "c1a3_debris07"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        mins: Qt.vector3d(9.8, 7.52, 12.96)
        maxs: Qt.vector3d(11.04, 7.68, 14.88)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(9.6, 8, 14.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(9.6, 8, 13.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_41
        targetname: "c1a3_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(14.72, 6.72, 8.64)
        maxs: Qt.vector3d(16.32, 6.88, 9.92)
    }

    Train {
        body: map.model_42
        targetname: "c1a3_pole02"
        target: "c1a3_d04a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10, -1.64, 13.37)
        maxs: Qt.vector3d(10.32, -0.56, 15.19)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(14.8, 1.76, 9.28)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(11.36, 1.76, 14.24)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(10.88, 1.76, 14.24)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(8.96, -2.96, 15.04)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(9.76, -2.96, 16.8)
        radius: 1.28
        roomtype: 2
    }

    ArmorCharger {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(11.84, 1.6, 15.12)
        maxs: Qt.vector3d(12.16, 2.08, 15.2)
    }

    Trigger {
        body: map.model_48
    }

    MonsterMaker {
        position: Qt.vector3d(15.52, 1.29, 16)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(15.5, 1.29, 5.02)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    InfoTarget {
        targetname: "a_2"
        position: Qt.vector3d(17.08, 15.28, 29.5)
    }

    PathCorner {
        targetname: "os3b"
        target: "os3c"
        position: Qt.vector3d(9.8, 8.72, 13.9)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "os2"
        target: "os3a"
        position: Qt.vector3d(7.6, 14.24, 4.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
        speed: 5
    }

    PathCorner {
        targetname: "os4"
        target: "os5"
        position: Qt.vector3d(9.6, 13.92, 23.28)
        eulerRotation: Qt.vector3d(0, 180, -10)
        speed: 5
    }

    PathCorner {
        targetname: "os5"
        target: "os6"
        position: Qt.vector3d(5.12, 14.24, 24.72)
        eulerRotation: Qt.vector3d(0, 90, -20)
        speed: 5
    }

    PathCorner {
        targetname: "os1"
        target: "os2"
        position: Qt.vector3d(1.92, 14.24, 5.84)
        eulerRotation: Qt.vector3d(0, -90, -10)
        speed: 5
    }

    PathCorner {
        targetname: "os3a"
        target: "os3b"
        position: Qt.vector3d(9.44, 11.68, 9.51)
        eulerRotation: Qt.vector3d(30, 180, 0)
        speed: 2
    }

    PathCorner {
        targetname: "os3c"
        target: "os4"
        position: Qt.vector3d(9.76, 11.68, 19.75)
        eulerRotation: Qt.vector3d(-10, 180, 0)
        speed: 2
    }

    PathCorner {
        targetname: "os6"
        target: "os1"
        position: Qt.vector3d(1.36, 14.24, 17.76)
        eulerRotation: Qt.vector3d(0, 0, -20)
        speed: 5
    }

    Osprey {
        targetname: "osprey1"
        target: "os1"
        position: Qt.vector3d(-10.81, 11.6, 2.24)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }
}
