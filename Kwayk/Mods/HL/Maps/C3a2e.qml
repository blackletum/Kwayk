import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Lambda core"
    chaptertitle: "C3A2TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c3a2e/maps/lightmap.png")
    }

    Assets.C3a2e_map {
        id: map
    }

    Assets.C3a2e_map_hull0 {
        id: hull
    }

    Assets.C3a2e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a2e/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-11.04, 21.2, -18.56)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    PathCorner {
        targetname: "big01"
        target: "big02"
        position: Qt.vector3d(-16, 20.8, -18.56)
        spawnflags: 1
    }

    PathCorner {
        targetname: "big02"
        target: "big01"
        position: Qt.vector3d(-30.08, 1.28, -18.56)
        spawnflags: 1
    }

    Train {
        body: map.model_1
        targetname: "bigelevator"
        target: "big01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        movesnd: 1
        stopsnd: 1
        volume: 0.4
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-17.6, 19.36, -20.16)
        maxs: Qt.vector3d(-14.4, 22.28, -16.96)
    }

    EnvSound {
        position: Qt.vector3d(-10.4, 21.44, -22.72)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-18.08, 18.88, -18.56)
        radius: 2.56
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-29.44, 3.04, -18.56)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-29.44, 1.44, -21.6)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-29.44, 1.44, -26.56)
        radius: 2.56
        roomtype: 18
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_3
        mins: Qt.vector3d(-31.6, -1.28, -16.6)
        maxs: Qt.vector3d(-31.28, 2.08, -16.56)
    }

    AmbientGeneric {
        position: Qt.vector3d(-12.08, 23.2, -20)
        message: "ambience/industrial1.wav"
        looped: true
        health: 2
        spawnflags: 1
    }

    EnvSound {
        position: Qt.vector3d(-23.28, 1.44, -24.16)
        radius: 2.56
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(-8, 1.44, -20)
        radius: 2.56
        roomtype: 13
    }

    HumanAssassin {
        position: Qt.vector3d(-14.88, 1.6, -17.28)
        eulerRotation: Qt.vector3d(0, 16, 0)
    }

    HumanAssassin {
        position: Qt.vector3d(-16.32, 4, -28.16)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    HumanAssassin {
        position: Qt.vector3d(-9.6, 1.6, -22.64)
        eulerRotation: Qt.vector3d(0, 83, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ExplosiveBarrel {
        body: map.model_7
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_8
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_9
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_10
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    HealthCharger {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-16.16, 1.6, -28.32)
        maxs: Qt.vector3d(-16.08, 2.08, -28)
    }

    ArmorCharger {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-16.16, 1.6, -28.96)
        maxs: Qt.vector3d(-16.08, 2.08, -28.64)
    }

    ExplosiveBarrel {
        body: map.model_13
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_14
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_16
        mins: Qt.vector3d(-27.28, 1.28, -26.12)
        maxs: Qt.vector3d(-26.96, 3.2, -26.08)
    }

    Ladder {
        brush: map.model_17
        mins: Qt.vector3d(-35.44, 1.28, -26.16)
        maxs: Qt.vector3d(-35.4, 3.2, -25.84)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 5
        stopsnd: 4
        mins: Qt.vector3d(-29.08, 2.56, -27.2)
        maxs: Qt.vector3d(-29, 3.68, -26.56)
    }

    Door {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 4
        mins: Qt.vector3d(-22.36, 1.28, -26.72)
        maxs: Qt.vector3d(-22.28, 2.4, -26.08)
    }

    Breakable {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-15.52, 21.6, -20.94)
        maxs: Qt.vector3d(-15.2, 22.24, -20.9)
    }

    Breakable {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-16.16, 21.6, -20.94)
        maxs: Qt.vector3d(-15.84, 22.24, -20.9)
    }

    Button {
        body: map.model_23
        target: "bigelevator_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 30
        sounds: 3
        spawnflags: 1
        mins: Qt.vector3d(-16.37, 21.68, -21.31)
        maxs: Qt.vector3d(-16.29, 21.75, -21.23)
    }

    InfoLandmark {
        targetname: "c3a2e"
        position: Qt.vector3d(-4.4, 1.36, -18.8)
    }

    ChangeLevelTrigger {
        body: map.model_24
        nextMap: "c3a2"
        landmark: "c3a2e"
    }

    Door {
        body: map.model_25
        targetname: "c3a2_piston"
        globalname: "c3a2_piston"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.2
        lip: 0.08
        wait: -1
        movesnd: 5
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-3.6, 1.2, -20.24)
        maxs: Qt.vector3d(-2.16, 3.84, -18.8)
    }

    Door {
        body: map.model_26
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-17.64, 1.37, -27.16)
        maxs: Qt.vector3d(-16.12, 2.13, -27.12)
    }

    HumanAssassin {
        position: Qt.vector3d(-15.26, 4.02, -14.22)
        eulerRotation: Qt.vector3d(0, 16, 0)
    }

    HealthCharger {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-33.6, 2.88, -27.68)
        maxs: Qt.vector3d(-33.28, 3.36, -27.6)
    }

    Door {
        body: map.model_28
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-34.72, 2.56, -26.26)
        maxs: Qt.vector3d(-29.12, 2.88, -26.24)
    }

    Pushable {
        body: map.model_29
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(-35.44, 1.28, -24.32)
        maxs: Qt.vector3d(-34.8, 2.4, -23.68)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(-30.48, 1.28, -26.16)
        maxs: Qt.vector3d(-29.84, 2.4, -25.52)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-29.84, 1.28, -21.44)
        maxs: Qt.vector3d(-29.2, 2.4, -20.8)
    }

    Pushable {
        body: map.model_33
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-28.6, 1.28, -25.48)
        maxs: Qt.vector3d(-27.96, 2.4, -24.84)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(-27.92, 1.28, -25.48)
        maxs: Qt.vector3d(-27.28, 2.4, -24.84)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(-35.44, 1.28, -19.52)
        maxs: Qt.vector3d(-34.48, 2.56, -18.56)
    }

    MultiManager {
        targetname: "bigelevator_mm"
        position: Qt.vector3d(-15.98, 22.08, -21.16)
        targets: [{ name: "bigele_sound2", delay: 0 }, { name: "bigele_sound", delay: 7 }, { name: "bigelevator", delay: 8 }]
    }

    AmbientGeneric {
        targetname: "bigele_sound"
        position: Qt.vector3d(-16, 22.08, -21.4)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 18
    }

    Door {
        body: map.model_37
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        mins: Qt.vector3d(-12.76, 21.28, -23.32)
        maxs: Qt.vector3d(-10.6, 23, -23.28)
    }

    Door {
        body: map.model_38
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-9.76, 1.28, -20)
        maxs: Qt.vector3d(-6.24, 4, -19.88)
    }

    BuckshotItem {
        position: Qt.vector3d(-32.48, 3.04, -27.44)
        eulerRotation: Qt.vector3d(0, -51, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-31.16, 3.04, -27.44)
        eulerRotation: Qt.vector3d(0, 30, 0)
    }

    Button {
        body: map.model_39
        target: "c3a2_piston"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(-3.4, 4.24, -18.72)
        maxs: Qt.vector3d(-3.32, 4.32, -18.68)
    }

    AmbientGeneric {
        targetname: "bigele_sound2"
        position: Qt.vector3d(-16.84, 20.2, -18.52)
        message: "doors/doormove8.wav"
        soundLength: 1
        health: 10
        spawnflags: 52
    }

    Door {
        body: map.model_40
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-23.68, 1.28, -25.92)
        maxs: Qt.vector3d(-23.6, 4, -22.4)
    }

    Door {
        body: map.model_41
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-23.44, 1.28, -25.92)
        maxs: Qt.vector3d(-23.36, 4, -22.4)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-17.6, 1.28, -16.48)
        maxs: Qt.vector3d(-16.96, 2.4, -15.84)
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(-16.76, 1.28, -16.16)
        maxs: Qt.vector3d(-16.12, 2.4, -15.52)
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-16.76, 1.28, -15.52)
        maxs: Qt.vector3d(-16.12, 2.4, -14.88)
    }

    Breakable {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 7
        spawnflags: 256
        mins: Qt.vector3d(-15.8, 1.28, -15)
        maxs: Qt.vector3d(-15.16, 2.4, -14.36)
    }

    Pushable {
        body: map.model_46
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_47
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    ScientistDead {
        position: Qt.vector3d(-22.96, 1.28, -27.68)
        eulerRotation: Qt.vector3d(0, 36, 0)
        pose: 1
    }

    InfoDecal {
        position: Qt.vector3d(-23.25, 1.28, -28.02)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.01, 1.28, -27.47)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.88, 1.28, -26.89)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.82, 1.28, -26.58)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.54, 1.28, -26.5)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.82, 1.28, -26.61)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.93, 1.28, -26.27)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.62, 1.28, -26.21)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.62, 2.14, -27.04)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.2, 1.87, -27.04)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.64, 1.82, -27.04)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.99, 2.05, -27.04)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.76, 1.28, -25.97)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.17, 1.28, -25.61)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.22, 1.28, -26.42)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.14, 1.28, -27.01)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.81, 1.28, -27.99)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.55, 1.28, -25.95)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.43, 1.28, -25.94)
        source: "decals/_bigblood2.png"
    }

    Bullsquid {
        position: Qt.vector3d(-27.73, 1.92, -23.59)
        eulerRotation: Qt.vector3d(0, 94, 0)
    }

    Headcrab {
        position: Qt.vector3d(-33.04, 3.04, -21.52)
        eulerRotation: Qt.vector3d(0, -154, 0)
    }

    Headcrab {
        position: Qt.vector3d(-33.92, 1.92, -21.76)
        eulerRotation: Qt.vector3d(0, -154, 0)
    }

    Headcrab {
        position: Qt.vector3d(-30.16, 1.92, -25.12)
        eulerRotation: Qt.vector3d(0, -154, 0)
    }

    Headcrab {
        position: Qt.vector3d(-31.04, 1.92, -21.68)
        eulerRotation: Qt.vector3d(0, -154, 0)
    }

    Headcrab {
        position: Qt.vector3d(-33.28, 2.48, -24.48)
        eulerRotation: Qt.vector3d(0, 133, 0)
    }

    Headcrab {
        position: Qt.vector3d(-31.84, 3.2, -25.28)
        eulerRotation: Qt.vector3d(0, 81, 0)
    }

    Trigger {
        body: map.model_48
    }

    Door {
        body: map.model_49
        targetname: "c3a2startdoors"
        netname: "c3a2toc3a1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.45
        lip: 0.48
        wait: 4
        movesnd: 5
        stopsnd: 5
        lockedSound: 8
        spawnflags: 32
        mins: Qt.vector3d(-9.76, 20.8, -18.56)
        maxs: Qt.vector3d(-9.44, 23.52, -16.8)
    }

    Door {
        body: map.model_50
        targetname: "c3a2startdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.45
        lip: 0.48
        wait: 4
        movesnd: 5
        stopsnd: 5
        lockedSound: 8
        spawnflags: 32
        mins: Qt.vector3d(-9.76, 20.8, -20.32)
        maxs: Qt.vector3d(-9.44, 23.52, -18.56)
    }

    TransitionTrigger {
        body: map.model_51
        targetname: "c3a1c3a2"
    }

    InfoLandmark {
        targetname: "c3a1c3a2"
        position: Qt.vector3d(-7.36, 21.76, -18.56)
    }

    ChangeLevelTrigger {
        body: map.model_52
        targetname: "c3a2toc3a1"
        nextMap: "c3a1b"
        landmark: "c3a1c3a2"
        changetarget: "c3a1transdoor"
        spawnflags: 2
    }

    Button {
        body: map.model_53
        target: "c3a2startdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        sounds: 8
        mins: Qt.vector3d(-7.34, 21.22, -17.16)
        maxs: Qt.vector3d(-7.2, 21.38, -17.12)
    }

    Button {
        body: map.model_54
        target: "c3a2startdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.02
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-10.08, 21.7, -16.14)
        maxs: Qt.vector3d(-10.04, 21.96, -16.02)
    }

    Glow {
        position: Qt.vector3d(-15.92, 23.48, -17.68)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-15.92, 23.48, -19.44)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-20.14, 19.98, -19.6)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-23.26, 15.74, -19.6)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-23.26, 15.74, -17.52)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-26.3, 11.58, -17.52)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-30.64, 3.96, -22.08)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-32.4, 3.96, -22.08)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-34.16, 3.96, -22.08)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-34.72, 3.96, -19.84)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-34.72, 3.96, -18.56)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-34.72, 3.96, -17.28)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-19.68, 3.66, -23.04)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-19.68, 3.66, -25.26)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-10.72, 3.66, -24.5)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-10.72, 3.66, -22.28)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-20.72, 23.48, -19.44)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-20.72, 23.48, -17.68)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-10.48, 23.48, -17.68)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-10.48, 23.48, -19.44)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    HandgrenadeItem {
        position: Qt.vector3d(-30.8, 3.04, -27.44)
        eulerRotation: Qt.vector3d(0, -83, 0)
    }

    MusicTrigger {
        body: map.model_55
        health: 6
    }

    MusicTrigger {
        body: map.model_56
        health: 16
    }
}
