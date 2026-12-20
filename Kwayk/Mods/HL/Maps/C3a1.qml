import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On Your Own"
    chaptertitle: "C3A1TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c3a1/maps/lightmap.png")
    }

    Assets.C3a1_map {
        id: map
    }

    Assets.C3a1_map_hull0 {
        id: hull
    }

    Assets.C3a1_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a1/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#182608"
        fogDensity: 0.32
    }

    Breakable {
        body: map.model_1
        targetname: "boothg1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 128
        rendercolor: "#003232"
        mins: Qt.vector3d(3.78, 6.6, -7.84)
        maxs: Qt.vector3d(5.1, 7.12, -7.76)
    }

    Player {
        id: player
        position: Qt.vector3d(-8.8, 6.56, -8.32)
        eulerRotation: Qt.vector3d(0, -83, 0)
    }

    EnvSound {
        position: Qt.vector3d(1.88, 7.12, -8.28)
        radius: 1.28
        roomtype: 24
    }

    AmbientGeneric {
        position: Qt.vector3d(4.84, 6.8, -10.76)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    Pushable {
        body: map.model_2
        mins: Qt.vector3d(-0.18, -0.27, -0.17)
        maxs: Qt.vector3d(0.18, 0.27, 0.17)
    }

    LargeTurret {
        targetname: "bunkt1"
        position: Qt.vector3d(9.84, 7.9, -6.3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        orientation: 1
    }

    Button {
        body: map.model_3
        target: "bunktmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.25
        lip: 0.08
        wait: 3
        sounds: 9
        mins: Qt.vector3d(4.68, 6.44, -10.86)
        maxs: Qt.vector3d(5.04, 6.53, -10.7)
    }

    AlienGrunt {
        position: Qt.vector3d(4.36, 5.8, 5.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 512
    }

    MultiManager {
        targetname: "bunktmm"
        position: Qt.vector3d(4.32, 6.8, -10.96)
        targets: [{ name: "bunktl2", delay: 0 }, { name: "bunktl1", delay: 0 }, { name: "bunkt1", delay: 2 }]
        spawnflags: 2
    }

    MultiSource {
        targetname: "bunkd"
        target: "bunkdoor1"
        position: Qt.vector3d(0.16, 6, 0.12)
    }

    MultiSource {
        targetname: "bunkd"
        target: "bunkdoor1"
        position: Qt.vector3d(0.28, 6, 0.12)
    }

    Light {
        targetname: "bunktl1"
        position: Qt.vector3d(10.56, 7.56, -6.36)
        style: 32
        spawnflags: 1
    }

    Spark {
        position: Qt.vector3d(1.2, 7.52, -6.32)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_6
        mins: Qt.vector3d(-0.28, -1.08, 20.48)
        maxs: Qt.vector3d(0.04, 4.24, 20.52)
    }

    EnvSound {
        position: Qt.vector3d(-0.12, 0.32, 20.08)
        radius: 1.28
        roomtype: 8
    }

    InfoDecal {
        position: Qt.vector3d(-0.09, 0.5, 18.72)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.85, 0.55, 21.6)
        source: "decals/_drip2.png"
    }

    OnceTrigger {
        body: map.model_7
        target: "fallmm"
    }

    MultiManager {
        targetname: "fallmm"
        position: Qt.vector3d(-6, 7.36, -7.84)
        targets: [{ name: "blocked", delay: 0 }, { name: "6", delay: 19 }, { name: "crack7", delay: 21 }, { name: "crack6", delay: 17 }, { name: "crack5", delay: 13 }, { name: "crack4", delay: 9 }, { name: "crack2", delay: 3 }, { name: "crack1", delay: 0 }, { name: "fallspot2", delay: 7 }, { name: "fallspot1", delay: 1 }, { name: "7", delay: 23 }, { name: "5", delay: 15 }, { name: "4", delay: 11 }, { name: "3", delay: 7 }, { name: "2", delay: 5 }, { name: "1", delay: 1 }]
    }

    Door {
        body: map.model_8
        targetname: "3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -1.2
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-5.4, 8, -8.84)
        maxs: Qt.vector3d(-3.4, 9.25, -7.76)
    }

    Door {
        body: map.model_9
        targetname: "2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -1.01
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-3.52, 8.08, -8.84)
        maxs: Qt.vector3d(-1.44, 9.09, -7.76)
    }

    Door {
        body: map.model_10
        targetname: "1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -1.04
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-1.56, 8, -8.84)
        maxs: Qt.vector3d(0.4, 9.09, -7.76)
    }

    Door {
        body: map.model_11
        targetname: "4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -1.2
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-5.2, 8.32, -7.68)
        maxs: Qt.vector3d(-3.92, 9.72, -4.04)
    }

    Door {
        body: map.model_12
        targetname: "6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -2.26
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-4, 8.32, -5.8)
        maxs: Qt.vector3d(-2.52, 8.7, -4.02)
    }

    Door {
        body: map.model_13
        targetname: "6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -1
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-2.56, 8.32, -6.04)
        maxs: Qt.vector3d(-1.24, 9.92, -4.24)
    }

    Door {
        body: map.model_14
        targetname: "5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -1.04
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-2.44, 8.32, -7.68)
        maxs: Qt.vector3d(0.16, 9.88, -4.04)
    }

    LightSpot {
        targetname: "fallspot1"
        position: Qt.vector3d(-0.92, 7.84, -8.32)
        style: 33
    }

    LightSpot {
        targetname: "fallspot2"
        position: Qt.vector3d(-4.2, 7.84, -8.32)
        style: 34
    }

    Door {
        body: map.model_15
        targetname: "blocked"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: 1.65
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-7.76, 7.32, -9.56)
        maxs: Qt.vector3d(-5.68, 10.82, -6.08)
    }

    Breakable {
        body: map.model_16
        targetname: "boothg2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 128
        rendercolor: "#003232"
        mins: Qt.vector3d(5.56, 6.6, -8.6)
        maxs: Qt.vector3d(6.8, 7.12, -7.76)
    }

    InfoDecal {
        position: Qt.vector3d(8.93, 5.72, -6.65)
        source: "decals/_oil1.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.09, 5.72, -6.84)
        source: "decals/_oil1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.71, 5.72, 2.25)
        source: "decals/_oil2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.91, 5.72, -0.21)
        source: "decals/_oil1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.08, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.28, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.88, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.28, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.09, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.89, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.75, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.74, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.55, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.54, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.35, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.35, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.09, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.08, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.89, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.88, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.69, 5.72, -6.6)
        source: "decals/_tire2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.69, 5.72, -5.32)
        source: "decals/_tire1.png"
    }

    Breakable {
        body: map.model_17
        targetname: "boothlf1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        mins: Qt.vector3d(4.02, 7.36, -9.6)
        maxs: Qt.vector3d(4.62, 7.42, -9.56)
    }

    Breakable {
        body: map.model_18
        targetname: "boothlf2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        mins: Qt.vector3d(5.64, 7.36, -9.6)
        maxs: Qt.vector3d(6.24, 7.42, -9.56)
    }

    Light {
        targetname: "boothl2"
        position: Qt.vector3d(5.94, 7.26, -9.6)
        style: 35
    }

    Light {
        targetname: "boothl1"
        position: Qt.vector3d(4.3, 7.26, -9.58)
        style: 36
    }

    MultiManager {
        targetname: "boothmm"
        position: Qt.vector3d(1.14, 6.8, -10.54)
        targets: [{ name: "boothincoming1", delay: 0 }, { name: "boothexp1", delay: 2 }, { name: "boothshake1", delay: 2 }, { name: "boothlf1", delay: 2.5 }, { name: "boothl1", delay: 2.5 }, { name: "boothl2", delay: 3.5 }, { name: "boothlf2", delay: 3.5 }, { name: "boothg2", delay: 3 }, { name: "boothg1", delay: 2 }]
        spawnflags: 2
    }

    ChangeLevelTrigger {
        body: map.model_19
        nextMap: "c3a1a"
        landmark: "a1a1a"
    }

    InfoLandmark {
        targetname: "a1a1a"
        position: Qt.vector3d(-0.12, 1.44, 20.2)
    }

    RotatingButton {
        body: map.model_20
        target: "bunktmm"
        position: Qt.vector3d(6.65, 6.7, -10.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 200
        sounds: 24
        spawnflags: 98
        mins: Qt.vector3d(-0.02, -0.02, -0.02)
        maxs: Qt.vector3d(0.02, 0.13, 0)
    }

    EnvSound {
        position: Qt.vector3d(10.92, 6.56, 1.4)
        radius: 2.56
        roomtype: 8
    }

    InfoLandmark {
        targetname: "a1a1b"
        position: Qt.vector3d(9.8, 6.84, 1.36)
    }

    MultipleTrigger {
        body: map.model_21
        target: "c3a1ele"
        wait: 4
    }

    ChangeLevelTrigger {
        body: map.model_22
        nextMap: "c3a1b"
        landmark: "a1a1b"
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Breakable {
        body: map.model_24
        targetname: "crack4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        mins: Qt.vector3d(-5.24, 8.32, -7.76)
        maxs: Qt.vector3d(-3.88, 8.4, -3.96)
    }

    Breakable {
        body: map.model_25
        targetname: "crack2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        mins: Qt.vector3d(-3.68, 8.08, -8.84)
        maxs: Qt.vector3d(-3.24, 8.44, -7.76)
    }

    Breakable {
        body: map.model_26
        targetname: "crack1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        mins: Qt.vector3d(-1.72, 8.08, -8.84)
        maxs: Qt.vector3d(-1.28, 8.44, -7.76)
    }

    Door {
        body: map.model_27
        targetname: "7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        lip: -2
        wait: -1
        dmg: 10000
        stopsnd: 4
        mins: Qt.vector3d(-4, 8.32, -7.68)
        maxs: Qt.vector3d(-2.49, 8.96, -5.6)
    }

    Breakable {
        body: map.model_28
        targetname: "crack5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(-2.52, 8.32, -7.76)
        maxs: Qt.vector3d(0.24, 8.6, -3.96)
    }

    Breakable {
        body: map.model_29
        targetname: "crack6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 4
        mins: Qt.vector3d(-2.44, 8.32, -4.36)
        maxs: Qt.vector3d(-1.36, 8.6, -4.08)
    }

    Breakable {
        body: map.model_30
        targetname: "crack6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 4
        mins: Qt.vector3d(-4.08, 8.32, -5.88)
        maxs: Qt.vector3d(-2.44, 8.6, -3.96)
    }

    Breakable {
        body: map.model_31
        targetname: "crack7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 4
        mins: Qt.vector3d(-3.92, 8.32, -7.76)
        maxs: Qt.vector3d(-2.44, 8.6, -5.8)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderamt: 255
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    InfoLandmark {
        targetname: "c2a5g/c3a1"
        position: Qt.vector3d(-8.97, 6.19, -8.84)
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_40
        nextMap: "c2a5g"
        landmark: "c2a5g/c3a1"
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

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(5.09, 5.72, -5.9)
        source: "decals/_turn1c.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.9, 3.84, 10.67)
        source: "decals/_arrow2b.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.11, 3.84, 10.69)
        source: "decals/_arrow2a.png"
    }

    Illusionary {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_65
        targetname: "sewlid"
        position: Qt.vector3d(-0.12, 4.24, 19.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 120
        speed: 75
        wait: -1
        movesnd: 5
        stopsnd: 8
        spawnflags: 384
    }

    Glow {
        position: Qt.vector3d(-0.1, 5.06, 18.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-0.12, 5.06, 21.43)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Wall {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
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
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(11.8, 3.92, 16.84)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 2
    }

    AlienGrunt {
        position: Qt.vector3d(15.04, 1.96, 24.92)
        eulerRotation: Qt.vector3d(0, 45, 0)
        triggerCondition: 4
        triggerTarget: "smtele_spawner03"
        spawnflags: 4
    }

    AlienSlave {
        position: Qt.vector3d(-6.44, 3.88, 23.1)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.92, 3.24, 15.96)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.56, 3.24, 23.36)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_85
        position: Qt.vector3d(13.24, 4.56, 18.42)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(11.44, 7, -6.32)
        message: "ambience/wind1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    Rotating {
        body: map.model_95
        position: Qt.vector3d(11.26, 6.72, -6.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 400
        fanfriction: 45
        sounds: 4
        looped: true
        volume: 3
        spawnflags: 11
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderfx: 8
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(17.63, 5.24, 25.36)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(15.63, 5.24, 25.36)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(12.31, 5.24, 25.36)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(13.71, 5.24, 26.76)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(13.71, 5.24, 24.12)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(13.71, 5.24, 21.8)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Ladder {
        brush: map.model_104
        mins: Qt.vector3d(-2.4, 2.96, 19.64)
        maxs: Qt.vector3d(-2.08, 4.24, 19.68)
    }

    Illusionary {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Leech {
        position: Qt.vector3d(0.52, 1.8, 15.8)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Light {
        targetname: "fallspot2"
        position: Qt.vector3d(-4.2, 7.96, -8.32)
        style: 34
    }

    Light {
        targetname: "fallspot1"
        position: Qt.vector3d(-0.92, 7.96, -8.32)
        style: 33
    }

    Barnacle {
        position: Qt.vector3d(13.96, 7.12, 18.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(11.2, 3.84, 20.08)
    }

    HumanGruntDead {
        position: Qt.vector3d(12, 3.84, 20.16)
        eulerRotation: Qt.vector3d(0, -110, 0)
        modelBody: 3
    }

    RpgItem {
        position: Qt.vector3d(11.84, 3.84, 19.76)
        eulerRotation: Qt.vector3d(0, 54, 0)
    }

    BarneyDead {
        position: Qt.vector3d(4.48, 6.12, -8.68)
        eulerRotation: Qt.vector3d(0, 56, 0)
    }

    AmbientGeneric {
        targetname: "radio1"
        position: Qt.vector3d(6.24, 6.6, -9.6)
        message: "hgrunt/c2a5_hg_abandon.wav"
        soundLength: 9.8
        health: 10
        spawnflags: 36
    }

    Breakable {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        mins: Qt.vector3d(6.36, 6.44, -9.76)
        maxs: Qt.vector3d(6.6, 7.38, -9.44)
    }

    OnceTrigger {
        body: map.model_108
        target: "radio1mm"
    }

    Shake {
        targetname: "boothshake1"
        position: Qt.vector3d(1.44, 6.8, -10.52)
        amplitude: 12
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "boothexp1"
        position: Qt.vector3d(1.68, 6.6, -10.52)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "boothincoming1"
        position: Qt.vector3d(-0.56, 6.6, -9.32)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 33
    }

    OnceTrigger {
        body: map.model_109
        target: "boothmm"
    }

    Shake {
        targetname: "1"
        position: Qt.vector3d(-4.72, 6.8, -8.72)
        amplitude: 8
        frequency: 225
        duration: 1
        radius: 15
        spawnflags: 1
    }

    Shake {
        targetname: "2"
        position: Qt.vector3d(-4.48, 6.8, -8.72)
        amplitude: 8
        frequency: 225
        duration: 1
        radius: 15
        spawnflags: 1
    }

    Shake {
        targetname: "3"
        position: Qt.vector3d(-4.24, 6.8, -8.72)
        amplitude: 8
        frequency: 225
        duration: 1
        radius: 15
        spawnflags: 1
    }

    Shake {
        targetname: "4"
        position: Qt.vector3d(-4, 6.8, -8.72)
        amplitude: 12
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    Shake {
        targetname: "5"
        position: Qt.vector3d(-3.76, 6.8, -8.72)
        amplitude: 12
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    Shake {
        targetname: "6"
        position: Qt.vector3d(-3.52, 6.8, -8.72)
        amplitude: 12
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    Shake {
        targetname: "7"
        position: Qt.vector3d(-3.28, 6.8, -8.72)
        amplitude: 12
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "blocked"
        position: Qt.vector3d(-4.96, 6.6, -8.48)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    Breakable {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1.76, 5.72, 0.72)
        maxs: Qt.vector3d(2.4, 6.84, 1.36)
    }

    Breakable {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1.12, 5.72, 0.72)
        maxs: Qt.vector3d(1.76, 6.84, 1.36)
    }

    Breakable {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 16
        spawnflags: 256
        mins: Qt.vector3d(1.76, 5.72, 1.36)
        maxs: Qt.vector3d(2.4, 6.36, 2)
    }

    InfoDecal {
        position: Qt.vector3d(9.08, 6.74, 2.27)
        source: "decals/_scorch1.png"
    }

    Spark {
        position: Qt.vector3d(8.96, 6.72, 2.3)
        spawnflags: 64
    }

    AlienGrunt {
        position: Qt.vector3d(0.52, 5.8, -0.04)
        eulerRotation: Qt.vector3d(0, -66, 0)
        triggerCondition: 4
        triggerTarget: "baywarprelay1"
        spawnflags: 512
    }

    Breakable {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(17.04, 1.8, 22.28)
        maxs: Qt.vector3d(17.68, 2.92, 22.92)
    }

    Breakable {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(16.4, 1.8, 22.28)
        maxs: Qt.vector3d(17.04, 2.92, 22.92)
    }

    Breakable {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(16.4, 1.8, 22.92)
        maxs: Qt.vector3d(17.04, 2.92, 23.56)
    }

    Breakable {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(17.04, 1.8, 22.92)
        maxs: Qt.vector3d(17.68, 2.44, 23.56)
    }

    AlienGrunt {
        position: Qt.vector3d(18.36, 1.96, 23.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 4
    }

    Breakable {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(9.9, 1.8, 24.2)
        maxs: Qt.vector3d(10.54, 2.44, 24.84)
    }

    SnarkItem {
        position: Qt.vector3d(14, 3.96, 18.88)
    }

    AlienSlave {
        position: Qt.vector3d(-5.2, 3.88, 20.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_118
        targetname: "c3a2_nrcdoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.16
        wait: -1
        movesnd: 6
        stopsnd: 7
        lockedSound: 12
        mins: Qt.vector3d(-6.88, 3.84, 24.12)
        maxs: Qt.vector3d(-4.72, 5.56, 24.28)
    }

    MonsterClip {
        body: map.model_119
    }

    MomentaryRotatingButton {
        body: map.model_120
        targetname: "momwheel"
        target: "sewlid"
        position: Qt.vector3d(-0.13, 4.71, 20.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 65
        speed: 35
        returnspeed: 0
        sounds: 21
        spawnflags: 64
        mins: Qt.vector3d(-0.11, -0.11, -0.01)
        maxs: Qt.vector3d(0.11, 0.11, 0.01)
    }

    Breakable {
        body: map.model_121
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(-6.68, 3.84, 13.68)
        maxs: Qt.vector3d(-6.04, 4.32, 14.32)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(-6.36, 4.36, 14)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-6.36, 4.16, 14)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_122
        target: "crateexpl4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(9.76, 3.84, 15.08)
        maxs: Qt.vector3d(10.4, 4.8, 15.72)
    }

    Explosion {
        targetname: "crateexpl4"
        position: Qt.vector3d(10.08, 4.88, 15.4)
        magnitude: 200
    }

    Shooter {
        targetname: "crateexpl4"
        position: Qt.vector3d(10.08, 4.16, 15.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_123
        target: "crateexpl4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(9.76, 3.84, 15.72)
        maxs: Qt.vector3d(10.4, 4.32, 16.36)
    }

    Explosion {
        targetname: "crateexpl4"
        position: Qt.vector3d(10.08, 4.24, 16.04)
        magnitude: 50
    }

    Shooter {
        targetname: "crateexpl4"
        position: Qt.vector3d(10.08, 4.16, 16.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Trigger {
        body: map.model_124
    }

    Beam {
        targetname: "beam02"
        position: Qt.vector3d(-1.44, -0.18, 20.88)
        source: "sprites/laserbeam.png"
        lightningStart: "beam01a"
        lightningEnd: "beam01b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam01b"
        position: Qt.vector3d(-1.56, -0.16, 20.94)
    }

    InfoTarget {
        targetname: "beam03a"
        position: Qt.vector3d(-0.04, -0.8, 20.54)
    }

    MultipleTrigger {
        body: map.model_125
        target: "c3a1_relay01"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(1.36, -0.16, 20.94)
    }

    AmbientGeneric {
        targetname: "c3a1_relay01"
        position: Qt.vector3d(-1.2, -0.28, 20.92)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c3a1_relay01"
        target: "c3a1_turret01"
        position: Qt.vector3d(-1, -0.04, 20.92)
        triggerstate: 1
    }

    MultiManager {
        targetname: "radio1mm"
        position: Qt.vector3d(5.86, 6.8, -9.16)
        targets: [{ name: "radio1", delay: 0 }, { name: "radio1exp1", delay: 9 }, { name: "radio1shake1", delay: 9 }]
        spawnflags: 2
    }

    Shake {
        targetname: "radio1shake1"
        position: Qt.vector3d(6.16, 6.8, -9.14)
        amplitude: 12
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "radio1exp1"
        position: Qt.vector3d(6.4, 6.6, -9.14)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    OnceTrigger {
        body: map.model_126
        target: "hit1mm"
    }

    AmbientGeneric {
        targetname: "hit1exp1"
        position: Qt.vector3d(0.02, 5.2, 7.78)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    Shake {
        targetname: "hit1shake1"
        position: Qt.vector3d(0.02, 5.4, 7.54)
        amplitude: 12
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    MultiManager {
        targetname: "hit1mm"
        position: Qt.vector3d(0.04, 5.4, 7.24)
        targets: [{ name: "hitsand", delay: 3 }, { name: "hit1incoming1", delay: 0 }, { name: "hit1shake1", delay: 2 }, { name: "hit1exp1", delay: 2 }]
    }

    AmbientGeneric {
        targetname: "hit1incoming1"
        position: Qt.vector3d(0.04, 5.2, 8.04)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 33
    }

    HealthCharger {
        body: map.model_127
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(7.76, 6.52, 3.84)
        maxs: Qt.vector3d(7.84, 7, 4.16)
    }

    AmbientGeneric {
        targetname: "4"
        position: Qt.vector3d(-4, 6.6, -8.52)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "6"
        position: Qt.vector3d(-3.52, 6.6, -8.52)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    MonsterClip {
        body: map.model_128
    }

    Shake {
        targetname: "blocked"
        position: Qt.vector3d(-4.96, 6.8, -8.72)
        amplitude: 8
        frequency: 225
        duration: 1
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "blocked"
        position: Qt.vector3d(-4.96, 6.6, -8.28)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "2"
        position: Qt.vector3d(-4.48, 6.6, -8.52)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "1"
        position: Qt.vector3d(-4.72, 6.6, -8.52)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "3"
        position: Qt.vector3d(-4.24, 6.6, -8.52)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "5"
        position: Qt.vector3d(-3.76, 6.6, -8.52)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "7"
        position: Qt.vector3d(-3.28, 6.6, -8.52)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "7"
        position: Qt.vector3d(-3.28, 6.6, -8.32)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "hitsand"
        position: Qt.vector3d(0.04, 5.2, 8.32)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 33
    }

    Leech {
        position: Qt.vector3d(1.8, 1.8, 15.8)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(1.04, 1.8, 16.2)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(2, 1.8, 16.96)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(0.88, 1.8, 17.48)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(1.92, 1.8, 17.8)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(-0.6, 1.8, 14.84)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(-0.48, 1.8, 17.72)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(-0.72, 1.8, 16.4)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(2.56, 1.8, 19.8)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(3.4, 1.8, 19.08)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(2.72, 1.8, 22)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(3, 1.8, 20.76)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(3.6, 1.8, 21.56)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(2.2, 1.8, 20.72)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(3.08, 1.8, 17.04)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(3.04, 1.8, 17.92)
        eulerRotation: Qt.vector3d(0, 148, 0)
        spawnflags: 4
    }

    Breakable {
        body: map.model_129
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(7.6, 5.72, -5.16)
        maxs: Qt.vector3d(8.24, 6.84, -4.52)
    }

    Barney {
        position: Qt.vector3d(8.84, 5.76, -4.8)
        eulerRotation: Qt.vector3d(0, 64, 0)
    }

    AlienSlave {
        position: Qt.vector3d(-4.24, 3.88, 15.24)
        eulerRotation: Qt.vector3d(0, 79, 0)
    }

    OnceTrigger {
        body: map.model_130
        target: "hit1mm"
    }

    OnceTrigger {
        body: map.model_131
        target: "hit1mm"
    }

    OnceTrigger {
        body: map.model_132
        target: "hit1mm"
    }

    Breakable {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.2, 5.56, 7.12)
        maxs: Qt.vector3d(7.24, 7.44, 8.24)
    }

    Breakable {
        body: map.model_134
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.32, 5, 7.12)
        maxs: Qt.vector3d(7.12, 7.44, 8.24)
    }

    Breakable {
        body: map.model_135
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(4.56, 4.28, 7.12)
        maxs: Qt.vector3d(5.36, 7.44, 8.24)
    }

    Breakable {
        body: map.model_136
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(5.44, 4.6, 7.12)
        maxs: Qt.vector3d(5.48, 7.44, 8.24)
    }

    Laser {
        targetname: "snarkegg1b"
        position: Qt.vector3d(6.15, 4.56, 10.8)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg1btarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg1btarg"
        position: Qt.vector3d(6.15, 4.04, 11.88)
    }

    Breakable {
        body: map.model_137
        targetname: "snarkegg1"
        target: "snarkegg1spawn"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10000
        material: 3
        mins: Qt.vector3d(5.95, 4.32, 10.44)
        maxs: Qt.vector3d(6.35, 4.72, 10.84)
    }

    Laser {
        targetname: "snarkegg1a"
        position: Qt.vector3d(6.15, 4.56, 10.48)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg1atarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg1atarg"
        position: Qt.vector3d(6.15, 4.04, 9.44)
    }

    AlienSlave {
        position: Qt.vector3d(0.8, 5.8, 2.04)
        eulerRotation: Qt.vector3d(0, -66, 0)
        triggerCondition: 4
        triggerTarget: "baywarprelay2"
        spawnflags: 512
    }

    Breakable {
        body: map.model_138
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.64, 3.84, 9.4)
        maxs: Qt.vector3d(6.68, 5.8, 11.92)
    }

    Breakable {
        body: map.model_139
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.6, 3.84, 12.52)
        maxs: Qt.vector3d(10.12, 5.8, 12.56)
    }

    Breakable {
        body: map.model_140
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.6, 3.84, 14.68)
        maxs: Qt.vector3d(10.12, 5.8, 14.76)
    }

    Breakable {
        body: map.model_141
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.76, 3.84, 17.96)
        maxs: Qt.vector3d(13.28, 5.8, 18.04)
    }

    InfoTarget {
        targetname: "snarkegg1btarg"
        position: Qt.vector3d(6.15, 4.72, 11.88)
    }

    InfoTarget {
        targetname: "snarkegg1btarg"
        position: Qt.vector3d(6.15, 5.4, 11.88)
    }

    InfoTarget {
        targetname: "snarkegg1atarg"
        position: Qt.vector3d(6.15, 4.72, 9.44)
    }

    InfoTarget {
        targetname: "snarkegg1atarg"
        position: Qt.vector3d(6.15, 5.4, 9.44)
    }

    InfoTarget {
        targetname: "snarkegg1atarg"
        position: Qt.vector3d(6.15, 6.24, 9.96)
    }

    InfoTarget {
        targetname: "snarkegg1btarg"
        position: Qt.vector3d(6.15, 6.24, 11.12)
    }

    Laser {
        targetname: "snarkegg1c"
        position: Qt.vector3d(6.15, 4.72, 10.64)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "snarkegg1ctarg"
        damage: 5
        width: 86
        noiseAmplitude: 1
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#e8e800"
        spawnflags: 65
    }

    InfoTarget {
        targetname: "snarkegg1ctarg"
        position: Qt.vector3d(6.15, 6.24, 10.64)
    }

    OnceTrigger {
        body: map.model_142
        target: "snarktrigger"
    }

    OnceTrigger {
        body: map.model_143
        target: "snarktrigger"
    }

    MonsterMaker {
        targetname: "snarkegg1spawn"
        position: Qt.vector3d(6.15, 5.04, 10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg1spawn"
        position: Qt.vector3d(6.15, 5.04, 10.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg1spawn"
        target: "snarkegg1spawn"
        position: Qt.vector3d(6.15, 5.04, 10.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    RelayTrigger {
        targetname: "snarkegg1spawn"
        position: Qt.vector3d(6.47, 4.28, 10.76)
        killtarget: "snarkegg1a"
    }

    RelayTrigger {
        targetname: "snarkegg1spawn"
        position: Qt.vector3d(6.47, 4.28, 10.6)
        killtarget: "snarkegg1b"
    }

    RelayTrigger {
        targetname: "snarkegg1spawn"
        position: Qt.vector3d(6.47, 4.28, 10.44)
        killtarget: "snarkegg1c"
    }

    Breakable {
        body: map.model_144
        targetname: "snarktrigger"
        target: "snarkegg1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(5.92, 4.32, 10.42)
        maxs: Qt.vector3d(6.36, 4.72, 10.86)
    }

    MultiManager {
        targetname: "pod_push_mm1"
        position: Qt.vector3d(11.33, 2.04, 24.92)
        targets: [{ name: "pod_sound_1", delay: 0 }, { name: "pod_pop_1", delay: 0 }]
    }

    Breakable {
        body: map.model_145
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.6, 2.36, 20.52)
        maxs: Qt.vector3d(10.12, 4.72, 20.6)
    }

    Breakable {
        body: map.model_146
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.32, 1.8, 25.96)
        maxs: Qt.vector3d(10.52, 3.76, 28.04)
    }

    MonsterMaker {
        targetname: "snarkegg1spawn"
        position: Qt.vector3d(6.15, 4.96, 10.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg1spawn"
        position: Qt.vector3d(6.15, 4.96, 10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    SnarkItem {
        position: Qt.vector3d(11.28, 4.13, 27.64)
        eulerRotation: Qt.vector3d(0, -72, 0)
    }

    SnarkItem {
        position: Qt.vector3d(11.2, 4.13, 27.08)
        eulerRotation: Qt.vector3d(0, -43, 0)
    }

    Breakable {
        body: map.model_147
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(3.84, 3.84, 9.36)
        maxs: Qt.vector3d(4.96, 5.8, 9.4)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(13.64, 3.28, 23.96)
    }

    GaussclipItem {
        position: Qt.vector3d(13.52, 3.28, 23.4)
    }

    Laser {
        targetname: "snarkegg2b"
        position: Qt.vector3d(9, 4.56, 12.77)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg2btarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg2btarg"
        position: Qt.vector3d(10.08, 4.04, 12.77)
    }

    Breakable {
        body: map.model_148
        targetname: "snarkegg2"
        target: "snarkegg2spawn"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10000
        material: 3
        mins: Qt.vector3d(8.64, 4.32, 12.57)
        maxs: Qt.vector3d(9.04, 4.72, 12.97)
    }

    Laser {
        targetname: "snarkegg2a"
        position: Qt.vector3d(8.68, 4.56, 12.77)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg2atarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg2atarg"
        position: Qt.vector3d(7.64, 4.04, 12.77)
    }

    InfoTarget {
        targetname: "snarkegg2btarg"
        position: Qt.vector3d(10.08, 4.72, 12.77)
    }

    InfoTarget {
        targetname: "snarkegg2btarg"
        position: Qt.vector3d(10.08, 5.4, 12.77)
    }

    InfoTarget {
        targetname: "snarkegg2atarg"
        position: Qt.vector3d(7.64, 4.72, 12.77)
    }

    InfoTarget {
        targetname: "snarkegg2atarg"
        position: Qt.vector3d(7.64, 5.4, 12.77)
    }

    InfoTarget {
        targetname: "snarkegg2atarg"
        position: Qt.vector3d(8.16, 5.76, 12.77)
    }

    InfoTarget {
        targetname: "snarkegg2btarg"
        position: Qt.vector3d(9.32, 5.76, 12.77)
    }

    Laser {
        targetname: "snarkegg2c"
        position: Qt.vector3d(8.84, 4.72, 12.77)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "snarkegg2ctarg"
        damage: 5
        width: 86
        noiseAmplitude: 1
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#e8e800"
        spawnflags: 65
    }

    InfoTarget {
        targetname: "snarkegg2ctarg"
        position: Qt.vector3d(8.84, 5.76, 12.77)
    }

    OnceTrigger {
        body: map.model_149
        target: "snarktrigger2"
    }

    OnceTrigger {
        body: map.model_150
        target: "snarktrigger2"
    }

    MonsterMaker {
        targetname: "snarkegg2spawn"
        position: Qt.vector3d(8.76, 5.04, 12.77)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg2spawn"
        position: Qt.vector3d(8.84, 5.04, 12.77)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg2spawn"
        target: "snarkegg2spawn"
        position: Qt.vector3d(8.92, 5.04, 12.77)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    RelayTrigger {
        targetname: "snarkegg2spawn"
        position: Qt.vector3d(8.96, 4.28, 12.45)
        killtarget: "snarkegg2a"
    }

    RelayTrigger {
        targetname: "snarkegg2spawn"
        position: Qt.vector3d(8.8, 4.28, 12.45)
        killtarget: "snarkegg2b"
    }

    RelayTrigger {
        targetname: "snarkegg2spawn"
        position: Qt.vector3d(8.64, 4.28, 12.45)
        killtarget: "snarkegg2c"
    }

    Breakable {
        body: map.model_151
        targetname: "snarktrigger2"
        target: "snarkegg2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.62, 4.32, 12.56)
        maxs: Qt.vector3d(9.06, 4.72, 13)
    }

    MonsterMaker {
        targetname: "snarkegg2spawn"
        position: Qt.vector3d(8.88, 4.96, 12.77)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg2spawn"
        position: Qt.vector3d(8.76, 4.96, 12.77)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    Laser {
        targetname: "snarkegg3b"
        position: Qt.vector3d(12.16, 4.64, 18.17)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg3btarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg3btarg"
        position: Qt.vector3d(13.24, 4.12, 18.17)
    }

    Breakable {
        body: map.model_152
        targetname: "snarkegg3"
        target: "snarkegg3spawn"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10000
        material: 3
        mins: Qt.vector3d(11.8, 4.4, 17.97)
        maxs: Qt.vector3d(12.2, 4.8, 18.37)
    }

    Laser {
        targetname: "snarkegg3a"
        position: Qt.vector3d(11.84, 4.64, 18.17)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg3atarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg3atarg"
        position: Qt.vector3d(10.8, 4.12, 18.17)
    }

    InfoTarget {
        targetname: "snarkegg3btarg"
        position: Qt.vector3d(13.24, 4.8, 18.17)
    }

    InfoTarget {
        targetname: "snarkegg3btarg"
        position: Qt.vector3d(13.24, 5.48, 18.17)
    }

    InfoTarget {
        targetname: "snarkegg3atarg"
        position: Qt.vector3d(10.8, 4.8, 18.17)
    }

    InfoTarget {
        targetname: "snarkegg3atarg"
        position: Qt.vector3d(10.8, 5.48, 18.17)
    }

    InfoTarget {
        targetname: "snarkegg3atarg"
        position: Qt.vector3d(11.32, 5.76, 18.17)
    }

    InfoTarget {
        targetname: "snarkegg3btarg"
        position: Qt.vector3d(12.48, 5.76, 18.17)
    }

    Laser {
        targetname: "snarkegg3c"
        position: Qt.vector3d(12, 4.8, 18.17)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "snarkegg3ctarg"
        damage: 5
        width: 86
        noiseAmplitude: 1
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#e8e800"
        spawnflags: 65
    }

    InfoTarget {
        targetname: "snarkegg3ctarg"
        position: Qt.vector3d(12, 5.76, 18.17)
    }

    OnceTrigger {
        body: map.model_153
        target: "snarktrigger3"
    }

    OnceTrigger {
        body: map.model_154
        target: "snarktrigger3"
    }

    MonsterMaker {
        targetname: "snarkegg3spawn"
        position: Qt.vector3d(11.92, 5.12, 18.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg3spawn"
        position: Qt.vector3d(12, 5.12, 18.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg3spawn"
        target: "snarkegg3spawn"
        position: Qt.vector3d(12.08, 5.12, 18.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    RelayTrigger {
        targetname: "snarkegg3spawn"
        position: Qt.vector3d(12.12, 4.36, 17.85)
        killtarget: "snarkegg3a"
    }

    RelayTrigger {
        targetname: "snarkegg3spawn"
        position: Qt.vector3d(11.96, 4.36, 17.85)
        killtarget: "snarkegg3b"
    }

    RelayTrigger {
        targetname: "snarkegg3spawn"
        position: Qt.vector3d(11.8, 4.36, 17.85)
        killtarget: "snarkegg3c"
    }

    Breakable {
        body: map.model_155
        targetname: "snarktrigger3"
        target: "snarkegg3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(11.78, 4.4, 17.96)
        maxs: Qt.vector3d(12.22, 4.8, 18.4)
    }

    MonsterMaker {
        targetname: "snarkegg3spawn"
        position: Qt.vector3d(12.04, 5.04, 18.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg3spawn"
        position: Qt.vector3d(11.92, 5.04, 18.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    Laser {
        targetname: "snarkegg4b"
        position: Qt.vector3d(9, 3.04, 20.89)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg4btarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg4btarg"
        position: Qt.vector3d(10.08, 2.52, 20.89)
    }

    Breakable {
        body: map.model_156
        targetname: "snarkegg4"
        target: "snarkegg4spawn"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10000
        material: 3
        mins: Qt.vector3d(8.64, 2.8, 20.69)
        maxs: Qt.vector3d(9.04, 3.2, 21.09)
    }

    Laser {
        targetname: "snarkegg4a"
        position: Qt.vector3d(8.68, 3.04, 20.89)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg4atarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg4atarg"
        position: Qt.vector3d(7.64, 2.52, 20.89)
    }

    InfoTarget {
        targetname: "snarkegg4btarg"
        position: Qt.vector3d(10.08, 3.2, 20.89)
    }

    InfoTarget {
        targetname: "snarkegg4btarg"
        position: Qt.vector3d(10.08, 3.84, 20.89)
    }

    InfoTarget {
        targetname: "snarkegg4atarg"
        position: Qt.vector3d(7.64, 3.2, 20.89)
    }

    InfoTarget {
        targetname: "snarkegg4atarg"
        position: Qt.vector3d(7.64, 3.84, 20.89)
    }

    InfoTarget {
        targetname: "snarkegg4atarg"
        position: Qt.vector3d(8.16, 4.52, 20.89)
    }

    InfoTarget {
        targetname: "snarkegg4btarg"
        position: Qt.vector3d(9.32, 4.52, 20.89)
    }

    Laser {
        targetname: "snarkegg4c"
        position: Qt.vector3d(8.84, 3.2, 20.89)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "snarkegg4ctarg"
        damage: 5
        width: 86
        noiseAmplitude: 1
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#e8e800"
        spawnflags: 65
    }

    InfoTarget {
        targetname: "snarkegg4ctarg"
        position: Qt.vector3d(8.84, 4.52, 20.89)
    }

    OnceTrigger {
        body: map.model_157
        target: "snarktrigger4"
    }

    OnceTrigger {
        body: map.model_158
        target: "snarktrigger4"
    }

    MonsterMaker {
        targetname: "snarkegg4spawn"
        position: Qt.vector3d(8.76, 3.52, 20.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg4spawn"
        position: Qt.vector3d(8.84, 3.52, 20.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg4spawn"
        target: "snarkegg4spawn"
        position: Qt.vector3d(8.92, 3.52, 20.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    RelayTrigger {
        targetname: "snarkegg4spawn"
        position: Qt.vector3d(8.96, 2.76, 20.57)
        killtarget: "snarkegg4a"
    }

    RelayTrigger {
        targetname: "snarkegg4spawn"
        position: Qt.vector3d(8.8, 2.76, 20.57)
        killtarget: "snarkegg4b"
    }

    RelayTrigger {
        targetname: "snarkegg4spawn"
        position: Qt.vector3d(8.64, 2.76, 20.57)
        killtarget: "snarkegg4c"
    }

    Breakable {
        body: map.model_159
        targetname: "snarktrigger4"
        target: "snarkegg4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.62, 2.8, 20.68)
        maxs: Qt.vector3d(9.06, 3.2, 21.12)
    }

    MonsterMaker {
        targetname: "snarkegg4spawn"
        position: Qt.vector3d(8.88, 3.44, 20.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg4spawn"
        position: Qt.vector3d(8.76, 3.44, 20.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    HumanGruntDead {
        position: Qt.vector3d(3.12, 1.48, 19.64)
        eulerRotation: Qt.vector3d(0, -165, 0)
        modelBody: 2
    }

    Battery {
        position: Qt.vector3d(2.76, 1.48, 20.08)
        eulerRotation: Qt.vector3d(0, 56, 0)
        spawnflags: 4
    }

    Mp5clipItem {
        position: Qt.vector3d(3.84, 1.48, 19.8)
        eulerRotation: Qt.vector3d(0, -39, 0)
        spawnflags: 4
    }

    Mp5clipItem {
        position: Qt.vector3d(3.72, 1.48, 19.28)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 4
    }

    Mp5grenadesItem {
        position: Qt.vector3d(3.64, 1.48, 20.44)
        eulerRotation: Qt.vector3d(0, 10, 0)
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_160
        target: "snarktrigger5"
    }

    Light {
        targetname: "smtele_light01"
        position: Qt.vector3d(4.36, 6.32, -5.24)
        style: 37
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(4.36, 6.32, -5.24)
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
        position: Qt.vector3d(4.36, 6.32, -5.24)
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
        targetname: "smtele_spawner01"
        target: "mm01_flash"
        position: Qt.vector3d(4.36, 5.88, -5.24)
        eulerRotation: Qt.vector3d(0, -170, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 3
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(4.36, 6.32, -5.24)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(4.36, 6.32, -5.24)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(4.36, 6.32, -5.24)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams01"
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

    MultiManager {
        targetname: "mm01_flash"
        position: Qt.vector3d(4.12, 6.4, -5.16)
        targets: [{ name: "smtele_light01", delay: 0 }, { name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_spawner01#1", delay: 1 }, { name: "smtele_beams01", delay: 0 }, { name: "smtele_beams01#1", delay: 1 }, { name: "smtele_light01#1", delay: 1 }, { name: "smtele_spawner01", delay: 0 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sound01a", delay: 0 }]
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(6.36, 6.32, -6.12)
        style: 38
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(6.36, 6.32, -6.12)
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
        position: Qt.vector3d(6.36, 6.32, -6.12)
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
        position: Qt.vector3d(6.36, 5.88, -6.12)
        eulerRotation: Qt.vector3d(0, -174, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(6.36, 6.32, -6.12)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(6.36, 6.32, -6.12)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(6.36, 6.32, -6.12)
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

    MultiManager {
        targetname: "mm02_flash"
        position: Qt.vector3d(6.12, 6.4, -6.12)
        targets: [{ name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sprite02b", delay: 0 }, { name: "smtele_spawner02", delay: 0 }, { name: "smtele_light02", delay: 0 }, { name: "smtele_light02#1", delay: 1 }, { name: "smtele_spawner02#1", delay: 1 }, { name: "smtele_beams02", delay: 0 }, { name: "smtele_beams02#1", delay: 1 }, { name: "smtele_sound02a", delay: 0 }]
    }

    RelayTrigger {
        targetname: "baywarprelay1"
        target: "baywarpmaster"
        position: Qt.vector3d(1.12, 6.12, 0.12)
    }

    RelayTrigger {
        targetname: "baywarprelay2"
        target: "baywarpmaster"
        position: Qt.vector3d(1.12, 6.12, -0.04)
    }

    MultiSource {
        targetname: "baywarpmaster"
        target: "baywarpmm"
        position: Qt.vector3d(1.36, 6.12, 0.12)
    }

    MultiManager {
        targetname: "baywarpmm"
        position: Qt.vector3d(1.56, 6.12, 0.12)
        targets: [{ name: "smtele_spawner01", delay: 0 }, { name: "smtele_spawner02", delay: 1 }]
    }

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(8.8, 2.96, 22.32)
        style: 39
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(8.8, 2.96, 22.32)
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
        position: Qt.vector3d(8.8, 2.96, 22.32)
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
        targetname: "smtele_spawner03"
        target: "mm03_flash"
        position: Qt.vector3d(8.8, 2.52, 22.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(8.8, 2.96, 22.32)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(8.8, 2.96, 22.32)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(8.8, 2.96, 22.32)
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

    MultiManager {
        targetname: "mm03_flash"
        position: Qt.vector3d(8.56, 3.04, 22.4)
        targets: [{ name: "smtele_beams03#1", delay: 1 }, { name: "smtele_beams03", delay: 0 }, { name: "smtele_spawner03#1", delay: 1 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_spawner03", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sound03a", delay: 0 }]
    }

    InfoTarget {
        targetname: "snarkegg6btarg"
        position: Qt.vector3d(7, 5.44, 8.2)
    }

    Breakable {
        body: map.model_161
        targetname: "snarkegg6"
        target: "snarkegg6spawn"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10000
        material: 3
        mins: Qt.vector3d(6.8, 5.72, 7.48)
        maxs: Qt.vector3d(7.2, 6.12, 7.88)
    }

    Laser {
        targetname: "snarkegg6a"
        position: Qt.vector3d(7, 5.96, 7.52)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg6atarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg6atarg"
        position: Qt.vector3d(7, 5.44, 7.16)
    }

    InfoTarget {
        targetname: "snarkegg6btarg"
        position: Qt.vector3d(7, 6.12, 8.2)
    }

    InfoTarget {
        targetname: "snarkegg6btarg"
        position: Qt.vector3d(7, 6.8, 8.2)
    }

    InfoTarget {
        targetname: "snarkegg6atarg"
        position: Qt.vector3d(7, 6.12, 7.16)
    }

    InfoTarget {
        targetname: "snarkegg6atarg"
        position: Qt.vector3d(7, 6.8, 7.16)
    }

    InfoTarget {
        targetname: "snarkegg6atarg"
        position: Qt.vector3d(7, 7.4, 7.32)
    }

    InfoTarget {
        targetname: "snarkegg6btarg"
        position: Qt.vector3d(7, 7.4, 8)
    }

    Laser {
        targetname: "snarkegg6c"
        position: Qt.vector3d(7, 6.12, 7.68)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "snarkegg6ctarg"
        damage: 5
        width: 86
        noiseAmplitude: 1
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#e8e800"
        spawnflags: 65
    }

    InfoTarget {
        targetname: "snarkegg6ctarg"
        position: Qt.vector3d(7, 7.4, 7.68)
    }

    OnceTrigger {
        body: map.model_162
        target: "snarktrigger6"
    }

    OnceTrigger {
        body: map.model_163
        target: "snarktrigger6"
    }

    MonsterMaker {
        targetname: "snarkegg6spawn"
        position: Qt.vector3d(7, 6.44, 7.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg6spawn"
        position: Qt.vector3d(7, 6.44, 7.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg6spawn"
        target: "snarkegg6spawn"
        position: Qt.vector3d(7, 6.44, 7.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    RelayTrigger {
        targetname: "snarkegg6spawn"
        position: Qt.vector3d(7.32, 5.68, 7.8)
        killtarget: "snarkegg6a"
    }

    RelayTrigger {
        targetname: "snarkegg6spawn"
        position: Qt.vector3d(7.32, 5.68, 7.64)
        killtarget: "snarkegg6b"
    }

    RelayTrigger {
        targetname: "snarkegg6spawn"
        position: Qt.vector3d(7.32, 5.68, 7.48)
        killtarget: "snarkegg6c"
    }

    Breakable {
        body: map.model_164
        targetname: "snarktrigger6"
        target: "snarkegg6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.77, 5.72, 7.46)
        maxs: Qt.vector3d(7.21, 6.12, 7.9)
    }

    MonsterMaker {
        targetname: "snarkegg6spawn"
        position: Qt.vector3d(7, 6.36, 7.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg6spawn"
        position: Qt.vector3d(7, 6.36, 7.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    Trigger {
        body: map.model_165
    }

    Healthkit {
        position: Qt.vector3d(11.28, 4.13, 26.48)
    }

    Trigger {
        body: map.model_166
    }

    Shake {
        targetname: "doorland"
        position: Qt.vector3d(-2.72, 6.8, -8.48)
        amplitude: 10
        frequency: 225
        duration: 1
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "doorland"
        position: Qt.vector3d(-2.56, 6.8, -8.48)
        message: "debris/concrete1.wav"
        soundLength: 0.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "doorland"
        position: Qt.vector3d(-2.4, 6.8, -8.48)
        message: "debris/concrete2.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_167
        target: "long_mm"
    }

    MultiManager {
        targetname: "1"
        position: Qt.vector3d(-3, 7.36, -8.24)
        targets: [{ name: "doorstart", delay: 0 }, { name: "doorland", delay: 0.5 }]
    }

    MultiManager {
        targetname: "2"
        position: Qt.vector3d(-2.84, 7.36, -8.24)
        targets: [{ name: "doorstart", delay: 0 }, { name: "doorland", delay: 0.5 }]
    }

    MultiManager {
        targetname: "3"
        position: Qt.vector3d(-2.68, 7.36, -8.24)
        targets: [{ name: "doorstart", delay: 0 }, { name: "doorland", delay: 0.5 }]
    }

    MultiManager {
        targetname: "4"
        position: Qt.vector3d(-2.52, 7.36, -8.24)
        targets: [{ name: "doorstart", delay: 0 }, { name: "doorland", delay: 0.5 }]
    }

    MultiManager {
        targetname: "5"
        position: Qt.vector3d(-2.36, 7.36, -8.24)
        targets: [{ name: "doorstart", delay: 0 }, { name: "doorland", delay: 0.5 }]
    }

    MultiManager {
        targetname: "6"
        position: Qt.vector3d(-2.2, 7.36, -8.24)
        targets: [{ name: "doorstart", delay: 0 }, { name: "doorland", delay: 0.5 }]
    }

    MultiManager {
        targetname: "7"
        position: Qt.vector3d(-2.04, 7.36, -8.24)
        targets: [{ name: "doorstart", delay: 0 }, { name: "doorland", delay: 0.5 }]
    }

    AmbientGeneric {
        targetname: "4"
        position: Qt.vector3d(-4.32, 9.26, -5.16)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 18
    }

    Sprite {
        targetname: "4"
        position: Qt.vector3d(-4.36, 9.2, -5.04)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "4"
        position: Qt.vector3d(-4.28, 9.23, -5.04)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "4"
        position: Qt.vector3d(-4.2, 9.26, -5.04)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "doorland"
        position: Qt.vector3d(-2.56, 6.8, -8.64)
        message: "debris/concrete1.wav"
        soundLength: 0.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "doorland"
        position: Qt.vector3d(-2.4, 6.8, -8.64)
        message: "debris/concrete2.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "5"
        position: Qt.vector3d(-1.64, 9.26, -6.96)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 18
    }

    Sprite {
        targetname: "5"
        position: Qt.vector3d(-1.76, 9.2, -7)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "5"
        position: Qt.vector3d(-1.76, 9.23, -6.92)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "5"
        position: Qt.vector3d(-1.76, 9.26, -6.84)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "7"
        position: Qt.vector3d(-2.96, 7.36, -6.92)
        targets: [{ name: "7_explo", delay: 4 }, { name: "7_sparks#1", delay: 4 }, { name: "7_sparks", delay: 0 }]
    }

    Spark {
        targetname: "7_sparks"
        position: Qt.vector3d(-3.28, 8.64, -6.8)
        spawnflags: 32
    }

    Explosion {
        targetname: "7_explo"
        position: Qt.vector3d(-2.96, 8.64, -6.68)
        magnitude: 100
        spawnflags: 32
    }

    Shake {
        targetname: "doorstart"
        position: Qt.vector3d(-3, 6.8, -8.48)
        amplitude: 12
        frequency: 225
        duration: 1
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "doorstart"
        position: Qt.vector3d(-3, 6.8, -8.64)
        message: "weapons/debris1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "doorstart"
        position: Qt.vector3d(-2.84, 6.8, -8.64)
        message: "weapons/explode5.wav"
        soundLength: 1.4
        health: 4
        spawnflags: 49
    }

    Healthkit {
        position: Qt.vector3d(3.84, 6.16, -8.32)
    }

    Healthkit {
        position: Qt.vector3d(4, 6.16, -10.48)
    }

    Laser {
        targetname: "snarkegg6b"
        position: Qt.vector3d(7, 5.96, 7.84)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg6btarg"
        damage: 2
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "pod_sound_1"
        position: Qt.vector3d(12.68, 2.4, 26.08)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_168
        targetname: "pod_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(11.72, 2, 25.12)
        maxs: Qt.vector3d(13.64, 2.33, 27.04)
    }

    PushTrigger {
        brush: map.model_169
        target: "pod_push_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 20
        mins: Qt.vector3d(11.72, 1.8, 25.12)
        maxs: Qt.vector3d(13.64, 3.44, 27.04)
    }

    MultiManager {
        targetname: "pod_push_mm1"
        position: Qt.vector3d(11.33, 2.04, 24.92)
        targets: [{ name: "pod_sound_1", delay: 0 }, { name: "pod_pop_1", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_170
        target: "pod_push_mm1"
        wait: 2
    }

    MonsterClip {
        body: map.model_171
    }

    Laser {
        targetname: "snarkegg5b"
        position: Qt.vector3d(-0.13, 4.8, 20.41)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg5btarg"
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg5btarg"
        position: Qt.vector3d(-0.13, 4.28, 22.4)
    }

    Breakable {
        body: map.model_172
        targetname: "snarkegg5"
        target: "snarkegg5spawn"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10000
        material: 3
        mins: Qt.vector3d(-0.33, 4.56, 20)
        maxs: Qt.vector3d(0.07, 4.96, 20.4)
    }

    Laser {
        targetname: "snarkegg5a"
        position: Qt.vector3d(-0.13, 4.8, 19.99)
        source: "sprites/smoke.png"
        frameCount: 5
        laserTarget: "snarkegg5atarg"
        width: 20
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#8f456c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "snarkegg5atarg"
        position: Qt.vector3d(-0.13, 4.28, 17.2)
    }

    InfoTarget {
        targetname: "snarkegg5btarg"
        position: Qt.vector3d(-0.13, 4.96, 22.4)
    }

    InfoTarget {
        targetname: "snarkegg5btarg"
        position: Qt.vector3d(-0.13, 5.64, 22.4)
    }

    InfoTarget {
        targetname: "snarkegg5atarg"
        position: Qt.vector3d(-0.13, 4.96, 17.2)
    }

    InfoTarget {
        targetname: "snarkegg5atarg"
        position: Qt.vector3d(-0.13, 5.64, 17.2)
    }

    InfoTarget {
        targetname: "snarkegg5atarg"
        position: Qt.vector3d(-0.13, 6.2, 19.52)
    }

    InfoTarget {
        targetname: "snarkegg5btarg"
        position: Qt.vector3d(-0.13, 6.2, 20.68)
    }

    Laser {
        targetname: "snarkegg5c"
        position: Qt.vector3d(-0.13, 4.96, 20.2)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "snarkegg5ctarg"
        damage: 5
        width: 86
        noiseAmplitude: 1
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#e8e800"
        spawnflags: 65
    }

    InfoTarget {
        targetname: "snarkegg5ctarg"
        position: Qt.vector3d(-0.13, 6.2, 20.2)
    }

    MonsterMaker {
        targetname: "snarkegg5spawn"
        position: Qt.vector3d(-0.13, 5.28, 20.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg5spawn"
        position: Qt.vector3d(-0.13, 5.28, 20.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg5spawn"
        target: "snarkegg5spawn"
        position: Qt.vector3d(-0.13, 5.28, 20.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    RelayTrigger {
        targetname: "snarkegg5spawn"
        position: Qt.vector3d(0.19, 4.52, 20.32)
        killtarget: "snarkegg5a"
    }

    RelayTrigger {
        targetname: "snarkegg5spawn"
        position: Qt.vector3d(0.19, 4.52, 20.16)
        killtarget: "snarkegg5b"
    }

    RelayTrigger {
        targetname: "snarkegg5spawn"
        position: Qt.vector3d(0.19, 4.52, 20)
        killtarget: "snarkegg5c"
    }

    Breakable {
        body: map.model_173
        targetname: "snarktrigger5"
        target: "snarkegg5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.36, 4.56, 19.98)
        maxs: Qt.vector3d(0.08, 4.96, 20.42)
    }

    MonsterMaker {
        targetname: "snarkegg5spawn"
        position: Qt.vector3d(-0.13, 5.2, 20.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }

    MonsterMaker {
        targetname: "snarkegg5spawn"
        position: Qt.vector3d(-0.13, 5.2, 20.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_snark"
        monsterComponent: SnarkMonster {}
        mins: Qt.vector3d(-0.04, 0, -0.04)
        maxs: Qt.vector3d(0.04, 0.08, 0.04)
        monstercount: 1
        maxLiveChildren: 5
        delay: 1
    }
}
