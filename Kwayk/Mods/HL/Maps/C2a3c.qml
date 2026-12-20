import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Apprehension"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a3c/maps/lightmap.png")
    }

    Assets.C2a3c_map {
        id: map
    }

    Assets.C2a3c_map_hull0 {
        id: hull
    }

    Assets.C2a3c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a3c/meshes/solid_0_hull0_mesh.mesh")
    }

    Illusionary {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c2a3b/c"
        position: Qt.vector3d(-15.68, 6.48, -35.54)
    }

    Player {
        id: player
        position: Qt.vector3d(-4, 2.24, -24.24)
        eulerRotation: Qt.vector3d(0, 106, 0)
    }

    Door {
        body: map.model_3
        targetname: "freezerdoor"
        target: "suspense"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.25
        lip: -0.04
        wait: 4
        movesnd: 4
        stopsnd: 6
        mins: Qt.vector3d(-11.68, 7.2, -29.2)
        maxs: Qt.vector3d(-11.6, 8.48, -28.32)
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

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-14.16, 7.2, -29.2)
        maxs: Qt.vector3d(-14.08, 8.48, -28.32)
    }

    Door {
        body: map.model_8
        targetname: "glassdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: -0.06
        wait: -1
        movesnd: 1
        stopsnd: 6
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-14.14, 7.26, -28.1)
        maxs: Qt.vector3d(-14.1, 8.42, -27.4)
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

    Door {
        body: map.model_11
        targetname: "glassdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: -0.06
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-14.16, 7.2, -28.16)
        maxs: Qt.vector3d(-14.08, 8.48, -27.4)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_13
        nextMap: "c2a3b"
        landmark: "c2a3b/c"
    }

    Friction {
        body: map.model_14
        modifier: 20
        mins: Qt.vector3d(-2.4, 7.2, -29.2)
        maxs: Qt.vector3d(0.06, 7.38, -27.08)
    }

    Friction {
        body: map.model_15
        modifier: 20
        mins: Qt.vector3d(-2.94, 7.2, -21.84)
        maxs: Qt.vector3d(-0.38, 7.3, -19.3)
    }

    Friction {
        body: map.model_16
        modifier: 20
        mins: Qt.vector3d(-7.09, 7.2, -20.86)
        maxs: Qt.vector3d(-1.9, 7.3, -18.34)
    }

    Friction {
        body: map.model_17
        modifier: 20
        mins: Qt.vector3d(-13.36, 7.2, -24.72)
        maxs: Qt.vector3d(-9.04, 7.3, -20)
    }

    AlienSlave {
        targetname: "vort3"
        position: Qt.vector3d(-18.4, 7.22, -26.64)
        eulerRotation: Qt.vector3d(0, -86, 0)
        triggerCondition: 4
        triggerTarget: "vort3relay"
    }

    AlienSlave {
        targetname: "vort1"
        position: Qt.vector3d(-17.08, 7.36, -32.24)
        eulerRotation: Qt.vector3d(0, -86, 0)
        triggerCondition: 4
        triggerTarget: "vort1relay"
    }

    AlienSlave {
        position: Qt.vector3d(-17.2, 7.22, -28.88)
        eulerRotation: Qt.vector3d(0, 5, 0)
        triggerCondition: 4
        triggerTarget: "vort2relay"
    }

    AlienSlave {
        position: Qt.vector3d(-11, 7.22, -19.44)
        eulerRotation: Qt.vector3d(0, -6, 0)
    }

    Headcrab {
        targetname: "crab2"
        position: Qt.vector3d(-18.72, 7.22, -29.56)
        eulerRotation: Qt.vector3d(0, -95, 0)
        triggerCondition: 4
        triggerTarget: "crab2relay"
    }

    Headcrab {
        targetname: "crab1"
        position: Qt.vector3d(-17.16, 7.22, -29.8)
        eulerRotation: Qt.vector3d(0, -95, 0)
        triggerCondition: 4
        triggerTarget: "crab1relay"
    }

    Headcrab {
        position: Qt.vector3d(-0.52, 7.22, -21.72)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    Headcrab {
        position: Qt.vector3d(-4.64, 7.22, -22.84)
        eulerRotation: Qt.vector3d(0, -87, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_19
        mins: Qt.vector3d(-4.32, 3.6, -28.46)
        maxs: Qt.vector3d(-3.84, 7.16, -28.32)
    }

    Illusionary {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_22
        target: "freezerdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        sounds: 5
        mins: Qt.vector3d(-11.52, 7.68, -27.84)
        maxs: Qt.vector3d(-11.5, 7.92, -27.68)
    }

    EnvSound {
        position: Qt.vector3d(-16.12, 6.8, -35.12)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-14.28, 7.76, -33.36)
        radius: 5.12
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-15.32, 7.76, -32.4)
        radius: 5.12
        roomtype: 9
    }

    EnvSound {
        position: Qt.vector3d(-14.68, 7.76, -27)
        radius: 5.12
        roomtype: 9
    }

    EnvSound {
        position: Qt.vector3d(-11.38, 7.76, -28.06)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-8.8, 7.76, -20.62)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-8.24, 7.76, -20.08)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-5.48, 7.76, -20.06)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-4.98, 7.76, -20.54)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-3.04, 7.76, -27.84)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-4.08, 6, -28.12)
        radius: 1.28
        roomtype: 19
    }

    Illusionary {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Illusionary {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 0
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_31
        mins: Qt.vector3d(-4.32, 1.68, -26.02)
        maxs: Qt.vector3d(-3.84, 3.6, -25.88)
    }

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_34
        mins: Qt.vector3d(-4.32, 1.68, -26.12)
        maxs: Qt.vector3d(-3.84, 3.44, -26.04)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_36
        globalname: "c2a3barrel7"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_37
        globalname: "c2a3barrel8"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_38
        globalname: "c2a3barrel6"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_39
        globalname: "c2a3barrel5"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_40
        globalname: "c2a3barrel10"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_41
        globalname: "c2a3barrel9"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Rotating {
        body: map.model_42
        position: Qt.vector3d(-3.86, 3.98, -17.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
        rendermode: 5
        renderamt: 180
        rendercolor: "#64640a"
        renderfx: 1
    }

    Rotating {
        body: map.model_43
        position: Qt.vector3d(-3.86, 3.98, -17.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 80
        spawnflags: 3
    }

    Breakable {
        body: map.model_44
        globalname: "c2a3crate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-5.12, 1.68, -17.22)
        maxs: Qt.vector3d(-4.48, 2.8, -15.94)
    }

    Breakable {
        body: map.model_45
        globalname: "c2a3crate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-5.12, 1.68, -19.34)
        maxs: Qt.vector3d(-4.48, 2.8, -18.7)
    }

    Pushable {
        body: map.model_46
        globalname: "c2a3barrel4"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_47
        globalname: "c2a3barrel3"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_48
        globalname: "c2a3barrel2"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_49
        globalname: "c2a3barrel1"
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.2, 7.76, -23.28)
        message: "/Ambience/industrial1.wav"
        looped: true
        health: 5
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-3, 7.76, -24.32)
        message: "/Ambience/industrial1.wav"
        looped: true
        health: 5
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.88, 2.3, -23.58)
        message: "/Ambience/wind2.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    MultiManager {
        targetname: "getrunover"
        position: Qt.vector3d(-13.32, 7.88, -32.56)
        targets: [{ name: "scientistbreak", delay: 1 }, { name: "throw", delay: 1 }]
        spawnflags: 2
    }

    TransitionTrigger {
        body: map.model_50
        targetname: "c2a3cd"
    }

    InfoLandmark {
        targetname: "c2a3cd"
        position: Qt.vector3d(-3.44, 1.76, -18.08)
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.41, 4.28, -27.46)
        message: "/Ambience/drips.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.34, 4.28, -28.31)
        message: "/Ambience/drips.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    HurtTrigger {
        body: map.model_51
        dmg: 1
        damagetype: 16
    }

    HurtTrigger {
        body: map.model_52
        dmg: 1
        damagetype: 16
    }

    Breakable {
        body: map.model_53
        targetname: "hole1"
        target: "comp1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-16.12, 7.72, -30.04)
        maxs: Qt.vector3d(-16.08, 8.2, -29.28)
    }

    Breakable {
        body: map.model_54
        targetname: "hole4"
        target: "comp4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-16.4, 7.72, -30.04)
        maxs: Qt.vector3d(-16.36, 8.2, -29.28)
    }

    Breakable {
        body: map.model_55
        targetname: "hole2"
        target: "comp2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-16.4, 7.56, -29.04)
        maxs: Qt.vector3d(-16.08, 8.36, -28.28)
    }

    Breakable {
        body: map.model_56
        targetname: "hole3"
        target: "comp3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-16.12, 7.68, -28.08)
        maxs: Qt.vector3d(-16.08, 8.36, -27.24)
    }

    Wall {
        body: map.model_57
        targetname: "comp1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_58
        targetname: "comp2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        mins: Qt.vector3d(-16.32, 7.72, -29)
        maxs: Qt.vector3d(-16.16, 8.2, -28.24)
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_60
        targetname: "comp2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_61
        targetname: "comp3"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_62
        targetname: "comp4"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_63
        targetname: "comp2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_64
        targetname: "hole5"
        target: "comp5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-16.4, 7.72, -27.96)
        maxs: Qt.vector3d(-16.36, 8.28, -27.2)
    }

    Wall {
        body: map.model_65
        targetname: "comp5"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_66
        targetname: "hole12"
        target: "comp11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-12.42, 7.72, -32.6)
        maxs: Qt.vector3d(-12.38, 8.2, -31.84)
    }

    Wall {
        body: map.model_67
        targetname: "comp11"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_68
        targetname: "comp12"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_69
        targetname: "hole13"
        target: "comp12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-12.42, 7.72, -31.56)
        maxs: Qt.vector3d(-12.38, 8.2, -30.8)
    }

    Wall {
        body: map.model_70
        targetname: "comp13"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_71
        targetname: "hole14"
        target: "comp13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-12.42, 7.72, -30.52)
        maxs: Qt.vector3d(-12.38, 8.2, -29.76)
    }

    Breakable {
        body: map.model_72
        targetname: "hole8"
        target: "comp8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-18.04, 7.72, -29.68)
        maxs: Qt.vector3d(-18, 8.2, -28.92)
    }

    Breakable {
        body: map.model_73
        targetname: "hole10"
        target: "comp10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-18.32, 7.72, -29.68)
        maxs: Qt.vector3d(-18.28, 8.2, -28.92)
    }

    Breakable {
        body: map.model_74
        targetname: "hole7"
        target: "comp7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-18.32, 7.56, -30.68)
        maxs: Qt.vector3d(-18, 8.36, -29.92)
    }

    Breakable {
        body: map.model_75
        targetname: "hole6"
        target: "comp6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-18.04, 7.68, -31.72)
        maxs: Qt.vector3d(-18, 8.36, -30.88)
    }

    Wall {
        body: map.model_76
        targetname: "comp8"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_77
        targetname: "comp7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        mins: Qt.vector3d(-18.24, 7.72, -30.72)
        maxs: Qt.vector3d(-18.08, 8.2, -29.96)
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_79
        targetname: "comp7"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_80
        targetname: "comp6"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_81
        targetname: "comp10"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_82
        targetname: "comp7"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_83
        targetname: "hole9"
        target: "comp9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(-18.32, 7.72, -31.76)
        maxs: Qt.vector3d(-18.28, 8.28, -31)
    }

    Wall {
        body: map.model_84
        targetname: "comp9"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_85
        nextMap: "c2a3d"
        landmark: "c2a3cd"
    }

    AlienSlave {
        position: Qt.vector3d(-5.76, 7.22, -19.68)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    AlienSlave {
        position: Qt.vector3d(-2.88, 7.22, -28.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Beam {
        targetname: "comp1"
        position: Qt.vector3d(-16.48, 8.48, -30.32)
        source: "sprites/xbeam2.png"
        lightningStart: "zap1c"
        lightningEnd: "zap1b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap1a"
        position: Qt.vector3d(-16.12, 7.76, -29.28)
    }

    InfoTarget {
        targetname: "zap1b"
        position: Qt.vector3d(-16.12, 8.1, -29.72)
    }

    InfoTarget {
        targetname: "zap1c"
        position: Qt.vector3d(-16.12, 7.84, -29.92)
    }

    Beam {
        targetname: "comp1"
        position: Qt.vector3d(-16.16, 8.04, -30.36)
        source: "sprites/xbeam2.png"
        lightningStart: "zap1a"
        lightningEnd: "zap1b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap2c"
        position: Qt.vector3d(-16.12, 7.68, -28.84)
    }

    InfoTarget {
        targetname: "zap2b"
        position: Qt.vector3d(-16.12, 8.24, -28.8)
    }

    InfoTarget {
        targetname: "zap2a"
        position: Qt.vector3d(-16.12, 7.72, -28.36)
    }

    Beam {
        targetname: "comp2"
        position: Qt.vector3d(-16.16, 8.04, -29.28)
        source: "sprites/xbeam2.png"
        lightningStart: "zap2a"
        lightningEnd: "zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp2"
        position: Qt.vector3d(-16.48, 8.04, -29.28)
        source: "sprites/xbeam2.png"
        lightningStart: "zap2c"
        lightningEnd: "zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap2a1"
        position: Qt.vector3d(-16.36, 7.72, -29.04)
    }

    InfoTarget {
        targetname: "zap2b1"
        position: Qt.vector3d(-16.36, 8.1, -28.76)
    }

    InfoTarget {
        targetname: "zap2c1"
        position: Qt.vector3d(-16.36, 7.68, -28.56)
    }

    Beam {
        targetname: "comp2"
        position: Qt.vector3d(-16.4, 8.04, -28.12)
        source: "sprites/xbeam2.png"
        lightningStart: "zap2a1"
        lightningEnd: "zap2b1"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp2"
        position: Qt.vector3d(-16.72, 8.04, -28.12)
        source: "sprites/xbeam2.png"
        lightningStart: "zap2c1"
        lightningEnd: "zap2b1"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap3a"
        position: Qt.vector3d(-16.12, 7.72, -27.32)
    }

    InfoTarget {
        targetname: "zap3b"
        position: Qt.vector3d(-16.12, 8.1, -27.6)
    }

    InfoTarget {
        targetname: "zap3c"
        position: Qt.vector3d(-16.12, 7.68, -27.8)
    }

    Beam {
        targetname: "comp3"
        position: Qt.vector3d(-16.16, 8.04, -28.24)
        source: "sprites/xbeam2.png"
        lightningStart: "zap3a"
        lightningEnd: "zap3b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp3"
        position: Qt.vector3d(-16.48, 8.04, -28.24)
        source: "sprites/xbeam2.png"
        lightningStart: "zap3c"
        lightningEnd: "zap3b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp5"
        position: Qt.vector3d(-16.72, 8.04, -26.92)
        source: "sprites/xbeam2.png"
        lightningStart: "zap5c"
        lightningEnd: "zap5b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp5"
        position: Qt.vector3d(-16.4, 8.04, -26.92)
        source: "sprites/xbeam2.png"
        lightningStart: "zap5a"
        lightningEnd: "zap5b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap5c"
        position: Qt.vector3d(-16.36, 7.68, -27.36)
    }

    InfoTarget {
        targetname: "zap5b"
        position: Qt.vector3d(-16.36, 8.1, -27.56)
    }

    InfoTarget {
        targetname: "zap5a"
        position: Qt.vector3d(-16.36, 7.72, -27.84)
    }

    InfoTarget {
        targetname: "zap4a"
        position: Qt.vector3d(-16.36, 7.72, -30.08)
    }

    InfoTarget {
        targetname: "zap4b"
        position: Qt.vector3d(-16.36, 8.1, -29.8)
    }

    InfoTarget {
        targetname: "zap4c"
        position: Qt.vector3d(-16.36, 7.84, -29.6)
    }

    Beam {
        targetname: "comp4"
        position: Qt.vector3d(-16.4, 8.04, -29.16)
        source: "sprites/xbeam2.png"
        lightningStart: "zap4a"
        lightningEnd: "zap4b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp4"
        position: Qt.vector3d(-16.72, 8.04, -29.16)
        source: "sprites/xbeam2.png"
        lightningStart: "zap4c"
        lightningEnd: "zap4b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp6"
        position: Qt.vector3d(-18.08, 8.04, -32.08)
        source: "sprites/xbeam2.png"
        lightningStart: "zap6a"
        lightningEnd: "zap6b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp6"
        position: Qt.vector3d(-17.76, 8.04, -32.08)
        source: "sprites/xbeam2.png"
        lightningStart: "zap6c"
        lightningEnd: "zap6b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap6c"
        position: Qt.vector3d(-18.04, 7.68, -31.64)
    }

    InfoTarget {
        targetname: "zap6b"
        position: Qt.vector3d(-18.04, 8.16, -31.36)
    }

    InfoTarget {
        targetname: "zap6a"
        position: Qt.vector3d(-18.04, 7.84, -31.36)
    }

    InfoTarget {
        targetname: "zap7a"
        position: Qt.vector3d(-18.04, 7.72, -30.08)
    }

    InfoTarget {
        targetname: "zap7b"
        position: Qt.vector3d(-18.04, 8.1, -30.36)
    }

    InfoTarget {
        targetname: "zap7c"
        position: Qt.vector3d(-18.04, 7.76, -30.64)
    }

    Beam {
        targetname: "comp7"
        position: Qt.vector3d(-18.08, 8.04, -31)
        source: "sprites/xbeam2.png"
        lightningStart: "zap7a"
        lightningEnd: "zap7b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp7"
        position: Qt.vector3d(-18.4, 8.04, -31)
        source: "sprites/xbeam2.png"
        lightningStart: "zap7c"
        lightningEnd: "zap7b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap8a"
        position: Qt.vector3d(-18.04, 7.72, -28.96)
    }

    InfoTarget {
        targetname: "zap8b"
        position: Qt.vector3d(-18.04, 8.24, -29.2)
    }

    InfoTarget {
        targetname: "zap8c"
        position: Qt.vector3d(-18.04, 7.84, -29.28)
    }

    Beam {
        targetname: "comp8"
        position: Qt.vector3d(-18.08, 8.04, -29.88)
        source: "sprites/xbeam2.png"
        lightningStart: "zap8a"
        lightningEnd: "zap8b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp8"
        position: Qt.vector3d(-18.4, 8.04, -29.88)
        source: "sprites/xbeam2.png"
        lightningStart: "zap8c"
        lightningEnd: "zap8b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp10"
        position: Qt.vector3d(-18.32, 8.04, -29.96)
        source: "sprites/xbeam2.png"
        lightningStart: "zap10a"
        lightningEnd: "zap10b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp10"
        position: Qt.vector3d(-18.64, 8.04, -29.96)
        source: "sprites/xbeam2.png"
        lightningStart: "zap10c"
        lightningEnd: "zap10b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap10c"
        position: Qt.vector3d(-18.28, 7.76, -29.6)
    }

    InfoTarget {
        targetname: "zap10b"
        position: Qt.vector3d(-18.28, 8.1, -29.32)
    }

    InfoTarget {
        targetname: "zap10a"
        position: Qt.vector3d(-18.28, 7.72, -29.04)
    }

    InfoTarget {
        targetname: "zap9a"
        position: Qt.vector3d(-18.28, 7.72, -31.16)
    }

    InfoTarget {
        targetname: "zap9b"
        position: Qt.vector3d(-18.28, 8.08, -31.2)
    }

    InfoTarget {
        targetname: "zap9c"
        position: Qt.vector3d(-18.28, 7.68, -31.64)
    }

    Beam {
        targetname: "comp9"
        position: Qt.vector3d(-18.6, 8.04, -31.76)
        source: "sprites/xbeam2.png"
        lightningStart: "zap9a"
        lightningEnd: "zap9b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp9"
        position: Qt.vector3d(-18.6, 8.04, -31.44)
        source: "sprites/xbeam2.png"
        lightningStart: "zap9c"
        lightningEnd: "zap9b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp11"
        position: Qt.vector3d(-12.72, 8.04, -32.52)
        source: "sprites/xbeam2.png"
        lightningStart: "zap11c"
        lightningEnd: "zap11b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp11"
        position: Qt.vector3d(-12.72, 8.04, -32.2)
        source: "sprites/xbeam2.png"
        lightningStart: "zap11a"
        lightningEnd: "zap11b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap11c"
        position: Qt.vector3d(-12.36, 7.68, -32.52)
    }

    InfoTarget {
        targetname: "zap11b"
        position: Qt.vector3d(-12.36, 8.24, -32.08)
    }

    InfoTarget {
        targetname: "zap11a"
        position: Qt.vector3d(-12.36, 7.76, -32.16)
    }

    Beam {
        targetname: "comp12"
        position: Qt.vector3d(-12.72, 8.04, -31.44)
        source: "sprites/xbeam2.png"
        lightningStart: "zap12c"
        lightningEnd: "zap12b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp12"
        position: Qt.vector3d(-12.72, 7.84, -31.12)
        source: "sprites/xbeam2.png"
        lightningStart: "zap12a"
        lightningEnd: "zap12b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap12c"
        position: Qt.vector3d(-12.36, 8, -31.44)
    }

    InfoTarget {
        targetname: "zap12b"
        position: Qt.vector3d(-12.36, 8.24, -31.2)
    }

    InfoTarget {
        targetname: "zap12a"
        position: Qt.vector3d(-12.36, 7.72, -30.96)
    }

    Beam {
        targetname: "comp13"
        position: Qt.vector3d(-12.72, 8.04, -30.4)
        source: "sprites/xbeam2.png"
        lightningStart: "zap13c"
        lightningEnd: "zap13b"
        life: 0.7
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    Beam {
        targetname: "comp13"
        position: Qt.vector3d(-12.72, 8.32, -30)
        source: "sprites/xbeam2.png"
        lightningStart: "zap13a"
        lightningEnd: "zap13b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#80ffff"
        spawnflags: 4
    }

    InfoTarget {
        targetname: "zap13c"
        position: Qt.vector3d(-12.36, 7.68, -30.4)
    }

    InfoTarget {
        targetname: "zap13b"
        position: Qt.vector3d(-12.36, 8.24, -30.32)
    }

    InfoTarget {
        targetname: "zap13a"
        position: Qt.vector3d(-12.36, 7.72, -29.92)
    }

    Button {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-14.32, 7.48, -27.29)
        maxs: Qt.vector3d(-14.24, 7.88, -26.97)
    }

    ArmorCharger {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-17.92, 7.52, -26.32)
        maxs: Qt.vector3d(-17.6, 8, -26.24)
    }

    AiScriptedSequence {
        targetname: "opendoor"
        target: "openmanager"
        position: Qt.vector3d(-13.2, 7.2, -27.68)
        entity: "Frank"
        moveTo: 1
        radius: 2.56
        angle: 180
        delay: 1
    }

    MultiManager {
        targetname: "openmanager"
        position: Qt.vector3d(-12.16, 7.6, -28.8)
        targets: [{ name: "glassdoorbut", delay: 0 }, { name: "lookatdoor", delay: 0 }]
    }

    AiScriptedSequence {
        targetname: "lookatdoor"
        target: "openmanager"
        position: Qt.vector3d(-13.6, 7.2, -27.84)
        entity: "Frank"
        moveTo: 5
        radius: 2.56
        angle: 127
        delay: 2
    }

    ScriptedSentence {
        targetname: "opendoor"
        position: Qt.vector3d(-12.56, 7.2, -27.68)
        entity: "Frank"
        sentence: "!SC_LETYOUIN"
        duration: 1.5
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 1.5
        spawnflags: 5
    }

    BuckshotItem {
        position: Qt.vector3d(-13.68, 7.56, -30.12)
    }

    Scientist {
        targetname: "Frank"
        position: Qt.vector3d(-12.96, 7.2, -28.72)
        eulerRotation: Qt.vector3d(0, 102, 0)
        modelBody: 1
        spawnflags: 2
    }

    Spark {
        targetname: "comp1"
        position: Qt.vector3d(-16.16, 7.92, -29.88)
        spawnflags: 32
    }

    Spark {
        targetname: "comp2"
        position: Qt.vector3d(-16.16, 8, -28.88)
        spawnflags: 32
    }

    Spark {
        targetname: "comp2"
        position: Qt.vector3d(-16.28, 7.8, -28.6)
        spawnflags: 32
    }

    Spark {
        targetname: "comp3"
        position: Qt.vector3d(-16.16, 7.76, -27.44)
        spawnflags: 32
    }

    Spark {
        targetname: "comp3"
        position: Qt.vector3d(-16.16, 8.24, -27.68)
        spawnflags: 32
    }

    Spark {
        targetname: "comp5"
        position: Qt.vector3d(-16.32, 7.88, -27.44)
        spawnflags: 32
    }

    Spark {
        targetname: "comp5"
        position: Qt.vector3d(-16.32, 8.12, -27.84)
        spawnflags: 32
    }

    Spark {
        targetname: "comp4"
        position: Qt.vector3d(-16.32, 7.96, -29.8)
        spawnflags: 32
    }

    Spark {
        targetname: "comp6"
        position: Qt.vector3d(-18.08, 7.96, -31.6)
        spawnflags: 32
    }

    Spark {
        targetname: "comp6"
        position: Qt.vector3d(-18.08, 8.12, -31.28)
        spawnflags: 32
    }

    Spark {
        targetname: "comp7"
        position: Qt.vector3d(-18.08, 8.12, -30.52)
        spawnflags: 32
    }

    Spark {
        targetname: "comp7"
        position: Qt.vector3d(-18.2, 7.84, -30.44)
        spawnflags: 32
    }

    Spark {
        targetname: "comp8"
        position: Qt.vector3d(-18.08, 8.12, -29.36)
        spawnflags: 32
    }

    Spark {
        targetname: "comp10"
        position: Qt.vector3d(-18.24, 7.92, -29.24)
        spawnflags: 32
    }

    Spark {
        targetname: "comp9"
        position: Qt.vector3d(-18.24, 7.88, -31.52)
        spawnflags: 32
    }

    Spark {
        targetname: "comp11"
        position: Qt.vector3d(-12.36, 7.88, -32.32)
        spawnflags: 32
    }

    Spark {
        targetname: "comp11"
        position: Qt.vector3d(-12.36, 8.12, -32.44)
        spawnflags: 32
    }

    Spark {
        targetname: "comp12"
        position: Qt.vector3d(-12.36, 7.92, -31.12)
        spawnflags: 32
    }

    Spark {
        targetname: "comp13"
        position: Qt.vector3d(-12.36, 7.96, -30.28)
        spawnflags: 32
    }

    Spark {
        targetname: "comp13"
        position: Qt.vector3d(-12.36, 7.84, -29.88)
        spawnflags: 32
    }

    Headcrab {
        position: Qt.vector3d(-8.96, 7.22, -22.8)
        eulerRotation: Qt.vector3d(0, 102, 0)
    }

    Headcrab {
        position: Qt.vector3d(-8.88, 7.22, -25.44)
        eulerRotation: Qt.vector3d(0, 56, 0)
    }

    RelayTrigger {
        targetname: "vort1relay"
        target: "sci_ms"
        position: Qt.vector3d(-16.96, 7.36, -32)
        triggerstate: 1
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "vort3relay"
        target: "sci_ms"
        position: Qt.vector3d(-18.16, 7.36, -26.72)
        triggerstate: 1
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "vort2relay"
        target: "sci_ms"
        position: Qt.vector3d(-16.96, 7.36, -28.8)
        triggerstate: 1
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crab1relay"
        target: "sci_ms"
        position: Qt.vector3d(-17.2, 7.36, -29.6)
        triggerstate: 1
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crab2relay"
        target: "sci_ms"
        position: Qt.vector3d(-18.88, 7.36, -29.84)
        triggerstate: 1
        spawnflags: 1
    }

    MultiSource {
        targetname: "sci_ms"
        target: "opendoor"
        position: Qt.vector3d(-14.72, 7.76, -27.36)
    }

    OnceTrigger {
        body: map.model_88
        target: "2ndsentence"
    }

    ScriptedSentence {
        targetname: "2ndsentence"
        position: Qt.vector3d(-12.56, 7.2, -28.06)
        entity: "Frank"
        sentence: "!SC_TRACK"
        duration: 3
        refire: -1
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 29.1
        spawnflags: 5
    }

    Button {
        body: map.model_89
        targetname: "glassdoorbut"
        target: "glassdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 5
        spawnflags: 1
        mins: Qt.vector3d(-13.38, 7.52, -27.42)
        maxs: Qt.vector3d(-13.3, 7.61, -27.34)
    }

    Wall {
        body: map.model_90
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_92
        target: "freezerdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 5
        spawnflags: 1
        mins: Qt.vector3d(-11.78, 7.52, -27.74)
        maxs: Qt.vector3d(-11.7, 7.61, -27.66)
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_94
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MusicTarget {
        targetname: "suspense"
        position: Qt.vector3d(-11.2, 7.76, -28.08)
        health: 8
    }
}
