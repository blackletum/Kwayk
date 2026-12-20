import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On A Rail"
    skyname: "night"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a2h/maps/lightmap.png")
    }

    Assets.C2a2h_map {
        id: map
    }

    Assets.C2a2h_map_hull0 {
        id: hull
    }

    Assets.C2a2h_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2h/meshes/solid_0_hull0_mesh.mesh")
    }

    HumanGrunt {
        position: Qt.vector3d(-2.12, -7.64, -7.36)
        eulerRotation: Qt.vector3d(0, -159, 0)
        spawnflags: 4
    }

    HumanGrunt {
        position: Qt.vector3d(-3.68, -7.64, -6.12)
        eulerRotation: Qt.vector3d(0, -159, 0)
        weapons: 5
        spawnflags: 4
    }

    HumanGrunt {
        position: Qt.vector3d(0.24, -6.44, -12.16)
        eulerRotation: Qt.vector3d(0, -87, 0)
        triggerCondition: 4
        triggerTarget: "sci_lockedrelay1"
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-2.32, -7.16, -9)
        radius: 0.64
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-2.32, -7.16, -7.76)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(3.16, -7.16, -9.68)
        radius: 0.64
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(0.44, -7.16, -0.52)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(1.84, -7.16, -0.52)
        radius: 0.64
        roomtype: 4
    }

    Door {
        body: map.model_1
        target: "guilt"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        lip: 0.04
        mins: Qt.vector3d(2.8, -6.52, -13.64)
        maxs: Qt.vector3d(3.44, -5.56, -13.56)
    }

    Door {
        body: map.model_2
        targetname: "launch_controlroomblastdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.3
        lip: 0.16
        wait: -1
        movesnd: 5
        stopsnd: 7
        spawnflags: 33
        mins: Qt.vector3d(-4.76, -6, -8.76)
        maxs: Qt.vector3d(-1.72, -5.32, -8.44)
    }

    Door {
        body: map.model_3
        targetname: "blast3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.75
        lip: 0.16
        wait: -1
        movesnd: 7
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(-2.96, -7.88, -8.96)
        maxs: Qt.vector3d(-2.32, -6.76, -8.88)
    }

    Button {
        body: map.model_4
        target: "launch_countdownmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0
        wait: -1
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(-3.3, -5.94, -8.86)
        maxs: Qt.vector3d(-3.18, -5.82, -8.82)
    }

    Door {
        body: map.model_5
        targetname: "blast2"
        netname: "c2a2gc2a2htrans"
        globalname: "c2a2gblast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.75
        lip: 0.16
        wait: -1
        movesnd: 7
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(2.76, -7.84, -0.52)
        maxs: Qt.vector3d(2.88, -6.44, 0.76)
    }

    Door {
        body: map.model_6
        targetname: "blast2"
        globalname: "c2a2gblast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.75
        lip: 0.16
        wait: -1
        movesnd: 7
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(2.76, -7.84, -1.8)
        maxs: Qt.vector3d(2.88, -6.44, -0.52)
    }

    Door {
        body: map.model_7
        targetname: "blast3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.75
        lip: 0.16
        wait: -1
        movesnd: 7
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(-2.32, -7.88, -8.96)
        maxs: Qt.vector3d(-1.64, -6.76, -8.88)
    }

    Button {
        body: map.model_8
        targetname: "bay1screen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-4.32, -5.8, -11.44)
        maxs: Qt.vector3d(-3.68, -5.36, -11.2)
    }

    Button {
        body: map.model_9
        targetname: "bay2screen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-3.04, -5.8, -11.44)
        maxs: Qt.vector3d(-2.4, -5.36, -11.2)
    }

    AutoTrigger {
        target: "bay1screen"
        position: Qt.vector3d(-4, -5.44, -11.08)
        triggerstate: 1
        globalstate: "c2a2bay1screen"
    }

    AutoTrigger {
        target: "bay2screen"
        position: Qt.vector3d(-2.72, -5.44, -11.08)
        triggerstate: 1
        globalstate: "c2a2bay2screen"
    }

    Button {
        body: map.model_10
        target: "blast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(1.91, -7.42, 0.74)
        maxs: Qt.vector3d(2.05, -7.2, 0.76)
    }

    TransitionTrigger {
        body: map.model_11
        targetname: "c2a2gc2a2h"
    }

    InfoLandmark {
        targetname: "c2a2gc2a2h"
        position: Qt.vector3d(4.16, -7.15, 0.44)
    }

    ChangeLevelTrigger {
        body: map.model_12
        targetname: "c2a2gc2a2htrans"
        nextMap: "c2a2g"
        landmark: "c2a2gc2a2h"
        changetarget: "blast1"
        spawnflags: 2
    }

    Pushable {
        body: map.model_13
        mins: Qt.vector3d(-0.24, -0.24, -0.4)
        maxs: Qt.vector3d(0.24, 0.24, 0.4)
    }

    Pushable {
        body: map.model_14
        mins: Qt.vector3d(-0.4, -0.48, -0.24)
        maxs: Qt.vector3d(0.4, 0.48, 0.24)
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(5, -6.84, -12.32)
    }

    InfoTarget {
        targetname: "beam01b"
        position: Qt.vector3d(2.32, -6.84, -12.32)
    }

    MultipleTrigger {
        body: map.model_15
        target: "c2a2h_relay01"
        wait: 2
        spawnflags: 5
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(2.92, -6.6, -12.32)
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

    AmbientGeneric {
        targetname: "c2a2h_relay01"
        position: Qt.vector3d(3.24, -6.64, -12.34)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c2a2h_relay01"
        target: "blast_tnt"
        position: Qt.vector3d(3.44, -6.64, -12.34)
        triggerstate: 1
    }

    InfoTarget {
        targetname: "beam02a"
        position: Qt.vector3d(5, -6.84, -11.64)
    }

    InfoTarget {
        targetname: "beam02b"
        position: Qt.vector3d(2.32, -6.84, -11.64)
    }

    MultipleTrigger {
        body: map.model_16
        target: "c2a2h_relay01"
        wait: 2
        spawnflags: 5
    }

    Beam {
        targetname: "beam02"
        position: Qt.vector3d(2.92, -6.6, -11.64)
        source: "sprites/laserbeam.png"
        lightningStart: "beam02a"
        lightningEnd: "beam02b"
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
        targetname: "beam03a"
        position: Qt.vector3d(5, -6.84, -11.04)
    }

    InfoTarget {
        targetname: "beam03b"
        position: Qt.vector3d(2.32, -6.84, -11.04)
    }

    MultipleTrigger {
        body: map.model_17
        target: "c2a2h_relay01"
        wait: 2
        spawnflags: 5
    }

    Beam {
        targetname: "beam03"
        position: Qt.vector3d(2.92, -6.6, -10.96)
        source: "sprites/laserbeam.png"
        lightningStart: "beam03a"
        lightningEnd: "beam03b"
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

    InfoDecal {
        position: Qt.vector3d(2.33, -6.05, -12.25)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.33, -6.05, -11.65)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.33, -6.05, -10.97)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.71, -6.05, -12.25)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.71, -6.05, -11.65)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.71, -6.05, -10.97)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(1, -7.38, -10.48)
        source: "decals/_bloodhand4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.24, -6.89, -9.04)
        source: "decals/_drips1.png"
    }

    HumanGrunt {
        targetname: "grunt1"
        position: Qt.vector3d(0.2, -6.44, -13.44)
        eulerRotation: Qt.vector3d(0, -117, 0)
        weapons: 8
        triggerCondition: 4
        triggerTarget: "sci_lockedrelay2"
        spawnflags: 4
    }

    SatGlobe {
        targetname: "globe"
        position: Qt.vector3d(-1.04, -6.24, -17.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Render {
        targetname: "change2"
        target: "globe"
        position: Qt.vector3d(-1.6, -6.88, -17.32)
        rendermode: 5
        renderamt: 240
        renderfx: 2
        rendercolor: "#000000"
    }

    Render {
        targetname: "change1"
        target: "globe"
        position: Qt.vector3d(-1.6, -6.88, -16.96)
        rendermode: 5
        renderamt: 0
        renderfx: 2
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "signal"
        position: Qt.vector3d(-1.04, -6.44, -17.12)
        message: "ambience/signalgear2.wav"
        looped: true
        health: 6
        fadein: 20
        spawnflags: 18
    }

    Door {
        body: map.model_18
        targetname: "globe_room"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        unlockedSound: 5
        spawnflags: 545
        mins: Qt.vector3d(-0.44, -6.6, -12.8)
        maxs: Qt.vector3d(-0.36, -5.56, -12.16)
    }

    Door {
        body: map.model_19
        targetname: "globe_room"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        unlockedSound: 5
        spawnflags: 545
        mins: Qt.vector3d(-0.44, -6.6, -13.44)
        maxs: Qt.vector3d(-0.36, -5.56, -12.8)
    }

    ScientistDead {
        position: Qt.vector3d(-2.64, -6.48, -15.4)
        eulerRotation: Qt.vector3d(0, -87, 0)
        modelBody: 2
    }

    ScientistDead {
        position: Qt.vector3d(-1.44, -6.48, -14.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
        pose: 1
        modelBody: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.52, -6.32, -19.04)
        message: "ambience/computalk2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.8, -6.32, -19.08)
        message: "ambience/computalk2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.2, -6.32, -17.36)
        message: "ambience/computalk2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.2, -6.32, -16.8)
        message: "ambience/computalk2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.12, -6.32, -16.28)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.84, -6.32, -18.12)
        message: "ambience/zipmachine.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.52, -6.32, -18.48)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.12, -6.32, -18.8)
        message: "ambience/deadsignal1.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.12, -6, -16.28)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.36, -6.36, -19.04)
        message: "ambience/signalgear2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.96, -6.36, -19)
        message: "ambience/zipmachine.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    ScientistDead {
        position: Qt.vector3d(-2.56, -6.8, -18.44)
        eulerRotation: Qt.vector3d(0, -131, 0)
        pose: 1
    }

    Pushable {
        body: map.model_20
        mins: Qt.vector3d(-0.18, -0.27, -0.17)
        maxs: Qt.vector3d(0.18, 0.27, 0.17)
    }

    Pushable {
        body: map.model_21
        mins: Qt.vector3d(-0.17, -0.27, -0.18)
        maxs: Qt.vector3d(0.17, 0.27, 0.18)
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

    Player {
        id: player
        position: Qt.vector3d(-2.24, -6.08, -10.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.02, -6.32, -19)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.42, -6.32, -19)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_37
        targetname: "globe_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        unlockedSound: 5
        spawnflags: 33
        mins: Qt.vector3d(-0.44, -6.6, -10.94)
        maxs: Qt.vector3d(-0.36, -5.56, -10.3)
    }

    Wall {
        body: map.model_38
        targetname: "scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Train {
        body: map.model_39
        targetname: "rocket"
        target: "rocketspawn"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 23532423
        mins: Qt.vector3d(-4.92, -14.12, 8.8)
        maxs: Qt.vector3d(-2.27, 0.8, 11.45)
    }

    PathCorner {
        targetname: "launch"
        target: "launch2"
        position: Qt.vector3d(-3.48, -17.08, -0.52)
        spawnflags: 2
    }

    MultiManager {
        targetname: "launch_countdownmm"
        position: Qt.vector3d(-3, -5.84, -9.32)
        targets: [{ name: "afterlaunchcd", delay: 42 }, { name: "launch_321#1", delay: 5 }, { name: "globe_door#1", delay: 40 }, { name: "globe_door", delay: 0 }, { name: "c2a2h_trainblastdoors", delay: 40 }, { name: "launch_controlroomblastdoors#1", delay: 39 }, { name: "launch_controlroomblastdoors", delay: 0 }, { name: "launch_ignitionmm", delay: 5 }, { name: "launch_321", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "launch_321"
        position: Qt.vector3d(-2.76, -5.84, -9.32)
        message: "ambience/siren.WAV"
        looped: true
        health: 10
        spawnflags: 17
    }

    MultiManager {
        targetname: "launch_ignitionmm"
        position: Qt.vector3d(-3, -5.84, -9.64)
        targets: [{ name: "launch_engineshake2", delay: 3 }, { name: "launch_engineshake1", delay: 0 }, { name: "launch_enginefullburnsound#1", delay: 25 }, { name: "launch_enginestartsound#1", delay: 5 }, { name: "launch_plumemm", delay: 10 }, { name: "launch_sprite7fade", delay: 20 }, { name: "launch_stage1lights#1", delay: 22 }, { name: "launch_fade", delay: 19 }, { name: "launch_rocketsprites", delay: 18 }, { name: "launch_stage1lights", delay: 3.5 }, { name: "launch_enginefullburnsound", delay: 3 }, { name: "launch_enginestartsound", delay: 0 }, { name: "rocket", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "launch_enginestartsound"
        position: Qt.vector3d(-3.32, -5.84, -7.64)
        message: "ambience/rocketrumble1.wav"
        looped: true
        health: 10
        fadeout: 70
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "launch_enginefullburnsound"
        position: Qt.vector3d(-3.16, -5.84, -7.64)
        message: "ambience/rocketflame1.wav"
        looped: true
        health: 10
        fadeout: 95
        spawnflags: 20
    }

    Door {
        body: map.model_40
        targetname: "blast_rocketdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0.56
        movesnd: 6
        stopsnd: 7
        spawnflags: 33
        mins: Qt.vector3d(-4.88, -10.08, -2.11)
        maxs: Qt.vector3d(-2.12, -9.84, -0.52)
    }

    Door {
        body: map.model_41
        targetname: "blast_rocketdoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.56
        wait: 4
        movesnd: 6
        stopsnd: 7
        spawnflags: 33
        mins: Qt.vector3d(-4.88, -10.08, -0.52)
        maxs: Qt.vector3d(-2.12, -9.84, 1.07)
    }

    Shake {
        targetname: "launch_engineshake1"
        position: Qt.vector3d(-3.32, -5.84, -7.8)
        amplitude: 4
        frequency: 255
        duration: 27
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "launch_engineshake2"
        position: Qt.vector3d(-3.16, -5.84, -7.8)
        amplitude: 10
        frequency: 255
        duration: 23
        radius: 5
        spawnflags: 1
    }

    PathCorner {
        targetname: "rocketspawn"
        target: "launch"
        position: Qt.vector3d(-3.6, -8.12, 10.12)
    }

    PathCorner {
        targetname: "launch2"
        target: "launch3"
        position: Qt.vector3d(-3.48, -14.24, -0.52)
    }

    PathCorner {
        targetname: "launch3"
        target: "launch4"
        position: Qt.vector3d(-3.48, -10.6, -0.52)
    }

    PathCorner {
        targetname: "launch4"
        target: "launch5"
        position: Qt.vector3d(-3.48, -6.32, -0.52)
    }

    PathCorner {
        targetname: "launch5"
        target: "launch6"
        position: Qt.vector3d(-3.48, 3.76, -0.52)
    }

    PathCorner {
        targetname: "launch6"
        position: Qt.vector3d(-3.6, -8.8, 10.12)
        wait: 3
        message: "launch_stage1mm"
        spawnflags: 2
    }

    Light {
        targetname: "launch_stage1lights"
        position: Qt.vector3d(-3.64, -8.36, -0.64)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "launch_stage1lights"
        position: Qt.vector3d(-3.64, -8.36, -0.44)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "launch_stage1lights"
        position: Qt.vector3d(-3.44, -8.36, -0.56)
        style: 32
        spawnflags: 1
    }

    MultiManager {
        targetname: "launch_rocketsprites"
        position: Qt.vector3d(-3, -5.83, -9.96)
        targets: [{ name: "sprite7", delay: 1.2 }, { name: "sprite6", delay: 0.5 }, { name: "sprite4", delay: 0.3 }, { name: "sprite3", delay: 0.2 }, { name: "sprite2", delay: 0.1 }, { name: "sprite1", delay: 0 }]
    }

    Sprite {
        targetname: "sprite1"
        position: Qt.vector3d(-3.48, -5.59, -0.16)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite2"
        position: Qt.vector3d(-3.48, -5.91, -0.16)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite3"
        position: Qt.vector3d(-3.48, -6.23, -0.16)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite4"
        position: Qt.vector3d(-3.48, -6.55, -0.16)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite5"
        position: Qt.vector3d(-3.48, -6.87, -0.16)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite6"
        position: Qt.vector3d(-3.48, -5.75, -0.16)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite7"
        position: Qt.vector3d(-3.48, -6.65, -0.16)
        source: "sprites/rjet1.png"
        frameCount: 5
        spriteScale: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        renderfx: 5
    }

    Fade {
        targetname: "launch_fade"
        position: Qt.vector3d(-3.24, -6.32, -0.16)
        rendercolor: "#ffffe1"
        renderamt: 200
        holdtime: 1
        duration: 8
        spawnflags: 1
    }

    Sprite {
        targetname: "launch_plume"
        position: Qt.vector3d(-3.48, -6.64, -0.08)
        source: "sprites/cexplo.png"
        frameCount: 25
        spriteScale: 11
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "launch_enginestartfadesound"
        position: Qt.vector3d(-3.4, -5.84, -9.64)
        message: "ambience/rocketrumble1.wav"
        looped: true
        health: 10
        fadeout: 20
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "launch_enginefullburnfadesound"
        position: Qt.vector3d(-3.24, -5.84, -9.64)
        message: "ambience/rocketflame1.wav"
        looped: true
        health: 10
        fadeout: 99
        spawnflags: 17
    }

    Render {
        targetname: "launch_sprite7fade"
        target: "sprite7"
        position: Qt.vector3d(-3.24, -6.32, 0.12)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#ffffe1"
    }

    MultiManager {
        targetname: "launch_plumemm"
        position: Qt.vector3d(-3, -5.84, -9.8)
        targets: [{ name: "launch_plume#6", delay: 8 }, { name: "launch_plume#5", delay: 7 }, { name: "launch_plume#4", delay: 5 }, { name: "launch_plume#3", delay: 4 }, { name: "launch_plume#2", delay: 3 }, { name: "launch_plume#1", delay: 2 }, { name: "launch_plume", delay: 1 }]
    }

    MonsterClip {
        body: map.model_42
    }

    EnvGlobal {
        targetname: "c2a2h_trainblastdoors"
        position: Qt.vector3d(-2.56, -5.88, -9.32)
        globalstate: "c2a2g_trainblastdoors"
        triggermode: 1
    }

    Button {
        body: map.model_43
        target: "blast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(4.09, -7.42, 0.74)
        maxs: Qt.vector3d(4.23, -7.2, 0.76)
    }

    ScientistDead {
        position: Qt.vector3d(0.36, -6.44, -14.64)
        eulerRotation: Qt.vector3d(0, 150, 0)
        pose: 1
    }

    InfoDecal {
        position: Qt.vector3d(0.77, -6.52, -14.53)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.57, -5.73, -15.52)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.24, -5.87, -15.05)
        source: "decals/_bloodhand6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.24, -6.09, -15.16)
        source: "decals/_blood2.png"
    }

    MonsterClip {
        body: map.model_44
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(0.14, -7.46, 2.2)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    TankControls {
        brush: map.model_45
        target: "biggun"
        mins: Qt.vector3d(-0.3, -8.16, 3.24)
        maxs: Qt.vector3d(0.72, -7, 3.32)
    }

    Shooter {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(0.28, -7.64, 2.92)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        speed: 1
        variance: 0.15
        life: 1
        shot: Shell {
            hull: Qt.resolvedUrl("../Assets/models/shell/meshes/studio_0_mesh.mesh")

            Assets.Shell {}
        }
    }

    BuckshotItem {
        position: Qt.vector3d(0.68, -7.89, 3.6)
        eulerRotation: Qt.vector3d(0, 40, 0)
    }

    Healthkit {
        position: Qt.vector3d(-0.44, -7.89, 3.6)
    }

    OnceTrigger {
        body: map.model_46
        target: "change2"
    }

    OnceTrigger {
        body: map.model_47
        target: "signal"
    }

    Breakable {
        body: map.model_48
        targetname: "blast_tnt"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        explodemagnitude: 2000
        spawnflags: 1
        mins: Qt.vector3d(2.08, -6.28, -12.48)
        maxs: Qt.vector3d(4.96, -5.8, -10.72)
    }

    HealthCharger {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-0.52, -6.2, -15.84)
        maxs: Qt.vector3d(-0.44, -5.72, -15.52)
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 7
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(-0.48, -6.2, -14.84)
        maxs: Qt.vector3d(-0.36, -5.52, -14.08)
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-4.64, -7.64, -5.44)
        eulerRotation: Qt.vector3d(0, -150, 0)
        weapons: 3
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_52
        target: "blast3"
    }

    MonsterClip {
        body: map.model_53
    }

    Trigger {
        body: map.model_54
    }

    Tank {
        body: map.model_55
        targetname: "biggun"
        target: "siloguardgunwav"
        position: Qt.vector3d(0.14, -7.55, 3.07)
        eulerRotation: Qt.vector3d(0, 0, 0)
        yawrate: 120
        yawrange: 75
        pitchrate: 120
        pitchrange: 5
        firerate: 10
        spritescale: 0.5
        bullet_damage: 12
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 1
        barrel: 0.75
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 32
        mins: Qt.vector3d(-0.24, -0.07, -0.75)
        maxs: Qt.vector3d(0.24, 0.18, 0.23)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MusicTrigger {
        body: map.model_57
        targetname: "afterlaunchcd"
        health: 17
    }

    ScriptedSentence {
        targetname: "guilt"
        position: Qt.vector3d(0.6, -6.52, -13.44)
        entity: "grunt1"
        sentence: "!HG_CIVVIES"
        duration: 5
        refire: 3
        radius: 5.12
        volume: 7
        soundLength: 6.8
        spawnflags: 4
    }

    InfoDecal {
        position: Qt.vector3d(-2.02, -6.84, -18.6)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.94, -6.84, -18.98)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.81, -6.84, -18.51)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.43, -6.52, -15.53)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.34, -6.52, -15.15)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.84, -6.52, -15.69)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.75, -6.52, -14.22)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.83, -6.52, -14.83)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.23, -6.52, -14.91)
        source: "decals/_blood2.png"
    }
}
