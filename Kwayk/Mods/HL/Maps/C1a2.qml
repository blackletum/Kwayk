import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Office Complex"
    chaptertitle: "C1A2TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a2/maps/lightmap.png")
    }

    Assets.C1a2_map {
        id: map
    }

    Assets.C1a2_map_hull0 {
        id: hull
    }

    Assets.C1a2_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a2/meshes/solid_0_hull0_mesh.mesh")
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(5.86, -5.34, -13.52)
        maxs: Qt.vector3d(6.7, -4.82, -13.44)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(7.68, -4.48, -7.96)
        maxs: Qt.vector3d(9.6, -4.44, -5.7)
    }

    OnceTrigger {
        body: map.model_3
        target: "firstceil"
    }

    Pushable {
        body: map.model_4
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_5
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_6
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_7
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    EnvSound {
        position: Qt.vector3d(8.32, -5.28, 1.28)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(7.04, -5.28, 1.28)
        radius: 2.56
        roomtype: 18
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(2.24, -4.88, 1.12)
        maxs: Qt.vector3d(2.88, -4.24, 1.76)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(5.8, -4.71, -25.5)
        maxs: Qt.vector3d(6.37, -4.51, -25.46)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(6.41, -4.71, -25.5)
        maxs: Qt.vector3d(7.04, -4.51, -25.46)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(7.08, -4.71, -25.5)
        maxs: Qt.vector3d(7.64, -4.51, -25.46)
    }

    Breakable {
        body: map.model_12
        target: "roach_motel"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        rendermode: 1
        renderamt: 130
        rendercolor: "#1e1e8c"
        mins: Qt.vector3d(5, -5.44, -26.2)
        maxs: Qt.vector3d(5.02, -4.88, -25.81)
    }

    RotatingDoor {
        body: map.model_13
        targetname: "sodaroom1"
        position: Qt.vector3d(5.79, -5.28, -25.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 10
        spawnflags: 26
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_14
        targetname: "sodaroom1"
        position: Qt.vector3d(5.79, -5.28, -25.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 18
    }

    MultipleTrigger {
        body: map.model_15
        target: "sodaroom1"
        wait: 10
        killtarget: "noopen4"
    }

    RotatingDoor {
        body: map.model_16
        targetname: "sodaroom2"
        position: Qt.vector3d(7.65, -5.28, -25.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 16
    }

    RotatingDoor {
        body: map.model_17
        targetname: "sodaroom2"
        position: Qt.vector3d(7.65, -5.28, -25.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 9
        spawnflags: 24
        rendermode: 4
        renderamt: 255
    }

    MultipleTrigger {
        body: map.model_18
        target: "sodaroom2"
        wait: 10
        killtarget: "noopen5"
    }

    Breakable {
        body: map.model_19
        targetname: "barntrp1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(5.12, -4.3, -28)
        maxs: Qt.vector3d(6.4, -4.14, -26.4)
    }

    Rotating {
        body: map.model_20
        targetname: "fanpwr"
        position: Qt.vector3d(2.54, -5.32, -18.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 400
        fanfriction: 2
        dmg: 200
        sounds: 1
        looped: true
        volume: 1
        spawnflags: 151
    }

    Barnacle {
        position: Qt.vector3d(5.78, -2.82, -27.29)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(8.32, -2.82, -31.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_21
        targetname: "barntrp3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 5
        mins: Qt.vector3d(7.68, -4.3, -31.98)
        maxs: Qt.vector3d(8.96, -4.14, -30.38)
    }

    Barnacle {
        position: Qt.vector3d(8.32, -2.82, -28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_22
        targetname: "barntrp2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 5
        mins: Qt.vector3d(7.68, -4.3, -28.8)
        maxs: Qt.vector3d(8.96, -4.14, -27.2)
    }

    OnceTrigger {
        body: map.model_23
        target: "barntrp2"
    }

    OnceTrigger {
        body: map.model_24
        target: "barntrp1"
    }

    OnceTrigger {
        body: map.model_25
        target: "barntrp3"
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(7.72, -4.48, -7.96)
        maxs: Qt.vector3d(8.84, -4.44, -7.81)
    }

    MiniTurret {
        targetname: "turret"
        position: Qt.vector3d(1.84, -3.61, 2.08)
        eulerRotation: Qt.vector3d(0, -90, 0)
        orientation: 1
        spawnflags: 32
    }

    RotatingDoor {
        body: map.model_27
        target: "turret_off"
        netname: "turret_on"
        position: Qt.vector3d(1.47, -5.38, 2.39)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 300
        wait: -1
        movesnd: 10
        spawnflags: 360
    }

    Pushable {
        body: map.model_28
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_29
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(7.72, -4.71, -8.98)
        maxs: Qt.vector3d(8.29, -4.51, -8.94)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(8.33, -4.71, -8.98)
        maxs: Qt.vector3d(8.96, -4.51, -8.94)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(9, -4.71, -8.98)
        maxs: Qt.vector3d(9.56, -4.51, -8.94)
    }

    RotatingDoor {
        body: map.model_33
        targetname: "halldoor1"
        position: Qt.vector3d(7.71, -5.28, -8.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 6
        spawnflags: 56
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_34
        targetname: "halldoor1"
        position: Qt.vector3d(7.71, -5.28, -8.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 6
        movesnd: 9
        spawnflags: 48
    }

    OnceTrigger {
        body: map.model_35
        target: "halldoor1"
        killtarget: "noopen2"
    }

    RotatingDoor {
        body: map.model_36
        targetname: "halldoor2"
        position: Qt.vector3d(9.57, -5.28, -8.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 6
        movesnd: 10
        spawnflags: 50
    }

    RotatingDoor {
        body: map.model_37
        targetname: "halldoor2"
        position: Qt.vector3d(9.57, -5.28, -8.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 6
        spawnflags: 58
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_38
        target: "halldoor2"
        killtarget: "noopen3"
    }

    Door {
        body: map.model_39
        targetname: "startele1"
        target: "button_lock"
        netname: "eledoordelaymm"
        globalname: "c1a2_trans_ele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(8.4, -5.76, -23.2)
        maxs: Qt.vector3d(8.44, -4.8, -22.56)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        mins: Qt.vector3d(5.12, -4.3, -28)
        maxs: Qt.vector3d(5.24, -4.26, -27.11)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(6.34, -4.3, -27.79)
        maxs: Qt.vector3d(6.4, -4.26, -27.61)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(7.68, -4.3, -27.73)
        maxs: Qt.vector3d(7.74, -4.26, -27.41)
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(8.3, -4.3, -27.32)
        maxs: Qt.vector3d(8.77, -4.26, -27.2)
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(8.8, -4.3, -28.8)
        maxs: Qt.vector3d(8.96, -4.26, -28.5)
    }

    Breakable {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(7.68, -4.3, -31.98)
        maxs: Qt.vector3d(7.8, -4.26, -30.9)
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(7.87, -4.3, -31.98)
        maxs: Qt.vector3d(8.34, -4.26, -31.86)
    }

    Breakable {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(8.8, -4.3, -30.9)
        maxs: Qt.vector3d(8.96, -4.26, -30.6)
    }

    Pushable {
        body: map.model_48
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Player {
        id: player
        position: Qt.vector3d(10.56, -5.4, -23.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    EnvSound {
        position: Qt.vector3d(7.68, -5.4, -23.36)
        radius: 2.56
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(5.28, -5.4, -19.52)
        radius: 1
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(5.92, -5.4, -19.52)
        radius: 2.56
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(4.72, -4.56, -25.68)
        radius: 1
        roomtype: 1
    }

    InfoLandmark {
        targetname: "one"
        position: Qt.vector3d(1.12, -4.88, 5.76)
    }

    ChangeLevelTrigger {
        body: map.model_49
        nextMap: "c1a2a"
        landmark: "one"
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(3.4, -5.56, -9.44)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(1.5, -5.56, -9.46)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(2.24, -5.55, -9.42)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(0.92, -5.52, -10.44)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(3.44, -4.3, -12.6)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(1.38, -4.3, -12.6)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(3.42, -4.3, -8.54)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(1.36, -4.3, -8.54)
        style: 32
    }

    Illusionary {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 120
    }

    Illusionary {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 120
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(4.22, -3.88, -11.84)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(4.22, -3.88, -10.56)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(4.24, -3.88, -9.26)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(2.64, -3.88, -11.86)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(2.64, -3.88, -10.58)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(2.64, -3.88, -9.26)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(1.02, -3.88, -9.26)
        style: 32
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(1.02, -3.88, -11.86)
        style: 32
    }

    Button {
        body: map.model_52
        target: "manager"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 97
        mins: Qt.vector3d(0.98, -5.18, -8.36)
        maxs: Qt.vector3d(1.1, -5, -8.34)
    }

    HurtTrigger {
        body: map.model_53
        targetname: "sparks"
        dmg: 3
        damagetype: 256
    }

    Light {
        targetname: "sparks"
        position: Qt.vector3d(1, -5.52, -10.42)
        style: 32
    }

    AmbientGeneric {
        targetname: "sparks"
        position: Qt.vector3d(1.44, -5.2, -10.1)
        message: "/ambience/sparks.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(2.66, -5.2, -11.84)
        message: "/ambience/waterfall2.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(4.32, -5.2, -9.94)
        message: "/ambience/drips.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    MultiManager {
        targetname: "h1"
        position: Qt.vector3d(2.08, -4.88, -8.5)
        targets: [{ name: "ha", delay: 0 }, { name: "lout", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "cine3"
        position: Qt.vector3d(0.72, -3.96, -10.6)
        entity: "sci"
        play: "ceiling_dangle"
        idle: "ceiling_dangle"
        moveTo: 4
        radius: 40.98
        angle: 270
        spawnflags: 41
    }

    Scientist {
        targetname: "sci"
        position: Qt.vector3d(1.94, -5.1, -12.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(-0.18, -5.92, -12.82)
        maxs: Qt.vector3d(5.6, -5.68, -8.34)
    }

    Spark {
        targetname: "sparks"
        position: Qt.vector3d(0.92, -5.34, -10.22)
        spawnflags: 96
    }

    Breakable {
        body: map.model_55
        globalname: "c1a2_c1a2a_crate"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(3.76, -5.76, 7.04)
        maxs: Qt.vector3d(4.4, -5.12, 7.68)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(5.67, -4.99, -11.8)
        maxs: Qt.vector3d(5.69, -4.82, -11.66)
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(5.67, -5.34, -11.41)
        maxs: Qt.vector3d(5.69, -5.27, -11.25)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(5.67, -5.24, -11.13)
        maxs: Qt.vector3d(5.69, -5.13, -11.06)
    }

    Breakable {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(5.67, -4.9, -11.14)
        maxs: Qt.vector3d(5.69, -4.82, -11.06)
    }

    InfoDecal {
        position: Qt.vector3d(0.64, -3.85, -10.73)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.64, -3.78, -10.46)
        source: "decals/_blood5.png"
    }

    ScientistDead {
        position: Qt.vector3d(9.34, -5.76, 2.9)
        eulerRotation: Qt.vector3d(0, 90, 0)
        pose: 2
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.46, 2.71)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.47, 3.17)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.36, -5.76, 3.22)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.12, -5.76, 2.75)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.21, 2.68)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.27, 3.26)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.21, -5.76, 3.12)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.25, 3.13)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.28, 2.72)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.39, 2.66)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.52, 2.7)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.68, 3.18)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.45, 3.12)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.08, -5.76, 3.01)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.89, -5.76, 2.97)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.56, -5.76, 2.96)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.25, 2.9)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.17, 2.98)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.37, 2.94)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.27, 2.99)
        source: "decals/_shot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.46, 2.95)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.68, 2.9)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.33, -5.76, 2.97)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.44, -5.7, 2.63)
        source: "decals/_blood6.png"
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(5.67, -5.34, -11.82)
        maxs: Qt.vector3d(5.69, -5.26, -11.68)
    }

    InfoDecal {
        position: Qt.vector3d(5.76, -5.38, -11.58)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.69, -4.92, -11.73)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.69, -5.31, -11.32)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.76, -5.41, -11.81)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.67, -5.34, -11.69)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.69, -5.34, -11.52)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.69, -5.3, -11.73)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.69, -5.3, -11.33)
        source: "decals/_blood6.png"
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(6.4, -4.49, -23.05)
        maxs: Qt.vector3d(6.7, -4.45, -22.8)
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(6.89, -4.49, -23.2)
        maxs: Qt.vector3d(7.04, -4.45, -22.4)
    }

    Breakable {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(6.7, -4.49, -23.2)
        maxs: Qt.vector3d(7.04, -4.45, -23.05)
    }

    Breakable {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(6.64, -5.77, -22.82)
        maxs: Qt.vector3d(7, -5.73, -22.6)
    }

    Breakable {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(6.82, -5.77, -23.27)
        maxs: Qt.vector3d(7.12, -5.73, -23.06)
    }

    EnvSound {
        position: Qt.vector3d(4.72, -4.72, -24.62)
        radius: 1
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(4, -5.22, -7.82)
        radius: 1
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(4.02, -5.32, -8.48)
        radius: 1
        roomtype: 1
    }

    InfoDecal {
        position: Qt.vector3d(1.23, -5.28, -10.82)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.38, -5.29, -11.09)
        source: "decals/_blood5.png"
    }

    MultiSource {
        targetname: "source5"
        target: "endofhall1"
        position: Qt.vector3d(9.2, -4.56, 1.28)
    }

    AmbientGeneric {
        targetname: "cine3"
        position: Qt.vector3d(0.32, -3.48, -10.6)
        message: "headcrab/hc_pain2.wav"
        soundLength: 1.6
        health: 5
        spawnflags: 20
    }

    BarneyDead {
        position: Qt.vector3d(1.98, -6.16, -17.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(2.17, -6.16, -17.75)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.72, -6.16, -17.76)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.92, -6.16, -17.91)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.77, -6.16, -17.53)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.96, -6.16, -18.59)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.31, -6.16, -19.06)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.38, -5.99, -19.14)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.37, -5.79, -19.14)
        source: "decals/_yblood1.png"
    }

    Headcrab {
        position: Qt.vector3d(2, -6.12, -17.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
    }

    Door {
        body: map.model_67
        targetname: "startele1"
        globalname: "c1a2_trans_ele2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(8.4, -5.76, -23.84)
        maxs: Qt.vector3d(8.44, -4.8, -23.2)
    }

    HurtTrigger {
        body: map.model_68
        targetname: "sparks"
        dmg: 3
    }

    Breakable {
        body: map.model_69
        targetname: "gib3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 999
        material: 3
        mins: Qt.vector3d(0.82, -3.5, -10.7)
        maxs: Qt.vector3d(0.96, -3.36, -10.48)
    }

    Headcrab {
        position: Qt.vector3d(2.3, -5.16, -8.9)
        eulerRotation: Qt.vector3d(0, -56, 0)
    }

    Headcrab {
        position: Qt.vector3d(4, -4.28, -3.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 3
    }

    Headcrab {
        position: Qt.vector3d(3.98, -4.38, -4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 3
    }

    Headcrab {
        position: Qt.vector3d(3.98, -4.56, -4.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 3
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(5.46, -4.66, -10.52)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(3.98, -4.24, -8.48)
        style: 33
        spawnflags: 1
    }

    MultiManager {
        targetname: "manager"
        position: Qt.vector3d(1.04, -4.86, -8.42)
        targets: [{ name: "water_beam_1", delay: 0 }, { name: "red", delay: 0 }, { name: "sparks", delay: 0 }]
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(3.98, -5.08, -8.38)
        style: 33
        spawnflags: 1
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(5.52, -4.66, -10.52)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(3.98, -4.24, -8.42)
        style: 33
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(4.56, -5.4, -18.06)
        message: "ambience/wind1.wav"
        looped: true
        health: 3
        volstart: 3
        spawnflags: 2
    }

    RotatingDoor {
        body: map.model_71
        targetname: "closeta"
        position: Qt.vector3d(9.04, -5.28, -27.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
    }

    RotatingDoor {
        body: map.model_72
        targetname: "closeta"
        position: Qt.vector3d(9.04, -5.28, -27.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        rendermode: 4
        renderamt: 255
    }

    Headcrab {
        position: Qt.vector3d(2.56, -6.12, -17.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
    }

    Headcrab {
        position: Qt.vector3d(1.76, -6.12, -18.02)
        eulerRotation: Qt.vector3d(0, -54, 0)
        spawnflags: 2
    }

    Breakable {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(3.72, -5.44, -8.24)
        maxs: Qt.vector3d(4.28, -4.8, -8.22)
    }

    Breakable {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(5.72, -5.76, -19.76)
        maxs: Qt.vector3d(5.74, -5.2, -19.2)
    }

    Breakable {
        body: map.model_75
        target: "barnaclefood1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(4.49, -4.86, -25.42)
        maxs: Qt.vector3d(4.97, -4.3, -25.4)
    }

    Rotating {
        body: map.model_76
        position: Qt.vector3d(5.22, -3.62, -3.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 400
        fanfriction: 2
        dmg: 200
        sounds: 5
        looped: true
        volume: 1
        spawnflags: 147
    }

    MonsterMaker {
        targetname: "blender"
        position: Qt.vector3d(5.18, -2.58, -3.15)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 20
        maxLiveChildren: 5
        delay: 5
    }

    OnceTrigger {
        body: map.model_77
        target: "blender"
        delay: 2
    }

    Scientist {
        targetname: "elesci"
        position: Qt.vector3d(6.88, -5.46, -19.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_78
        target: "elecine1"
    }

    AmbientGeneric {
        targetname: "elecine1"
        position: Qt.vector3d(6.7, -4.14, -22.76)
        message: "headcrab/hc_attack1.wav"
        soundLength: 1
        health: 8
        spawnflags: 20
    }

    Breakable {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(2.26, -5.76, -19.32)
        maxs: Qt.vector3d(2.82, -5.2, -19.3)
    }

    ScriptedSequence {
        targetname: "turretdie"
        target: "turretdie1"
        position: Qt.vector3d(5.14, -5.76, 6.36)
        entity: "turretguy"
        idle: "idle1"
        moveTo: 4
        radius: 40.98
        angle: 270
    }

    Scientist {
        targetname: "turretguy"
        position: Qt.vector3d(5.14, -5.66, 6.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "turretdie1"
        target: "turretdie2"
        position: Qt.vector3d(7.56, -5.76, 2.72)
        entity: "turretguy"
        play: "crouch"
        moveTo: 2
        radius: 40.98
        angle: 36
    }

    ScriptedSequence {
        targetname: "turretdie2"
        position: Qt.vector3d(10.38, -5.76, 4.38)
        entity: "turretguy"
        moveTo: 2
        radius: 40.98
        angle: 0
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_86
        target: "sci_chasing_crab_scriptmm"
        delay: 1
    }

    Breakable {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(8.46, -4.4, -5.58)
        maxs: Qt.vector3d(8.98, -3.84, -5.56)
    }

    Breakable {
        body: map.model_88
        target: "waver1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(6.8, -4.48, 0.94)
        maxs: Qt.vector3d(7.28, -3.92, 0.96)
    }

    Breakable {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(6.72, -3.8, -0.44)
        maxs: Qt.vector3d(7.36, -3.78, 0.4)
    }

    EnvSound {
        position: Qt.vector3d(8.72, -4.14, -5.56)
        radius: 1
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(8.42, -4.14, -4.62)
        radius: 1
        roomtype: 27
    }

    Breakable {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(7.68, -4.48, -0.96)
        maxs: Qt.vector3d(9.6, -4.44, 0.8)
    }

    Breakable {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(7.68, -4.48, -4.01)
        maxs: Qt.vector3d(9.6, -4.44, -2.25)
    }

    Breakable {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        mins: Qt.vector3d(9.32, -4.48, -5.86)
        maxs: Qt.vector3d(9.52, -4.44, -5.7)
    }

    Headcrab {
        position: Qt.vector3d(8.12, -4.32, -1.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
    }

    Headcrab {
        position: Qt.vector3d(8.68, -4.3, -1.62)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(7.04, -4.16, 0.64)
        radius: 1.28
        roomtype: 1
    }

    Headcrab {
        position: Qt.vector3d(7.04, -4.32, -3.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 2
    }

    Ladder {
        brush: map.model_93
        mins: Qt.vector3d(7.76, -4.4, -2.04)
        maxs: Qt.vector3d(7.82, -2.88, -1.2)
    }

    Breakable {
        body: map.model_94
        targetname: "firstceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 5
        delay: 1
        spawnflags: 260
        mins: Qt.vector3d(7.68, -4.48, -2.4)
        maxs: Qt.vector3d(9.6, -4.44, -0.8)
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    InfoDecal {
        position: Qt.vector3d(6.42, -4.49, -22.84)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.9, -4.49, -22.67)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.89, -4.44, -22.65)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.53, -4.44, -22.56)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.9, -4.42, -22.4)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.56, -4.44, -22.4)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.54, -4.49, -22.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.82, -4.48, -22.36)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.75, -5.76, -22.79)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.72, -5.73, -22.71)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.92, -5.76, -23.25)
        source: "decals/_blood3.png"
    }

    EnvSound {
        position: Qt.vector3d(8.8, -5.28, -0.24)
        radius: 2.56
        roomtype: 1
    }

    OnceTrigger {
        body: map.model_100
        target: "endofhall1"
        killtarget: "noopen"
    }

    Breakable {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(10.48, -5.44, 6.56)
        maxs: Qt.vector3d(10.78, -5.28, 6.78)
    }

    Breakable {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(10.06, -5.2, 6.54)
        maxs: Qt.vector3d(10.32, -5.04, 6.8)
    }

    Breakable {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(11.65, -5.76, 6.5)
        maxs: Qt.vector3d(11.93, -5.6, 6.78)
    }

    Breakable {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(11.34, -5.76, 6.54)
        maxs: Qt.vector3d(11.73, -5.44, 6.84)
    }

    Wall {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_107
        target: "shockjump"
    }

    Breakable {
        body: map.model_108
        targetname: "shatterdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 9999
        material: 1
        mins: Qt.vector3d(9.23, -5.53, -13.17)
        maxs: Qt.vector3d(9.27, -4.8, -12.83)
    }

    OnceTrigger {
        body: map.model_109
        target: "shatterdoormm"
    }

    AmbientGeneric {
        targetname: "shatterdoorlock"
        position: Qt.vector3d(9.37, -5.4, -12.78)
        message: "buttons/latchlocked1.wav"
        soundLength: 0.7
        health: 2
        spawnflags: 18
    }

    MultiManager {
        targetname: "shatterdoormm"
        position: Qt.vector3d(9.4, -5.25, -12.78)
        targets: [{ name: "ripdoorstart", delay: 1 }, { name: "shatterdoorlock", delay: 0 }, { name: "shatterdoor", delay: 1 }]
    }

    ScriptedSequence {
        targetname: "ripdoorstart"
        target: "ripdoorstart2"
        position: Qt.vector3d(8.98, -5.76, -12.85)
        entity: "ripzombie"
        play: "ripdoor"
        idle: "pause"
        moveTo: 4
        radius: 5.12
        angle: 270
        spawnflags: 32
    }

    Zombie {
        targetname: "ripzombie"
        position: Qt.vector3d(8.99, -5.76, -12.89)
        eulerRotation: Qt.vector3d(0, -128, 0)
    }

    ScriptedSequence {
        targetname: "ripdoorstart2"
        target: "ripdoorstart3"
        position: Qt.vector3d(8.54, -5.76, -12.3)
        entity: "ripzombie"
        play: "attack2"
        moveTo: 1
        radius: 5.12
        angle: 180
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "ripdoorstart4"
        target: "ripdoorstart5"
        position: Qt.vector3d(8.14, -5.76, -12.72)
        entity: "ripzombie"
        play: "soda"
        moveTo: 1
        angle: 90
        spawnflags: 32
    }

    Breakable {
        body: map.model_110
        targetname: "rampage1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 130
        mins: Qt.vector3d(8.4, -5.76, -12.22)
        maxs: Qt.vector3d(8.72, -4.48, -11.84)
    }

    OnceTrigger {
        body: map.model_111
        target: "rampage1"
        delay: 1
        spawnflags: 3
    }

    InfoDecal {
        targetname: "rampage2splats1"
        position: Qt.vector3d(7.84, -5.38, -12.49)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        targetname: "rampage2splats2"
        position: Qt.vector3d(7.84, -5.05, -13.01)
        source: "decals/_blood4.png"
    }

    OnceTrigger {
        body: map.model_112
        target: "rampage2mm"
        spawnflags: 3
    }

    InfoDecal {
        targetname: "rampage2splats2"
        position: Qt.vector3d(7.84, -5.16, -12.49)
        source: "decals/_blood2.png"
    }

    MultiManager {
        targetname: "rampage2mm"
        position: Qt.vector3d(7.88, -4.79, -12.26)
        targets: [{ name: "rampage2splats2", delay: 3.1 }, { name: "rampage2splats1", delay: 1.7 }]
    }

    OnceTrigger {
        body: map.model_113
        target: "rampage3mm"
        spawnflags: 3
    }

    ScriptedSequence {
        targetname: "ripdoorstart5"
        target: "ripdoorstart6"
        position: Qt.vector3d(8.07, -5.76, -13.11)
        entity: "ripzombie"
        play: "attack1"
        moveTo: 1
        angle: 0
        spawnflags: 32
    }

    MultiManager {
        targetname: "rampage3mm"
        position: Qt.vector3d(7.97, -4.85, -13.29)
        targets: [{ name: "rampage3break3", delay: 2.6 }, { name: "rampage3break2", delay: 2.3 }]
    }

    Breakable {
        body: map.model_114
        targetname: "rampage3break1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(7.86, -5.76, -14.34)
        maxs: Qt.vector3d(8.18, -4.72, -13.36)
    }

    Breakable {
        body: map.model_115
        targetname: "rampage3break2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(7.84, -5.76, -14.34)
        maxs: Qt.vector3d(8.18, -4.72, -13.38)
    }

    RotatingDoor {
        body: map.model_116
        targetname: "rampage3break3"
        position: Qt.vector3d(8.02, -4.73, -14.33)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 49
        speed: 200
        wait: 4
        spawnflags: 162
    }

    Illusionary {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_118
        target: "rat"
    }

    LightSpot {
        targetname: "flickerlight"
        position: Qt.vector3d(6.74, -5.27, -18.16)
        style: 34
    }

    Wall {
        body: map.model_119
        targetname: "flickerlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightSpot {
        targetname: "flickerlight"
        position: Qt.vector3d(6.74, -5.01, -18.39)
        style: 34
    }

    Spark {
        targetname: "spotlight"
        position: Qt.vector3d(6.74, -4.91, -18.06)
        spawnflags: 96
    }

    AutoTrigger {
        target: "flickerlightmm"
        position: Qt.vector3d(5.9, -5.04, -17.28)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "flickerlightmm"
        position: Qt.vector3d(5.9, -5.04, -17.08)
        targets: [{ name: "flickerlightmm2", delay: 0.3 }, { name: "flickerlight", delay: 0.1 }]
    }

    MultiManager {
        targetname: "flickerlightmm2"
        position: Qt.vector3d(5.9, -5.04, -16.88)
        targets: [{ name: "flickerlight", delay: 0.2 }, { name: "flickerlightmm3", delay: 0.3 }]
    }

    MultiManager {
        targetname: "flickerlightmm3"
        position: Qt.vector3d(5.9, -5.04, -16.66)
        targets: [{ name: "flickerlightmm", delay: 0.2 }, { name: "flickerlight", delay: 0.2 }]
    }

    Pendulum {
        body: map.model_120
        position: Qt.vector3d(6.88, -4.33, -18.55)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 25
        speed: 30
        spawnflags: 1
    }

    Spark {
        targetname: "spotlight"
        position: Qt.vector3d(6.62, -4.6, -18.53)
        spawnflags: 96
    }

    Wall {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Beam {
        targetname: "zapcrab"
        position: Qt.vector3d(7.5, -4.63, -17.12)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "delectrode2"
        lightningEnd: "electroded"
        life: 0
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 200
        rendercolor: "#a3a0cf"
    }

    Beam {
        targetname: "zapcrab"
        position: Qt.vector3d(7.5, -4.63, -17.45)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "delectrode2"
        lightningEnd: "electroded"
        life: 0
        strikeTime: 2
        boltWidth: 30
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 100
        rendercolor: "#0017e8"
    }

    InfoTarget {
        targetname: "idlezaptop"
        position: Qt.vector3d(6.9, -4.35, -18.54)
    }

    InfoTarget {
        targetname: "idlezapbottom"
        position: Qt.vector3d(6.9, -4.99, -18.55)
    }

    Door {
        body: map.model_122
        targetname: "nevergonnaopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(6.92, -5.44, -13.54)
        maxs: Qt.vector3d(6.94, -5.26, -13.4)
    }

    Render {
        targetname: "red"
        target: "redglow"
        position: Qt.vector3d(5.23, -4.66, -10.52)
        rendermode: 3
        renderamt: 200
        renderfx: 0
        rendercolor: "#ff0000"
    }

    Render {
        targetname: "red"
        target: "redglow"
        position: Qt.vector3d(3.99, -4.66, -8.73)
        rendermode: 3
        renderamt: 200
        renderfx: 0
        rendercolor: "#ff0000"
    }

    Door {
        body: map.model_123
        targetname: "noopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(9.61, -5.44, -0.14)
        maxs: Qt.vector3d(9.62, -5.26, -0.12)
    }

    Door {
        body: map.model_124
        targetname: "noopen2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.42, -5.44, -9.03)
        maxs: Qt.vector3d(8.44, -5.26, -9.02)
    }

    Door {
        body: map.model_125
        targetname: "noopen3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.84, -5.44, -9.03)
        maxs: Qt.vector3d(8.86, -5.26, -9.02)
    }

    Door {
        body: map.model_126
        targetname: "noopen4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.5, -5.44, -25.42)
        maxs: Qt.vector3d(6.52, -5.26, -25.41)
    }

    Door {
        body: map.model_127
        targetname: "noopen5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.92, -5.44, -25.42)
        maxs: Qt.vector3d(6.94, -5.26, -25.41)
    }

    Beam {
        targetname: "flickerlightmm"
        position: Qt.vector3d(7.52, -4.63, -19.8)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "idlezaptop"
        lightningEnd: "idlezapbottom"
        life: 0.5
        strikeTime: 3
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        radius: 2.56
        rendercolor: "#645bff"
    }

    Beam {
        targetname: "flickerlightmm"
        position: Qt.vector3d(7.52, -4.63, -20.13)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "idlezaptop"
        lightningEnd: "idlezapbottom"
        life: 0
        strikeTime: 3
        boltWidth: 15
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#ffffff"
    }

    Breakable {
        body: map.model_128
        targetname: "warn_player1"
        target: "smoke"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(5.76, -5.79, -19.21)
        maxs: Qt.vector3d(6.54, -5.76, -18.39)
    }

    InfoDecal {
        position: Qt.vector3d(6.12, -5.88, -18.76)
        source: "decals/_scorch1.png"
    }

    Headcrab {
        targetname: "crab_to_zap1"
        position: Qt.vector3d(7.22, -5.76, -17.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "zapground1"
        position: Qt.vector3d(6.62, -4.6, -18.53)
    }

    Beam {
        targetname: "warn_player1"
        position: Qt.vector3d(5.76, -4.63, -20.44)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "zapground2"
        life: 0.3
        strikeTime: 500
        boltWidth: 30
        noiseAmplitude: 150
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#645bff"
    }

    Beam {
        targetname: "warn_player1"
        position: Qt.vector3d(5.76, -4.63, -20.77)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "zapground2"
        life: 0.3
        strikeTime: 500
        boltWidth: 15
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#ffffff"
    }

    OnceTrigger {
        body: map.model_129
        target: "warn_player1"
    }

    InfoTarget {
        targetname: "zapground2"
        position: Qt.vector3d(6.15, -5.77, -18.79)
    }

    Beam {
        targetname: "smoke"
        position: Qt.vector3d(6.11, -4.74, -18.56)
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
        targetname: "s1a"
        position: Qt.vector3d(6.11, -5.87, -18.74)
    }

    InfoTarget {
        targetname: "s1b"
        position: Qt.vector3d(6.11, -5, -18.74)
    }

    Scientist {
        targetname: "foodguy"
        position: Qt.vector3d(5.35, -5.76, -26.01)
        eulerRotation: Qt.vector3d(0, -30, 0)
        modelBody: 2
    }

    OnceTrigger {
        body: map.model_130
        target: "barnaclefood1"
    }

    ScriptedSequence {
        targetname: "barnaclefood2"
        position: Qt.vector3d(5.78, -5.76, -27.29)
        entity: "foodguy"
        play: "flinch"
        moveTo: 2
        angle: 0
    }

    ScriptedSequence {
        targetname: "barnaclefood1"
        target: "barnaclefood2"
        position: Qt.vector3d(5.34, -5.76, -26)
        entity: "foodguy"
        idle: "pause"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    MultiManager {
        targetname: "barnaclefood1"
        position: Qt.vector3d(5.37, -4.55, -25.86)
        targets: [{ name: "run1", delay: 0 }, { name: "barntrp1", delay: 0.6 }]
    }

    Scientist {
        targetname: "runguy"
        position: Qt.vector3d(6.71, -5.76, -26.01)
        eulerRotation: Qt.vector3d(0, -30, 0)
        modelBody: 1
    }

    ScriptedSequence {
        targetname: "run1"
        target: "run2"
        position: Qt.vector3d(6.7, -5.76, -26)
        entity: "runguy"
        idle: "pause"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "run2"
        target: "run3"
        position: Qt.vector3d(7.1, -5.76, -28.68)
        entity: "runguy"
        moveTo: 2
        angle: 0
    }

    ScriptedSequence {
        targetname: "run3"
        position: Qt.vector3d(10.37, -5.76, -30.33)
        entity: "runguy"
        moveTo: 2
        angle: 102
    }

    Breakable {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(6.4, -4.49, -22.61)
        maxs: Qt.vector3d(6.57, -4.45, -22.4)
    }

    OnceTrigger {
        body: map.model_132
        target: "loungeguy"
    }

    ScriptedSequence {
        targetname: "elecine1"
        position: Qt.vector3d(6.72, -4.58, -22.48)
        entity: "elesci"
        play: "ceiling_dangle"
        idle: "ceiling_dangle"
        moveTo: 4
        radius: 40.98
        angle: 0
        spawnflags: 41
    }

    ScriptedSequence {
        targetname: "looker4"
        target: "looker5"
        position: Qt.vector3d(7.44, -5.76, -22.3)
        entity: "lookerguy"
        play: "pause"
        moveTo: 2
        radius: 40.98
        angle: 270
    }

    EnvSound {
        position: Qt.vector3d(9.92, -5.4, -23.2)
        radius: 2.56
        roomtype: 8
    }

    InfoLandmark {
        targetname: "a1a2"
        position: Qt.vector3d(8.8, -5.12, -23.24)
    }

    Button {
        body: map.model_133
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        master: "button_lock"
        spawnflags: 1
        mins: Qt.vector3d(8.52, -5.36, -22.39)
        maxs: Qt.vector3d(8.54, -5.2, -22.31)
    }

    Button {
        body: map.model_134
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(8.3, -5.36, -24.12)
        maxs: Qt.vector3d(8.32, -5.2, -24.04)
    }

    ChangeLevelTrigger {
        body: map.model_135
        targetname: "changetoc1a1e"
        nextMap: "c1a1c"
        landmark: "a1a2"
        changetarget: "elestartmm"
        changedelay: 1
    }

    TransitionTrigger {
        body: map.model_136
        targetname: "a1a2"
    }

    AmbientGeneric {
        targetname: "eleding"
        position: Qt.vector3d(8.64, -4.4, -23.21)
        message: "plats/elevbell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    MultiManager {
        targetname: "elestartmm"
        position: Qt.vector3d(9.52, -4.71, -22.12)
        targets: [{ name: "startele1", delay: 8.5 }, { name: "eleding", delay: 7 }, { name: "elestartsound#1", delay: 6 }, { name: "elescreenshake#1", delay: 6 }, { name: "elemovesound#1", delay: 6 }, { name: "elestartsound", delay: 1 }, { name: "elescreenshake", delay: 1 }, { name: "elemovesound", delay: 1.5 }]
    }

    AmbientGeneric {
        targetname: "elestartsound"
        position: Qt.vector3d(8.9, -4.72, -22.11)
        message: "plats/talkstop1.wav"
        soundLength: 1
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "elemovesound"
        position: Qt.vector3d(8.9, -4.9, -22.11)
        message: "plats/elevmove2.wav"
        looped: true
        health: 8
        spawnflags: 18
    }

    Shake {
        targetname: "elescreenshake"
        position: Qt.vector3d(8.9, -5.39, -22.11)
        amplitude: 2
        frequency: 1
        duration: 1
        radius: 5
    }

    MultiManager {
        targetname: "eledoordelaymm"
        position: Qt.vector3d(8.81, -4.56, -22.86)
        targets: [{ name: "changetoc1a1e", delay: 1 }]
    }

    Illusionary {
        body: map.model_137
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_138
        targetname: "endofhall1"
        position: Qt.vector3d(9.65, -5.28, -0.85)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        spawnflags: 58
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_139
        targetname: "endofhall1"
        position: Qt.vector3d(9.65, -5.28, -0.85)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 9
        spawnflags: 50
    }

    HealthCharger {
        body: map.model_140
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-0.18, -5.33, -10.55)
        maxs: Qt.vector3d(-0.1, -4.85, -10.23)
    }

    Beam {
        targetname: "water_beam_1"
        position: Qt.vector3d(0.9, -4.64, -10.42)
        source: "sprites/laserbeam.png"
        lightningStart: "water_beam_1"
        life: 0.2
        strikeTime: 0.5
        boltWidth: 10
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 0.75
        rendercolor: "#7e79e8"
        spawnflags: 103
    }

    Beam {
        targetname: "water_beam_1"
        position: Qt.vector3d(0.9, -4.64, -10.42)
        source: "sprites/laserbeam.png"
        lightningStart: "water_beam_1"
        life: 0.2
        strikeTime: 0.3
        boltWidth: 5
        noiseAmplitude: 60
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 0.75
        rendercolor: "#7e79e8"
        spawnflags: 101
    }

    Beam {
        targetname: "water_beam_1"
        position: Qt.vector3d(0.9, -5.32, -10.26)
        source: "sprites/laserbeam.png"
        lightningStart: "water_beam_1"
        life: 0.2
        strikeTime: 0.3
        boltWidth: 5
        noiseAmplitude: 60
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 1
        rendercolor: "#7e79e8"
        spawnflags: 101
    }

    Beam {
        targetname: "water_beam_1"
        position: Qt.vector3d(0.9, -5.33, -10.27)
        source: "sprites/laserbeam.png"
        lightningStart: "water_beam_1"
        life: 0.2
        strikeTime: 0.5
        boltWidth: 10
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1
        rendercolor: "#7e79e8"
        spawnflags: 101
    }

    Beam {
        targetname: "water_beam_1"
        position: Qt.vector3d(0.96, -5.48, -10.4)
        source: "sprites/laserbeam.png"
        lightningStart: "water_beam_1"
        life: 0.2
        strikeTime: 0.3
        boltWidth: 5
        noiseAmplitude: 60
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 1
        rendercolor: "#7e79e8"
        spawnflags: 101
    }

    Beam {
        targetname: "water_beam_1"
        position: Qt.vector3d(0.96, -5.49, -10.41)
        source: "sprites/laserbeam.png"
        lightningStart: "water_beam_1"
        life: 0.2
        strikeTime: 0.5
        boltWidth: 10
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1
        rendercolor: "#7e79e8"
        spawnflags: 101
    }

    InfoDecal {
        position: Qt.vector3d(1.03, -5.45, -10.38)
        source: "decals/_smscorch3.png"
    }

    OnceTrigger {
        body: map.model_141
        killtarget: "blender"
    }

    HealthCharger {
        body: map.model_142
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(1.44, -4.57, 2.69)
        maxs: Qt.vector3d(1.52, -4.09, 3.01)
    }

    MonsterMaker {
        targetname: "turret_fodder_spawners"
        position: Qt.vector3d(4.06, -4.69, 7.33)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "turret_fodder_spawners"
        position: Qt.vector3d(2.86, -4.69, 7.22)
        eulerRotation: Qt.vector3d(0, -87, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "turret_fodder_spawners"
        position: Qt.vector3d(1.84, -4.69, 6.9)
        eulerRotation: Qt.vector3d(0, -87, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "turret_fodder_spawners"
        position: Qt.vector3d(1.12, -4.69, 6.2)
        eulerRotation: Qt.vector3d(0, -87, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "turret_fodder_spawners"
        position: Qt.vector3d(2.48, -4.69, 6.44)
        eulerRotation: Qt.vector3d(0, -87, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Headcrab {
        targetname: "sci_crab"
        position: Qt.vector3d(4.92, -5.74, 7.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "sci_chasing_crab_scriptmm"
        position: Qt.vector3d(7.03, -4.04, 1.09)
        targets: [{ name: "turret_fodder_spawners", delay: 1 }, { name: "sci_chasing_crab", delay: 0 }, { name: "turretdie", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "sci_chasing_crab"
        target: "sci_chasing_crab1"
        position: Qt.vector3d(4.92, -5.76, 7.04)
        entity: "sci_crab"
        idle: "idle1"
        moveTo: 4
        angle: 0
    }

    ScriptedSequence {
        targetname: "sci_chasing_crab3"
        position: Qt.vector3d(10.4, -5.76, 2.76)
        entity: "sci_crab"
        moveTo: 2
        angle: 0
    }

    ScriptedSequence {
        targetname: "sci_chasing_crab1"
        target: "sci_chasing_crab2"
        position: Qt.vector3d(7.02, -5.76, 5.74)
        entity: "sci_crab"
        moveTo: 2
        angle: 0
    }

    ScriptedSequence {
        targetname: "sci_chasing_crab2"
        target: "sci_chasing_crab3"
        position: Qt.vector3d(8.02, -5.76, 3.1)
        entity: "sci_crab"
        moveTo: 2
        angle: 0
    }

    Pushable {
        body: map.model_143
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_144
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    GlockclipItem {
        position: Qt.vector3d(11.29, -5.43, 2.26)
    }

    GlockclipItem {
        position: Qt.vector3d(11.29, -5.43, 1.94)
        eulerRotation: Qt.vector3d(0, 57, 0)
    }

    Explosion {
        targetname: "warn_player1"
        position: Qt.vector3d(6.14, -5.74, -18.76)
        magnitude: 50
    }

    Shake {
        targetname: "warn_player1"
        position: Qt.vector3d(6.11, -5.51, -18.76)
        amplitude: 4
        frequency: 40
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "warn_player1"
        position: Qt.vector3d(6.13, -4.84, -19.02)
        message: "debris/zap4.wav"
        soundLength: 2.7
        health: 10
        spawnflags: 56
    }

    OnceTrigger {
        body: map.model_145
        target: "blast_crab4"
        spawnflags: 3
    }

    Beam {
        targetname: "blast_crab1"
        position: Qt.vector3d(6.38, -4.63, -16.44)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap1"
        life: 0.3
        strikeTime: 500
        boltWidth: 30
        noiseAmplitude: 150
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        radius: 2.56
        rendercolor: "#645bff"
    }

    Beam {
        targetname: "blast_crab1"
        position: Qt.vector3d(6.38, -4.63, -16.77)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap1"
        life: 0.3
        strikeTime: 500
        boltWidth: 15
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#ffffff"
    }

    AmbientGeneric {
        targetname: "blast_crab1"
        position: Qt.vector3d(6.39, -4.84, -17.06)
        message: "debris/zap5.wav"
        soundLength: 3.2
        health: 10
        spawnflags: 56
    }

    LightSpot {
        targetname: "spotlight"
        position: Qt.vector3d(6.7, -4.57, -23.59)
        style: 35
    }

    LightSpot {
        targetname: "spotlight"
        position: Qt.vector3d(6.72, -4.57, -14.8)
        style: 35
    }

    RelayTrigger {
        targetname: "start_light_shutdown"
        position: Qt.vector3d(6.75, -4.46, -27.03)
        triggerstate: 1
        killtarget: "flickerlight"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "start_light_shutdown"
        position: Qt.vector3d(6.75, -4.46, -27.2)
        triggerstate: 1
        killtarget: "flickerlightmm"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "start_light_shutdown"
        target: "spotlight"
        position: Qt.vector3d(6.75, -4.46, -27.4)
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "start_light_shutdown"
        target: "fanpwr"
        position: Qt.vector3d(6.75, -4.46, -27.57)
        spawnflags: 1
    }

    Headcrab {
        targetname: "crab_to_zap4"
        position: Qt.vector3d(6.18, -5.76, -13.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        targetname: "crab_to_zap2"
        position: Qt.vector3d(6.2, -5.76, -16.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        targetname: "crab_to_zap3"
        position: Qt.vector3d(7.42, -5.76, -15.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Beam {
        targetname: "blast_crab2"
        position: Qt.vector3d(6.74, -4.63, -16.77)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap2"
        life: 0.3
        strikeTime: 500
        boltWidth: 15
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "blast_crab2"
        position: Qt.vector3d(6.74, -4.63, -16.44)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap2"
        life: 0.3
        strikeTime: 500
        boltWidth: 30
        noiseAmplitude: 150
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#645bff"
    }

    Beam {
        targetname: "blast_crab3"
        position: Qt.vector3d(7.09, -4.63, -16.44)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap3"
        life: 0.3
        strikeTime: 500
        boltWidth: 30
        noiseAmplitude: 150
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#645bff"
    }

    Beam {
        targetname: "blast_crab3"
        position: Qt.vector3d(7.09, -4.63, -16.77)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap3"
        life: 0.3
        strikeTime: 500
        boltWidth: 15
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "blast_crab4"
        position: Qt.vector3d(7.47, -4.63, -16.44)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap4"
        life: 0.3
        strikeTime: 500
        boltWidth: 30
        noiseAmplitude: 150
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#645bff"
    }

    Beam {
        targetname: "blast_crab4"
        position: Qt.vector3d(7.47, -4.63, -16.77)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "zapground1"
        lightningEnd: "crab_to_zap4"
        life: 0.3
        strikeTime: 500
        boltWidth: 15
        noiseAmplitude: 80
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#ffffff"
    }

    OnceTrigger {
        body: map.model_146
        target: "blast_crab1"
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_147
        target: "blast_crab2"
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_148
        target: "blast_crab3"
        spawnflags: 3
    }

    AmbientGeneric {
        targetname: "blast_crab2"
        position: Qt.vector3d(6.73, -4.84, -17.08)
        message: "debris/zap5.wav"
        soundLength: 3.2
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "blast_crab3"
        position: Qt.vector3d(7.07, -4.84, -17.08)
        message: "debris/zap5.wav"
        soundLength: 3.2
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "blast_crab4"
        position: Qt.vector3d(7.28, -4.84, -17.07)
        message: "debris/zap5.wav"
        soundLength: 3.2
        health: 10
        spawnflags: 56
    }

    Cockroach {
        position: Qt.vector3d(4.02, -5.67, -19.59)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.02, -5.67, -19.71)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.11, -5.67, -19.66)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.58, -5.67, -19.67)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.58, -5.67, -19.79)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.67, -5.67, -19.74)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.98, -5.67, -17.49)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.98, -5.67, -17.61)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(3.07, -5.67, -17.56)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(3.18, -5.67, -18.19)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(3.18, -5.67, -18.31)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Cockroach {
        position: Qt.vector3d(3.27, -5.67, -18.26)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    OnceTrigger {
        body: map.model_149
        target: "kill_player_zap"
    }

    HurtTrigger {
        body: map.model_150
        targetname: "kill_player_zap"
        dmg: 200
        damagetype: 256
        spawnflags: 2
    }

    Beam {
        targetname: "kill_player_zap"
        position: Qt.vector3d(6.9, -4.98, -18.55)
        source: "sprites/laserbeam.png"
        lightningStart: "kill_player_zap"
        life: 0.2
        strikeTime: 0.2
        boltWidth: 25
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 180
        radius: 1.28
        rendercolor: "#645bff"
        spawnflags: 36
    }

    AmbientGeneric {
        targetname: "kill_player_zap"
        position: Qt.vector3d(6.78, -4.84, -18.89)
        message: "debris/zap7.wav"
        soundLength: 4
        health: 10
        spawnflags: 56
    }

    OnceTrigger {
        body: map.model_151
        target: "closeta"
    }

    Button {
        body: map.model_152
        target: "start_light_shutdown"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.2
        lip: 0.05
        wait: -1
        sounds: 8
        spawnflags: 8
        mins: Qt.vector3d(10.13, -5.25, -26.42)
        maxs: Qt.vector3d(10.17, -5.23, -26.37)
    }

    Light {
        targetname: "start_light_shutdown"
        position: Qt.vector3d(10.03, -5.2, -26.41)
        style: 36
    }

    Wall {
        body: map.model_153
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_154
        target: "lamp_light_off"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        mins: Qt.vector3d(9.76, -5.54, -29.44)
        maxs: Qt.vector3d(9.98, -5.35, -29.22)
    }

    LightSpot {
        targetname: "lamp_light"
        position: Qt.vector3d(9.92, -5.4, -29.38)
        style: 37
    }

    RelayTrigger {
        targetname: "lamp_light_off"
        target: "lamp_light"
        position: Qt.vector3d(6.76, -4.46, -27.76)
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "start_light_shutdown"
        target: "lamp_light_off"
        position: Qt.vector3d(6.92, -4.46, -27.58)
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "start_light_shutdown"
        position: Qt.vector3d(6.76, -4.46, -27.95)
        killtarget: "kill_player_zap"
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "loungeguy"
        position: Qt.vector3d(9.62, -5.4, -30.11)
        entity: "runguy"
        sentence: "!SC_LOUNGE"
        listener: "player"
        duration: 10
        refire: 3
        radius: 5.12
        soundLength: 10.1
        spawnflags: 13
    }

    Pushable {
        body: map.model_155
        mins: Qt.vector3d(-0.32, -0.15, -0.56)
        maxs: Qt.vector3d(0.32, 0.15, 0.56)
    }

    RelayTrigger {
        targetname: "turret_off"
        target: "turret"
        position: Qt.vector3d(1.84, -3.84, 2.48)
    }

    Pushable {
        body: map.model_156
        mins: Qt.vector3d(-0.32, -0.15, -0.56)
        maxs: Qt.vector3d(0.32, 0.15, 0.56)
    }

    RelayTrigger {
        targetname: "turret_on"
        target: "turret"
        position: Qt.vector3d(1.84, -3.84, 2.66)
        triggerstate: 1
        delay: 0.2
    }

    ShotgunItem {
        position: Qt.vector3d(8.46, -5.34, 6.23)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(8.39, -5.19, 5.89)
        eulerRotation: Qt.vector3d(0, -38, 0)
    }

    Trigger {
        body: map.model_157
    }

    Wall {
        body: map.model_158
        targetname: "flickerlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "flickerlight"
        position: Qt.vector3d(6.7, -4.6, -23.59)
        style: 34
    }

    Light {
        targetname: "spotlight"
        position: Qt.vector3d(6.7, -4.58, -23.59)
        style: 35
    }

    MultiSource {
        targetname: "button_lock"
        position: Qt.vector3d(8.67, -4.88, -22.16)
    }

    ScriptedSequence {
        targetname: "ripdoorstart6"
        target: "doorbreak_mm"
        position: Qt.vector3d(8.89, -5.76, -13.12)
        entity: "ripzombie"
        play: "pause"
        moveTo: 1
        angle: 270
        spawnflags: 32
    }

    MultiManager {
        targetname: "doorbreak_mm"
        position: Qt.vector3d(9.01, -5.02, -13.43)
        targets: [{ name: "shatter_entry_door2", delay: 1.6 }, { name: "shatter_entry_door1", delay: 1 }, { name: "zombie_doorbreak_ss", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "zombie_doorbreak_ss"
        position: Qt.vector3d(8.89, -5.76, -13.12)
        entity: "ripzombie"
        play: "attack1"
        moveTo: 1
        angle: 270
        spawnflags: 32
    }

    Breakable {
        body: map.model_159
        targetname: "shatter_entry_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(9.23, -5.76, -12.98)
        maxs: Qt.vector3d(9.27, -4.8, -12.8)
    }

    Breakable {
        body: map.model_160
        targetname: "shatter_entry_door2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 9999
        material: 1
        mins: Qt.vector3d(9.23, -5.76, -13.44)
        maxs: Qt.vector3d(9.27, -4.8, -12.95)
    }

    ScriptedSequence {
        targetname: "ripdoorstart3"
        target: "ripdoorstart4"
        position: Qt.vector3d(8.5, -5.76, -13.32)
        entity: "ripzombie"
        play: "pause"
        moveTo: 1
        angle: 139
        spawnflags: 32
    }

    GlockclipItem {
        position: Qt.vector3d(8.06, -5.64, -13.76)
        eulerRotation: Qt.vector3d(0, -71, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(8.06, -5.64, -14.12)
        eulerRotation: Qt.vector3d(0, 59, 0)
    }

    Trigger {
        body: map.model_161
    }

    OnceTrigger {
        body: map.model_162
        target: "warn_player_zap1"
    }

    HurtTrigger {
        body: map.model_163
        targetname: "warn_player_zap1"
        dmg: 15
        damagetype: 256
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "warn_player_zap1"
        position: Qt.vector3d(7.44, -4.84, -19.06)
        message: "debris/zap7.wav"
        soundLength: 4
        health: 10
        spawnflags: 56
    }

    RelayTrigger {
        targetname: "start_light_shutdown"
        position: Qt.vector3d(6.96, -4.46, -27.36)
        killtarget: "warn_player_zap1"
        spawnflags: 1
    }

    Trigger {
        body: map.model_164
    }

    Trigger {
        body: map.model_165
    }

    GlockclipItem {
        position: Qt.vector3d(2.18, -5.88, -17.76)
    }

    GlockclipItem {
        position: Qt.vector3d(2.16, -5.88, -18.15)
        eulerRotation: Qt.vector3d(0, 64, 0)
    }

    MusicTrigger {
        body: map.model_166
        targetname: "elecine1"
        health: 7
    }

    RotatingDoor {
        body: map.model_167
        targetname: "cabinet_door_1"
        position: Qt.vector3d(0.75, -5.15, -12.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 40
        speed: 60
        wait: -1
        movesnd: 10
        spawnflags: 16
    }

    OnceTrigger {
        body: map.model_168
        target: "cabinet_door_1"
    }

    Battery {
        position: Qt.vector3d(0.15, -5.47, -12.63)
    }

    Breakable {
        body: map.model_169
        targetname: "garbage_lid_1"
        target: "garbage_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 3
        mins: Qt.vector3d(10.16, -5.74, -28.13)
        maxs: Qt.vector3d(10.52, -5.2, -27.77)
    }

    Breakable {
        body: map.model_170
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(10.46, -5.74, -28.11)
        maxs: Qt.vector3d(10.5, -5.4, -27.79)
    }

    Breakable {
        body: map.model_171
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(10.18, -5.74, -27.83)
        maxs: Qt.vector3d(10.5, -5.4, -27.79)
    }

    Breakable {
        body: map.model_172
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(10.18, -5.74, -28.11)
        maxs: Qt.vector3d(10.22, -5.4, -27.79)
    }

    Breakable {
        body: map.model_173
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(10.18, -5.74, -28.11)
        maxs: Qt.vector3d(10.5, -5.4, -28.07)
    }

    MonsterMaker {
        targetname: "garbage_spawner_1"
        position: Qt.vector3d(10.34, -5.73, -27.95)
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
        body: map.model_174
        targetname: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -4.9, -29.32)
        maxs: Qt.vector3d(10.46, -4.74, -29)
    }

    Breakable {
        body: map.model_175
        targetname: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.28, -4.9, -29)
        maxs: Qt.vector3d(10.46, -4.74, -28.88)
    }

    Breakable {
        body: map.model_176
        targetname: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -4.9, -28.68)
        maxs: Qt.vector3d(10.46, -4.74, -28.6)
    }

    Breakable {
        body: map.model_177
        targetname: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -4.9, -28.6)
        maxs: Qt.vector3d(10.46, -4.74, -28.44)
    }

    Breakable {
        body: map.model_178
        targetname: "shelf_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -5.1, -29.08)
        maxs: Qt.vector3d(10.46, -4.94, -28.44)
    }

    Breakable {
        body: map.model_179
        targetname: "shelf_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.28, -5.1, -29.2)
        maxs: Qt.vector3d(10.46, -4.94, -29.08)
    }

    Breakable {
        body: map.model_180
        targetname: "shelf_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -5.3, -29.32)
        maxs: Qt.vector3d(10.46, -5.14, -28.84)
    }

    Breakable {
        body: map.model_181
        targetname: "shelf_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -5.3, -28.6)
        maxs: Qt.vector3d(10.46, -5.14, -28.44)
    }

    Breakable {
        body: map.model_182
        targetname: "shelf_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -5.5, -28.76)
        maxs: Qt.vector3d(10.46, -5.34, -28.44)
    }

    Breakable {
        body: map.model_183
        targetname: "shelf_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -5.5, -29.32)
        maxs: Qt.vector3d(10.46, -5.34, -29.16)
    }

    Breakable {
        body: map.model_184
        targetname: "shelf_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 5
        mins: Qt.vector3d(10.3, -5.7, -29.32)
        maxs: Qt.vector3d(10.46, -5.54, -28.44)
    }

    Breakable {
        body: map.model_185
        target: "shelf_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.28, -5.72, -29.32)
        maxs: Qt.vector3d(10.5, -5.7, -28.44)
    }

    Breakable {
        body: map.model_186
        target: "shelf_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.28, -5.52, -29.32)
        maxs: Qt.vector3d(10.5, -5.5, -28.44)
    }

    Breakable {
        body: map.model_187
        target: "shelf_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.28, -5.32, -29.32)
        maxs: Qt.vector3d(10.5, -5.3, -28.44)
    }

    Breakable {
        body: map.model_188
        target: "shelf_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.28, -5.12, -29.32)
        maxs: Qt.vector3d(10.5, -5.1, -28.44)
    }

    Breakable {
        body: map.model_189
        target: "shelf_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.28, -4.92, -29.32)
        maxs: Qt.vector3d(10.5, -4.9, -28.44)
    }

    Breakable {
        body: map.model_190
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.5, -5.76, -29.36)
        maxs: Qt.vector3d(10.54, -4.7, -28.4)
    }

    Breakable {
        body: map.model_191
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.28, -4.72, -29.32)
        maxs: Qt.vector3d(10.5, -4.7, -28.44)
    }

    Breakable {
        body: map.model_192
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.26, -5.76, -28.44)
        maxs: Qt.vector3d(10.5, -4.7, -28.4)
    }

    Breakable {
        body: map.model_193
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 1
        mins: Qt.vector3d(10.26, -5.76, -29.36)
        maxs: Qt.vector3d(10.5, -4.7, -29.32)
    }

    Beverage {
        targetname: "soda"
        position: Qt.vector3d(4.96, -5.27, -27.17)
    }

    Breakable {
        body: map.model_194
        target: "soda_frame_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(5.01, -5.72, -27.49)
        maxs: Qt.vector3d(5.04, -4.77, -26.87)
    }

    Button {
        body: map.model_195
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(5.01, -5.14, -27.46)
        maxs: Qt.vector3d(5.04, -5.06, -27.34)
    }

    Button {
        body: map.model_196
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(5.01, -5.22, -27.46)
        maxs: Qt.vector3d(5.04, -5.14, -27.34)
    }

    Button {
        body: map.model_197
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(5.01, -5.29, -27.46)
        maxs: Qt.vector3d(5.04, -5.22, -27.34)
    }

    Button {
        body: map.model_198
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(5.01, -5.38, -27.46)
        maxs: Qt.vector3d(5.04, -5.29, -27.34)
    }

    Button {
        body: map.model_199
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(5.01, -5.46, -27.46)
        maxs: Qt.vector3d(5.04, -5.38, -27.34)
    }

    Beverage {
        targetname: "soda_spawner_2"
        position: Qt.vector3d(4.96, -5.27, -27.17)
        skin: 6
    }

    RelayTrigger {
        targetname: "soda_frame_1"
        position: Qt.vector3d(4.77, -5.05, -27.16)
        killtarget: "soda_spawner_2"
    }

    Cockroach {
        position: Qt.vector3d(4.96, -5.42, -26.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PushTrigger {
        brush: map.model_200
        targetname: "roach_push"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(4.59, -5.44, -26.2)
        maxs: Qt.vector3d(5.04, -5.4, -25.81)
    }

    Illusionary {
        body: map.model_201
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RelayTrigger {
        targetname: "kill_roach_block"
        position: Qt.vector3d(5.2, -5.44, -25.67)
        killtarget: "roach_block"
    }

    MultiManager {
        targetname: "roach_motel"
        position: Qt.vector3d(5.4, -5.44, -25.68)
        targets: [{ name: "roach_spawner", delay: 0 }, { name: "roach_push", delay: 0 }, { name: "kill_roach_block", delay: 0 }]
    }

    PushTrigger {
        brush: map.model_202
        targetname: "roach_push"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(4.59, -5.62, -26.2)
        maxs: Qt.vector3d(5.04, -5.58, -25.84)
    }

    MonsterMaker {
        targetname: "roach_spawner"
        position: Qt.vector3d(4.66, -5.57, -25.87)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 5
        maxLiveChildren: 2
        delay: 2
    }

    MonsterMaker {
        targetname: "roach_spawner"
        position: Qt.vector3d(4.66, -5.57, -26.18)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 5
        maxLiveChildren: 2
        delay: 2
    }

    MonsterMaker {
        targetname: "roach_spawner"
        position: Qt.vector3d(4.84, -5.57, -25.91)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 5
        maxLiveChildren: 2
        delay: 2
    }

    MonsterMaker {
        targetname: "roach_spawner"
        position: Qt.vector3d(4.86, -5.57, -26.13)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 5
        maxLiveChildren: 2
        delay: 2
    }

    Cockroach {
        position: Qt.vector3d(4.63, -5.44, -25.88)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.63, -5.44, -25.95)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.63, -5.44, -26.03)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.63, -5.44, -26.11)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.71, -5.44, -26.16)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.71, -5.44, -26.08)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.71, -5.44, -26)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.71, -5.44, -25.92)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Wall {
        body: map.model_203
        targetname: "roach_block"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.72, -5.41, -26.15)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.72, -5.41, -26.06)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.72, -5.41, -25.96)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Cockroach {
        position: Qt.vector3d(4.72, -5.41, -25.88)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    Battery {
        position: Qt.vector3d(6.69, -5.54, -22.43)
    }

    Healthkit {
        position: Qt.vector3d(6.98, -5.54, -22.77)
    }

    ChangeLevelTrigger {
        body: map.model_204
        nextMap: "c1a2d"
        landmark: "c1a2toc1a2d"
    }

    InfoLandmark {
        targetname: "c1a2toc1a2d"
        position: Qt.vector3d(14.3, -5.14, -13.23)
    }

    Pushable {
        body: map.model_205
        globalname: "c1a2_hall_box2"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_206
        globalname: "c1a2_hall_box1"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_207
        globalname: "c1a2_hall_box4"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_208
        globalname: "c1a2_hall_box5"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_209
        globalname: "c1a2_hall_box6"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_210
        globalname: "c1a2_hall_box8"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_211
        globalname: "c1a2_hall_box7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(15.69, -5.76, -14.04)
        maxs: Qt.vector3d(16.34, -4.48, -13.33)
    }

    Breakable {
        body: map.model_212
        globalname: "c1a2_hall_box9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(16.35, -5.76, -13.94)
        maxs: Qt.vector3d(17.31, -4.48, -12.98)
    }

    Wall {
        body: map.model_213
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_214
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_215
        globalname: "c1a2_hall_box3"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Headcrab {
        position: Qt.vector3d(17.7, -5.56, -13.76)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Cockroach {
        position: Qt.vector3d(17.78, -5.48, -12.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(17.67, -5.48, -13.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(17.46, -5.48, -13.25)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(16.15, -5.48, -13.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(16.41, -5.48, -12.7)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(16.48, -5.48, -12.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(15.41, -5.48, -12.74)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(14.73, -5.48, -13.19)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(14.52, -5.48, -13.33)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(14.42, -5.48, -14.7)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(14.38, -5.48, -15.01)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(14.75, -5.48, -14.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.18, -5.48, -14.77)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.45, -5.48, -15.22)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.28, -5.48, -14.74)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.01, -5.48, -13.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.28, -5.48, -12.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
