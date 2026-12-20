import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Anomalous Materials"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a0a/maps/lightmap.png")
    }

    Assets.C1a0a_map {
        id: map
    }

    Assets.C1a0a_map_hull0 {
    }

    Assets.C1a0a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a0a/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-21.12, 7.84, -2.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Scientist {
        position: Qt.vector3d(-21.28, -0.8, -14.72)
        eulerRotation: Qt.vector3d(0, 135, 0)
        spawnflags: 256
    }

    Scientist {
        position: Qt.vector3d(-21.6, -1.28, -14.32)
        eulerRotation: Qt.vector3d(0, -45, 0)
        modelBody: 2
        spawnflags: 256
    }

    InfoLandmark {
        targetname: "c1a0dtoa"
        position: Qt.vector3d(-21.12, 7.36, -0.84)
    }

    Door {
        body: map.model_1
        targetname: "lk3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.8, 7.28, -9.32)
        maxs: Qt.vector3d(-21.12, 8.64, -9.24)
    }

    Door {
        body: map.model_2
        targetname: "lk3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.12, 7.28, -9.32)
        maxs: Qt.vector3d(-20.44, 8.64, -9.24)
    }

    Door {
        body: map.model_3
        targetname: "lk3"
        target: "plat1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: -0.06
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.04, 7.36, -9.3)
        maxs: Qt.vector3d(-20.52, 8.56, -9.26)
    }

    Door {
        body: map.model_4
        targetname: "lk5"
        netname: "doorclick2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.08
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-21.72, -1.36, -9.3)
        maxs: Qt.vector3d(-21.2, -0.36, -9.26)
    }

    Door {
        body: map.model_5
        targetname: "lk5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.08
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.8, -1.44, -9.32)
        maxs: Qt.vector3d(-21.12, -0.28, -9.24)
    }

    Door {
        body: map.model_6
        targetname: "lk5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.08
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.12, -1.44, -9.32)
        maxs: Qt.vector3d(-20.44, -0.28, -9.24)
    }

    Door {
        body: map.model_7
        targetname: "edoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.6
        lip: 0
        wait: 4
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-19.1, -1.44, -17.76)
        maxs: Qt.vector3d(-19.02, -0.28, -17.08)
    }

    Door {
        body: map.model_8
        targetname: "edoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: 0
        wait: 4
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-19.1, -1.44, -17.08)
        maxs: Qt.vector3d(-19.02, -0.28, -16.4)
    }

    Door {
        body: map.model_9
        targetname: "edoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: 0
        wait: 4
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-19.14, -1.44, -17.08)
        maxs: Qt.vector3d(-18.98, -0.16, -16.4)
    }

    Door {
        body: map.model_10
        targetname: "edoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.6
        lip: 0
        wait: 4
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-19.14, -1.44, -17.76)
        maxs: Qt.vector3d(-18.98, -0.16, -17.08)
    }

    ChangeLevelTrigger {
        body: map.model_11
        targetname: "airlocktransition1"
        nextMap: "c1a0d"
        landmark: "c1a0dtoa"
    }

    MultipleTrigger {
        body: map.model_12
        target: "edoor1"
        wait: 4
    }

    MultipleTrigger {
        body: map.model_13
        target: "edoor1"
        wait: 4
    }

    Door {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        mins: Qt.vector3d(-10.64, 1.2, -1.36)
        maxs: Qt.vector3d(-9.68, 1.68, -1.05)
    }

    Button {
        body: map.model_15
        target: "elebuttonmm1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.8192, 0, 0.5736)
        speed: 0.05
        lip: 0
        wait: 4
        sounds: 3
        spawnflags: 1
        mins: Qt.vector3d(-20.4, 7.64, -9.38)
        maxs: Qt.vector3d(-20.32, 7.8, -9.36)
    }

    Door {
        body: map.model_16
        targetname: "labs1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        mins: Qt.vector3d(-11.26, -1.44, -2.48)
        maxs: Qt.vector3d(-11.14, 0, -1.8)
    }

    MultipleTrigger {
        body: map.model_17
        target: "labs1"
        wait: 4
    }

    Door {
        body: map.model_18
        targetname: "lk5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: -0.08
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-21.04, -1.36, -9.3)
        maxs: Qt.vector3d(-20.52, -0.36, -9.26)
    }

    Door {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        mins: Qt.vector3d(-11.88, -1.24, -3.36)
        maxs: Qt.vector3d(-11.64, -1.16, -3.32)
    }

    Button {
        body: map.model_20
        target: "elebuttonmm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.05
        lip: 0
        wait: 4
        sounds: 3
        spawnflags: 1
        mins: Qt.vector3d(-22.02, -1.16, -9.38)
        maxs: Qt.vector3d(-21.94, -1, -9.36)
    }

    Door {
        body: map.model_21
        targetname: "lk3"
        netname: "doorclick1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.06
        wait: 6
        movesnd: 2
        stopsnd: 5
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.72, 7.36, -9.3)
        maxs: Qt.vector3d(-21.2, 8.56, -9.26)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_32
        targetname: "vdeath"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.6
        lip: 6.6
        wait: -1
        spawnflags: 32
        movesnd: 6
        stopsnd: 8
        mins: Qt.vector3d(-22, 7.14, -8.32)
        maxs: Qt.vector3d(-20.24, 22.44, -6.4)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.96, -1, -11.84)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 60
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 60
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.24, -0.88, -3.96)
        message: "ambience/breather.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-21.16, 0.08, -9.8)
        radius: 2.5
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(-19.64, -0.08, -17.08)
        radius: 2.5
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(-18.48, -0.08, -17.08)
        radius: 2.5
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(-11.72, 0.16, -1.76)
        radius: 2.5
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(-10.8, 0.24, -1.76)
        radius: 2.5
        roomtype: 9
    }

    EnvSound {
        position: Qt.vector3d(-9.76, -0.08, -7)
        radius: 2.5
        roomtype: 9
    }

    AmbientGeneric {
        position: Qt.vector3d(-21.12, -1, -15.2)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-21.12, 0.08, -8.72)
        radius: 2.5
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-21.12, 8.72, -8.72)
        radius: 2.5
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-21.12, 8.56, -9.84)
        radius: 2.5
        roomtype: 1
    }

    Scientist {
        targetname: "sci4"
        position: Qt.vector3d(-14.24, -1.2, -9.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
        spawnflags: 256
    }

    Scientist {
        targetname: "sci5"
        position: Qt.vector3d(-15.52, -1.2, -8.64)
        eulerRotation: Qt.vector3d(0, -131, 0)
        modelBody: 2
        spawnflags: 256
    }

    Barney {
        position: Qt.vector3d(-11.84, -1.28, -2.68)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_38
        target: "sc4a"
    }

    ScriptedSequence {
        targetname: "sc4"
        target: "scm"
        position: Qt.vector3d(-13.84, -1.44, -14.84)
        entity: "sci4"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 270
    }

    MultiManager {
        targetname: "sc4a"
        position: Qt.vector3d(-18.24, -0.56, -18.16)
        targets: [{ name: "sc6", delay: 0 }, { name: "sc4", delay: 0 }]
    }

    MultiManager {
        targetname: "scm"
        position: Qt.vector3d(-13.52, -0.56, -13.92)
        targets: [{ name: "sc5", delay: 4 }]
    }

    ScriptedSequence {
        targetname: "sc5"
        target: "sc4"
        position: Qt.vector3d(-13.84, -1.44, -12)
        entity: "sci4"
        play: "pondering2"
        moveTo: 1
        radius: 40.98
        angle: 270
    }

    ScriptedSequence {
        targetname: "sc6"
        target: "scma"
        position: Qt.vector3d(-13.84, -1.44, -6.28)
        entity: "sci5"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 270
    }

    MultiManager {
        targetname: "scma"
        position: Qt.vector3d(-13.6, -0.56, -7.84)
        targets: [{ name: "sc7", delay: 3 }]
    }

    ScriptedSequence {
        targetname: "sc7"
        target: "sc6"
        position: Qt.vector3d(-13.8, -1.44, -9.36)
        entity: "sci5"
        play: "pondering2"
        moveTo: 1
        radius: 40.98
        angle: 270
    }

    AmbientGeneric {
        position: Qt.vector3d(-15.76, -1, -11.76)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-15.76, -1, -7.52)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.68, -1, -9.36)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.68, -1, -6.32)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.68, -1, -12)
        message: "ambience/rotormachine.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.68, -1, -14.88)
        message: "ambience/dronemachine3.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    MultipleTrigger {
        body: map.model_39
        target: "labs1"
        wait: 4
    }

    AmbientGeneric {
        targetname: "airlockdoorbuzz1"
        position: Qt.vector3d(-21.12, 8.28, -1.44)
        message: "buttons/button8.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MultiManager {
        targetname: "airlockdoormm1"
        position: Qt.vector3d(-21.48, 8.28, -0.44)
        targets: [{ name: "airlockdoorbuzz1", delay: 0 }, { name: "airlocktransition1", delay: 3 }]
    }

    MultipleTrigger {
        body: map.model_40
        target: "lk2"
        wait: 2
    }

    MultipleTrigger {
        body: map.model_41
        target: "lk1"
        wait: 2
        master: "lk1lock1"
    }

    Door {
        body: map.model_42
        targetname: "lk2"
        globalname: "c1a0_lk2d2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.72, 7.36, -1.58)
        maxs: Qt.vector3d(-21.2, 8.28, -1.54)
    }

    Door {
        body: map.model_43
        targetname: "lk2"
        globalname: "c1a0_lk2d1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.8, 7.28, -1.6)
        maxs: Qt.vector3d(-21.12, 8.36, -1.52)
    }

    Door {
        body: map.model_44
        targetname: "lk2"
        globalname: "c1a0_lk2d3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.12, 7.28, -1.6)
        maxs: Qt.vector3d(-20.44, 8.36, -1.52)
    }

    Door {
        body: map.model_45
        targetname: "lk2"
        globalname: "c1a0_lk2d4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.04, 7.36, -1.58)
        maxs: Qt.vector3d(-20.52, 8.28, -1.54)
    }

    Door {
        body: map.model_46
        targetname: "lk1"
        globalname: "c1a0_lk1d4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.04, 7.36, -0.14)
        maxs: Qt.vector3d(-20.52, 8.28, -0.1)
    }

    Door {
        body: map.model_47
        targetname: "lk1"
        globalname: "c1a0_lk1d3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.12, 7.28, -0.16)
        maxs: Qt.vector3d(-20.44, 8.36, -0.08)
    }

    Door {
        body: map.model_48
        targetname: "lk1"
        globalname: "c1a0_lk1d1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(-21.8, 7.28, -0.16)
        maxs: Qt.vector3d(-21.12, 8.36, -0.08)
    }

    Door {
        body: map.model_49
        targetname: "lk1"
        globalname: "c1a0_lk1d2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-21.72, 7.36, -0.14)
        maxs: Qt.vector3d(-21.2, 8.28, -0.1)
    }

    AutoTrigger {
        target: "signflippermm1"
        position: Qt.vector3d(-23.41, 8.37, -7.37)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "signflippermm1"
        position: Qt.vector3d(-23.57, 8.21, -7.37)
        targets: [{ name: "signflippermm2", delay: 10 }, { name: "flipsign2#1", delay: 13 }, { name: "flipsign2", delay: 4 }, { name: "flipsign1#1", delay: 10 }, { name: "flipsign1", delay: 0 }]
    }

    MultiManager {
        targetname: "signflippermm2"
        position: Qt.vector3d(-23.73, 8.21, -7.37)
        targets: [{ name: "signflippermm1", delay: 8 }]
    }

    Rotating {
        body: map.model_50
        position: Qt.vector3d(-19.76, -1.16, -15.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1000
        fanfriction: 20
        spawnflags: 9
    }

    InfoTarget {
        targetname: "gen_zap1a"
        position: Qt.vector3d(-20.26, -1.13, -15.6)
    }

    InfoTarget {
        targetname: "gen_zap1b"
        position: Qt.vector3d(-20.26, -1, -15.41)
    }

    Beam {
        position: Qt.vector3d(-20.25, -0.87, -15.13)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap1a"
        lightningEnd: "gen_zap1b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#1c13c4"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-20.25, -0.53, -15.13)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap1a"
        lightningEnd: "gen_zap1b"
        life: 0.7
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#8000ff"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-20.25, -0.19, -15.13)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap1a"
        lightningEnd: "gen_zap1b"
        life: 0.3
        strikeTime: 1
        boltWidth: 3
        noiseAmplitude: 90
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#d3a8ff"
        spawnflags: 5
    }

    InfoTarget {
        targetname: "gen_zap2b"
        position: Qt.vector3d(-19.68, -1.04, -15.41)
    }

    InfoTarget {
        targetname: "gen_zap2a"
        position: Qt.vector3d(-19.68, -1.16, -15.6)
    }

    Beam {
        position: Qt.vector3d(-19.87, -0.87, -15.1)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap2a"
        lightningEnd: "gen_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#1c13c4"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.87, -0.53, -15.1)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap2a"
        lightningEnd: "gen_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#8000ff"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.87, -0.19, -15.1)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap2a"
        lightningEnd: "gen_zap2b"
        life: 0.3
        strikeTime: 1
        boltWidth: 3
        noiseAmplitude: 90
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#d3a8ff"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.52, -0.87, -15.09)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap3a"
        lightningEnd: "gen_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 5
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#400080"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.52, -0.53, -15.09)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap3a"
        lightningEnd: "gen_zap3b"
        life: 0.7
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#8000ff"
        spawnflags: 5
    }

    Beam {
        position: Qt.vector3d(-19.52, -0.19, -15.09)
        source: "sprites/laserbeam.png"
        lightningStart: "gen_zap3a"
        lightningEnd: "gen_zap3b"
        life: 0.3
        strikeTime: 1
        boltWidth: 6
        noiseAmplitude: 90
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 5
    }

    InfoTarget {
        targetname: "gen_zap3b"
        position: Qt.vector3d(-19.83, -1.03, -15.79)
    }

    InfoTarget {
        targetname: "gen_zap3a"
        position: Qt.vector3d(-20.01, -1.15, -15.6)
    }

    Light {
        targetname: "gen_lights1"
        position: Qt.vector3d(-20.36, -1.23, -15.6)
        style: 32
        pattern: "amammamaamamama"
        spawnflags: 1
    }

    AutoTrigger {
        target: "gen_lightsmm"
        position: Qt.vector3d(-20.17, -1.26, -16.06)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "gen_lightsmm"
        position: Qt.vector3d(-19.93, -1.26, -16.08)
        targets: [{ name: "gen_lightsmm2", delay: 2 }, { name: "gen_lights1", delay: 0 }]
    }

    MultiManager {
        targetname: "gen_lightsmm2"
        position: Qt.vector3d(-19.75, -1.26, -16.11)
        targets: [{ name: "gen_lightsmm2", delay: 0 }]
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.37, -1.05, -15.6)
        message: "ambience/dronemachine2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    MultiManager {
        targetname: "elemm1"
        position: Qt.vector3d(-22.08, 8.34, -8.5)
        targets: [{ name: "vdeath", delay: 1.5 }]
    }

    Button {
        body: map.model_52
        target: "elemm1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 3
        sounds: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-21.86, 7.55, -8.12)
        maxs: Qt.vector3d(-21.78, 7.69, -8.04)
    }

    AmbientGeneric {
        targetname: "doorclick1"
        position: Qt.vector3d(-21.11, 8.55, -9.46)
        message: "buttons/button8.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    MultiManager {
        targetname: "elebuttonmm1"
        position: Qt.vector3d(-20.31, 7.72, -9.7)
        targets: [{ name: "lk3", delay: 3 }, { name: "doorclick1", delay: 1 }]
    }

    MultiManager {
        targetname: "elebuttonmm2"
        position: Qt.vector3d(-20.32, -0.84, -9.69)
        targets: [{ name: "doorclick2", delay: 1 }, { name: "lk5", delay: 3 }]
    }

    AmbientGeneric {
        targetname: "doorclick2"
        position: Qt.vector3d(-21.12, -0.01, -9.45)
        message: "buttons/button8.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    MultipleTrigger {
        body: map.model_53
        target: "lk5"
        wait: 6
    }

    MultipleTrigger {
        body: map.model_54
        target: "lk3"
        wait: 6
    }

    Button {
        body: map.model_55
        target: "elemm1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-21.86, -1.15, -8.12)
        maxs: Qt.vector3d(-21.78, -1.01, -8.04)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoTarget {
        targetname: "vat_zap1b"
        position: Qt.vector3d(-7.74, -0.9, -3.12)
    }

    InfoTarget {
        targetname: "vat_zap1a"
        position: Qt.vector3d(-7.74, -0.9, -3.4)
    }

    Beam {
        position: Qt.vector3d(-7.74, -0.22, -3.26)
        source: "sprites/xbeam2.png"
        lightningStart: "vat_zap1a"
        lightningEnd: "vat_zap1b"
        life: 0.7
        strikeTime: 1
        boltWidth: 30
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#00b0b0"
        spawnflags: 5
    }

    InfoTarget {
        targetname: "vat_zap2a"
        position: Qt.vector3d(-7.74, -0.9, -4.78)
    }

    InfoTarget {
        targetname: "vat_zap2b"
        position: Qt.vector3d(-7.74, -0.9, -4.5)
    }

    Beam {
        position: Qt.vector3d(-7.74, -0.22, -4.64)
        source: "sprites/xbeam2.png"
        lightningStart: "vat_zap2a"
        lightningEnd: "vat_zap2b"
        life: 0.7
        strikeTime: 1
        boltWidth: 30
        noiseAmplitude: 75
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#00ffff"
        spawnflags: 5
    }

    Door {
        body: map.model_57
        targetname: "notgonnaopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: -0.08
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        rendermode: 2
        renderamt: 60
        mins: Qt.vector3d(-4.9, -1.36, -14.03)
        maxs: Qt.vector3d(-4.86, -0.44, -13.43)
    }

    Door {
        body: map.model_58
        targetname: "notgonnaopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.6
        lip: 0.04
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        mins: Qt.vector3d(-4.92, -1.44, -14.11)
        maxs: Qt.vector3d(-4.84, -0.36, -13.35)
    }

    ChangeLevelTrigger {
        body: map.model_59
        nextMap: "c1a0b"
        landmark: "c1a0atob"
    }

    InfoLandmark {
        targetname: "c1a0atob"
        position: Qt.vector3d(-6.22, -0.16, -11.72)
    }

    Door {
        body: map.model_60
        targetname: "labs1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        mins: Qt.vector3d(-11.26, -1.44, -1.8)
        maxs: Qt.vector3d(-11.14, 0, -1.12)
    }

    Door {
        body: map.model_61
        targetname: "labs1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-11.21, -0.82, -2.48)
        maxs: Qt.vector3d(-11.2, 0, -1.8)
    }

    Door {
        body: map.model_62
        targetname: "labs1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-11.21, -0.82, -1.8)
        maxs: Qt.vector3d(-11.2, 0, -1.12)
    }

    Trigger {
        body: map.model_63
    }

    RotatingDoor {
        body: map.model_64
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 7.77, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_65
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 7.95, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_66
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 8.13, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_67
        targetname: "flipsign1"
        position: Qt.vector3d(-19.16, 8.31, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_68
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 7.77, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_69
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 7.95, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_70
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 8.13, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_71
        targetname: "flipsign2"
        position: Qt.vector3d(-19.16, 8.31, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_72
        targetname: "flipsign1"
        position: Qt.vector3d(-23.08, 8.13, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_73
        targetname: "flipsign1"
        position: Qt.vector3d(-23.08, 7.95, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_74
        targetname: "flipsign1"
        position: Qt.vector3d(-23.08, 7.77, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_75
        targetname: "flipsign1"
        position: Qt.vector3d(-23.08, 8.31, -6.5)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_76
        targetname: "flipsign2"
        position: Qt.vector3d(-23.08, 7.77, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_77
        targetname: "flipsign2"
        position: Qt.vector3d(-23.08, 7.95, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
    }

    RotatingDoor {
        body: map.model_78
        targetname: "flipsign2"
        position: Qt.vector3d(-23.08, 8.13, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 106
    }

    RotatingDoor {
        body: map.model_79
        targetname: "flipsign2"
        position: Qt.vector3d(-23.08, 8.31, -8.38)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        spawnflags: 104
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
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_83
        mins: Qt.vector3d(-22.48, -8.08, -9.02)
        maxs: Qt.vector3d(-22.16, -0.85, -9)
    }

    Ladder {
        brush: map.model_84
        mins: Qt.vector3d(-19.48, -1.48, -8.87)
        maxs: Qt.vector3d(-19.46, 8.05, -8.55)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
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
}
