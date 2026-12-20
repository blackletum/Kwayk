import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Office Complex"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a2a/maps/lightmap.png")
    }

    Assets.C1a2a_map {
        id: map
    }

    Assets.C1a2a_map_hull0 {
        id: hull
    }

    Assets.C1a2a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a2a/meshes/solid_0_hull0_mesh.mesh")
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        rendermode: 2
        renderamt: 125
        mins: Qt.vector3d(7.72, -1.52, -7.14)
        maxs: Qt.vector3d(8.13, -1.32, -7.1)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        rendermode: 2
        renderamt: 125
        mins: Qt.vector3d(8.17, -1.52, -7.14)
        maxs: Qt.vector3d(8.8, -1.32, -7.1)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        rendermode: 2
        renderamt: 125
        mins: Qt.vector3d(8.84, -1.52, -7.14)
        maxs: Qt.vector3d(9.24, -1.32, -7.1)
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(8.01, -2.55, -9.54)
        maxs: Qt.vector3d(8.73, -1.57, -9.52)
    }

    Breakable {
        body: map.model_5
        targetname: "barnac1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 5
        spawnflags: 256
        mins: Qt.vector3d(3.68, -1.28, 0.32)
        maxs: Qt.vector3d(5.28, -1.24, 1.28)
    }

    Illusionary {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        rendermode: 2
        renderamt: 130
        rendercolor: "#1e1e8c"
        mins: Qt.vector3d(2.72, -2.24, -11.6)
        maxs: Qt.vector3d(2.74, -1.68, -11.21)
    }

    ChangeLevelTrigger {
        body: map.model_8
        nextMap: "c1a2b"
        landmark: "ab"
    }

    OnceTrigger {
        body: map.model_9
        target: "door3"
    }

    Scientist {
        targetname: "lightsoutguy"
        position: Qt.vector3d(8.55, -2.55, 1.02)
        eulerRotation: Qt.vector3d(0, 95, 0)
        modelBody: 1
    }

    Breakable {
        body: map.model_10
        targetname: "headtrap1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 5
        spawnflags: 256
        mins: Qt.vector3d(2.22, -1.28, -6.4)
        maxs: Qt.vector3d(2.86, -1.24, -5.6)
    }

    OnceTrigger {
        body: map.model_11
        target: "headtrap1"
    }

    OnceTrigger {
        body: map.model_12
        target: "barnac1"
    }

    Breakable {
        body: map.model_13
        targetname: "trap2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 5
        spawnflags: 256
        mins: Qt.vector3d(4.8, -1.28, -12)
        maxs: Qt.vector3d(5.44, -1.24, -11.2)
    }

    OnceTrigger {
        body: map.model_14
        target: "trap2"
    }

    Breakable {
        body: map.model_15
        targetname: "hedtrapc1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 5
        spawnflags: 256
        mins: Qt.vector3d(8.64, -1.28, -1.6)
        maxs: Qt.vector3d(9.28, -1.24, -0.8)
    }

    OnceTrigger {
        body: map.model_16
        target: "hedtrapc1"
    }

    Headcrab {
        position: Qt.vector3d(2.56, -0.9, -6)
        eulerRotation: Qt.vector3d(0, -143, 0)
    }

    Headcrab {
        position: Qt.vector3d(5.12, -0.98, -11.58)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Headcrab {
        position: Qt.vector3d(8.96, -0.98, -1.22)
        eulerRotation: Qt.vector3d(0, 36, 0)
    }

    EnvSound {
        position: Qt.vector3d(1.28, -1.76, 2.56)
        radius: 1.28
        roomtype: 1
    }

    Headcrab {
        position: Qt.vector3d(4.56, -0.8, 0.76)
        eulerRotation: Qt.vector3d(0, -143, 0)
    }

    Breakable {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnobject: 4
        spawnflags: 256
        mins: Qt.vector3d(0.24, -2.56, 1.54)
        maxs: Qt.vector3d(0.88, -1.92, 2.18)
    }

    Breakable {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(4.54, -2.56, 2.78)
        maxs: Qt.vector3d(5.18, -1.92, 3.42)
    }

    EnvSound {
        position: Qt.vector3d(1.28, -1.76, 4.48)
        radius: 1.28
        roomtype: 18
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(3.92, -1.27, 0.32)
        maxs: Qt.vector3d(4.92, -1.23, 0.44)
    }

    Breakable {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(3.88, -1.27, 1.16)
        maxs: Qt.vector3d(4.48, -1.23, 1.28)
    }

    Breakable {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(4.8, -1.27, -11.41)
        maxs: Qt.vector3d(5.08, -1.23, -11.2)
    }

    Breakable {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(5.1, -1.27, -12)
        maxs: Qt.vector3d(5.44, -1.23, -11.85)
    }

    Breakable {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(2.22, -1.27, -5.81)
        maxs: Qt.vector3d(2.52, -1.23, -5.6)
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(2.54, -1.27, -6.4)
        maxs: Qt.vector3d(2.88, -1.23, -6.25)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(8.64, -1.27, -0.92)
        maxs: Qt.vector3d(8.92, -1.23, -0.8)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(8.94, -1.27, -1.6)
        maxs: Qt.vector3d(9.28, -1.23, -1.52)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(4.8, -1.27, 1.16)
        maxs: Qt.vector3d(5.12, -1.23, 1.28)
    }

    Breakable {
        body: map.model_28
        target: "ceiling_wood_gibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 5
        spawnflags: 256
        mins: Qt.vector3d(5.12, -1.28, -13.6)
        maxs: Qt.vector3d(6.68, -1.24, -12.8)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(5.12, -1.27, -13.3)
        maxs: Qt.vector3d(5.33, -1.23, -13.02)
    }

    InfoLandmark {
        targetname: "one"
        position: Qt.vector3d(1.12, -4.88, 5.76)
    }

    ChangeLevelTrigger {
        body: map.model_30
        nextMap: "c1a2"
        landmark: "one"
    }

    ScientistDead {
        position: Qt.vector3d(8.4, -2.56, -1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 1
    }

    InfoDecal {
        position: Qt.vector3d(8.48, -2.56, -1.6)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.14, -2.56, -1.5)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.68, -2.56, -1.42)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.08, -2.56, -1.22)
        source: "decals/_blood1.png"
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(6.47, -1.27, -13.1)
        maxs: Qt.vector3d(6.68, -1.23, -12.82)
    }

    OnceTrigger {
        body: map.model_32
        target: "sci"
    }

    EnvSound {
        position: Qt.vector3d(1.34, -5.42, 5.24)
        radius: 2
        roomtype: 18
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
        rendermode: 4
        renderamt: 255
    }

    Button {
        body: map.model_35
        target: "barnlights"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0
        wait: 3
        sounds: 14
        spawnflags: 33
        mins: Qt.vector3d(8, -2.05, -10.4)
        maxs: Qt.vector3d(8.01, -1.96, -10.34)
    }

    Light {
        targetname: "barnlights"
        position: Qt.vector3d(8.94, -1.4, -10.8)
        style: 32
        spawnflags: 1
    }

    Button {
        body: map.model_36
        target: "scilights"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0
        wait: 3
        sounds: 14
        spawnflags: 33
        mins: Qt.vector3d(5.62, -2.2, 1.27)
        maxs: Qt.vector3d(5.68, -2.11, 1.28)
    }

    Light {
        targetname: "scilights"
        position: Qt.vector3d(6.28, -1.4, 0.72)
        style: 33
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_38
        mins: Qt.vector3d(5.24, -1.82, -13.48)
        maxs: Qt.vector3d(6.08, 2.4, -13.42)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 80
        mins: Qt.vector3d(6.56, 2.72, -17.56)
        maxs: Qt.vector3d(6.6, 3.36, -16.28)
    }

    InfoLandmark {
        targetname: "ab"
        position: Qt.vector3d(-4.18, 1.98, -11.46)
    }

    Headcrab {
        position: Qt.vector3d(6, 1.2, -18.6)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    EnvSound {
        position: Qt.vector3d(5.6, 1.12, -17.12)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(5.6, 1.12, -15.2)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(5.6, -2.08, -17.12)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(5.6, -2.08, -15.2)
        radius: 1.28
        roomtype: 1
    }

    Breakable {
        body: map.model_40
        target: "crate_blowup"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(2.6, 0.64, -14.4)
        maxs: Qt.vector3d(3.24, 1.28, -13.76)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.72, 0.64, -14.44)
        maxs: Qt.vector3d(6.36, 1.28, -13.8)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(5.7, -2.56, -14.46)
        maxs: Qt.vector3d(6.34, -1.92, -13.82)
    }

    InfoDecal {
        position: Qt.vector3d(7.69, 2.24, -15.53)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.74, 2.55, -14.64)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.52, 2.24, -15.61)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.84, 2.24, -15.45)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.94, 2.24, -15.16)
        source: "decals/_shot4.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.96, 2.33, -14.64)
        source: "decals/_shot4.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.93, 2.6, -14.64)
        source: "decals/_shot4.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.68, 2.66, -14.64)
        source: "decals/_shot4.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.39, 2.4, -14.64)
        source: "decals/_shot4.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.65, 2.36, -14.64)
        source: "decals/_shot4.png"
    }

    Barnacle {
        position: Qt.vector3d(5.6, 0.32, -16.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(5.51, -2.56, -17.02)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.76, -2.56, -16.98)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.53, -2.56, -16.78)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.95, -2.56, -17.19)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.2, -2.56, -17.06)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.68, -2.56, -16.92)
        source: "decals/_blood1.png"
    }

    EnvSound {
        position: Qt.vector3d(4.96, -2.08, -17.04)
        radius: 1.28
        roomtype: 18
    }

    MiniTurret {
        targetname: "turretpwr1"
        position: Qt.vector3d(7.16, 3.48, -16.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        orientation: 1
        spawnflags: 32
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    RotatingDoor {
        body: map.model_48
        target: "turretpwr_relay"
        position: Qt.vector3d(5.68, 2.78, -15.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 300
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 394
    }

    OnceTrigger {
        body: map.model_49
        target: "barncrabs"
    }

    Barney {
        position: Qt.vector3d(0.6, -2.56, 7.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MonsterMaker {
        targetname: "barncrabs"
        position: Qt.vector3d(0.92, -0.95, 2.89)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "barncrabs"
        position: Qt.vector3d(1.56, -0.95, 2.89)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "barncrabs"
        position: Qt.vector3d(1.64, -1.32, 1.92)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Barnacle {
        position: Qt.vector3d(10.08, -0.88, 0.53)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Scientist {
        targetname: "puller"
        position: Qt.vector3d(1.49, -2.57, -4.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
        modelBody: 2
    }

    ScriptedSequence {
        targetname: "ventpull"
        position: Qt.vector3d(1.49, -2.57, -4.08)
        entity: "puller"
        play: "ventpull1"
        idle: "ventpullidle1"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    Scientist {
        targetname: "pulled"
        position: Qt.vector3d(2.54, -2.57, -3.55)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
    }

    ScriptedSequence {
        targetname: "ventpull"
        position: Qt.vector3d(1.22, -1.8, -4.08)
        entity: "pulled"
        play: "ventpull2"
        idle: "ventpullidle2"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_50
        target: "help_scientistmm"
    }

    MultiManager {
        targetname: "help_scientistmm"
        position: Qt.vector3d(1.87, -1.84, -4.18)
        targets: [{ name: "vent_scream_splat", delay: 6 }, { name: "vent_scream_monster3", delay: 4.4 }, { name: "vent_scream_monster2", delay: 4 }, { name: "vent_scream_monster1", delay: 3.3 }, { name: "vent_scream2", delay: 4 }, { name: "vent_scream1", delay: 3 }, { name: "ventgibs", delay: 6 }, { name: "ventpull", delay: 1 }]
    }

    ScientistDead {
        position: Qt.vector3d(4.44, -2.52, -12.52)
        eulerRotation: Qt.vector3d(0, 43, 0)
        pose: 1
        modelBody: 2
    }

    ScriptedSequence {
        targetname: "eatbody"
        position: Qt.vector3d(4.12, -2.52, -12.36)
        entity: "hungry"
        play: "eatbodystand"
        idle: "eatbody"
        moveTo: 1
        radius: 5.12
        angle: 312
    }

    OnceTrigger {
        body: map.model_51
        target: "eatbody"
    }

    ScientistDead {
        position: Qt.vector3d(6.12, -2.56, -3.64)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    InfoDecal {
        position: Qt.vector3d(5.92, -2.56, -3.63)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.08, -2.56, -3.96)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.05, -2.56, -3.24)
        source: "decals/_blood1.png"
    }

    GibShooter {
        targetname: "ventgibs"
        position: Qt.vector3d(0.88, -1.64, -4.08)
        movedir: Qt.vector3d(0.9994, 0, -0.0349)
        delay: 0.1
        count: 10
        speed: 2.22
        variance: 0.5
    }

    Headcrab {
        position: Qt.vector3d(5.96, 1.2, -18.2)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    Headcrab {
        position: Qt.vector3d(5.52, 1.2, -18.12)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    OnceTrigger {
        body: map.model_52
        target: "lightsout1"
    }

    MultiManager {
        targetname: "lightsoutmm"
        position: Qt.vector3d(5.8, -1.68, 1.18)
        targets: [{ name: "lightsout2", delay: 0 }, { name: "scilightsaudio", delay: 1.1 }, { name: "scilights", delay: 1.1 }]
    }

    AmbientGeneric {
        targetname: "scilightsaudio"
        position: Qt.vector3d(5.39, -1.95, 1.18)
        message: "buttons/lightswitch2.wav"
        soundLength: 0.1
        health: 3
        spawnflags: 18
    }

    Glow {
        position: Qt.vector3d(6.14, -1.42, -10)
        source: "sprites/flare3.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#ff0000"
    }

    Glow {
        position: Qt.vector3d(2.5, -1.42, -7.32)
        source: "sprites/flare3.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#ff0000"
    }

    Wall {
        body: map.model_53
        targetname: "exitsign1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(4.48, -1.4, 0.04)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(4.48, -1.4, -0.16)
        style: 34
        spawnflags: 1
    }

    AutoTrigger {
        target: "exitsignmm1"
        position: Qt.vector3d(3.9, -1.41, -0.61)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "exitsignmm1"
        position: Qt.vector3d(3.89, -1.41, -0.4)
        targets: [{ name: "exitsignmm2", delay: 0.5 }, { name: "exitsign1", delay: 0.5 }]
    }

    MultiManager {
        targetname: "exitsignmm2"
        position: Qt.vector3d(3.89, -1.41, -0.22)
        targets: [{ name: "exitsignmm3", delay: 0.7 }, { name: "exitsign1", delay: 0.7 }]
    }

    MultiManager {
        targetname: "exitsignmm3"
        position: Qt.vector3d(3.89, -1.41, 0)
        targets: [{ name: "exitsignmm1", delay: 0.3 }, { name: "exitsign1", delay: 0.3 }]
    }

    Wall {
        body: map.model_54
        targetname: "exitsign1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(1.88, -1.41, -13.16)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(1.88, -1.41, -13.36)
        style: 34
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "tvblowup"
        position: Qt.vector3d(2.16, -2.08, -2.84)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Light {
        targetname: "tvblowup"
        position: Qt.vector3d(2.03, -2.1, -3.39)
        style: 35
        pattern: "mamamamamama"
    }

    Scientist {
        targetname: "talker_sci"
        position: Qt.vector3d(5.24, -2.56, -19.4)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    ScriptedSequence {
        targetname: "barnaclefood2"
        position: Qt.vector3d(5.6, -2.72, -16.8)
        entity: "foodguy"
        play: "flinch"
        moveTo: 2
        angle: 0
    }

    Glow {
        position: Qt.vector3d(-1.02, 1.78, -14.08)
        source: "sprites/flare3.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#ff0000"
    }

    Player {
        id: player
        position: Qt.vector3d(1.03, -5.33, 4.78)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Breakable {
        body: map.model_55
        target: "tvblowup"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        mins: Qt.vector3d(2, -2.25, -2.79)
        maxs: Qt.vector3d(2.31, -1.96, -2.78)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 3
        material: 6
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(2.27, -2.2, -2.75)
        maxs: Qt.vector3d(2.29, -2.16, -2.73)
    }

    Breakable {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 3
        material: 6
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(2.23, -2.2, -2.75)
        maxs: Qt.vector3d(2.25, -2.16, -2.73)
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 3
        material: 6
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(2.19, -2.2, -2.75)
        maxs: Qt.vector3d(2.21, -2.16, -2.73)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 3
        material: 6
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(2.15, -2.2, -2.75)
        maxs: Qt.vector3d(2.17, -2.16, -2.73)
    }

    Breakable {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 3
        material: 6
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(2.23, -2.2, -2.6)
        maxs: Qt.vector3d(2.25, -2.16, -2.58)
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 3
        material: 6
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(2.27, -2.2, -2.6)
        maxs: Qt.vector3d(2.29, -2.16, -2.58)
    }

    Breakable {
        body: map.model_62
        targetname: "tvblowup"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        mins: Qt.vector3d(2.07, -1.96, -2.78)
        maxs: Qt.vector3d(2.28, -1.94, -2.53)
    }

    Spark {
        targetname: "tvblowup"
        position: Qt.vector3d(2.18, -2.2, -2.73)
        spawnflags: 32
    }

    Spark {
        targetname: "tvblowup"
        position: Qt.vector3d(2.26, -2.2, -2.58)
        spawnflags: 32
    }

    Beam {
        targetname: "tvblowup"
        position: Qt.vector3d(1.9, -2.18, -1.92)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s1b"
        lightningEnd: "s1a"
        life: 0
        strikeTime: 1
        boltWidth: 250
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 70
        rendercolor: "#46463c"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "s1b"
        position: Qt.vector3d(2.25, -1.73, -2.71)
    }

    InfoTarget {
        targetname: "s1a"
        position: Qt.vector3d(2.25, -2.21, -2.71)
    }

    ScriptedSequence {
        targetname: "walkout2"
        position: Qt.vector3d(4.42, -2.56, -8.58)
        entity: "walkoutzombie"
        moveTo: 1
        radius: 5.12
        angle: 185
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_63
        target: "cpr"
        delay: 12
    }

    OnceTrigger {
        body: map.model_64
        target: "lightsout1"
    }

    ScriptedSequence {
        targetname: "lightsout3"
        position: Qt.vector3d(7.21, -2.56, 1.82)
        entity: "lightsoutguy"
        moveTo: 2
        angle: 290
        spawnflags: 32
    }

    OnceTrigger {
        body: map.model_65
        target: "lightsout_speaking"
    }

    ScriptedSentence {
        targetname: "lightsout_speaking"
        position: Qt.vector3d(7.82, -2.54, 1.78)
        entity: "lightsoutguy"
        sentence: "!SC_DARKROOM"
        listener: "player"
        duration: 3
        soundLength: 5.9
    }

    ScriptedSequence {
        targetname: "lightsout1"
        target: "lightsoutmm"
        position: Qt.vector3d(5.61, -2.55, 1.02)
        entity: "lightsoutguy"
        moveTo: 2
        angle: 180
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "lightsout2"
        target: "lightsout3"
        position: Qt.vector3d(5.61, -2.55, 1.02)
        entity: "lightsoutguy"
        play: "push_button"
        moveTo: 2
        radius: 5.12
        angle: 180
        spawnflags: 32
    }

    HealthCharger {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(7.75, -2.22, -2.56)
        maxs: Qt.vector3d(8.07, -1.74, -2.48)
    }

    Illusionary {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "vent_scream1"
        position: Qt.vector3d(0.85, -1.68, -3.87)
        message: "scientist/scream07.wav"
        soundLength: 2
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_scream2"
        position: Qt.vector3d(1.04, -1.68, -3.9)
        message: "scientist/scream05.wav"
        soundLength: 2.3
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_scream_monster1"
        position: Qt.vector3d(0.82, -1.68, -4.32)
        message: "tentacle/te_roar2.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_scream_monster1"
        position: Qt.vector3d(1.03, -1.68, -4.33)
        message: "headcrab/hc_headbite.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_scream_monster2"
        position: Qt.vector3d(1.06, -1.68, -4.19)
        message: "headcrab/hc_headbite.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_scream_monster3"
        position: Qt.vector3d(1.06, -1.68, -3.99)
        message: "headcrab/hc_headbite.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_scream_splat"
        position: Qt.vector3d(1.2, -1.68, -4.1)
        message: "common/bodysplat.wav"
        soundLength: 2
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_68
        target: "collapse_vent_mm"
    }

    MultiManager {
        targetname: "collapse_vent_mm"
        position: Qt.vector3d(1.35, -1.97, -3.69)
        targets: [{ name: "vent_collapse", delay: 3 }, { name: "vent_thrash", delay: 2 }, { name: "vent_scream_monster1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "vent_thrash"
        position: Qt.vector3d(0.82, -1.68, -4.15)
        message: "tentacle/te_swing2.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 52
    }

    RotatingDoor {
        body: map.model_69
        targetname: "vent_collapse"
        position: Qt.vector3d(0.72, -1.46, -4.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 30
        speed: 100
        wait: -1
        dmg: 500
        spawnflags: 80
    }

    Breakable {
        body: map.model_70
        targetname: "vent_collapse"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.01, -1.58, -4.36)
        maxs: Qt.vector3d(1.28, -1.48, -3.83)
    }

    Shake {
        targetname: "vent_collapse"
        position: Qt.vector3d(1.05, -1.85, -4.08)
        amplitude: 4
        frequency: 30
        duration: 1
        radius: 5
    }

    Breakable {
        body: map.model_71
        globalname: "c1a2_c1a2a_crate"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(3.76, -5.76, 7.04)
        maxs: Qt.vector3d(4.4, -5.12, 7.68)
    }

    Scientist {
        position: Qt.vector3d(10.24, -2.32, -0.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: -1
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_74
        targetname: "door3"
        position: Qt.vector3d(3.72, -2.08, -1.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 10
        spawnflags: 16
    }

    RotatingDoor {
        body: map.model_75
        targetname: "door3"
        position: Qt.vector3d(3.72, -2.08, -1.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 16
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(8.93, -2.17, -11.62)
    }

    Breakable {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-2.88, 2.22, -9.02)
        maxs: Qt.vector3d(-2.86, 2.72, -8.5)
    }

    Breakable {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-7.36, 2.1, -7.7)
        maxs: Qt.vector3d(-6.84, 2.7, -7.68)
    }

    Illusionary {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_80
        targetname: "ceiling_wood_gibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(5.78, -1.22, -13.6)
        maxs: Qt.vector3d(6.2, -1.18, -12.8)
    }

    InfoDecal {
        position: Qt.vector3d(7.73, 2.24, -15.2)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.83, 2.24, -14.94)
        source: "decals/_shot4.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.71, 2.24, -14.91)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.58, 2.24, -15.04)
        source: "decals/_shot4.png"
    }

    ShotgunItem {
        position: Qt.vector3d(7.42, 2.55, -16.9)
        eulerRotation: Qt.vector3d(0, 101, 0)
    }

    RelayTrigger {
        targetname: "turretpwr_relay"
        target: "turretpwr1"
        position: Qt.vector3d(5.6, 2.83, -15.41)
    }

    BuckshotItem {
        position: Qt.vector3d(7.36, 2.37, -16.49)
    }

    Illusionary {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HealthCharger {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(4.48, -2.21, -18.71)
        maxs: Qt.vector3d(4.56, -1.73, -18.39)
    }

    OnceTrigger {
        body: map.model_83
        target: "sci_speaker_1"
    }

    ScriptedSentence {
        targetname: "sci_speaker_1"
        position: Qt.vector3d(5.62, -2.5, -19.31)
        entity: "talker_sci"
        sentence: "!SC_TRANSMISSION"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        soundLength: 8.7
        spawnflags: 4
    }

    MultiSource {
        targetname: "office_barney_ms"
        position: Qt.vector3d(9.33, -2.02, -9.8)
    }

    Trigger {
        body: map.model_84
    }

    Trigger {
        body: map.model_85
    }

    Explosion {
        targetname: "crate_blowup"
        position: Qt.vector3d(2.92, 1.29, -14.08)
        magnitude: 100
    }

    InfoDecal {
        targetname: "crate_blowup"
        position: Qt.vector3d(2.94, 0.64, -14.09)
        source: "decals/_scorch3.png"
    }

    Shooter {
        targetname: "crate_blowup"
        position: Qt.vector3d(3.42, 1.02, -14.08)
        movedir: Qt.vector3d(1, 0, 0)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "crate_blowup"
        position: Qt.vector3d(3.4, 1.02, -14.58)
        movedir: Qt.vector3d(0.6947, 0, -0.7193)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "crate_blowup"
        position: Qt.vector3d(2.91, 1.02, -14.58)
        movedir: Qt.vector3d(0.0872, 0, -0.9962)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "crate_blowup"
        position: Qt.vector3d(2.44, 1.02, -14.58)
        movedir: Qt.vector3d(-0.788, 0, -0.6157)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "crate_blowup"
        position: Qt.vector3d(2.39, 1.02, -14.09)
        movedir: Qt.vector3d(-1, 0, 0)
        count: 3
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Door {
        body: map.model_86
        targetname: "notgonnaopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 3
        lockedSound: 12
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(9.33, -2.56, -9.48)
        maxs: Qt.vector3d(9.42, -1.6, -9.45)
    }

    Breakable {
        body: map.model_87
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.23, -2.55, -4.42)
        maxs: Qt.vector3d(3.24, -2.24, -4.12)
    }

    Breakable {
        body: map.model_88
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(2.92, -2.55, -4.42)
        maxs: Qt.vector3d(2.93, -2.24, -4.12)
    }

    Breakable {
        body: map.model_89
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(2.93, -2.55, -4.43)
        maxs: Qt.vector3d(3.23, -2.24, -4.42)
    }

    Breakable {
        body: map.model_90
        targetname: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(2.93, -2.55, -4.42)
        maxs: Qt.vector3d(3.23, -2.24, -4.11)
    }

    Breakable {
        body: map.model_91
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.23, -1.91, -4.42)
        maxs: Qt.vector3d(3.24, -1.6, -4.12)
    }

    Breakable {
        body: map.model_92
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(2.92, -1.91, -4.42)
        maxs: Qt.vector3d(2.93, -1.59, -4.12)
    }

    Breakable {
        body: map.model_93
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(2.93, -1.91, -4.43)
        maxs: Qt.vector3d(3.23, -1.59, -4.42)
    }

    Breakable {
        body: map.model_94
        targetname: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(2.93, -1.91, -4.4)
        maxs: Qt.vector3d(3.23, -1.6, -4.11)
    }

    Breakable {
        body: map.model_95
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(2.93, -1.6, -4.42)
        maxs: Qt.vector3d(3.23, -1.59, -4.11)
    }

    Breakable {
        body: map.model_96
        targetname: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(2.93, -2.23, -4.42)
        maxs: Qt.vector3d(3.23, -1.92, -4.11)
    }

    Breakable {
        body: map.model_97
        target: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(2.93, -2.23, -4.43)
        maxs: Qt.vector3d(3.23, -1.92, -4.42)
    }

    Breakable {
        body: map.model_98
        target: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(2.92, -2.23, -4.42)
        maxs: Qt.vector3d(2.93, -1.92, -4.12)
    }

    Breakable {
        body: map.model_99
        target: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.23, -2.23, -4.42)
        maxs: Qt.vector3d(3.24, -1.92, -4.12)
    }

    Breakable {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(1.61, -2.2, -4.48)
        maxs: Qt.vector3d(2.57, -1.56, -4.46)
    }

    Healthkit {
        position: Qt.vector3d(3.5, -2.2, -3.67)
    }

    Breakable {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(3.44, -2.37, -3.97)
        maxs: Qt.vector3d(3.68, -2.2, -3.11)
    }

    Battery {
        position: Qt.vector3d(3.48, -2.2, -3.3)
    }

    Explosion {
        targetname: "tvblowup"
        position: Qt.vector3d(2.16, -2.16, -2.64)
        magnitude: 30
        spawnflags: 1
    }

    Breakable {
        body: map.model_102
        targetname: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(3.31, -1.7, -0.89)
        maxs: Qt.vector3d(3.63, -1.54, -0.73)
    }

    Breakable {
        body: map.model_103
        targetname: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(3.19, -1.7, -0.91)
        maxs: Qt.vector3d(3.31, -1.54, -0.73)
    }

    Breakable {
        body: map.model_104
        targetname: "shelf_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(2.75, -2.3, -0.89)
        maxs: Qt.vector3d(3.07, -2.14, -0.73)
    }

    Breakable {
        body: map.model_105
        targetname: "shelf_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(3.47, -2.3, -0.89)
        maxs: Qt.vector3d(3.63, -2.14, -0.73)
    }

    Breakable {
        body: map.model_106
        target: "shelf_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.75, -2.52, -0.91)
        maxs: Qt.vector3d(3.63, -2.5, -0.69)
    }

    Breakable {
        body: map.model_107
        target: "shelf_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.75, -2.32, -0.91)
        maxs: Qt.vector3d(3.63, -2.3, -0.69)
    }

    Breakable {
        body: map.model_108
        target: "shelf_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.75, -2.12, -0.91)
        maxs: Qt.vector3d(3.63, -2.1, -0.69)
    }

    Breakable {
        body: map.model_109
        target: "shelf_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.75, -1.92, -0.91)
        maxs: Qt.vector3d(3.63, -1.9, -0.69)
    }

    Breakable {
        body: map.model_110
        target: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.75, -1.72, -0.91)
        maxs: Qt.vector3d(3.63, -1.7, -0.69)
    }

    Breakable {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.71, -2.56, -0.69)
        maxs: Qt.vector3d(3.67, -1.5, -0.65)
    }

    Breakable {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.75, -1.52, -0.91)
        maxs: Qt.vector3d(3.63, -1.5, -0.69)
    }

    Breakable {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(3.63, -2.56, -0.93)
        maxs: Qt.vector3d(3.67, -1.5, -0.69)
    }

    Breakable {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(2.71, -2.56, -0.93)
        maxs: Qt.vector3d(2.75, -1.5, -0.69)
    }

    Breakable {
        body: map.model_115
        target: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.65, -2.55, 1.7)
        maxs: Qt.vector3d(6.66, -2.24, 2)
    }

    Breakable {
        body: map.model_116
        target: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.34, -2.55, 1.7)
        maxs: Qt.vector3d(6.35, -2.24, 2)
    }

    Breakable {
        body: map.model_117
        target: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.35, -2.55, 2)
        maxs: Qt.vector3d(6.65, -2.24, 2.01)
    }

    Breakable {
        body: map.model_118
        targetname: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(6.35, -2.55, 1.69)
        maxs: Qt.vector3d(6.65, -2.24, 2)
    }

    Breakable {
        body: map.model_119
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.65, -1.91, 1.7)
        maxs: Qt.vector3d(6.66, -1.6, 2)
    }

    Breakable {
        body: map.model_120
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.34, -1.91, 1.7)
        maxs: Qt.vector3d(6.35, -1.59, 2)
    }

    Breakable {
        body: map.model_121
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.35, -1.91, 2)
        maxs: Qt.vector3d(6.65, -1.59, 2.01)
    }

    Breakable {
        body: map.model_122
        targetname: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(6.35, -1.91, 1.69)
        maxs: Qt.vector3d(6.65, -1.6, 1.98)
    }

    Breakable {
        body: map.model_123
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.35, -1.6, 1.69)
        maxs: Qt.vector3d(6.65, -1.59, 2)
    }

    Breakable {
        body: map.model_124
        targetname: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(6.35, -2.23, 1.69)
        maxs: Qt.vector3d(6.65, -1.92, 2)
    }

    Breakable {
        body: map.model_125
        target: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.35, -2.23, 2)
        maxs: Qt.vector3d(6.65, -1.92, 2.01)
    }

    Breakable {
        body: map.model_126
        target: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.34, -2.23, 1.7)
        maxs: Qt.vector3d(6.35, -1.92, 2)
    }

    Breakable {
        body: map.model_127
        target: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.65, -2.23, 1.7)
        maxs: Qt.vector3d(6.66, -1.92, 2)
    }

    Breakable {
        body: map.model_128
        target: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.98, -2.55, 1.7)
        maxs: Qt.vector3d(6.99, -2.24, 2)
    }

    Breakable {
        body: map.model_129
        target: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.67, -2.55, 1.7)
        maxs: Qt.vector3d(6.68, -2.24, 2)
    }

    Breakable {
        body: map.model_130
        target: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.68, -2.55, 2)
        maxs: Qt.vector3d(6.98, -2.24, 2.01)
    }

    Breakable {
        body: map.model_131
        targetname: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(6.68, -2.55, 1.69)
        maxs: Qt.vector3d(6.98, -2.24, 2)
    }

    Breakable {
        body: map.model_132
        target: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.98, -1.91, 1.7)
        maxs: Qt.vector3d(6.99, -1.6, 2)
    }

    Breakable {
        body: map.model_133
        target: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.67, -1.91, 1.7)
        maxs: Qt.vector3d(6.68, -1.59, 2)
    }

    Breakable {
        body: map.model_134
        target: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.68, -1.91, 2)
        maxs: Qt.vector3d(6.98, -1.59, 2.01)
    }

    Breakable {
        body: map.model_135
        targetname: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(6.68, -1.91, 1.69)
        maxs: Qt.vector3d(6.98, -1.6, 1.98)
    }

    Breakable {
        body: map.model_136
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.68, -1.6, 1.69)
        maxs: Qt.vector3d(6.98, -1.59, 2)
    }

    Breakable {
        body: map.model_137
        targetname: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(6.68, -2.23, 1.69)
        maxs: Qt.vector3d(6.98, -1.92, 2)
    }

    Breakable {
        body: map.model_138
        target: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.68, -2.23, 2)
        maxs: Qt.vector3d(6.98, -1.92, 2.01)
    }

    Breakable {
        body: map.model_139
        target: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.67, -2.23, 1.7)
        maxs: Qt.vector3d(6.68, -1.92, 2)
    }

    Breakable {
        body: map.model_140
        target: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(6.98, -2.23, 1.7)
        maxs: Qt.vector3d(6.99, -1.92, 2)
    }

    Breakable {
        body: map.model_141
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.67, -2.52, -12.5)
        maxs: Qt.vector3d(6.83, -2.5, -11.62)
    }

    Breakable {
        body: map.model_142
        target: "top_shelf_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.67, -2.32, -12.5)
        maxs: Qt.vector3d(6.83, -2.3, -11.62)
    }

    Breakable {
        body: map.model_143
        targetname: "top_shelf_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(6.67, -2.3, -12.5)
        maxs: Qt.vector3d(6.83, -2.14, -12.18)
    }

    Breakable {
        body: map.model_144
        targetname: "top_shelf_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(6.67, -2.3, -11.78)
        maxs: Qt.vector3d(6.83, -2.14, -11.62)
    }

    Breakable {
        body: map.model_145
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.83, -2.56, -12.54)
        maxs: Qt.vector3d(6.87, -2.16, -11.58)
    }

    Breakable {
        body: map.model_146
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.65, -2.56, -12.54)
        maxs: Qt.vector3d(6.83, -2.16, -12.5)
    }

    Breakable {
        body: map.model_147
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.65, -2.56, -11.62)
        maxs: Qt.vector3d(6.83, -2.16, -11.58)
    }

    Breakable {
        body: map.model_148
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.84, -2.56, -11.61)
        maxs: Qt.vector3d(6.86, -2.16, -11.59)
    }

    Breakable {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.84, -2.56, -12.53)
        maxs: Qt.vector3d(6.86, -2.16, -12.51)
    }

    Breakable {
        body: map.model_150
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.84, -2.18, -12.51)
        maxs: Qt.vector3d(6.86, -2.17, -11.61)
    }

    Breakable {
        body: map.model_151
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.67, -2.54, -12.53)
        maxs: Qt.vector3d(6.84, -2.21, -12.51)
    }

    Breakable {
        body: map.model_152
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.67, -2.54, -11.61)
        maxs: Qt.vector3d(6.84, -2.21, -11.59)
    }

    Breakable {
        body: map.model_153
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.67, -2.56, -11.61)
        maxs: Qt.vector3d(6.84, -2.54, -11.59)
    }

    Breakable {
        body: map.model_154
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(6.67, -2.56, -12.53)
        maxs: Qt.vector3d(6.84, -2.54, -12.51)
    }

    Breakable {
        body: map.model_155
        target: "bottom_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.55, -2.81)
        maxs: Qt.vector3d(9.59, -2.24, -2.8)
    }

    Breakable {
        body: map.model_156
        target: "bottom_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.55, -2.5)
        maxs: Qt.vector3d(9.59, -2.24, -2.49)
    }

    Breakable {
        body: map.model_157
        target: "bottom_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.59, -2.55, -2.8)
        maxs: Qt.vector3d(9.6, -2.24, -2.5)
    }

    Breakable {
        body: map.model_158
        targetname: "bottom_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(9.28, -2.55, -2.8)
        maxs: Qt.vector3d(9.59, -2.24, -2.5)
    }

    Breakable {
        body: map.model_159
        target: "top_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -1.91, -2.81)
        maxs: Qt.vector3d(9.59, -1.6, -2.8)
    }

    Breakable {
        body: map.model_160
        target: "top_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -1.91, -2.5)
        maxs: Qt.vector3d(9.59, -1.59, -2.49)
    }

    Breakable {
        body: map.model_161
        target: "top_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.59, -1.91, -2.8)
        maxs: Qt.vector3d(9.6, -1.59, -2.5)
    }

    Breakable {
        body: map.model_162
        targetname: "top_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(9.28, -1.91, -2.8)
        maxs: Qt.vector3d(9.57, -1.6, -2.5)
    }

    Breakable {
        body: map.model_163
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.28, -1.6, -2.8)
        maxs: Qt.vector3d(9.59, -1.59, -2.5)
    }

    Breakable {
        body: map.model_164
        targetname: "middle_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(9.28, -2.23, -2.8)
        maxs: Qt.vector3d(9.59, -1.92, -2.5)
    }

    Breakable {
        body: map.model_165
        target: "middle_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.59, -2.23, -2.8)
        maxs: Qt.vector3d(9.6, -1.92, -2.5)
    }

    Breakable {
        body: map.model_166
        target: "middle_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.23, -2.5)
        maxs: Qt.vector3d(9.59, -1.92, -2.49)
    }

    Breakable {
        body: map.model_167
        target: "middle_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.23, -2.81)
        maxs: Qt.vector3d(9.59, -1.92, -2.8)
    }

    Breakable {
        body: map.model_168
        target: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.55, -2.46)
        maxs: Qt.vector3d(9.59, -2.24, -2.45)
    }

    Breakable {
        body: map.model_169
        target: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.55, -2.15)
        maxs: Qt.vector3d(9.59, -2.24, -2.14)
    }

    Breakable {
        body: map.model_170
        target: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.59, -2.55, -2.45)
        maxs: Qt.vector3d(9.6, -2.24, -2.15)
    }

    Breakable {
        body: map.model_171
        targetname: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(9.28, -2.55, -2.45)
        maxs: Qt.vector3d(9.59, -2.24, -2.15)
    }

    Breakable {
        body: map.model_172
        target: "top_file_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -1.91, -2.46)
        maxs: Qt.vector3d(9.59, -1.6, -2.45)
    }

    Breakable {
        body: map.model_173
        target: "top_file_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -1.91, -2.15)
        maxs: Qt.vector3d(9.59, -1.59, -2.14)
    }

    Breakable {
        body: map.model_174
        target: "top_file_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.59, -1.91, -2.45)
        maxs: Qt.vector3d(9.6, -1.59, -2.15)
    }

    Breakable {
        body: map.model_175
        targetname: "top_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(9.28, -1.91, -2.45)
        maxs: Qt.vector3d(9.57, -1.6, -2.15)
    }

    Breakable {
        body: map.model_176
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.28, -1.6, -2.45)
        maxs: Qt.vector3d(9.59, -1.59, -2.15)
    }

    Breakable {
        body: map.model_177
        targetname: "middle_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(9.28, -2.23, -2.45)
        maxs: Qt.vector3d(9.59, -1.92, -2.15)
    }

    Breakable {
        body: map.model_178
        target: "middle_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.59, -2.23, -2.45)
        maxs: Qt.vector3d(9.6, -1.92, -2.15)
    }

    Breakable {
        body: map.model_179
        target: "middle_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.23, -2.15)
        maxs: Qt.vector3d(9.59, -1.92, -2.14)
    }

    Breakable {
        body: map.model_180
        target: "middle_file_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(9.29, -2.23, -2.46)
        maxs: Qt.vector3d(9.59, -1.92, -2.45)
    }

    Breakable {
        body: map.model_181
        targetname: "garbage_lid_1"
        target: "garbage_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 3
        mins: Qt.vector3d(4.66, -2.54, -19.17)
        maxs: Qt.vector3d(5.02, -2, -18.81)
    }

    Breakable {
        body: map.model_182
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.96, -2.54, -19.15)
        maxs: Qt.vector3d(5, -2.2, -18.83)
    }

    Breakable {
        body: map.model_183
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.68, -2.54, -18.87)
        maxs: Qt.vector3d(5, -2.2, -18.83)
    }

    Breakable {
        body: map.model_184
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.68, -2.54, -19.15)
        maxs: Qt.vector3d(4.72, -2.2, -18.83)
    }

    Breakable {
        body: map.model_185
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.68, -2.54, -19.15)
        maxs: Qt.vector3d(5, -2.2, -19.11)
    }

    MonsterMaker {
        targetname: "garbage_spawner_1"
        position: Qt.vector3d(4.84, -2.53, -18.99)
        eulerRotation: Qt.vector3d(0, 57, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Breakable {
        body: map.model_186
        targetname: "garbage_lid_2"
        target: "garbage_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 3
        mins: Qt.vector3d(3.02, -2.54, -10.2)
        maxs: Qt.vector3d(3.38, -2, -9.84)
    }

    Breakable {
        body: map.model_187
        target: "garbage_lid_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(3.32, -2.54, -10.18)
        maxs: Qt.vector3d(3.36, -2.2, -9.86)
    }

    Breakable {
        body: map.model_188
        target: "garbage_lid_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(3.04, -2.54, -9.9)
        maxs: Qt.vector3d(3.36, -2.2, -9.86)
    }

    Breakable {
        body: map.model_189
        target: "garbage_lid_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(3.04, -2.54, -10.18)
        maxs: Qt.vector3d(3.08, -2.2, -9.86)
    }

    Breakable {
        body: map.model_190
        target: "garbage_lid_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(3.04, -2.54, -10.18)
        maxs: Qt.vector3d(3.36, -2.2, -10.14)
    }

    MonsterMaker {
        targetname: "garbage_spawner_2"
        position: Qt.vector3d(3.2, -2.53, -10.02)
        eulerRotation: Qt.vector3d(0, 57, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AlienSlave {
        position: Qt.vector3d(2.98, -2.56, -15.34)
        eulerRotation: Qt.vector3d(0, 115, 0)
        spawnflags: 1
    }

    Zombie {
        position: Qt.vector3d(-0.8, 0.64, -14.8)
        eulerRotation: Qt.vector3d(0, -87, 0)
    }

    AlienSlave {
        position: Qt.vector3d(10.08, -2.52, -1.92)
        eulerRotation: Qt.vector3d(0, 53, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(2.16, -2.56, -5.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    AlienSlave {
        position: Qt.vector3d(3.12, -2.56, -8.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    AlienSlave {
        position: Qt.vector3d(7.36, -2.56, -6.16)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    AlienSlave {
        position: Qt.vector3d(10, -2.56, -4.72)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(7.44, -2.56, -7.44)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(-3.6, 0.72, -11.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AlienSlave {
        position: Qt.vector3d(-4.24, 0.72, -12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AlienSlave {
        position: Qt.vector3d(8.32, -2.56, -10.74)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(3.02, -2.54, -13.16)
        eulerRotation: Qt.vector3d(0, 67, 0)
    }

    AlienSlave {
        position: Qt.vector3d(3.8, -2.56, -14.2)
        eulerRotation: Qt.vector3d(0, 115, 0)
        spawnflags: 1
    }

    Healthkit {
        position: Qt.vector3d(6.55, -2.14, 0.49)
    }

    Button {
        body: map.model_191
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(2.68, -1.94, -12.21)
        maxs: Qt.vector3d(2.72, -1.86, -12.09)
    }

    Button {
        body: map.model_192
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(2.68, -2.02, -12.21)
        maxs: Qt.vector3d(2.72, -1.94, -12.09)
    }

    Button {
        body: map.model_193
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(2.68, -2.09, -12.21)
        maxs: Qt.vector3d(2.72, -2.02, -12.09)
    }

    Button {
        body: map.model_194
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(2.68, -2.18, -12.21)
        maxs: Qt.vector3d(2.72, -2.09, -12.09)
    }

    Button {
        body: map.model_195
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(2.68, -2.26, -12.21)
        maxs: Qt.vector3d(2.72, -2.18, -12.09)
    }

    Breakable {
        body: map.model_196
        target: "busted_soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(2.68, -2.38, -12.69)
        maxs: Qt.vector3d(2.72, -1.56, -12.21)
    }

    Beverage {
        targetname: "soda_spawner_1"
        position: Qt.vector3d(2.77, -2.07, -12.38)
        skin: 6
        movedir: Qt.vector3d(-1, 0, 0)
        spillSpeed: 3.5
        spillVariance: 0.3
        spillSounds: 2
    }

    RelayTrigger {
        targetname: "busted_soda_spawner_1"
        target: "soda_spawner_1"
        position: Qt.vector3d(2.96, -1.85, -12.38)
    }
}
