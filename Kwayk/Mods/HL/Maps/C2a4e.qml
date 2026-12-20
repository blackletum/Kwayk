import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Questionable Ethics"
    skyname: "desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a4e/maps/lightmap.png")
    }

    Assets.C2a4e_map {
        id: map
    }

    Assets.C2a4e_map_hull0 {
        id: hull
    }

    Assets.C2a4e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4e/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(2.88, 1.84, -6.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Door {
        body: map.model_1
        targetname: "lab4doors1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(-7.52, 2.56, 0.8)
        maxs: Qt.vector3d(-6.72, 3.84, 0.88)
    }

    Door {
        body: map.model_2
        targetname: "lab4doors1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(-6.72, 2.56, 0.8)
        maxs: Qt.vector3d(-5.92, 3.84, 0.88)
    }

    MultipleTrigger {
        body: map.model_3
        target: "lab4doors1"
        wait: 5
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

    Breakable {
        body: map.model_7
        globalname: "c2a4glass5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(5.48, 5.76, 0.96)
        maxs: Qt.vector3d(6.2, 6.4, 1.92)
    }

    Breakable {
        body: map.model_8
        globalname: "c2a4glass6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(5.48, 5.76, -0.8)
        maxs: Qt.vector3d(6.2, 6.4, 0.8)
    }

    Breakable {
        body: map.model_9
        globalname: "c2a4glass7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(5.48, 5.76, -1.92)
        maxs: Qt.vector3d(6.2, 6.4, -0.96)
    }

    Breakable {
        body: map.model_10
        globalname: "c2a4glass4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(6.6, 4.48, -2.56)
        maxs: Qt.vector3d(7, 5.12, -1.28)
    }

    Breakable {
        body: map.model_11
        globalname: "c2a4glass3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(6.6, 4.48, -0.8)
        maxs: Qt.vector3d(7, 5.12, 0.8)
    }

    Breakable {
        body: map.model_12
        globalname: "c2a4glass2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(6.6, 4.48, 1.28)
        maxs: Qt.vector3d(7, 5.12, 2.56)
    }

    Breakable {
        body: map.model_13
        globalname: "c2a4glass1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(7.36, 2.96, -0.8)
        maxs: Qt.vector3d(8.8, 3.96, 0.8)
    }

    Breakable {
        body: map.model_14
        globalname: "c2a4glass8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(1.28, 6.72, 0.96)
        maxs: Qt.vector3d(5.28, 6.88, 1.92)
    }

    Breakable {
        body: map.model_15
        globalname: "c2a4glass10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(1.28, 6.72, -1.92)
        maxs: Qt.vector3d(5.28, 6.88, -0.96)
    }

    Breakable {
        body: map.model_16
        globalname: "c2a4glass9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(1.28, 6.72, -0.48)
        maxs: Qt.vector3d(5.28, 6.88, 0.48)
    }

    ChangeLevelTrigger {
        body: map.model_17
        nextMap: "c2a4d"
        landmark: "lm1"
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(0.32, 0.8, -13.44)
    }

    Illusionary {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_22
        targetname: "lab4doors2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(-7.52, 2.56, 10)
        maxs: Qt.vector3d(-6.72, 3.84, 10.08)
    }

    Door {
        body: map.model_23
        targetname: "lab4doors2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(-6.72, 2.56, 10)
        maxs: Qt.vector3d(-5.92, 3.84, 10.08)
    }

    MultipleTrigger {
        body: map.model_24
        target: "lab4doors2"
        wait: 5
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_29
        targetname: "ster1doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        lip: 0.1
        wait: -1
        dmg: 4000
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-8.44, 2.72, 7.84)
        maxs: Qt.vector3d(-8.36, 4, 8.64)
    }

    MultiManager {
        targetname: "ster1_mma"
        position: Qt.vector3d(-9.12, 4.16, 7.84)
        targets: [{ name: "ster1_hurt#1", delay: 20 }, { name: "ster1_hurt", delay: 16 }, { name: "ster1doors#1", delay: 24.5 }, { name: "ster1doors", delay: 0 }, { name: "ster1_deathsound#1", delay: 16 }, { name: "ster1_deathsound", delay: 10 }, { name: "ster1_light#1", delay: 24.5 }, { name: "ster1_light", delay: 0 }, { name: "ster1alarm#1", delay: 10 }, { name: "ster1alarm", delay: 0 }, { name: "ster1gun", delay: 3 }]
    }

    Door {
        body: map.model_30
        targetname: "ster1doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2
        lip: 0
        wait: -1
        dmg: 4000
        movesnd: 2
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-7.56, 2.56, 1.2)
        maxs: Qt.vector3d(-5.88, 3.92, 1.36)
    }

    AmbientGeneric {
        targetname: "ster1alarm"
        position: Qt.vector3d(-8.8, 3.68, 6.64)
        message: "ambience/siren.wav"
        looped: true
        health: 8
        fadeout: 70
        spawnflags: 24
    }

    MultiManager {
        targetname: "ster1seq"
        position: Qt.vector3d(-6.72, 3.04, 2.88)
        targets: [{ name: "ster1seq_talk1", delay: 0 }, { name: "bs_2_b", delay: 0.4 }, { name: "bs_1_b", delay: 0.4 }, { name: "cagebreak1", delay: 0 }, { name: "ster1button", delay: 0.5 }]
    }

    BarneyDead {
        position: Qt.vector3d(-3.68, 2.88, 4.64)
        eulerRotation: Qt.vector3d(0, -42, 0)
        pose: 1
    }

    Door {
        body: map.model_31
        targetname: "ster1doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        lip: 0.1
        wait: 4
        dmg: 4000
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-8.42, 3.44, 7.84)
        maxs: Qt.vector3d(-8.38, 3.68, 8.64)
    }

    Door {
        body: map.model_32
        targetname: "ldoors1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        lip: 0.08
        wait: -1
        dmg: 50
        movesnd: 2
        stopsnd: 4
        lockedSound: 2
        unlockedSound: 3
        spawnflags: 544
        mins: Qt.vector3d(-0.4, 1.28, 8.64)
        maxs: Qt.vector3d(-0.24, 2.56, 9.28)
    }

    OnceTrigger {
        body: map.model_33
        target: "ldoors1"
    }

    OnceTrigger {
        body: map.model_34
        target: "ldoors2"
    }

    Door {
        body: map.model_35
        targetname: "alescdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 2
        stopsnd: 4
        spawnflags: 512
        mins: Qt.vector3d(-4.72, 0, 24.48)
        maxs: Qt.vector3d(-4.64, 1.28, 25.28)
    }

    Door {
        body: map.model_36
        targetname: "alescdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 2
        stopsnd: 4
        spawnflags: 512
        mins: Qt.vector3d(-4.72, 0, 25.28)
        maxs: Qt.vector3d(-4.64, 1.28, 26.08)
    }

    Door {
        body: map.model_37
        targetname: "ster1doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2
        lip: 0
        wait: -1
        dmg: 4000
        movesnd: 2
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-7.56, 2.56, 9.52)
        maxs: Qt.vector3d(-5.88, 3.92, 9.68)
    }

    Door {
        body: map.model_38
        targetname: "breakoutblastdoora"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2
        lip: 0.04
        wait: -1
        dmg: 4000
        movesnd: 2
        stopsnd: 6
        spawnflags: 545
        mins: Qt.vector3d(-9.16, 0, 26.56)
        maxs: Qt.vector3d(-7.48, 1.36, 26.72)
    }

    MultipleTrigger {
        body: map.model_39
        target: "alescdoors"
        wait: 5
    }

    ChangeLevelTrigger {
        body: map.model_40
        nextMap: "c2a4f"
        landmark: "lm2"
    }

    InfoLandmark {
        targetname: "lm2"
        position: Qt.vector3d(-18.88, 2.72, 3.68)
    }

    Headcrab {
        position: Qt.vector3d(-15.04, 0.48, 7.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Headcrab {
        position: Qt.vector3d(-14.56, 0.48, 7.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Headcrab {
        position: Qt.vector3d(-14.56, 0.48, 3.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Headcrab {
        position: Qt.vector3d(-15.04, 0.48, 3.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Headcrab {
        position: Qt.vector3d(-11.36, 0.48, 3.84)
        eulerRotation: Qt.vector3d(0, 94, 0)
    }

    Headcrab {
        position: Qt.vector3d(-11.68, 0.48, 7.68)
        eulerRotation: Qt.vector3d(0, 94, 0)
    }

    Headcrab {
        position: Qt.vector3d(-11.2, 0.48, 7.68)
        eulerRotation: Qt.vector3d(0, 94, 0)
    }

    HumanGrunt {
        targetname: "grunt3"
        netname: "squad_lobby"
        position: Qt.vector3d(0.96, 2.24, 5.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 128
    }

    HumanGrunt {
        netname: "squad_lobby"
        position: Qt.vector3d(-0.32, 2.72, 1.76)
        eulerRotation: Qt.vector3d(0, -41, 0)
        triggerCondition: 10
        triggerTarget: "gruntseq1"
        spawnflags: 32
    }

    HumanGrunt {
        target: "grunt1a"
        netname: "squad_lobby"
        position: Qt.vector3d(4.96, 1.28, 0.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
        weapons: 8
    }

    Door {
        body: map.model_41
        targetname: "ldoors1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        lip: 0.08
        wait: -1
        dmg: 50
        movesnd: 2
        stopsnd: 4
        lockedSound: 2
        unlockedSound: 3
        spawnflags: 544
        mins: Qt.vector3d(-0.4, 1.28, 9.28)
        maxs: Qt.vector3d(-0.24, 2.56, 9.92)
    }

    Door {
        body: map.model_42
        targetname: "ldoors2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        lip: 0.08
        wait: -1
        dmg: 50
        movesnd: 2
        stopsnd: 4
        lockedSound: 2
        unlockedSound: 3
        spawnflags: 512
        mins: Qt.vector3d(-3.6, 0, -0.64)
        maxs: Qt.vector3d(-3.44, 1.28, 0)
    }

    Door {
        body: map.model_43
        targetname: "ldoors2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        lip: 0.08
        wait: -1
        dmg: 50
        movesnd: 2
        stopsnd: 4
        lockedSound: 2
        unlockedSound: 3
        spawnflags: 512
        mins: Qt.vector3d(-3.6, 0, 0)
        maxs: Qt.vector3d(-3.44, 1.28, 0.64)
    }

    Door {
        body: map.model_44
        targetname: "psychodoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        lip: 0.08
        wait: -1
        dmg: 50
        movesnd: 2
        stopsnd: 4
        lockedSound: 2
        unlockedSound: 3
        spawnflags: 512
        mins: Qt.vector3d(-10.04, 0, 14.96)
        maxs: Qt.vector3d(-9.96, 1.28, 15.76)
    }

    InfoLandmark {
        targetname: "lm4"
        position: Qt.vector3d(-21.12, 1.92, 15.36)
    }

    EnvSound {
        position: Qt.vector3d(0.32, 2.08, -8.64)
        radius: 3.2
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(5.44, 2.08, -4.8)
        radius: 0.72
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(5.44, 2.08, -2.88)
        radius: 1.28
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(5.44, 2.08, 2.88)
        radius: 1.28
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(5.44, 2.08, 4.8)
        radius: 0.72
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(0.96, 3.04, 5.44)
        radius: 0.72
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(0.96, 3.36, 3.36)
        radius: 1.28
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(-1.12, 3.36, -0.48)
        radius: 1.28
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(-2.08, 3.36, -2.56)
        radius: 0.72
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(0.32, 2.08, 0)
        radius: 1.28
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(-4.64, 0.96, 0)
        radius: 0.72
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-15.68, 0.96, 11.2)
        radius: 0.72
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-15.68, 0.96, 19.52)
        radius: 0.72
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-16.96, 1.92, 11.2)
        radius: 0.72
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-21.76, 1.92, 15.36)
        radius: 3.2
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-18.88, 2.24, 5.76)
        radius: 1.28
        roomtype: 11
    }

    Scientist {
        targetname: "pyscho_sci1"
        position: Qt.vector3d(-18, 0.16, 16.24)
        eulerRotation: Qt.vector3d(0, -16, 0)
        triggerCondition: 4
        triggerTarget: "scientist_die1_relay"
        spawnflags: 2
    }

    Scientist {
        targetname: "pyscho_sci2"
        position: Qt.vector3d(-18, 0.16, 14.48)
        eulerRotation: Qt.vector3d(0, -176, 0)
        modelBody: 2
        triggerCondition: 4
        triggerTarget: "scientist_die2_relay"
        spawnflags: 2
    }

    Door {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 2
        stopsnd: 4
        spawnflags: 512
        mins: Qt.vector3d(-18.48, 0, 14.96)
        maxs: Qt.vector3d(-18.32, 1.28, 15.76)
    }

    Door {
        body: map.model_46
        targetname: "eyescandoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.8
        lip: 0.08
        wait: 3
        dmg: 20
        movesnd: 2
        stopsnd: 4
        lockedSound: 2
        spawnflags: 512
        mins: Qt.vector3d(8.88, 1.28, -0.64)
        maxs: Qt.vector3d(9.04, 2.56, 0)
    }

    Door {
        body: map.model_47
        targetname: "eyescandoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.8
        lip: 0.08
        wait: 3
        dmg: 20
        movesnd: 2
        stopsnd: 4
        lockedSound: 2
        spawnflags: 512
        mins: Qt.vector3d(8.88, 1.28, 0)
        maxs: Qt.vector3d(9.04, 2.56, 0.64)
    }

    MultipleTrigger {
        body: map.model_48
        target: "rotdoor"
        wait: 4
    }

    ChangeLevelTrigger {
        body: map.model_49
        nextMap: "c2a4g"
        landmark: "c2a4e-c2a4g"
    }

    InfoLandmark {
        targetname: "c2a4e-c2a4g"
        position: Qt.vector3d(11.28, 2.08, 0)
    }

    RotatingDoor {
        body: map.model_50
        targetname: "rotdoor"
        globalname: "c2a4e_rotdoor"
        position: Qt.vector3d(10.88, 1.68, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 40
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 48
    }

    RotatingDoor {
        body: map.model_51
        targetname: "rotdoor"
        globalname: "c2a4e_rotdoorglass"
        position: Qt.vector3d(10.88, 1.98, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 40
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 48
        rendermode: 2
        renderamt: 110
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        target: "grunt2a"
        netname: "squad_lobby"
        position: Qt.vector3d(5.92, 1.28, 0.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "grunt1a"
        target: "grunt1b"
        position: Qt.vector3d(4.96, 1.6, 1.28)
    }

    PathCorner {
        targetname: "grunt1b"
        target: "grunt1a"
        position: Qt.vector3d(4.96, 1.6, 8.16)
    }

    PathCorner {
        targetname: "grunt2b"
        target: "grunt2a"
        position: Qt.vector3d(5.92, 1.6, 8.16)
    }

    PathCorner {
        targetname: "grunt2a"
        target: "grunt2b"
        position: Qt.vector3d(5.92, 1.6, 1.28)
    }

    PathCorner {
        targetname: "grunt4b"
        target: "grunt4a"
        position: Qt.vector3d(-4, 0.48, 23.6)
    }

    PathCorner {
        targetname: "grunt5b"
        target: "grunt5a"
        position: Qt.vector3d(-3.04, 0.48, 23.6)
    }

    PathCorner {
        targetname: "grunt4a"
        target: "grunt4b"
        position: Qt.vector3d(-4, 1.6, 12.96)
    }

    HumanGrunt {
        target: "grunt4a"
        position: Qt.vector3d(-4, 1.28, 12.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 4
    }

    HumanGrunt {
        target: "grunt5a"
        position: Qt.vector3d(-3.04, 1.28, 12.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 4
    }

    PathCorner {
        targetname: "grunt5a"
        target: "grunt5b"
        position: Qt.vector3d(-3.04, 1.6, 12.96)
    }

    Rotating {
        body: map.model_54
        targetname: "psychobot"
        position: Qt.vector3d(-13.12, 0.8, 15.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        dmg: 1000
        message: "ambience/zapmachine.wav"
        looped: true
        volume: 10
        spawnflags: 145
    }

    Beam {
        position: Qt.vector3d(-13.12, 1.88, 14.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "psychobeam1a"
        lightningEnd: "psychobeam1b"
        life: 0.4
        strikeTime: 3.9
        boltWidth: 20
        noiseAmplitude: 64
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0000fa"
        spawnflags: 33
    }

    Beam {
        position: Qt.vector3d(-13.12, 1.88, 16.32)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "psychobeam2a"
        lightningEnd: "psychobeam2b"
        life: 0.3
        strikeTime: 4.5
        boltWidth: 20
        noiseAmplitude: 64
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0000fa"
        spawnflags: 33
    }

    InfoTarget {
        targetname: "psychobeam2a"
        position: Qt.vector3d(-13.12, 1.88, 15.6)
    }

    InfoTarget {
        targetname: "psychobeam1a"
        position: Qt.vector3d(-13.12, 1.88, 15.12)
    }

    InfoTarget {
        targetname: "psychobeam2b"
        position: Qt.vector3d(-13.6, 0.96, 18)
    }

    InfoTarget {
        targetname: "psychobeam1b"
        position: Qt.vector3d(-12.64, 0.76, 12.76)
    }

    InfoTarget {
        targetname: "psychobeam2c"
        position: Qt.vector3d(-12.56, 0.8, 17.92)
    }

    Beam {
        position: Qt.vector3d(-12.8, 1.88, 16.32)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "psychobeam2a"
        lightningEnd: "psychobeam2c"
        life: 0.3
        strikeTime: 5
        boltWidth: 20
        noiseAmplitude: 64
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0000fa"
        spawnflags: 33
    }

    InfoTarget {
        targetname: "psychobeam1c"
        position: Qt.vector3d(-13.64, 1.24, 12.56)
    }

    Beam {
        position: Qt.vector3d(-12.8, 1.88, 14.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "psychobeam1a"
        lightningEnd: "psychobeam1c"
        life: 0.4
        strikeTime: 4.9
        boltWidth: 20
        noiseAmplitude: 64
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0000fa"
        spawnflags: 33
    }

    Beam {
        position: Qt.vector3d(-13.44, 1.88, 16.32)
        source: "sprites/laserbeam.png"
        lightningStart: "psychobeam2a"
        lightningEnd: "psychobeam2b"
        life: 0.3
        strikeTime: 4.5
        boltWidth: 30
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0096fa"
        spawnflags: 33
    }

    Beam {
        position: Qt.vector3d(-12.48, 1.88, 16.32)
        source: "sprites/laserbeam.png"
        lightningStart: "psychobeam2a"
        lightningEnd: "psychobeam2c"
        life: 0.3
        strikeTime: 5
        boltWidth: 30
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0096fa"
        spawnflags: 33
    }

    Beam {
        position: Qt.vector3d(-13.44, 1.88, 14.44)
        source: "sprites/laserbeam.png"
        lightningStart: "psychobeam1a"
        lightningEnd: "psychobeam1b"
        life: 0.4
        strikeTime: 3.9
        boltWidth: 30
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0096fa"
        spawnflags: 33
    }

    Beam {
        position: Qt.vector3d(-12.48, 1.88, 14.44)
        source: "sprites/laserbeam.png"
        lightningStart: "psychobeam1a"
        lightningEnd: "psychobeam1c"
        life: 0.4
        strikeTime: 4.9
        boltWidth: 30
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#0096fa"
        spawnflags: 33
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.12, -0.08, 17.64)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.12, -0.08, 13.08)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    Scientist {
        targetname: "pyscho_sci3"
        position: Qt.vector3d(-16.96, 0.16, 16.32)
        eulerRotation: Qt.vector3d(0, 87, 0)
        modelBody: 3
        triggerCondition: 4
        triggerTarget: "scientist_die3_relay"
        spawnflags: 2
    }

    Button {
        body: map.model_55
        target: "psychobot"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 0
        sounds: 9
        spawnflags: 97
        mins: Qt.vector3d(-11.04, 0.32, 16.24)
        maxs: Qt.vector3d(-10.88, 0.48, 16.56)
    }

    Rotating {
        body: map.model_56
        targetname: "psychobot"
        position: Qt.vector3d(-13.12, 1.12, 15.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 90
        fanfriction: 20
        dmg: 1000
        message: "ambience/zapmachine.wav"
        looped: true
        volume: 10
        spawnflags: 147
    }

    InfoDecal {
        position: Qt.vector3d(-12.4, -0.32, 14.28)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.72, -0.16, 15.33)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.49, 0.48, 16.96)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.62, -0.32, 16.8)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.25, 0.03, 17.59)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.86, 0.17, 12.96)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.21, 0.82, 12.76)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.77, 0.79, 13.27)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.83, 0, 14.67)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.04, -0.09, 16.36)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.71, 0, 16.53)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.86, -0.32, 14.06)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.22, -0.16, 15.38)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.32, -0.32, 16.41)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.71, -0.32, 16.52)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.73, 0, 17.76)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.46, 0.9, 17.99)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.16, 0.74, 16.01)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.08, 0.56, 14.72)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.04, 0.25, 15.31)
        source: "decals/_bloodhand2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.67, 0.36, 13.55)
        source: "decals/_bloodhand3.png"
    }

    ScientistDead {
        position: Qt.vector3d(-12.48, -0.16, 15.6)
        eulerRotation: Qt.vector3d(0, 62, 0)
        modelBody: -1
    }

    InfoDecal {
        position: Qt.vector3d(-12.47, -0.16, 15.56)
        source: "decals/_bigblood2.png"
    }

    Spark {
        position: Qt.vector3d(-18.7, 1.76, 17.46)
    }

    Breakable {
        body: map.model_57
        targetname: "laserwall"
        target: "explode"
        globalname: "c2a4laserwall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5000
        material: 4
        mins: Qt.vector3d(-18.56, 4.8, 14.08)
        maxs: Qt.vector3d(-18.4, 6.24, 16.48)
    }

    Illusionary {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-18.52, 4.96, 16.96)
        maxs: Qt.vector3d(-18.44, 5.92, 17.6)
    }

    Illusionary {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-18.52, 4.96, 13.12)
        maxs: Qt.vector3d(-18.44, 5.92, 13.76)
    }

    MonsterMaker {
        targetname: "lastgrunt"
        position: Qt.vector3d(5.44, 1.6, 8)
        eulerRotation: Qt.vector3d(0, -5, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 5
    }

    ScriptedSequence {
        target: "eyescandoors_mm"
        position: Qt.vector3d(6.6, 1.28, 1.04)
        entity: "monster_scientist"
        play: "retina"
        moveTo: 2
        radius: 1.44
        angle: 270
        spawnflags: 96
    }

    ScriptedSequence {
        target: "lastgrunt"
        position: Qt.vector3d(-13.12, 0, 0.96)
        entity: "monster_scientist"
        radius: 10.24
        angle: 274
    }

    BuckshotItem {
        position: Qt.vector3d(0.64, 1.76, -1.44)
    }

    ScriptedSequence {
        targetname: "gruntseq1"
        position: Qt.vector3d(0.8, 2.56, 2.88)
        entity: "grunt3"
        moveTo: 2
        radius: 5.12
        angle: 304
        spawnflags: 64
    }

    HumanGrunt {
        targetname: "stairsgrunt2"
        position: Qt.vector3d(-16.32, 0, 19.52)
        eulerRotation: Qt.vector3d(0, -87, 0)
        spawnflags: 130
    }

    ScriptedSequence {
        targetname: "stairsgrunt"
        position: Qt.vector3d(-14.24, 0, 19.52)
        entity: "stairsgrunt2"
        moveTo: 2
        radius: 5.12
        angle: 231
        spawnflags: 98
    }

    HealthCharger {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-9.6, 3.04, 8.56)
        maxs: Qt.vector3d(-9.28, 3.52, 8.64)
    }

    HealthCharger {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-17.44, 0.32, 14.08)
        maxs: Qt.vector3d(-17.12, 0.8, 14.16)
    }

    HealthCharger {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-17.92, 0.32, 10.08)
        maxs: Qt.vector3d(-17.6, 0.8, 10.16)
    }

    Breakable {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-18.08, 0, 10.4)
        maxs: Qt.vector3d(-17.44, 0.64, 11.04)
    }

    Breakable {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-18.08, 0, 11.04)
        maxs: Qt.vector3d(-17.44, 1.28, 11.68)
    }

    Breakable {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-17.44, 0, 10.4)
        maxs: Qt.vector3d(-16.8, 1.92, 11.04)
    }

    Breakable {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-17.44, 0, 11.36)
        maxs: Qt.vector3d(-16.8, 0.64, 12)
    }

    MultipleTrigger {
        body: map.model_69
        target: "eyescandoors"
        wait: 3
        master: "eyescandoors_ms"
    }

    MultiSource {
        targetname: "eyescandoors_ms"
        position: Qt.vector3d(8.16, 1.92, 0.48)
    }

    RelayTrigger {
        targetname: "eyescandoors_relay"
        target: "eyescandoors_ms"
        position: Qt.vector3d(7.84, 1.92, 0.32)
        triggerstate: 1
        killtarget: "ret_button"
    }

    MultiManager {
        targetname: "eyescandoors_mm"
        position: Qt.vector3d(7.84, 1.92, 0.64)
        targets: [{ name: "eyescandoors", delay: 1 }, { name: "scanner", delay: 0 }, { name: "eyescandoors_relay", delay: 4 }]
    }

    ArmorCharger {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(6.96, 1.6, -2.08)
        maxs: Qt.vector3d(7.04, 2.08, -1.76)
    }

    Wall {
        body: map.model_71
        targetname: "scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "scanner"
        position: Qt.vector3d(8.64, 2.08, 0.96)
        message: "buttons/button3.wav"
        soundLength: 0.3
        health: 10
        spawnflags: 56
    }

    GlockclipItem {
        position: Qt.vector3d(-19.68, 0, 11.52)
    }

    GlockclipItem {
        position: Qt.vector3d(-19.04, 0, 10.4)
    }

    Button {
        body: map.model_72
        target: "psychodoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-10.12, 0.49, 15.81)
        maxs: Qt.vector3d(-10.08, 0.63, 15.96)
    }

    Breakable {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-18.72, 0, 10.72)
        maxs: Qt.vector3d(-18.08, 0.64, 11.36)
    }

    Breakable {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-19.2, 0, 11.36)
        maxs: Qt.vector3d(-18.56, 1.28, 12)
    }

    ChangeLevelTrigger {
        body: map.model_75
        nextMap: "c2a4f"
        landmark: "lm4"
        spawnflags: 2
    }

    HumanGrunt {
        position: Qt.vector3d(-14.72, 0, 25.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 6
    }

    HumanGrunt {
        position: Qt.vector3d(-15.2, 0, 26.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
        weapons: 5
        spawnflags: 6
    }

    HumanGrunt {
        position: Qt.vector3d(-14.24, 0, 26.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 6
    }

    Light {
        targetname: "crabglass_lights"
        position: Qt.vector3d(-13.12, 1.92, 7.68)
        style: 32
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    Light {
        targetname: "crabglass_lights"
        position: Qt.vector3d(-13.12, 1.92, 3.84)
        style: 32
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "crabglass_sound"
        position: Qt.vector3d(-13.92, 0.24, 5.76)
        message: "ambience/siren.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    Beam {
        position: Qt.vector3d(-14.96, 1.05, 7.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper1a"
        lightningEnd: "crabzapper1b"
        life: 0.7
        strikeTime: 6.5
        boltWidth: 5
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0432ac"
        spawnflags: 49
    }

    InfoTarget {
        targetname: "crabzapper1a"
        position: Qt.vector3d(-14.64, 1.05, 7.36)
    }

    InfoTarget {
        targetname: "crabzapper1b"
        position: Qt.vector3d(-14.64, 1.05, 8)
    }

    Beam {
        position: Qt.vector3d(-14.64, 1.05, 7.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper1a"
        lightningEnd: "crabzapper1b"
        life: 0.7
        strikeTime: 6.5
        boltWidth: 10
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#a6befd"
        spawnflags: 385
    }

    InfoTarget {
        targetname: "crabzapper2b"
        position: Qt.vector3d(-14.64, 1.05, 4.16)
    }

    InfoTarget {
        targetname: "crabzapper2a"
        position: Qt.vector3d(-14.64, 1.05, 3.52)
    }

    Beam {
        position: Qt.vector3d(-14.64, 1.05, 3.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper2a"
        lightningEnd: "crabzapper2b"
        life: 0.7
        strikeTime: 7
        boltWidth: 10
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#a6befd"
        spawnflags: 385
    }

    Beam {
        position: Qt.vector3d(-14.96, 1.05, 3.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper2a"
        lightningEnd: "crabzapper2b"
        life: 0.7
        strikeTime: 7
        boltWidth: 5
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0432ac"
        spawnflags: 49
    }

    InfoTarget {
        targetname: "crabzapper3b"
        position: Qt.vector3d(-11.6, 1.05, 4.16)
    }

    InfoTarget {
        targetname: "crabzapper3a"
        position: Qt.vector3d(-11.6, 1.05, 3.52)
    }

    Beam {
        position: Qt.vector3d(-11.6, 1.05, 3.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper3a"
        lightningEnd: "crabzapper3b"
        life: 0.7
        strikeTime: 6
        boltWidth: 10
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#a6befd"
        spawnflags: 385
    }

    Beam {
        position: Qt.vector3d(-11.28, 1.05, 3.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper3a"
        lightningEnd: "crabzapper3b"
        life: 0.7
        strikeTime: 6
        boltWidth: 5
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0432ac"
        spawnflags: 49
    }

    InfoTarget {
        targetname: "crabzapper4b"
        position: Qt.vector3d(-11.6, 1.05, 8)
    }

    InfoTarget {
        targetname: "crabzapper4a"
        position: Qt.vector3d(-11.6, 1.05, 7.36)
    }

    Beam {
        position: Qt.vector3d(-11.6, 1.05, 7.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper4a"
        lightningEnd: "crabzapper4b"
        life: 0.7
        strikeTime: 5
        boltWidth: 10
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#a6befd"
        spawnflags: 385
    }

    Beam {
        position: Qt.vector3d(-11.28, 1.05, 7.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper4a"
        lightningEnd: "crabzapper4b"
        life: 0.7
        strikeTime: 5
        boltWidth: 5
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0432ac"
        spawnflags: 49
    }

    Door {
        body: map.model_76
        targetname: "ster1_light"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 9
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-10, 4.38, 7.74)
        maxs: Qt.vector3d(-9.92, 4.46, 7.82)
    }

    Light {
        targetname: "ster1_light"
        position: Qt.vector3d(-9.96, 4.28, 7.78)
        style: 33
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "scientist_hide_seq_a"
        target: "scientist_hide_seq_c"
        position: Qt.vector3d(5.44, 1.28, 4.32)
        entity: "monster_scientist"
        moveTo: 2
        radius: 8
        angle: 95
        spawnflags: 96
    }

    TripmineMine {
        position: Qt.vector3d(-21.68, 0.32, 11.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    RelayTrigger {
        targetname: "gruntsquad_relay"
        target: "gruntsquad_seq2"
        position: Qt.vector3d(-15.2, 0.32, 25.6)
        triggerstate: 1
        delay: 29
    }

    Breakable {
        body: map.model_77
        targetname: "table_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-8.08, 2.57, 3.92)
        maxs: Qt.vector3d(-7.28, 2.96, 5.68)
    }

    Door {
        body: map.model_78
        targetname: "cagedoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.02
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 544
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-4.92, 2.56, 4.16)
        maxs: Qt.vector3d(-4.84, 4.08, 5.12)
    }

    Door {
        body: map.model_79
        targetname: "cagedoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.02
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 544
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-4.92, 2.56, 5.76)
        maxs: Qt.vector3d(-4.84, 4.08, 6.72)
    }

    ScriptedSequence {
        targetname: "scientist_hide_seq_c"
        target: "scientist_hide_seq_d"
        position: Qt.vector3d(3.84, 1.28, 8.64)
        entity: "monster_scientist"
        moveTo: 2
        radius: 8
        angle: 227
        spawnflags: 96
    }

    ScriptedSentence {
        targetname: "psycho_talk_a"
        position: Qt.vector3d(-17.68, 0.16, 16.24)
        entity: "pyscho_sci1"
        sentence: "!SC_1PSURG"
        listener: "player"
        duration: 5.7
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 5.8
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "psycho_talk_b"
        position: Qt.vector3d(-17.68, 0.16, 14.48)
        entity: "pyscho_sci2"
        sentence: "!SC_2PSURG"
        listener: "player"
        duration: 5.6
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 5.7
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "psycho_talk_c"
        position: Qt.vector3d(-16.64, 0.16, 16.32)
        entity: "pyscho_sci3"
        sentence: "!SC_3PSURG"
        listener: "player"
        duration: 6.8
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 6.9
        spawnflags: 4
    }

    MultiManager {
        targetname: "psycho_talk_mm"
        position: Qt.vector3d(-17.92, 0.16, 15.36)
        targets: [{ name: "psycho_talk_c", delay: 0 }, { name: "psycho_talk_b", delay: 12.5 }, { name: "psycho_talk_a", delay: 6.8 }]
    }

    OnceTrigger {
        body: map.model_80
        target: "psycho_talk_mm"
    }

    TripmineMine {
        position: Qt.vector3d(-12.96, 0.24, 26.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-12.96, 0.88, 28.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_81
        targetname: "breakouttubes"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        lip: 1.28
        wait: 4
        movesnd: 5
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-7.68, -0.16, 29.44)
        maxs: Qt.vector3d(-6.32, 2.56, 30.72)
    }

    Illusionary {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    AlienGrunt {
        position: Qt.vector3d(-7.04, -1.28, 30.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 34
    }

    Door {
        body: map.model_84
        targetname: "breakouttubes"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        lip: 1.28
        wait: 4
        movesnd: 5
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-16.72, -0.16, 29.44)
        maxs: Qt.vector3d(-15.36, 2.56, 30.72)
    }

    Illusionary {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    AlienGrunt {
        position: Qt.vector3d(-16, -1.28, 30.08)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 2
    }

    TripmineMine {
        position: Qt.vector3d(-15.92, 0.24, 28.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-13.52, 0.88, 28.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Breakable {
        body: map.model_87
        targetname: "breakout_compa"
        target: "breakout_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 6
        mins: Qt.vector3d(-13.44, 0, 28.48)
        maxs: Qt.vector3d(-12.8, 1.28, 29.12)
    }

    MultiManager {
        targetname: "breakout_mm"
        position: Qt.vector3d(-11.92, 1.04, 29.44)
        targets: [{ name: "breakoutblastdoora#1", delay: 12 }, { name: "breakout_light", delay: 0 }, { name: "breakout_siren#1", delay: 10 }, { name: "breakout_siren", delay: 0 }, { name: "breakout_doorbreak", delay: 8 }, { name: "breakoutsparks", delay: 0 }, { name: "breakouttubes", delay: 2 }, { name: "breakoutblastdoora", delay: 0 }]
    }

    Breakable {
        body: map.model_88
        target: "breakout_comp1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 6
        mins: Qt.vector3d(-13.44, 0, 31.04)
        maxs: Qt.vector3d(-12.8, 1.28, 31.68)
    }

    Breakable {
        body: map.model_89
        target: "breakout_comp2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 140
        material: 6
        mins: Qt.vector3d(-10.24, 0, 31.04)
        maxs: Qt.vector3d(-9.6, 1.28, 31.68)
    }

    Breakable {
        body: map.model_90
        target: "breakout_comp3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 140
        material: 6
        mins: Qt.vector3d(-10.24, 0, 28.48)
        maxs: Qt.vector3d(-9.6, 1.28, 29.12)
    }

    Illusionary {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Explosion {
        targetname: "breakout_comp1"
        position: Qt.vector3d(-13.12, 1.68, 31.36)
        magnitude: 100
    }

    Explosion {
        targetname: "breakout_comp2"
        position: Qt.vector3d(-9.92, 1.68, 31.36)
        magnitude: 100
    }

    Explosion {
        targetname: "breakout_comp3"
        position: Qt.vector3d(-9.92, 1.68, 28.8)
        magnitude: 100
    }

    Illusionary {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Shooter {
        targetname: "breakout_doorbreak"
        position: Qt.vector3d(-14.24, 1.12, 26.64)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 1
        count: 8
        speed: 1.5
        variance: 0.85
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs_dark {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "breakout_doorbreak"
        position: Qt.vector3d(-15.2, 1.12, 26.64)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 1
        count: 8
        speed: 1.5
        variance: 0.85
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs_dark {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "breakout_doorbreak"
        position: Qt.vector3d(-15.2, 0.32, 26.56)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 1
        count: 8
        speed: 1.5
        variance: 0.85
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs_dark {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "breakout_doorbreak"
        position: Qt.vector3d(-14.24, 0.32, 26.56)
        movedir: Qt.vector3d(0.1736, 0, 0.9848)
        spawnflags: 1
        count: 8
        speed: 1.5
        variance: 0.85
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs_dark {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Explosion {
        targetname: "breakout_doorbreak"
        position: Qt.vector3d(-14.72, 0.64, 27.12)
        magnitude: 100
        spawnflags: 1
    }

    Breakable {
        body: map.model_99
        targetname: "breakout_doorbreak"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-15.56, 0, 26.56)
        maxs: Qt.vector3d(-13.88, 1.36, 26.72)
    }

    AmbientGeneric {
        targetname: "breakout_siren"
        position: Qt.vector3d(-11.52, 1.28, 30.08)
        message: "ambience/siren.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    LightSpot {
        targetname: "breakout_light"
        position: Qt.vector3d(-8.56, 2.08, 30.08)
        style: 34
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    LightSpot {
        targetname: "breakout_light"
        position: Qt.vector3d(-14.48, 2.08, 30.08)
        style: 34
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "breakout_siren"
        position: Qt.vector3d(-13.2, 1.28, 32.96)
        message: "ambience/computalk2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "breakout_siren"
        position: Qt.vector3d(-12.88, 2.4, 34.4)
        message: "ambience/techamb1.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Breakable {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-13.2, 1.6, 31.28)
        maxs: Qt.vector3d(-13.04, 4.16, 31.44)
    }

    Breakable {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-13.2, 1.6, 28.72)
        maxs: Qt.vector3d(-13.04, 4.16, 28.88)
    }

    Breakable {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-10, 1.6, 31.28)
        maxs: Qt.vector3d(-9.84, 4.16, 31.44)
    }

    Breakable {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-10, 1.6, 28.72)
        maxs: Qt.vector3d(-9.84, 4.16, 28.88)
    }

    Sprite {
        targetname: "ster1gun_beams1"
        position: Qt.vector3d(-7.68, 4.68, 4.8)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#071a6d"
    }

    Sprite {
        targetname: "ster1gun_beams1"
        position: Qt.vector3d(-7.68, 4.12, 4.8)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#071a6d"
    }

    Laser {
        targetname: "ster1gun_beams1"
        position: Qt.vector3d(-7.68, 4.44, 4.8)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/tinyspit.png"
        endFrames: 4
        laserTarget: "ster1gun_beams1_targ"
        width: 80
        noiseAmplitude: 150
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#0e3df5"
    }

    InfoTarget {
        targetname: "ster1gun_beams1_targ"
        position: Qt.vector3d(-7.68, 4, 4.8)
    }

    Beam {
        targetname: "ster1gun_beams2"
        position: Qt.vector3d(-7.68, 4, 4.8)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "ster1gun_beams2"
        life: 0.25
        strikeTime: -0.25
        boltWidth: 20
        noiseAmplitude: 155
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0e3df5"
        spawnflags: 38
    }

    AmbientGeneric {
        targetname: "ster1gun_beams1_snda"
        position: Qt.vector3d(-7.68, 3.6, 4.8)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        fadeout: 50
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_beams1_snd"
        position: Qt.vector3d(-7.68, 3.84, 4.8)
        message: "debris/beamstart3.wav"
        soundLength: 1.3
        health: 10
        fadeout: 50
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sounds"
        position: Qt.vector3d(-8, 3.68, 4.8)
        message: "debris/zap2.wav"
        soundLength: 3.1
        health: 10
        fadeout: 50
        spawnflags: 56
    }

    MultiManager {
        targetname: "ster1gun_sprites_mm"
        position: Qt.vector3d(-7.68, 3.44, 5.44)
        targets: [{ name: "ster1gun_sprite6", delay: 2.7 }, { name: "ster1gun_sprite5", delay: 2.2 }, { name: "ster1gun_sprite4", delay: 2.2 }, { name: "ster1gun_sprite2", delay: 1.2 }, { name: "ster1gun_sprite3", delay: 1.8 }, { name: "ster1gun_sprite1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite2"
        position: Qt.vector3d(-8.32, 3.48, 5.6)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite1"
        position: Qt.vector3d(-6.64, 3.48, 5.36)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite3"
        position: Qt.vector3d(-6.8, 3.48, 4)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite4"
        position: Qt.vector3d(-7.36, 3.48, 3.84)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite5"
        position: Qt.vector3d(-8.48, 3.48, 4.16)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite6"
        position: Qt.vector3d(-8.8, 3.36, 4.88)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    InfoTarget {
        targetname: "ster1_deathbeam_bottom"
        position: Qt.vector3d(-7.68, 2.96, 4.8)
    }

    Fade {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-7.2, 2.88, 4.8)
        rendercolor: "#ffffff"
        renderamt: 255
        holdtime: 0
        duration: 1
        spawnflags: 1
    }

    Shake {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-7.04, 2.88, 4.8)
        amplitude: 4
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-7.04, 2.88, 4.96)
        message: "debris/beamstart1.wav"
        soundLength: 2.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-7.04, 2.88, 5.12)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "ster1_deathsound"
        position: Qt.vector3d(-7.04, 2.88, 5.28)
        message: "ambience/industrial1.wav"
        looped: true
        health: 10
        fadein: 70
        spawnflags: 17
    }

    Sprite {
        targetname: "ster1_highsprite"
        position: Qt.vector3d(-7.68, 4, 4.8)
        source: "sprites/xspark4.png"
        frameCount: 11
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 250
        rendercolor: "#ffffff"
        renderfx: 7
    }

    Beam {
        targetname: "ster1gun_beams_thick"
        position: Qt.vector3d(-7.68, 4, 4.8)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "ster1gun_beams2"
        life: 0.25
        strikeTime: -0.25
        boltWidth: 60
        noiseAmplitude: 155
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 155
        radius: 2.56
        rendercolor: "#a2b4fb"
        spawnflags: 38
    }

    Illusionary {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    RotatingDoor {
        body: map.model_105
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-7.84, 4.52, 4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 98
    }

    RotatingDoor {
        body: map.model_106
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-7.68, 4.52, 4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 160
    }

    RotatingDoor {
        body: map.model_107
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-7.68, 4.52, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 162
    }

    RotatingDoor {
        body: map.model_108
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-7.52, 4.52, 4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 96
    }

    MultiManager {
        targetname: "ster1gun"
        position: Qt.vector3d(-7.24, 3.52, 5.6)
        targets: [{ name: "ster1_funnel", delay: 13 }, { name: "ster1gun_beams_thick#1", delay: 15 }, { name: "ster1gun_beams_thick", delay: 8 }, { name: "ster1_highsprite#1", delay: 15 }, { name: "ster1_highsprite", delay: 3.5 }, { name: "ster1gun_beams1_snda", delay: 4 }, { name: "ster1gun_beams1_snd", delay: 3 }, { name: "ster1gun_lance#1", delay: 18 }, { name: "ster1gun_beams2#1", delay: 15 }, { name: "ster1gun_beams1", delay: 3 }, { name: "ster1gun_deathbeams_mm", delay: 7 }, { name: "ster1gun_sprites_mm", delay: 7 }, { name: "ster1gun_sounds", delay: 7 }, { name: "ster1gun_beams1#1", delay: 15 }, { name: "ster1gun_beams2", delay: 5 }, { name: "ster1gun_lance", delay: 0 }]
    }

    Button {
        body: map.model_109
        target: "ster1_mma"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-9.2, 2.96, 6.88)
        maxs: Qt.vector3d(-9.04, 3.12, 7.04)
    }

    Breakable {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.92, 3.12, 6.72)
        maxs: Qt.vector3d(-8.32, 3.6, 7.68)
    }

    SnarkItem {
        position: Qt.vector3d(-1.44, 2.56, 6.08)
    }

    CrossbowItem {
        position: Qt.vector3d(-4.48, 2.56, 4.64)
        eulerRotation: Qt.vector3d(0, 22, 0)
    }

    Headcrab {
        position: Qt.vector3d(-2.88, 2.88, 5.12)
        eulerRotation: Qt.vector3d(0, 68, 0)
    }

    Headcrab {
        position: Qt.vector3d(-2.56, 2.88, 4.48)
        eulerRotation: Qt.vector3d(0, 113, 0)
    }

    Headcrab {
        position: Qt.vector3d(-1.6, 2.88, 4.8)
        eulerRotation: Qt.vector3d(0, 64, 0)
    }

    Button {
        body: map.model_111
        targetname: "button"
        target: "cagedoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 3
        spawnflags: 1
        mins: Qt.vector3d(-5.08, 2.96, 5.36)
        maxs: Qt.vector3d(-5, 3.12, 5.52)
    }

    InfoDecal {
        position: Qt.vector3d(-3.84, 2.56, 4.64)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.74, 2.56, 4.53)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.25, 2.48, 4.84)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.52, 2.56, 4.81)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.77, 2.56, 4.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.06, 2.56, 4.28)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.21, 2.56, 3.81)
        source: "decals/_blood3.png"
    }

    Headcrab {
        position: Qt.vector3d(-3.84, 2.88, 5.12)
        eulerRotation: Qt.vector3d(0, 113, 0)
    }

    Headcrab {
        position: Qt.vector3d(-3.52, 2.88, 4.32)
        eulerRotation: Qt.vector3d(0, 113, 0)
    }

    Headcrab {
        position: Qt.vector3d(-3.84, 2.88, 6.4)
        eulerRotation: Qt.vector3d(0, 113, 0)
    }

    Headcrab {
        position: Qt.vector3d(-3.04, 2.88, 5.92)
        eulerRotation: Qt.vector3d(0, 113, 0)
    }

    Breakable {
        body: map.model_112
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-16.8, 0, 22.56)
        maxs: Qt.vector3d(-16.16, 0.64, 23.2)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(-16.48, 0.32, 22.88)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-16.48, 0.32, 22.88)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_113
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-16.8, 0, 21.76)
        maxs: Qt.vector3d(-16.16, 1.28, 22.4)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(-16.48, 0.32, 22.08)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-16.48, 0.32, 22.08)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Trigger {
        body: map.model_114
    }

    Trigger {
        body: map.model_115
    }

    TripmineItem {
        position: Qt.vector3d(-3.2, 0.16, 32.32)
    }

    TripmineItem {
        position: Qt.vector3d(-3.2, 0.16, 33.12)
    }

    TripmineItem {
        position: Qt.vector3d(-3.68, 0.16, 32.32)
    }

    HurtTrigger {
        body: map.model_116
        targetname: "ster1_hurt"
        dmg: 100000
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_117
        targetname: "ster1_hurt"
        dmg: 100000
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_118
        targetname: "ster1_hurt"
        dmg: 100000
        spawnflags: 2
    }

    MonsterClip {
        body: map.model_119
    }

    Battery {
        position: Qt.vector3d(-8.72, 0.4, 33.28)
    }

    Battery {
        position: Qt.vector3d(-8, 0.4, 33.28)
    }

    Button {
        body: map.model_120
        targetname: "ret_button"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 2
        sounds: 2
        lockedSound: 2
        master: "ret_button_ms"
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.78, 1.64, 0.92)
        maxs: Qt.vector3d(6.8, 1.96, 1.16)
    }

    MultiSource {
        targetname: "ret_button_ms"
        position: Qt.vector3d(8.54, 2.08, 0.64)
        spawnflags: 56
    }

    Message {
        targetname: "deadtext"
        position: Qt.vector3d(-16.56, 0.64, 14.32)
        message: "GAMEOVER"
        spawnflags: 1
    }

    Fade {
        targetname: "deadfade"
        position: Qt.vector3d(-16.8, 0.64, 14.32)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 25
        duration: 3
    }

    MultiManager {
        targetname: "deadend"
        position: Qt.vector3d(-17.04, 0.64, 14.32)
        targets: [{ name: "dead_loadsave", delay: 8 }, { name: "deadtext", delay: 3 }, { name: "deadfade", delay: 1 }]
    }

    MultiSource {
        targetname: "dead_ms"
        target: "deadend"
        position: Qt.vector3d(-16.56, 0.64, 14.64)
        spawnflags: 1
    }

    LoadSaved {
        targetname: "dead_loadsave"
        position: Qt.vector3d(-16.8, 0.64, 14.64)
        rendercolor: "#000000"
        renderamt: 0
        holdtime: 0
        duration: 2
    }

    RelayTrigger {
        targetname: "scientist_die1_relay"
        target: "dead_ms"
        position: Qt.vector3d(-17.12, 0.48, 16.32)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "scientist_die2_relay"
        target: "dead_ms"
        position: Qt.vector3d(-16.96, 0.48, 16.32)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "scientist_die3_relay"
        target: "dead_ms"
        position: Qt.vector3d(-16.8, 0.48, 16.32)
        triggerstate: 1
    }

    Door {
        body: map.model_121
        targetname: "psychodoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        lip: -0.16
        wait: -1
        dmg: 50
        lockedSound: 2
        unlockedSound: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.02, 0, 14.96)
        maxs: Qt.vector3d(-9.98, 1.28, 15.76)
    }

    Trigger {
        body: map.model_122
    }

    Trigger {
        body: map.model_123
    }

    ScriptedSentence {
        targetname: "eyescandoors_mm"
        target: "scientist_hide_seq_a"
        position: Qt.vector3d(5.76, 1.28, 0.96)
        entity: "monster_scientist"
        sentence: "!SC_LETOUT"
        listener: "player"
        duration: 23
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 23.3
        delay: 23
        spawnflags: 4
    }

    HumanGruntDead {
        position: Qt.vector3d(-3.68, 0, 32.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 2
    }

    MultiManager {
        targetname: "crabglass_mm"
        position: Qt.vector3d(-13.6, 0.24, 5.76)
        targets: [{ name: "crabglass_global", delay: 0 }, { name: "crabglass", delay: 0 }, { name: "crabglass_sound_relay", delay: 0 }, { name: "crabglass_lights_relay", delay: 0 }]
    }

    RelayTrigger {
        targetname: "eyescandoors_relay"
        target: "eyescandoors_ms"
        position: Qt.vector3d(7.84, 1.92, 0)
        triggerstate: 1
        killtarget: "dead_ms"
    }

    Breakable {
        body: map.model_124
        globalname: "c2a4e_crate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-23.04, -0.64, 17.12)
        maxs: Qt.vector3d(-22.4, 0, 17.76)
    }

    Breakable {
        body: map.model_125
        globalname: "c2a4e_crate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(-22.4, -0.64, 17.44)
        maxs: Qt.vector3d(-21.44, 0.64, 18.4)
    }

    Breakable {
        body: map.model_126
        targetname: "crabglass"
        target: "crabglass_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-14.24, 0.4, 3.42)
        maxs: Qt.vector3d(-14.08, 1.4, 4.26)
    }

    Breakable {
        body: map.model_127
        targetname: "crabglass"
        target: "crabglass_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-14.24, 0.4, 7.26)
        maxs: Qt.vector3d(-14.08, 1.4, 8.1)
    }

    Breakable {
        body: map.model_128
        targetname: "crabglass"
        target: "crabglass_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-12.16, 0.4, 7.26)
        maxs: Qt.vector3d(-12, 1.4, 8.1)
    }

    Breakable {
        body: map.model_129
        targetname: "crabglass"
        target: "crabglass_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-12.16, 0.4, 3.42)
        maxs: Qt.vector3d(-12, 1.4, 4.26)
    }

    RelayTrigger {
        targetname: "crabglass_lights_relay"
        target: "crabglass_lights"
        position: Qt.vector3d(-13.6, 0.24, 6.08)
        triggerstate: 1
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crabglass_sound_relay"
        target: "crabglass_sound"
        position: Qt.vector3d(-13.6, 0.24, 5.44)
        triggerstate: 1
        spawnflags: 1
    }

    ScriptedSequence {
        target: "button"
        position: Qt.vector3d(-5.28, 2.56, 5.44)
        entity: "monster_barney"
        play: "buttonpush"
        moveTo: 2
        radius: 3.2
        angle: 280
        spawnflags: 64
    }

    EnvGlobal {
        targetname: "crabglass_global"
        position: Qt.vector3d(-13.28, 0.24, 5.76)
        globalstate: "c2a4e_alarms"
        triggermode: 1
    }

    AutoTrigger {
        target: "crabglass_mm"
        position: Qt.vector3d(-13.28, 0.24, 5.44)
        triggerstate: 1
        globalstate: "c2a4e_alarms"
    }
}
