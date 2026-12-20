import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On A Rail"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a2b2/maps/lightmap.png")
    }

    Assets.C2a2b2_map {
        id: map
    }

    Assets.C2a2b2_map_hull0 {
        id: hull
    }

    Assets.C2a2b2_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2b2/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#0a1302"
        fogDensity: 0.0375
    }

    Player {
        id: player
        position: Qt.vector3d(1.72, 2.04, -10.28)
        eulerRotation: Qt.vector3d(0, 177, 0)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_3
        targetname: "bridge1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.6
        lip: 0.24
        wait: -1
        movesnd: 6
        stopsnd: 8
        spawnflags: 32
        mins: Qt.vector3d(10.88, 1.28, -10.56)
        maxs: Qt.vector3d(14.08, 1.36, -9.44)
    }

    Door {
        body: map.model_4
        targetname: "bridge1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: -1
        movesnd: 6
        stopsnd: 8
        spawnflags: 32
        mins: Qt.vector3d(1.44, 1.28, -10.56)
        maxs: Qt.vector3d(4.68, 1.36, -9.44)
    }

    Button {
        body: map.model_5
        target: "bridge1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: -0.06
        wait: 4
        sounds: 9
        spawnflags: 32
        mins: Qt.vector3d(3.86, 2, -9.12)
        maxs: Qt.vector3d(3.94, 2.02, -9.04)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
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

    Illusionary {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_14
        mins: Qt.vector3d(-2.3, 6.68, -20.34)
        maxs: Qt.vector3d(-2.28, 10.68, -20.06)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_16
        targetname: "blastdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        wait: -1
        mins: Qt.vector3d(-5.2, 0.16, -16.32)
        maxs: Qt.vector3d(-4.32, 1.44, -16.16)
    }

    Door {
        body: map.model_17
        targetname: "blastdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-4.32, 0.16, -16.32)
        maxs: Qt.vector3d(-3.44, 1.44, -16.16)
    }

    PathTrack {
        targetname: "z3track1a"
        target: "z3track1b"
        position: Qt.vector3d(17.16, 0, -1.2)
        altpath: "z3track2n"
        spawnflags: 4
    }

    PathTrack {
        targetname: "z3track1b"
        target: "z3track1c"
        position: Qt.vector3d(18.44, 0, -0.56)
    }

    PathTrack {
        targetname: "z3track1"
        target: "z3track1sc1"
        position: Qt.vector3d(-5.16, 0.04, -1.2)
    }

    Breakable {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        explodemagnitude: 75
        mins: Qt.vector3d(9.28, 0.16, -11.28)
        maxs: Qt.vector3d(9.76, 0.8, -10.8)
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        explodemagnitude: 75
        mins: Qt.vector3d(6.32, 0.16, -9.2)
        maxs: Qt.vector3d(6.8, 0.8, -8.72)
    }

    Breakable {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        explodemagnitude: 75
        mins: Qt.vector3d(8.2, 0.16, -11.08)
        maxs: Qt.vector3d(8.68, 0.8, -10.6)
    }

    Breakable {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        explodemagnitude: 75
        mins: Qt.vector3d(8.16, 0.16, -13.4)
        maxs: Qt.vector3d(8.96, 0.64, -12.6)
    }

    Breakable {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        explodemagnitude: 75
        mins: Qt.vector3d(7.88, 0.16, -9.09)
        maxs: Qt.vector3d(8.68, 0.64, -8.35)
    }

    Breakable {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        explodemagnitude: 75
        mins: Qt.vector3d(7.6, 3.68, -8.32)
        maxs: Qt.vector3d(8.08, 4.32, -7.84)
    }

    Bullsquid {
        position: Qt.vector3d(7.44, 0.2, -12.32)
        eulerRotation: Qt.vector3d(0, 152, 0)
    }

    Spark {
        position: Qt.vector3d(5.89, 1.89, -11.5)
    }

    HurtTrigger {
        body: map.model_24
        dmg: 20
        damagetype: 256
    }

    PathTrack {
        targetname: "z3track1sc2"
        target: "z3track1a"
        position: Qt.vector3d(14.36, 0.04, -1.2)
        message: "z3scaf2"
    }

    PathTrack {
        targetname: "z3track1sc1"
        target: "z3track1sc2"
        position: Qt.vector3d(11.64, 0.04, -1.2)
        message: "z3scaf1"
    }

    Breakable {
        body: map.model_25
        targetname: "z3scaf1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(11.68, 0.08, -1.76)
        maxs: Qt.vector3d(12.16, 0.16, -0.64)
    }

    Breakable {
        body: map.model_26
        targetname: "z3scaf2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(14.36, 0.08, -1.76)
        maxs: Qt.vector3d(14.84, 0.16, -0.64)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, -0.16, -0.64)
        maxs: Qt.vector3d(12.64, 0.16, -0.16)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, 0.16, -0.64)
        maxs: Qt.vector3d(12.64, 1.92, -0.48)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, -0.16, -2.24)
        maxs: Qt.vector3d(12.64, 0.16, -1.76)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, 0.16, -1.92)
        maxs: Qt.vector3d(12.64, 1.92, -1.76)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, -0.16, -2.24)
        maxs: Qt.vector3d(15.32, 0.16, -1.76)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, 0.16, -1.92)
        maxs: Qt.vector3d(15.32, 1.92, -1.76)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, 0.16, -0.64)
        maxs: Qt.vector3d(15.32, 1.92, -0.48)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, -0.16, -0.64)
        maxs: Qt.vector3d(15.32, 0.16, -0.16)
    }

    ChangeLevelTrigger {
        body: map.model_35
        nextMap: "c2a2a"
        landmark: "c2a2ac2a2b2"
    }

    InfoLandmark {
        targetname: "c2a2ac2a2b2"
        position: Qt.vector3d(-8.48, 0.76, -6)
    }

    EnvSound {
        position: Qt.vector3d(14.6, 2.48, -14.84)
        radius: 2.56
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(10.56, 2, -10)
        radius: 2.56
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(11.36, 2, -10)
        radius: 2.56
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(4.96, 2, -10)
        radius: 2.56
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(4.16, 2, -10)
        radius: 2.56
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-4.36, 0.8, -6.92)
        radius: 2.56
        roomtype: 26
    }

    EnvSound {
        position: Qt.vector3d(2.04, 2, -6.92)
        radius: 2.56
        roomtype: 26
    }

    EnvSound {
        position: Qt.vector3d(2.04, 2, -7.6)
        radius: 2.56
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-4.36, 0.8, -7.8)
        radius: 2.56
        roomtype: 19
    }

    Bullsquid {
        position: Qt.vector3d(-1.92, 0.24, -10.68)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    OnceTrigger {
        body: map.model_36
        target: "blastdoors"
    }

    HumanGruntDead {
        position: Qt.vector3d(-5.24, 0.18, -11.75)
        eulerRotation: Qt.vector3d(0, 31, 0)
        pose: 1
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(-4.32, 0.18, -12.06)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.67, 0.18, -12.23)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.97, 0.18, -11.92)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.6, 0.18, -10.92)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.4, 0.18, -11.25)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.18, 0.18, -11.78)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.65, 0.18, -11.97)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.51, 0.18, -11.4)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.15, 0.18, -12.56)
        source: "decals/_blood6.png"
    }

    PythonAmmoItem {
        position: Qt.vector3d(-4.8, 0.37, -11.16)
    }

    GlockclipItem {
        position: Qt.vector3d(-4.98, 0.37, -12.18)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    Mp5Item {
        position: Qt.vector3d(-4.04, 0.37, -11.56)
    }

    HumanGruntDead {
        position: Qt.vector3d(-3.6, 0.18, -11.16)
        eulerRotation: Qt.vector3d(0, -99, 0)
        pose: 1
        modelBody: 3
    }

    HumanGruntDead {
        position: Qt.vector3d(-1.88, 0.18, -11.36)
        eulerRotation: Qt.vector3d(0, 127, 0)
        modelBody: 2
    }

    Mp5clipItem {
        position: Qt.vector3d(-4.6, 0.37, -11)
        eulerRotation: Qt.vector3d(0, -29, 0)
    }

    MonsterMaker {
        targetname: "headcrab1"
        position: Qt.vector3d(0.44, 4.4, -20.16)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 2
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "headcrab1"
        position: Qt.vector3d(-4.24, 4.4, -25.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 2
        maxLiveChildren: 2
        delay: 1
    }

    OnceTrigger {
        body: map.model_37
        target: "headcrab1"
    }

    OnceTrigger {
        body: map.model_38
        target: "headcrab2"
    }

    MonsterMaker {
        targetname: "headcrab2"
        position: Qt.vector3d(-9, 4.4, -20.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 5
        maxLiveChildren: 3
        delay: 1
    }

    Water {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#182608"
        fogDensity: 0.32
        mins: Qt.vector3d(5.04, 0.16, -14.32)
        maxs: Qt.vector3d(10.48, 0.32, -6.64)
    }

    Houndeye {
        position: Qt.vector3d(0.52, 1.52, -9.48)
        eulerRotation: Qt.vector3d(0, -111, 0)
    }

    Houndeye {
        position: Qt.vector3d(0.64, 1.52, -10.04)
        eulerRotation: Qt.vector3d(0, -111, 0)
        triggerCondition: 10
        triggerTarget: "smtele_spawnermm"
    }

    Houndeye {
        position: Qt.vector3d(0.52, 1.52, -8.92)
        eulerRotation: Qt.vector3d(0, -111, 0)
    }

    TripmineItem {
        position: Qt.vector3d(6.76, 0.24, -13.08)
        eulerRotation: Qt.vector3d(0, 152, 0)
    }

    Bullsquid {
        position: Qt.vector3d(15.04, 2.16, -15.36)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 3
    }

    HumanGruntDead {
        position: Qt.vector3d(16.96, 2.12, -14.56)
        eulerRotation: Qt.vector3d(0, 31, 0)
        pose: 1
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(15.76, 2.08, -14.71)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.41, 2.08, -14.87)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.11, 2.08, -14.57)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.99, 2.08, -14.26)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.92, 2.08, -13.53)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.15, 2.08, -13.61)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.96, 2.08, -14.95)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.71, 2.08, -15.76)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.83, 2.08, -14.18)
        source: "decals/_blood6.png"
    }

    Healthkit {
        position: Qt.vector3d(15.12, 2.27, -13.6)
    }

    Battery {
        position: Qt.vector3d(15.1, 2.27, -14.83)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    Mp5Item {
        position: Qt.vector3d(16.04, 2.27, -14.21)
    }

    HumanGruntDead {
        position: Qt.vector3d(16.04, 2.08, -15.68)
        eulerRotation: Qt.vector3d(0, 141, 0)
        pose: 1
        modelBody: 3
    }

    HumanGruntDead {
        position: Qt.vector3d(14.72, 2.12, -13.8)
        eulerRotation: Qt.vector3d(0, 127, 0)
        modelBody: 2
    }

    Mp5clipItem {
        position: Qt.vector3d(15.96, 2.27, -15.28)
        eulerRotation: Qt.vector3d(0, -29, 0)
    }

    Pushable {
        body: map.model_40
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_41
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    InfoDecal {
        position: Qt.vector3d(14.44, 2.69, -15.77)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.12, 2.67, -15.37)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.44, 2.7, -14)
        source: "decals/_scorch1.png"
    }

    Spark {
        position: Qt.vector3d(14.56, 2.64, -15.79)
        spawnflags: 20
    }

    Spark {
        position: Qt.vector3d(14.32, 2.48, -14.24)
        spawnflags: 20
    }

    Barnacle {
        position: Qt.vector3d(15.08, 3.84, -9.56)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 3
    }

    Barnacle {
        position: Qt.vector3d(14.36, 3.84, -10.48)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 3
    }

    InfoDecal {
        position: Qt.vector3d(-2.25, 0.18, -11.41)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.77, 0.18, -11.69)
        source: "decals/_blood5.png"
    }

    Cockroach {
        position: Qt.vector3d(-2.92, 0.24, -10.84)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Cockroach {
        position: Qt.vector3d(-3.6, 0.24, -11.96)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Cockroach {
        position: Qt.vector3d(-4.24, 0.24, -10.84)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Cockroach {
        position: Qt.vector3d(-4.96, 0.24, -11.48)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Cockroach {
        position: Qt.vector3d(-5.72, 0.24, -10.76)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Cockroach {
        position: Qt.vector3d(-5.12, 0.24, -12.36)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Cockroach {
        position: Qt.vector3d(-4.44, 0.24, -13.08)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Barnacle {
        position: Qt.vector3d(18.24, 3.96, -11.52)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 3
    }

    AmbientGeneric {
        position: Qt.vector3d(5.4, 2, -10)
        message: "ambience/drips.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.32, 1.04, -16.76)
        message: "ambience/wind2.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Headcrab {
        position: Qt.vector3d(6.52, 0.2, -8.12)
        eulerRotation: Qt.vector3d(0, 37, 0)
    }

    Headcrab {
        position: Qt.vector3d(7.52, 0.2, -9.44)
        eulerRotation: Qt.vector3d(0, 37, 0)
    }

    Headcrab {
        position: Qt.vector3d(8.88, 0.2, -8.04)
        eulerRotation: Qt.vector3d(0, 37, 0)
    }

    Headcrab {
        position: Qt.vector3d(7.88, 0.2, -7.24)
        eulerRotation: Qt.vector3d(0, 37, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-4.2, -0.08, -23.04)
        eulerRotation: Qt.vector3d(0, 168, 0)
        weapons: 8
    }

    OnceTrigger {
        body: map.model_42
        target: "ambient_screams1"
    }

    AmbientGeneric {
        targetname: "ambient_screams1"
        position: Qt.vector3d(-6.04, 1.04, -6.08)
        message: "ambience/the_horror2.wav"
        soundLength: 4
        health: 2
        spawnflags: 49
    }

    Speaker {
        position: Qt.vector3d(-5.64, 3.4, -21.4)
        health: 5
        phrases: [
            { record: "ambience/steamburst1.wav", length: 1.3 },
            { record: "ambience/steamburst1.wav", length: 1.3 },
            { record: "ambience/steamburst1.wav", length: 1.3 },
            { record: "ambience/rocket_groan1.wav", length: 3.6 },
            { record: "ambience/rocket_groan2.wav", length: 1.5 },
            { record: "ambience/rocket_groan3.wav", length: 2.1 },
            { record: "ambience/rocket_groan4.wav", length: 7.8 }
        ]
    }

    MultiManager {
        targetname: "smtele_spawnermm"
        position: Qt.vector3d(-3.2, 0.16, -6.12)
        targets: [{ name: "smtele_spawner02", delay: 0 }]
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(-3.92, 0.8, -6.12)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(-3.92, 0.8, -6.12)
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
        position: Qt.vector3d(-3.92, 0.8, -6.12)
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
        targetname: "smtele_spawner02"
        target: "mm02_flash"
        position: Qt.vector3d(-3.92, 0.36, -6.12)
        eulerRotation: Qt.vector3d(0, -88, 0)
        monstertype: "monster_bullchicken"
        monsterComponent: Bullsquid {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(-3.92, 0.8, -6.12)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(-3.92, 0.8, -6.12)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(-3.92, 0.8, -6.12)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams02"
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

    TrackTrain {
        body: map.model_43
        targetname: "train"
        target: "z3track1"
        globalname: "zone3train1"
        position: Qt.vector3d(36.66, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.3
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    Trigger {
        body: map.model_44
    }

    SatchelItem {
        position: Qt.vector3d(16.08, 2.68, -13.44)
    }

    HandgrenadeItem {
        position: Qt.vector3d(16.08, 2.68, -13)
    }
}
