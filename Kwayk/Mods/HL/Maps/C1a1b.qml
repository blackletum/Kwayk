import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Unforeseen Consequences"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a1b/maps/lightmap.png")
    }

    Assets.C1a1b_map {
        id: map
    }

    Assets.C1a1b_map_hull0 {
    }

    Assets.C1a1b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a1b/meshes/solid_0_hull0_mesh.mesh")
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.94, -2.42, 1.5)
        message: "ambience/waterfall3.wav"
        looped: true
        health: 5
    }

    AmbientGeneric {
        targetname: "lidc"
        position: Qt.vector3d(10.14, -2.24, -12.78)
        message: "doors/doorstop6.wav"
        soundLength: 1.3
        health: 8
        spawnflags: 16
    }

    AmbientGeneric {
        position: Qt.vector3d(10, -1.36, -16.96)
        message: "ambience/wind1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(0.96, -1.36, -13.92)
        message: "ambience/wind1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    Breakable {
        body: map.model_1
        targetname: "glass_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        delay: 0.2
        spawnflags: 1
        rendermode: 2
        renderamt: 110
        mins: Qt.vector3d(5.32, -2.12, -7.52)
        maxs: Qt.vector3d(5.6, -1.12, -6.72)
    }

    Button {
        body: map.model_2
        target: "airamm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0
        wait: -1
        sounds: 7
        spawnflags: 33
        mins: Qt.vector3d(0.96, -1.62, 3.48)
        maxs: Qt.vector3d(0.98, -1.5, 3.56)
    }

    RotatingDoor {
        body: map.model_3
        position: Qt.vector3d(9.84, -1.72, -10.22)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 160
        wait: -1
        movesnd: 9
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 120
    }

    Pushable {
        body: map.model_5
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Rotating {
        body: map.model_6
        position: Qt.vector3d(1.14, -1.64, -13.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 400
        fanfriction: 45
        sounds: 4
        looped: true
        volume: 3
        spawnflags: 43
    }

    Rotating {
        body: map.model_7
        position: Qt.vector3d(10.4, -1.64, -16.62)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 400
        fanfriction: 45
        sounds: 4
        looped: true
        volume: 3
        spawnflags: 5
    }

    Rotating {
        body: map.model_8
        position: Qt.vector3d(1.6, -0.7, 3.23)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        volume: 5
        spawnflags: 17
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
        renderfx: 8
    }

    InfoLandmark {
        targetname: "c1a1bc"
        position: Qt.vector3d(10.02, -2.4, -18.96)
    }

    Light {
        targetname: "lighta"
        position: Qt.vector3d(0.28, -1.16, 0.92)
        style: 32
    }

    ChangeLevelTrigger {
        body: map.model_12
        nextMap: "c1a1c"
        landmark: "c1a1bc"
    }

    OnceTrigger {
        body: map.model_13
        target: "lights"
        delay: 2
    }

    Door {
        body: map.model_14
        targetname: "lidb"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: -0.05
        wait: 2
        mins: Qt.vector3d(10.04, -2.76, -13.04)
        maxs: Qt.vector3d(10.76, -2.68, -12.44)
    }

    Scientist {
        position: Qt.vector3d(10.24, -2.68, -12.84)
        eulerRotation: Qt.vector3d(0, 20, 0)
        modelBody: 1
        spawnflags: 1
    }

    RotatingDoor {
        body: map.model_15
        targetname: "lida"
        position: Qt.vector3d(10.4, -1.72, -12.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 10
        speed: 50
        wait: 2
        spawnflags: 146
    }

    MultipleTrigger {
        body: map.model_16
        target: "lid"
        wait: 20
    }

    MultiManager {
        targetname: "lid"
        position: Qt.vector3d(9.36, -2.2, -13.24)
        targets: [{ name: "lidc", delay: 2.3 }, { name: "lidb", delay: 0.1 }, { name: "lida", delay: 0 }]
    }

    EnvSound {
        position: Qt.vector3d(1.6, -0.68, 2.08)
        radius: 2.56
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(5.92, -0.6, -5.12)
        radius: 2.56
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(5.6, -0.96, -4.72)
        radius: 2
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(5.6, -0.96, -9.4)
        radius: 2.56
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(5, -1.44, -10.48)
        radius: 2.56
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(8, 0.32, -3.92)
        radius: 2
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(7.96, 0.32, -3.44)
        radius: 2
        roomtype: 2
    }

    Houndeye {
        position: Qt.vector3d(8.92, -2.32, -9.96)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    ScientistDead {
        position: Qt.vector3d(6.08, -2.48, -13.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(9.56, -2.28, -13.28)
        message: "ambience/flies.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    InfoDecal {
        position: Qt.vector3d(6.12, -2.28, -13.04)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.11, -2.48, -13.12)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.16, -2.48, -13.25)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.24, -2.48, -13.21)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.17, -2.48, -13.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.73, -1.99, -13.04)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.08, -2.48, -14.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.65, -1.99, -13.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.92, -2.48, -13.37)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.81, -2.48, -13.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.93, -2.48, -13.45)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.24, -2.48, -13.4)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.21, -2.48, -13.4)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.24, -2.48, -13.28)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.16, -2.48, -13.21)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.09, -2.48, -13.21)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.09, -2.48, -13.25)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.16, -2.48, -13.29)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.04, -2.48, -13.33)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.96, -2.48, -13.36)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.09, -2.44, -13.2)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.92, -2.48, -13.19)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.06, -2.48, -13.14)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.03, -2.16, -13.04)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.02, -2.3, -13.04)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.07, -2.2, -13.04)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.04, -2.11, -13.04)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.15, -2.1, -13.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.44, -0.49, -9.59)
        source: "decals/_large%23s9.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.44, -0.49, -9.15)
        source: "decals/_large%23s1.png"
    }

    MultiManager {
        targetname: "lights"
        position: Qt.vector3d(0.48, -0.88, 1.88)
        targets: [{ name: "lght2", delay: 0 }, { name: "lght1", delay: 0 }, { name: "lightb", delay: 2 }, { name: "lighta", delay: 2 }]
    }

    InfoDecal {
        position: Qt.vector3d(7.36, -0.31, 4.95)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.42, -0.4, 4.95)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.58, -0.4, 5.22)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.66, -0.18, 4.64)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.84, -0.4, 4.69)
        source: "decals/_blood2.png"
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "eatbody"
        position: Qt.vector3d(6.4, -0.64, 2.64)
        entity: "hungry"
        play: "eatbodystand"
        idle: "eatbody"
        moveTo: 4
        radius: 5.12
        angle: 312
        spawnflags: 2
    }

    ScientistDead {
        position: Qt.vector3d(6.72, -0.64, 2.48)
        eulerRotation: Qt.vector3d(0, -132, 0)
        pose: 1
        modelBody: 2
    }

    Zombie {
        targetname: "hungry"
        position: Qt.vector3d(6.64, -0.64, 1.92)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    OnceTrigger {
        body: map.model_19
        target: "eatbody"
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

    Ladder {
        brush: map.model_22
        mins: Qt.vector3d(10.16, -2.48, -7.2)
        maxs: Qt.vector3d(10.8, -0.8, -6.96)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_26
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_27
        globalname: "b1"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_28
        globalname: "b2"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_29
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_30
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_31
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_32
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_33
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_34
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_35
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Breakable {
        body: map.model_36
        target: "button"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 6
        spawnflags: 258
        mins: Qt.vector3d(2.89, -1.85, 2.04)
        maxs: Qt.vector3d(3.12, -1.56, 2.21)
    }

    Illusionary {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Spark {
        targetname: "button"
        position: Qt.vector3d(2.97, -1.76, 2.2)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c1a1b"
        position: Qt.vector3d(1.6, -1.1, 3.97)
    }

    AmbientGeneric {
        position: Qt.vector3d(1.6, -1.22, 3.23)
        message: "ambience/squeeks2.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    MultiManager {
        targetname: "block1"
        position: Qt.vector3d(1.08, -1.46, 3.23)
        targets: [{ name: "aira", delay: 0 }]
    }

    TransitionTrigger {
        body: map.model_40
        targetname: "c1a1b/c"
    }

    TransitionTrigger {
        body: map.model_41
        targetname: "c1a1b/c"
    }

    AmbientGeneric {
        targetname: "doorbang1"
        position: Qt.vector3d(6.56, -1.28, -13.16)
        message: "DOORS/doorstop4.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "doorbang2"
        position: Qt.vector3d(6.56, -1.64, -13.16)
        message: "DOORS/doorstop5.wav"
        soundLength: 1
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "doorbang3"
        position: Qt.vector3d(6.56, -2, -13.16)
        message: "DOORS/doorstop4.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "doorbang4"
        position: Qt.vector3d(6.56, -2.36, -13.16)
        message: "DOORS/doorstop7.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 20
    }

    Breakable {
        body: map.model_42
        targetname: "airbust"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        spawnflags: 1
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(1.76, -2.16, 1.04)
        maxs: Qt.vector3d(2.52, -2.1, 1.88)
    }

    OnceTrigger {
        body: map.model_43
        target: "teartheroofoff"
    }

    HealthCharger {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(4.08, -1.8, -6.72)
        maxs: Qt.vector3d(4.4, -1.32, -6.64)
    }

    HealthCharger {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(11.2, -2, -12.2)
        maxs: Qt.vector3d(11.28, -1.52, -11.88)
    }

    ScriptedSequence {
        targetname: "watch"
        target: "kill_gman"
        position: Qt.vector3d(7.94, -0.8, -2.18)
        entity: "watcher"
        play: "idle01"
        moveTo: 1
        radius: 5.12
        angle: 180
        spawnflags: 96
    }

    GMan {
        targetname: "watcher"
        position: Qt.vector3d(7.84, -0.44, -4.49)
        eulerRotation: Qt.vector3d(0, 107, 0)
        triggerCondition: 2
        triggerTarget: "watch"
    }

    OnceTrigger {
        body: map.model_46
        target: "bustmm"
    }

    OnceTrigger {
        body: map.model_47
        target: "watch"
        delay: 2
    }

    Houndeye {
        targetname: "jumpy"
        position: Qt.vector3d(4.5, -2.28, -7.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    ScriptedSequence {
        targetname: "houndeye_leap"
        position: Qt.vector3d(4.5, -2.28, -7.12)
        entity: "jumpy"
        play: "jumpwindow"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 270
    }

    Houndeye {
        position: Qt.vector3d(6.08, -2.16, -2.24)
        eulerRotation: Qt.vector3d(0, -146, 0)
    }

    Scientist {
        position: Qt.vector3d(6.96, -2.16, 3.04)
        eulerRotation: Qt.vector3d(0, 27, 0)
        modelBody: -1
    }

    Headcrab {
        position: Qt.vector3d(11.12, -2.28, -8.94)
        eulerRotation: Qt.vector3d(0, 57, 0)
    }

    Headcrab {
        position: Qt.vector3d(10.84, -2.48, -14.72)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Door {
        body: map.model_48
        targetname: "aira"
        globalname: "c1a1b_smoosh_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.75
        lip: 0.03
        wait: 0
        dmg: 10
        movesnd: 4
        spawnflags: 36
        mins: Qt.vector3d(1.6, -2.04, 2.34)
        maxs: Qt.vector3d(2.14, -1.08, 2.44)
    }

    Door {
        body: map.model_49
        targetname: "aira"
        globalname: "c1a1b_smoosh_door2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.75
        lip: 0.03
        wait: 0
        dmg: 100
        spawnflags: 36
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(1.6, -2.05, 2.36)
        maxs: Qt.vector3d(2.14, -1.08, 2.42)
    }

    MultiManager {
        targetname: "airamm"
        position: Qt.vector3d(1.93, -1.09, 2.13)
        targets: [{ name: "airamm2", delay: 0.5 }, { name: "aira#1", delay: 0.5 }, { name: "aira", delay: 0 }]
    }

    MultiManager {
        targetname: "airamm2"
        position: Qt.vector3d(1.93, -1.09, 1.95)
        targets: [{ name: "airamm", delay: 0 }]
    }

    Breakable {
        body: map.model_50
        targetname: "lightb"
        globalname: "c1a1b_busted_light"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        spawnflags: 1
        mins: Qt.vector3d(-0.05, -0.45, 0.62)
        maxs: Qt.vector3d(0.63, -0.11, 1.28)
    }

    InfoDecal {
        targetname: "lightb"
        position: Qt.vector3d(0.43, -0.23, 0.9)
        source: "decals/_scorch2.png"
    }

    Spark {
        targetname: "lightb"
        position: Qt.vector3d(0.25, -0.24, 0.95)
        spawnflags: 32
    }

    OnceTrigger {
        body: map.model_51
        target: "vent_pull_mm"
    }

    ScriptedSequence {
        targetname: "vent_pull"
        position: Qt.vector3d(7.25, -0.72, 4.93)
        entity: "vent_pull_sci"
        play: "ceiling_dangle"
        idle: "ceiling_dangle"
        moveTo: 4
        radius: 40.98
        angle: 90
        spawnflags: 9
    }

    Scientist {
        targetname: "vent_pull_sci"
        position: Qt.vector3d(5.92, -1.82, 5.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    GibShooter {
        targetname: "vent_pull_gib1a"
        position: Qt.vector3d(8.35, -0.18, 5.11)
        movedir: Qt.vector3d(-1, 0, 0)
        count: 1
        speed: 2
        variance: 0.15
    }

    AmbientGeneric {
        targetname: "vent_pull_gib1"
        position: Qt.vector3d(7.77, -0.17, 5.16)
        message: "headcrab/hc_pain1.wav"
        soundLength: 0.8
        health: 7
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_pull_gib1a"
        position: Qt.vector3d(8.02, -0.17, 5.16)
        message: "headcrab/hc_headbite.wav"
        soundLength: 1.6
        health: 8
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "vent_pull_gib2"
        position: Qt.vector3d(7.77, -0.17, 4.96)
        message: "headcrab/hc_pain3.wav"
        soundLength: 1.1
        health: 7
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_pull_gib2a"
        position: Qt.vector3d(8.02, -0.17, 4.96)
        message: "headcrab/hc_headbite.wav"
        soundLength: 1.6
        health: 8
        spawnflags: 56
    }

    GibShooter {
        targetname: "vent_pull_gib2a"
        position: Qt.vector3d(8.35, -0.18, 4.91)
        movedir: Qt.vector3d(-1, 0, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    AmbientGeneric {
        targetname: "vent_pull_gib3"
        position: Qt.vector3d(7.77, -0.17, 4.76)
        message: "headcrab/hc_pain2.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "vent_pull_gib3a"
        position: Qt.vector3d(8.02, -0.17, 4.76)
        message: "headcrab/hc_headbite.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 56
    }

    GibShooter {
        targetname: "vent_pull_gib3a"
        position: Qt.vector3d(8.35, -0.18, 4.71)
        movedir: Qt.vector3d(-1, 0, 0)
        count: 8
        speed: 2
        variance: 0.15
    }

    MultiManager {
        targetname: "vent_pull_mm"
        position: Qt.vector3d(8.66, -0.16, 4.88)
        targets: [{ name: "vent_pull", delay: 0 }, { name: "vent_pull_kill_corpse", delay: 12 }, { name: "vent_pull_gib3a", delay: 12 }, { name: "vent_pull_gib3", delay: 12 }, { name: "vent_pull_gib2a", delay: 9 }, { name: "vent_pull_gib2", delay: 7 }, { name: "vent_pull_gib1a", delay: 6 }, { name: "vent_pull_gib1", delay: 5 }]
    }

    RelayTrigger {
        targetname: "vent_pull_kill_corpse"
        position: Qt.vector3d(8.64, -0.16, 5.15)
        killtarget: "vent_pull_sci"
    }

    MultiManager {
        targetname: "bustmm"
        position: Qt.vector3d(5.88, -1.86, -7.1)
        targets: [{ name: "glass_break", delay: 0.5 }, { name: "houndeye_leap", delay: 0 }]
    }

    AlienSlave {
        targetname: "georgeclinton"
        position: Qt.vector3d(4.16, -2.48, -15.41)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 2
    }

    GlockclipItem {
        position: Qt.vector3d(5.02, -2.15, -15.34)
    }

    WallToggle {
        body: map.model_52
        targetname: "bustdoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(3.84, -2.48, -14.88)
        maxs: Qt.vector3d(4.48, -1.36, -14.8)
    }

    WallToggle {
        body: map.model_53
        targetname: "bustdoor2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(3.84, -2.48, -14.92)
        maxs: Qt.vector3d(4.48, -1.36, -14.76)
    }

    WallToggle {
        body: map.model_54
        targetname: "bustdoor3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(3.84, -2.48, -14.92)
        maxs: Qt.vector3d(4.48, -1.36, -14.72)
    }

    WallToggle {
        body: map.model_55
        targetname: "bustdoor4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(3.84, -2.48, -14.92)
        maxs: Qt.vector3d(4.48, -1.36, -14.68)
    }

    Breakable {
        body: map.model_56
        targetname: "finalbust"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 3
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.84, -2.48, -14.92)
        maxs: Qt.vector3d(4.48, -1.36, -14.84)
    }

    MultiManager {
        targetname: "teartheroofoff"
        position: Qt.vector3d(4.16, -1.28, -14.68)
        targets: [{ name: "teleport_mm2", delay: 0 }, { name: "finalbust", delay: 5 }, { name: "doorbang4", delay: 5 }, { name: "bustdoor4#1", delay: 5 }, { name: "bustdoor4", delay: 4 }, { name: "doorbang3", delay: 4 }, { name: "bustdoor3#1", delay: 4 }, { name: "bustdoor3", delay: 3 }, { name: "doorbang2", delay: 3 }, { name: "bustdoor2#1", delay: 3 }, { name: "bustdoor2", delay: 2 }, { name: "doorbang1", delay: 2 }, { name: "bustdoor1", delay: 2 }]
    }

    Pendulum {
        body: map.model_57
        targetname: "finalbust"
        position: Qt.vector3d(3.84, -1.88, -14.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 25
        speed: 10
        spawnflags: 32
        rendermode: 2
        renderamt: 0
    }

    Render {
        targetname: "finalbust"
        target: "finalbust"
        position: Qt.vector3d(3.75, -1.83, -15.18)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Wall {
        body: map.model_58
        targetname: "finalbust"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_59
        targetname: "finalbust"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.84, -2.45, -14.79)
        maxs: Qt.vector3d(4.48, -2.44, -14.14)
    }

    Pushable {
        body: map.model_60
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    HealthCharger {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(8.44, -0.32, 2.74)
        maxs: Qt.vector3d(8.76, 0.16, 2.82)
    }

    RotatingDoor {
        body: map.model_62
        targetname: "retinal_scanner_door"
        position: Qt.vector3d(7.44, -0.38, 0.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: -1
        movesnd: 9
        unlockedSound: 13
        spawnflags: 18
    }

    Player {
        id: player
        position: Qt.vector3d(1.72, -1.77, 2.85)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "retinal_scanner_door"
        position: Qt.vector3d(7.36, 0.19, -0.24)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 50
    }

    Scientist {
        targetname: "sitting_scientist"
        position: Qt.vector3d(11.85, -0.72, -6.09)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 1
    }

    Headcrab {
        position: Qt.vector3d(7.12, -4.21, -15.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathCorner {
        targetname: "zombie_pipe_stroll1"
        target: "zombie_pipe_stroll2"
        position: Qt.vector3d(9.12, -4.35, -15.57)
    }

    PathCorner {
        targetname: "zombie_pipe_stroll2"
        target: "zombie_pipe_stroll3"
        position: Qt.vector3d(7.72, -4.35, -15.56)
    }

    PathCorner {
        targetname: "zombie_pipe_stroll3"
        target: "zombie_pipe_stroll1"
        position: Qt.vector3d(4.28, -4.35, -15.6)
    }

    Door {
        body: map.model_63
        targetname: "water_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.25
        lip: 0
        wait: -1
        mins: Qt.vector3d(10.92, -4.48, -25.28)
        maxs: Qt.vector3d(12.8, -2.6, -25.12)
    }

    MultiManager {
        targetname: "water_doormm"
        position: Qt.vector3d(11.18, -3.56, -24.23)
        targets: [{ name: "waterbubblesms", delay: 1 }, { name: "waterbubbles1", delay: 1 }, { name: "water_door_move3", delay: 0 }, { name: "water_door_water", delay: 0 }, { name: "water_door_current", delay: 0 }, { name: "water_door", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "water_door_move3"
        position: Qt.vector3d(11.89, -3.36, -25.03)
        message: "plats/heavystop1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 20
    }

    Door {
        body: map.model_64
        targetname: "water_door2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.75
        lip: 0.5
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(9.63, -4.48, -23.01)
        maxs: Qt.vector3d(9.79, -2.6, -21.13)
    }

    Train {
        body: map.model_65
        targetname: "water_door_move3"
        target: "waterpath1"
        position: Qt.vector3d(8.14, -8.72, -26.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        spawnflags: 8
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(-4.96, -4.52, -12.36)
        maxs: Qt.vector3d(4.96, 4.52, 12.36)
    }

    PathCorner {
        targetname: "waterpath1"
        target: "waterpath2"
        position: Qt.vector3d(8.14, -8.72, -26.76)
        speed: 1.5
    }

    PathCorner {
        targetname: "waterpath2"
        position: Qt.vector3d(8.14, -7.07, -17.76)
    }

    Bubbles {
        body: map.model_66
        targetname: "waterbubbles1"
        density: 10
        frequency: 3
        current: 1
        angle: 180
        spawnflags: 1
        mins: Qt.vector3d(11.16, -4.48, -25.31)
        maxs: Qt.vector3d(11.58, -3.5, -25.04)
    }

    Bubbles {
        body: map.model_67
        targetname: "waterbubbles1"
        density: 10
        frequency: 3
        current: 1
        angle: 180
        spawnflags: 1
        mins: Qt.vector3d(11.24, -4.48, -20.75)
        maxs: Qt.vector3d(11.66, -3.5, -20.48)
    }

    Bubbles {
        body: map.model_68
        targetname: "waterbubbles1"
        density: 10
        frequency: 3
        current: 1
        spawnflags: 1
        mins: Qt.vector3d(3.96, -4.48, -19.11)
        maxs: Qt.vector3d(4.38, -3.5, -18.84)
    }

    PushTrigger {
        brush: map.model_69
        targetname: "water_door_current"
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(10.64, -4.52, -26.54)
        maxs: Qt.vector3d(12.84, -2.6, -14.59)
    }

    PushTrigger {
        brush: map.model_70
        targetname: "water_door_current"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(2.78, -4.52, -16.79)
        maxs: Qt.vector3d(12.5, -2.6, -14.59)
    }

    PushTrigger {
        brush: map.model_71
        targetname: "water_door_current"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(3.18, -4.52, -23.51)
        maxs: Qt.vector3d(5.38, -2.6, -15.29)
    }

    PushTrigger {
        brush: map.model_72
        targetname: "water_door_current"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(3.38, -4.52, -23.29)
        maxs: Qt.vector3d(10.75, -2.6, -21.09)
    }

    PushTrigger {
        brush: map.model_73
        targetname: "water_door_current"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(7.67, -4.52, -20.09)
        maxs: Qt.vector3d(11.07, -2.6, -17.89)
    }

    PushTrigger {
        brush: map.model_74
        targetname: "water_door_current"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        spawnflags: 2
        mins: Qt.vector3d(6.07, -4.52, -21.09)
        maxs: Qt.vector3d(7.67, -2.6, -16.78)
    }

    Bubbles {
        body: map.model_75
        targetname: "waterbubbles2b"
        density: 15
        frequency: 1
        angle: -1
        master: "waterbubblesms"
        spawnflags: 1
        mins: Qt.vector3d(3.98, -3.51, -19.36)
        maxs: Qt.vector3d(4.36, -2.78, -19.11)
    }

    Bubbles {
        body: map.model_76
        targetname: "waterbubbles2b"
        density: 15
        frequency: 1
        angle: -1
        master: "waterbubblesms"
        spawnflags: 1
        mins: Qt.vector3d(11.24, -3.51, -21.04)
        maxs: Qt.vector3d(11.62, -2.78, -20.79)
    }

    OnceTrigger {
        body: map.model_77
        target: "floor_grate2"
    }

    OnceTrigger {
        body: map.model_78
        target: "zombie_vent_scriptmm"
    }

    Pendulum {
        body: map.model_79
        position: Qt.vector3d(4.29, -2.61, -17.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 65
    }

    Pendulum {
        body: map.model_80
        position: Qt.vector3d(7.25, -2.61, -22.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 129
    }

    Pendulum {
        body: map.model_81
        position: Qt.vector3d(8.57, -2.62, -22.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Pendulum {
        body: map.model_82
        position: Qt.vector3d(11.86, -2.62, -23.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_83
        position: Qt.vector3d(11.86, -2.62, -20.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_84
        position: Qt.vector3d(9.32, -2.61, -15.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 129
    }

    Pendulum {
        body: map.model_85
        position: Qt.vector3d(10.64, -2.62, -15.57)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Pendulum {
        body: map.model_86
        position: Qt.vector3d(8, -2.62, -15.57)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Pendulum {
        body: map.model_87
        position: Qt.vector3d(11.86, -2.62, -18.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_88
        position: Qt.vector3d(4.29, -2.62, -18.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_89
        position: Qt.vector3d(4.29, -2.62, -16.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_90
        position: Qt.vector3d(4.29, -2.61, -20.15)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 65
    }

    Pendulum {
        body: map.model_91
        position: Qt.vector3d(5.93, -2.62, -22.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Pendulum {
        body: map.model_92
        position: Qt.vector3d(4.29, -2.62, -21.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 65
    }

    Pendulum {
        body: map.model_93
        position: Qt.vector3d(11.86, -2.61, -22.15)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 65
    }

    Pendulum {
        body: map.model_94
        position: Qt.vector3d(11.86, -2.61, -19.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 65
    }

    MultiManager {
        targetname: "zombie_vent_scriptmm"
        position: Qt.vector3d(7.02, -2.24, -17.16)
        targets: [{ name: "zombie_floor_grate", delay: 0 }, { name: "zombie_vent_script", delay: 1 }]
    }

    Glow {
        position: Qt.vector3d(10.64, -2.8, -15.57)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(8, -2.8, -15.57)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(11.86, -2.8, -20.82)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(11.86, -2.8, -18.18)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(11.86, -2.8, -23.47)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(4.29, -2.8, -18.82)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(4.29, -2.8, -16.18)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(4.29, -2.8, -21.47)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(8.57, -2.8, -22.05)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(5.93, -2.8, -22.05)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    ScriptedSequence {
        targetname: "sitting_scientist_script"
        position: Qt.vector3d(11.85, -0.8, -6.09)
        entity: "sitting_scientist"
        play: "sitstand"
        idle: "sitidle"
        moveTo: 4
        angle: 270
        spawnflags: 16
    }

    OnceTrigger {
        body: map.model_95
        target: "sitting_scientist_script"
    }

    RelayTrigger {
        targetname: "kill_gman"
        position: Qt.vector3d(7.94, -0.81, -2.7)
        killtarget: "watcher"
    }

    AmbientGeneric {
        position: Qt.vector3d(11.28, -2.42, -18.96)
        message: "ambience/waterfall3.wav"
        looped: true
        health: 3
    }

    Illusionary {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 110
    }

    ScriptedSequence {
        targetname: "zombie_vent_script"
        position: Qt.vector3d(7.12, -2.41, -17.59)
        entity: "vent_zombie"
        play: "ventclimb"
        idle: "ventclimbidle"
        moveTo: 4
        radius: 5.12
        angle: 180
        spawnflags: 32
    }

    Zombie {
        targetname: "vent_zombie"
        position: Qt.vector3d(7.12, -2.47, -17.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    RelayTrigger {
        targetname: "lights"
        position: Qt.vector3d(0.7, -1.32, 0.65)
        triggerstate: 1
        killtarget: "airamm"
        spawnflags: 1
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(5.89, -1.68, 1.13)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beam_chaos"
        position: Qt.vector3d(5.89, -1.7, 1.13)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "teleport_beam_chaos"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#00ff00"
        spawnflags: 34
    }

    Sprite {
        targetname: "tele_sprite2"
        position: Qt.vector3d(5.89, -1.68, 1.13)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    InfoTarget {
        targetname: "center"
        position: Qt.vector3d(5.89, -1.68, 1.13)
    }

    InfoTarget {
        targetname: "atarget2"
        position: Qt.vector3d(5.55, -1.68, 1.13)
    }

    InfoTarget {
        targetname: "btarget2"
        position: Qt.vector3d(5.6, -1.68, 0.96)
    }

    InfoTarget {
        targetname: "ctarget2"
        position: Qt.vector3d(5.72, -1.68, 0.84)
    }

    InfoTarget {
        targetname: "dtarget2"
        position: Qt.vector3d(5.89, -1.68, 0.79)
    }

    InfoTarget {
        targetname: "etarget2"
        position: Qt.vector3d(6.06, -1.68, 0.84)
    }

    InfoTarget {
        targetname: "ftarget2"
        position: Qt.vector3d(6.18, -1.68, 0.96)
    }

    InfoTarget {
        targetname: "gtarget2"
        position: Qt.vector3d(6.23, -1.68, 1.13)
    }

    InfoTarget {
        targetname: "htarget2"
        position: Qt.vector3d(6.18, -1.68, 1.3)
    }

    InfoTarget {
        targetname: "itarget2"
        position: Qt.vector3d(6.06, -1.68, 1.42)
    }

    InfoTarget {
        targetname: "jtarget2"
        position: Qt.vector3d(5.89, -1.68, 1.47)
    }

    InfoTarget {
        targetname: "ktarget2"
        position: Qt.vector3d(5.72, -1.68, 1.42)
    }

    InfoTarget {
        targetname: "ltarget2"
        position: Qt.vector3d(5.6, -1.68, 1.3)
    }

    MultiManager {
        targetname: "teleport_mm1"
        position: Qt.vector3d(6.42, -1.64, 1.11)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "teleport_spawner", delay: 0.5 }, { name: "tele_sprite2", delay: 0 }, { name: "tele_sprite1", delay: 0 }, { name: "teleport_beam_chaos#1", delay: 1 }, { name: "teleport_beam_chaos", delay: 0 }, { name: "teleport_beams#1", delay: 1 }, { name: "teleport_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport_spawner"
        position: Qt.vector3d(5.9, -1.7, 1.13)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_houndeye"
        monsterComponent: Houndeye {}
        mins: Qt.vector3d(-0.16, 0, -0.16)
        maxs: Qt.vector3d(0.16, 0.36, 0.16)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(5.89, -1.5, 1.13)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(5.89, -1.34, 1.13)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(5.52, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "atarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(5.85, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "btarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(6.18, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ctarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(6.5, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "dtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(5.51, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "etarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(5.84, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ftarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(6.17, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "gtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(6.49, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "htarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(5.51, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "itarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(5.84, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "jtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(6.17, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ktarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(6.5, -1.53, 0.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ltarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_97
        target: "teleport_mm1"
    }

    Wall {
        body: map.model_98
        targetname: "blocking_wall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    RelayTrigger {
        targetname: "finalbust"
        position: Qt.vector3d(4.14, -1.62, -14.32)
        triggerstate: 1
        killtarget: "blocking_wall"
        spawnflags: 1
    }

    Pushable {
        body: map.model_99
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_100
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    MultiManager {
        targetname: "teleport_mm2"
        position: Qt.vector3d(4.38, -2.19, -15.34)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(4.17, -2.05, -15.14)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(4.17, -1.89, -15.14)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Explosion {
        targetname: "danger_explosion1"
        position: Qt.vector3d(10.73, 0.06, -9.96)
        magnitude: 100
    }

    Explosion {
        targetname: "danger_explosion2"
        position: Qt.vector3d(11.03, 0.04, -10.28)
        magnitude: 100
    }

    MultiManager {
        targetname: "danger_explosionmm"
        position: Qt.vector3d(11.08, -0.24, -9.67)
        targets: [{ name: "danger_explosion_shake#4", delay: 1.5 }, { name: "danger_explosion_shake#3", delay: 1.2 }, { name: "danger_explosion_shake#2", delay: 0.9 }, { name: "danger_explosion_shake#1", delay: 0.6 }, { name: "danger_explosion_shake", delay: 0.3 }, { name: "danger_explosion5", delay: 1.5 }, { name: "danger_explosion4", delay: 1.2 }, { name: "danger_explosion3", delay: 0.9 }, { name: "danger_explosion2", delay: 0.6 }, { name: "danger_explosion", delay: 0.3 }, { name: "danger_explosion1", delay: 0 }]
    }

    Explosion {
        targetname: "danger_explosion3"
        position: Qt.vector3d(10.52, 0.04, -9.62)
        magnitude: 100
    }

    Explosion {
        targetname: "danger_explosion4"
        position: Qt.vector3d(11.06, 0.06, -9.44)
        magnitude: 100
    }

    Explosion {
        targetname: "danger_explosion5"
        position: Qt.vector3d(10.46, 0.04, -9.54)
        magnitude: 100
    }

    Shake {
        targetname: "danger_explosion_shake"
        position: Qt.vector3d(11.24, -0.24, -9.48)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    Breakable {
        body: map.model_101
        targetname: "danger_explosionmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(10.16, -0.68, -10.47)
        maxs: Qt.vector3d(11.54, -0.6, -9.8)
    }

    Breakable {
        body: map.model_102
        target: "danger_explosionmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(10.28, -0.8, -10.2)
        maxs: Qt.vector3d(10.6, 0.02, -9.92)
    }

    Breakable {
        body: map.model_103
        target: "danger_explosionmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(10.6, -0.8, -10.4)
        maxs: Qt.vector3d(10.92, 0.02, -10.12)
    }

    Breakable {
        body: map.model_104
        target: "danger_explosionmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(10.92, -0.8, -10.24)
        maxs: Qt.vector3d(11.24, 0.02, -9.96)
    }

    Breakable {
        body: map.model_105
        target: "danger_explosionmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(11.12, -0.8, -10.48)
        maxs: Qt.vector3d(11.44, 0.02, -10.2)
    }

    Zombie {
        position: Qt.vector3d(10.29, -0.8, -9.58)
        eulerRotation: Qt.vector3d(0, 21, 0)
    }

    Headcrab {
        position: Qt.vector3d(11.44, -0.66, -9.6)
        eulerRotation: Qt.vector3d(0, -8, 0)
    }

    Headcrab {
        position: Qt.vector3d(10.77, -0.66, -9.32)
        eulerRotation: Qt.vector3d(0, -9, 0)
    }

    Breakable {
        body: map.model_106
        targetname: "danger_explosion2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(5.68, -0.52, -1.72)
        maxs: Qt.vector3d(6.35, -0.44, -1.08)
    }

    Breakable {
        body: map.model_107
        target: "danger_explosionmm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(5.83, -0.64, -1.56)
        maxs: Qt.vector3d(6.11, 0.18, -1.24)
    }

    Shake {
        targetname: "danger_explosion2b"
        position: Qt.vector3d(6.44, -0.33, -1.41)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    MultiManager {
        targetname: "danger_explosionmm2"
        position: Qt.vector3d(6.21, -0.11, -1.42)
        targets: [{ name: "danger_explosion_boom2b", delay: 0 }, { name: "danger_explosion2b", delay: 0 }]
    }

    Explosion {
        targetname: "danger_explosion_boom2b"
        position: Qt.vector3d(6.5, -0.2, -1.36)
        magnitude: 100
    }

    Explosion {
        targetname: "danger_explosion_boom2b"
        position: Qt.vector3d(6.12, -0.2, -1.6)
        magnitude: 100
    }

    Explosion {
        targetname: "danger_explosion_boom2b"
        position: Qt.vector3d(6.74, -0.2, -1.35)
        magnitude: 100
    }

    Train {
        body: map.model_108
        targetname: "zombie_floor_grate"
        target: "zombie_grate1"
        globalname: "c1a1b_zombie_vent1"
        position: Qt.vector3d(7.12, -2.54, -17.7)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.32
        spawnflags: 8
        mins: Qt.vector3d(-0.24, -0.02, -0.24)
        maxs: Qt.vector3d(0.24, 0.02, 0.24)
    }

    PathCorner {
        targetname: "zombie_grate1"
        target: "zombie_grate2"
        position: Qt.vector3d(7.12, -2.54, -17.7)
    }

    PathCorner {
        targetname: "zombie_grate2"
        target: "zombie_grate3"
        position: Qt.vector3d(7.12, -2.47, -17.7)
    }

    PathCorner {
        targetname: "zombie_grate3"
        position: Qt.vector3d(6.55, -2.47, -17.7)
    }

    PathCorner {
        targetname: "escape_floor_grate"
        target: "escape_floor_grate2"
        position: Qt.vector3d(8.76, -2.54, -18.96)
    }

    Train {
        body: map.model_109
        targetname: "floor_grate2"
        target: "escape_floor_grate"
        globalname: "c1a1b_floor_vent1"
        position: Qt.vector3d(8.76, -2.54, -18.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.32
        dmg: 500
        mins: Qt.vector3d(-0.24, -0.02, -0.24)
        maxs: Qt.vector3d(0.24, 0.02, 0.24)
    }

    PathCorner {
        targetname: "escape_floor_grate2"
        target: "escape_floor_grate3"
        position: Qt.vector3d(8.76, -2.47, -18.96)
    }

    PathCorner {
        targetname: "escape_floor_grate3"
        position: Qt.vector3d(8.19, -2.47, -18.96)
    }

    GlockclipItem {
        position: Qt.vector3d(5.03, -2.15, -15.74)
    }

    Wall {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_111
        targetname: "no_open"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(3.44, -2.28, -8.52)
        maxs: Qt.vector3d(4.16, -1.16, -8.44)
    }

    Wall {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingButton {
        body: map.model_113
        target: "water_doormm"
        position: Qt.vector3d(11.61, -3.77, -24.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        spawnflags: 64
        mins: Qt.vector3d(-0.11, -0.11, -0.01)
        maxs: Qt.vector3d(0.11, 0.11, 0.01)
    }

    Illusionary {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    GlockItem {
        position: Qt.vector3d(8.06, -0.14, -0.68)
        eulerRotation: Qt.vector3d(0, 51, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(8.38, -0.14, -0.68)
        eulerRotation: Qt.vector3d(0, 51, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(8.24, -0.14, -0.68)
        eulerRotation: Qt.vector3d(0, -171, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(8.04, -0.19, 1.2)
        eulerRotation: Qt.vector3d(0, 112, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(8.05, -0.19, 1.41)
        eulerRotation: Qt.vector3d(0, 37, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(7.95, -0.19, 1.52)
        eulerRotation: Qt.vector3d(0, -64, 0)
    }

    MultipleTrigger {
        body: map.model_115
        targetname: "trigger_for_retinal"
        target: "control_retinal1"
        wait: 1
    }

    Wall {
        body: map.model_116
        targetname: "retinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "control_retinal1"
        target: "control_retinal1mm"
        position: Qt.vector3d(7.1, -0.64, -1.17)
        entity: "monster_scientist"
        moveTo: 1
        radius: 1.5
        angle: 270
        killtarget: "trigger_for_retinal"
        spawnflags: 96
    }

    AmbientGeneric {
        targetname: "retinal_blip1"
        position: Qt.vector3d(6.87, 0.49, -1.16)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "control_retinal1mm"
        position: Qt.vector3d(7.02, 0.17, -1.56)
        targets: [{ name: "retinal_scannermm", delay: 0 }, { name: "control_retinal2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "retinal_blip2"
        position: Qt.vector3d(6.69, 0.49, -1.16)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 7
        volstart: 5
        spawnflags: 50
    }

    ScriptedSequence {
        targetname: "control_retinal2"
        target: "retinal_goodluck"
        position: Qt.vector3d(7.1, -0.64, -1.17)
        entity: "monster_scientist"
        play: "retina"
        moveTo: 1
        radius: 1.5
        angle: 270
        spawnflags: 96
    }

    MultiManager {
        targetname: "retinal_scannermm"
        position: Qt.vector3d(7.27, 0.16, -1.18)
        targets: [{ name: "kill_nevergonnaopen", delay: 4 }, { name: "retinal_scanner_door", delay: 4 }, { name: "retinal_scanner#11", delay: 2 }, { name: "retinal_scanner#10", delay: 5.8 }, { name: "retinal_scanner#9", delay: 5.5 }, { name: "retinal_scanner#8", delay: 5.3 }, { name: "retinal_scanner#7", delay: 5 }, { name: "retinal_scanner#6", delay: 4.7 }, { name: "retinal_scanner#5", delay: 4.4 }, { name: "retinal_scanner#4", delay: 4.1 }, { name: "retinal_scanner#3", delay: 3.8 }, { name: "retinal_scanner#2", delay: 3.5 }, { name: "retinal_blip2", delay: 3.5 }, { name: "retinal_blip1#18", delay: 3 }, { name: "retinal_blip1#17", delay: 2.9 }, { name: "retinal_blip1#16", delay: 2.8 }, { name: "retinal_blip1#15", delay: 2.7 }, { name: "retinal_blip1#14", delay: 2.6 }, { name: "retinal_blip1#13", delay: 2.5 }, { name: "retinal_blip1#12", delay: 2.4 }, { name: "retinal_blip1#11", delay: 2.3 }, { name: "retinal_blip1#10", delay: 2.2 }, { name: "retinal_blip1#9", delay: 2.1 }, { name: "retinal_blip1#8", delay: 2 }, { name: "retinal_blip1#7", delay: 1.8 }, { name: "retinal_blip1#6", delay: 1.6 }, { name: "retinal_blip1#5", delay: 1.4 }, { name: "retinal_blip1#4", delay: 1.2 }, { name: "retinal_blip1#3", delay: 1 }, { name: "retinal_blip1#2", delay: 0.7 }, { name: "retinal_blip1#1", delay: 0.4 }, { name: "retinal_blip1", delay: 0.1 }, { name: "retinal_scanner#1", delay: 2 }, { name: "retinal_scanner", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "retinal_goodluck"
        target: "retinal_goodluck_sentence"
        position: Qt.vector3d(7.1, -0.64, -1.17)
        entity: "monster_scientist"
        moveTo: 1
        radius: 1.5
        angle: 0
        spawnflags: 96
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(7.27, 0.17, -0.72)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "denied_retinalmm"
        position: Qt.vector3d(7.27, 0.16, -0.93)
        targets: [{ name: "retinal_scanner#1", delay: 3 }, { name: "retinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_117
        target: "denied_retinalmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 3
        lockedSound: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(7.27, -0.29, -1.3)
        maxs: Qt.vector3d(7.28, 0.02, -1.06)
    }

    Door {
        body: map.model_118
        targetname: "nevergonnaopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9998, 0, -0.0175)
        speed: 1
        lip: 0
        wait: 4
        lockedSound: 12
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(7.37, -0.48, -0.26)
        maxs: Qt.vector3d(7.4, 0.16, -0.08)
    }

    RelayTrigger {
        targetname: "kill_nevergonnaopen"
        position: Qt.vector3d(6.85, 0.49, -1.5)
        killtarget: "nevergonnaopen"
    }

    Trigger {
        body: map.model_119
    }

    HealthCharger {
        body: map.model_120
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(0.32, -1.84, 7.88)
        maxs: Qt.vector3d(0.64, -1.36, 7.96)
    }

    Wall {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(2.38, -2.16, 5.89)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.23, -1.39, 4.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.04, -1.79, 4.61)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.7, -1.6, 4.52)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.54, -1.62, 4.52)
        source: "decals/_blood4.png"
    }

    Breakable {
        body: map.model_122
        globalname: "c1a1f_airlock_glass_a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(1.64, -2, 4.42)
        maxs: Qt.vector3d(2.1, -1.66, 4.48)
    }

    Breakable {
        body: map.model_123
        globalname: "c1a1f_airlock_glass_b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(1.76, -1.96, 4.42)
        maxs: Qt.vector3d(2.1, -1.16, 4.48)
    }

    Breakable {
        body: map.model_124
        globalname: "c1a1f_airlock_glass_c"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(1.64, -1.46, 4.42)
        maxs: Qt.vector3d(2.1, -1.12, 4.48)
    }

    Illusionary {
        body: map.model_125
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(1.25, -1.4, 4.4)
        source: "decals/_blood4.png"
    }

    Breakable {
        body: map.model_126
        globalname: "c1a1f_airlock_glass_d"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(1.1, -1.46, 4.42)
        maxs: Qt.vector3d(1.56, -1.12, 4.48)
    }

    InfoDecal {
        position: Qt.vector3d(1.25, -1.4, 4.48)
        source: "decals/_blood4.png"
    }

    Illusionary {
        body: map.model_127
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_128
        nextMap: "c1a1f"
        landmark: "c1a1b"
    }

    Breakable {
        body: map.model_129
        targetname: "airbust"
        globalname: "c1a1f_airlock_glass"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        spawnflags: 1
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(0.8, -2.06, 2.36)
        maxs: Qt.vector3d(1.42, -1.12, 2.42)
    }

    Wall {
        body: map.model_130
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_132
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Trigger {
        body: map.model_133
    }
}
