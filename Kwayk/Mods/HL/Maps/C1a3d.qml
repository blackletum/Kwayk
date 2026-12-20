import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "'We've Got Hostiles'"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a3d/maps/lightmap.png")
    }

    Assets.C1a3d_map {
        id: map
    }

    Assets.C1a3d_map_hull0 {
        id: hull
    }

    Assets.C1a3d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a3d/meshes/solid_0_hull0_mesh.mesh")
    }

    Rotating {
        body: map.model_1
        targetname: "sl07_lightrot"
        position: Qt.vector3d(2.17, 7.12, -11.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 390
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Rotating {
        body: map.model_2
        targetname: "sl07_lightrot"
        position: Qt.vector3d(2.17, 7.12, -9.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 390
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Door {
        body: map.model_3
        targetname: "sl07_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.08
        lip: 0.24
        wait: -1
        dmg: 200
        movesnd: 3
        stopsnd: 7
        lockedSound: 10
        spawnflags: 33
        mins: Qt.vector3d(2.16, 6.32, -10.64)
        maxs: Qt.vector3d(3.44, 7.68, -10.48)
    }

    Sentry {
        targetname: "c1a3_turret03"
        target: "c1a3_turret03"
        position: Qt.vector3d(3.04, 6.4, -6.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    InfoTarget {
        targetname: "beam02b"
        position: Qt.vector3d(7.8, 6.56, -1.84)
    }

    MultipleTrigger {
        body: map.model_4
        target: "c1a3_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam02a"
        position: Qt.vector3d(9.32, 6.56, -2.08)
    }

    Beam {
        targetname: "beam02"
        position: Qt.vector3d(7.92, 6.56, -1.12)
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
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    Beam {
        targetname: "beam03"
        position: Qt.vector3d(7.92, 6.56, -2.08)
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
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam03b"
        position: Qt.vector3d(7.8, 7.2, -1.06)
    }

    MultipleTrigger {
        body: map.model_5
        target: "c1a3_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam03a"
        position: Qt.vector3d(9.32, 6.56, -1.46)
    }

    InfoTarget {
        targetname: "beam04b"
        position: Qt.vector3d(7.8, 6.56, -2.08)
    }

    MultipleTrigger {
        body: map.model_6
        target: "c1a3_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam04a"
        position: Qt.vector3d(9.32, 7.2, -2.72)
    }

    Beam {
        targetname: "beam04"
        position: Qt.vector3d(7.92, 6.56, -2.72)
        source: "sprites/laserbeam.png"
        lightningStart: "beam04a"
        lightningEnd: "beam04b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    Beam {
        targetname: "beam05"
        position: Qt.vector3d(3.52, 6.56, -3.72)
        source: "sprites/laserbeam.png"
        lightningStart: "beam05a"
        lightningEnd: "beam05b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam05b"
        position: Qt.vector3d(3.12, 6.56, -3.56)
    }

    MultipleTrigger {
        body: map.model_7
        target: "c1a3_relay03"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam05a"
        position: Qt.vector3d(3.76, 6.56, -5.88)
    }

    Beam {
        targetname: "beam06"
        position: Qt.vector3d(3.56, 6.56, -6.64)
        source: "sprites/laserbeam.png"
        lightningStart: "beam06a"
        lightningEnd: "beam06b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam06a"
        position: Qt.vector3d(2.04, 6.56, -6.24)
    }

    InfoTarget {
        targetname: "beam07b"
        position: Qt.vector3d(3.56, 6.56, -11.6)
    }

    MultipleTrigger {
        body: map.model_8
        target: "c1a3_relay03"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam07a"
        position: Qt.vector3d(2.04, 7.2, -12)
    }

    Beam {
        targetname: "beam07"
        position: Qt.vector3d(3.4, 6.56, -11.76)
        source: "sprites/laserbeam.png"
        lightningStart: "beam07a"
        lightningEnd: "beam07b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam08b"
        position: Qt.vector3d(3.56, 6.56, -12.16)
    }

    MultipleTrigger {
        body: map.model_9
        target: "c1a3_relay03"
        wait: 2
        spawnflags: 5
    }

    Beam {
        targetname: "beam08"
        position: Qt.vector3d(3.36, 6.56, -11.04)
        source: "sprites/laserbeam.png"
        lightningStart: "beam08a"
        lightningEnd: "beam08b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam08a"
        position: Qt.vector3d(2.04, 6.56, -11.68)
    }

    InfoTarget {
        targetname: "beam06b"
        position: Qt.vector3d(3.56, 7.2, -6.24)
    }

    MultipleTrigger {
        body: map.model_10
        target: "c1a3_relay03"
        wait: 2
        spawnflags: 5
    }

    Spark {
        position: Qt.vector3d(0.72, 7.84, -4.72)
        maxDelay: 2
    }

    Spark {
        position: Qt.vector3d(2.03, 6.86, -5.54)
        maxDelay: 5
    }

    Ladder {
        brush: map.model_11
        mins: Qt.vector3d(4.34, 7.6, -7.32)
        maxs: Qt.vector3d(4.38, 8.34, -6.92)
    }

    RelayTrigger {
        targetname: "c1a3_relay03"
        target: "c1a3_turret03"
        position: Qt.vector3d(3.16, 6.72, -7.58)
        triggerstate: 1
    }

    MultiManager {
        targetname: "sl07_mm"
        position: Qt.vector3d(3.4, 6.52, -7.92)
        targets: [{ name: "sl07_glass", delay: 0 }, { name: "sl07_sound#1", delay: 16 }, { name: "sl07_sound", delay: 0 }, { name: "sl07_light#1", delay: 16 }, { name: "sl07_light", delay: 0 }, { name: "sl07_lightrot#1", delay: 16 }, { name: "sl07_lightrot", delay: 0 }, { name: "sl07_off", delay: 16 }, { name: "sl07_on", delay: 0 }, { name: "sl07_door", delay: 1 }]
    }

    Render {
        targetname: "sl07_off"
        target: "sl07_lightrot"
        position: Qt.vector3d(3.4, 6.6, -8.2)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "sl07_on"
        target: "sl07_lightrot"
        position: Qt.vector3d(3.4, 6.6, -8.56)
        rendermode: 5
        renderamt: 16
        renderfx: 0
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "sl07_sound"
        position: Qt.vector3d(2.8, 7.4, -10.36)
        message: "ambience/warn3.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    Light {
        targetname: "sl07_light"
        position: Qt.vector3d(2.28, 7.4, -9.6)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Light {
        targetname: "sl07_light"
        position: Qt.vector3d(2.28, 7.4, -11.52)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Button {
        body: map.model_12
        target: "sl07_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 40
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(1.92, 6.86, -9.96)
        maxs: Qt.vector3d(1.96, 6.94, -9.88)
    }

    Scientist {
        position: Qt.vector3d(3.28, 6.48, -10.08)
        eulerRotation: Qt.vector3d(0, 60, 0)
        modelBody: 1
        spawnflags: 1
    }

    Door {
        body: map.model_13
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        mins: Qt.vector3d(4.48, 6.4, -14.72)
        maxs: Qt.vector3d(4.52, 7.68, -13.12)
    }

    Door {
        body: map.model_14
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        mins: Qt.vector3d(4.6, 6.4, -14.72)
        maxs: Qt.vector3d(4.64, 7.68, -13.12)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_16
        solid: true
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
        mins: Qt.vector3d(0.4, 8.96, -18)
        maxs: Qt.vector3d(4.4, 9.28, -17.98)
    }

    Ladder {
        brush: map.model_17
        mins: Qt.vector3d(0.48, 7.68, -17.12)
        maxs: Qt.vector3d(0.52, 9.44, -16.8)
    }

    Ladder {
        brush: map.model_18
        mins: Qt.vector3d(4.28, 6.4, -15.6)
        maxs: Qt.vector3d(4.32, 8.48, -15.28)
    }

    Door {
        body: map.model_19
        solid: true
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
        mins: Qt.vector3d(1.26, 8.96, -17.22)
        maxs: Qt.vector3d(4.4, 9.28, -17.2)
    }

    Door {
        body: map.model_20
        solid: true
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
        mins: Qt.vector3d(2, 7.68, -17.22)
        maxs: Qt.vector3d(3.6, 8, -17.2)
    }

    Door {
        body: map.model_21
        solid: true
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
        mins: Qt.vector3d(2, 7.68, -18)
        maxs: Qt.vector3d(3.6, 8, -17.98)
    }

    Door {
        body: map.model_22
        solid: true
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
        mins: Qt.vector3d(1.98, 7.68, -17.22)
        maxs: Qt.vector3d(2, 8, -14)
    }

    Door {
        body: map.model_23
        solid: true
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
        mins: Qt.vector3d(1.98, 7.68, -18.88)
        maxs: Qt.vector3d(2, 8, -17.98)
    }

    Door {
        body: map.model_24
        solid: true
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
        mins: Qt.vector3d(3.6, 7.68, -18.88)
        maxs: Qt.vector3d(3.62, 8, -17.98)
    }

    Door {
        body: map.model_25
        solid: true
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
        mins: Qt.vector3d(3.6, 7.68, -17.22)
        maxs: Qt.vector3d(3.62, 8, -15.68)
    }

    Door {
        body: map.model_26
        solid: true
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
        mins: Qt.vector3d(5.2, 8.96, -14.9)
        maxs: Qt.vector3d(6.8, 9.28, -14.88)
    }

    Door {
        body: map.model_27
        solid: true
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
        mins: Qt.vector3d(6.78, 8.96, -15.68)
        maxs: Qt.vector3d(6.8, 9.28, -14.9)
    }

    Door {
        body: map.model_28
        solid: true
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
        mins: Qt.vector3d(9.22, 7.68, -14.9)
        maxs: Qt.vector3d(10, 8, -14.88)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Button {
        body: map.model_30
        target: "c1a3_liftdoor01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.05
        lip: 0.02
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(9.98, 6.8, -14.84)
        maxs: Qt.vector3d(10, 6.88, -14.76)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(3.64, 6.4, -13.64)
        maxs: Qt.vector3d(4.28, 7.52, -13)
    }

    Pushable {
        body: map.model_32
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_33
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_34
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(4.8, 6.4, -15.36)
        maxs: Qt.vector3d(5.44, 7.52, -14.72)
    }

    Pushable {
        body: map.model_36
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_37
        targetname: "sl07_glass"
        target: "sl07_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(1.96, 6.78, -10.04)
        maxs: Qt.vector3d(1.98, 7.02, -9.8)
    }

    Breakable {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(4.8, 6.4, -16.08)
        maxs: Qt.vector3d(5.44, 7.52, -15.44)
    }

    Pushable {
        body: map.model_39
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_40
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Train {
        body: map.model_41
        targetname: "c1a3_lift01"
        target: "lift01a"
        globalname: "c1a3_lift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        movesnd: 6
        stopsnd: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.16, 6.24, -14.56)
        maxs: Qt.vector3d(11.76, 6.4, -12.96)
    }

    PathCorner {
        targetname: "lift01a"
        target: "lift01b"
        position: Qt.vector3d(10.96, 6.32, -13.76)
        spawnflags: 1
    }

    PathCorner {
        targetname: "lift01b"
        target: "lift01c"
        position: Qt.vector3d(10.96, 9.68, -13.76)
        message: "c1a3_changelevel"
    }

    Door {
        body: map.model_42
        targetname: "c1a3_liftdoor01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.04, 6.4, -13.76)
        maxs: Qt.vector3d(10.08, 7.36, -12.96)
    }

    InfoLandmark {
        targetname: "lm_c1a3_da"
        position: Qt.vector3d(11.68, 9.92, -14.48)
    }

    Door {
        body: map.model_43
        targetname: "c1a3_liftdoor01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.04, 6.4, -14.56)
        maxs: Qt.vector3d(10.08, 7.36, -13.76)
    }

    Wall {
        body: map.model_44
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_45
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_46
        solid: true
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.04, 7.56, -14.56)
        maxs: Qt.vector3d(10.08, 8.16, -13.76)
    }

    Door {
        body: map.model_47
        solid: true
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.7
        lip: 0.08
        wait: 5
        movesnd: 7
        stopsnd: 6
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.04, 7.56, -13.76)
        maxs: Qt.vector3d(10.08, 8.16, -12.96)
    }

    ChangeLevelTrigger {
        body: map.model_48
        targetname: "c1a3_changelevel"
        nextMap: "c1a3a"
        landmark: "lm_c1a3_da"
    }

    InfoDecal {
        position: Qt.vector3d(2, 7.19, -14.09)
        source: "decals/_c1a3_red2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.77, 8.13, -12.24)
        source: "decals/_c1a3_red3.png"
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TripmineMine {
        position: Qt.vector3d(2.08, 6.64, -13.12)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(2.08, 6.64, -15.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Pushable {
        body: map.model_51
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_52
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    HumanGrunt {
        position: Qt.vector3d(9.04, 6.8, -14.4)
        eulerRotation: Qt.vector3d(0, -153, 0)
    }

    Scientist {
        targetname: "c1a3lucky"
        position: Qt.vector3d(9.68, 8.16, -16.08)
        eulerRotation: Qt.vector3d(0, 57, 0)
        modelBody: -1
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "c1a3dead"
        position: Qt.vector3d(9.52, 6.4, -13.48)
        entity: "c1a3lucky"
        moveTo: 2
        radius: 20
        angle: 0
        spawnflags: 66
    }

    OnceTrigger {
        body: map.model_53
        target: "c1a3deadmm"
    }

    HealthCharger {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(7.76, 6.72, -1.52)
        maxs: Qt.vector3d(7.84, 7.2, -1.2)
    }

    HealthCharger {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(3.52, 6.72, -11.92)
        maxs: Qt.vector3d(3.6, 7.2, -11.6)
    }

    BarneyDead {
        position: Qt.vector3d(3.2, 6.56, -17.76)
        eulerRotation: Qt.vector3d(0, 31, 0)
        pose: 1
    }

    InfoDecal {
        position: Qt.vector3d(3.28, 6.4, -17.69)
        source: "decals/_bigblood2.png"
    }

    GlockclipItem {
        position: Qt.vector3d(3.36, 6.72, -17.28)
        eulerRotation: Qt.vector3d(0, 34, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(3.2, 6.72, -16.88)
        eulerRotation: Qt.vector3d(0, -134, 0)
    }

    Door {
        body: map.model_56
        targetname: "c1a3_liftdoor01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.08, 6.36, -13.76)
        maxs: Qt.vector3d(10.16, 6.4, -12.96)
    }

    Door {
        body: map.model_57
        targetname: "c1a3_liftdoor01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10.08, 6.36, -14.56)
        maxs: Qt.vector3d(10.16, 6.4, -13.76)
    }

    Mp5Item {
        position: Qt.vector3d(5.92, 6.8, -13.2)
        eulerRotation: Qt.vector3d(0, -20, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(5.56, 6.8, -13.24)
        eulerRotation: Qt.vector3d(0, -53, 0)
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 4
        spawnflags: 256
        mins: Qt.vector3d(2, 6.4, -19.68)
        maxs: Qt.vector3d(2.64, 7.52, -19.04)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 4
        spawnflags: 256
        mins: Qt.vector3d(2.48, 6.4, -18.96)
        maxs: Qt.vector3d(3.12, 7.52, -18.32)
    }

    HurtTrigger {
        body: map.model_60
        dmg: 500
        damagetype: 32
    }

    BuckshotItem {
        position: Qt.vector3d(4.12, 8, -7.48)
        eulerRotation: Qt.vector3d(0, 79, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(4.16, 8, -7.04)
        eulerRotation: Qt.vector3d(0, -65, 0)
    }

    AmbientGeneric {
        targetname: "c1a3_relay03"
        position: Qt.vector3d(2.8, 6.76, -12.08)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    Glow {
        position: Qt.vector3d(2.8, 8.84, -8)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Scientist {
        position: Qt.vector3d(2.32, 6.48, -10.96)
        eulerRotation: Qt.vector3d(0, -157, 0)
        modelBody: 2
        spawnflags: 1
    }

    Shake {
        targetname: "lift1shake2"
        position: Qt.vector3d(10.56, 6.16, -13.44)
        amplitude: 2
        frequency: 1
        duration: 0.5
        radius: 5
    }

    MultiManager {
        targetname: "lift1_mm"
        position: Qt.vector3d(11.36, 6.16, -13.68)
        targets: [{ name: "c1a3_liftdoor01", delay: 0 }, { name: "lift1shake2", delay: 3 }, { name: "lift1shake1", delay: 1 }, { name: "c1a3_lift01", delay: 1 }]
    }

    Shake {
        targetname: "lift1shake1"
        position: Qt.vector3d(10.56, 6.16, -13.76)
        amplitude: 2
        frequency: 1
        duration: 1
        radius: 5
    }

    EnvSound {
        position: Qt.vector3d(4.8, 8.48, -7.04)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(4.16, 8.48, -7.84)
        radius: 1.28
        roomtype: 18
    }

    PathCorner {
        targetname: "lift01e"
        target: "lift01f"
        position: Qt.vector3d(10.96, 9.68, -13.76)
    }

    PathCorner {
        targetname: "lift01d"
        target: "lift01e"
        position: Qt.vector3d(10.96, 12.72, -13.76)
    }

    Button {
        body: map.model_62
        target: "lift1_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(11.78, 6.84, -13.8)
        maxs: Qt.vector3d(11.8, 6.92, -13.72)
    }

    PathCorner {
        targetname: "lift01c"
        target: "lift01d"
        position: Qt.vector3d(10.96, 12.24, -13.76)
    }

    PathCorner {
        targetname: "lift01f"
        target: "lift01a"
        position: Qt.vector3d(10.96, 7.12, -13.76)
        message: "c1a3_liftdoor01"
    }

    OnceTrigger {
        body: map.model_63
        target: "c1a3watch"
    }

    GMan {
        targetname: "c1a3watcher"
        position: Qt.vector3d(1.68, 9.36, -17.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    RelayTrigger {
        targetname: "c1a3kill_gman"
        position: Qt.vector3d(4.33, 9.52, -17.6)
        killtarget: "c1a3watcher"
    }

    ScriptedSequence {
        targetname: "c1a3watch"
        target: "c1a3kill_gman"
        position: Qt.vector3d(5.6, 9.04, -17.61)
        entity: "c1a3watcher"
        play: "idle01"
        moveTo: 1
        radius: 5.12
        angle: 180
    }

    MultiManager {
        targetname: "c1a3deadmm"
        position: Qt.vector3d(7.2, 7.2, -14.4)
        targets: [{ name: "c1a3deadtalk", delay: 0.2 }, { name: "c1a3dead", delay: 0.1 }]
    }

    ScriptedSentence {
        targetname: "c1a3deadtalk"
        position: Qt.vector3d(8.32, 7.2, -14.24)
        entity: "c1a3lucky"
        sentence: "!SC_RESCUED"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 2.7
        spawnflags: 5
    }

    Rotating {
        body: map.model_64
        position: Qt.vector3d(6.47, 9.12, 0.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        fanfriction: 20
        sounds: 4
        looped: true
        volume: 8
        spawnflags: 3
    }

    Ladder {
        brush: map.model_65
        mins: Qt.vector3d(7.32, 6.88, -0.38)
        maxs: Qt.vector3d(7.36, 10.72, -0.06)
    }

    HurtTrigger {
        body: map.model_66
        dmg: 500
        damagetype: 4
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_71
        nextMap: "c1a3"
        landmark: "lm_c1a3_0d"
    }

    InfoLandmark {
        targetname: "lm_c1a3_0d2"
        position: Qt.vector3d(6.88, 8.44, -1.4)
    }

    ChangeLevelTrigger {
        body: map.model_72
        nextMap: "c1a3"
        landmark: "lm_c1a3_0d2"
    }

    AmbientGeneric {
        position: Qt.vector3d(2.72, 9.92, -14.96)
        message: "ambience/industrial2.wav"
        looped: true
        health: 3
        volstart: 6
        spawnflags: 1
    }

    Player {
        id: player
        position: Qt.vector3d(6.24, 7.04, -4.48)
        eulerRotation: Qt.vector3d(0, 89, 0)
    }

    InfoLandmark {
        targetname: "lm_c1a3_0d"
        position: Qt.vector3d(7.68, 8.88, -3.6)
    }

    InfoTarget {
        targetname: "beam09b"
        position: Qt.vector3d(2.04, 6.54, -7.22)
    }

    InfoTarget {
        targetname: "beam09a"
        position: Qt.vector3d(3.56, 6.56, -7.22)
    }

    MultipleTrigger {
        body: map.model_73
        target: "c1a3_relay03"
        wait: 2
        spawnflags: 5
    }

    Beam {
        targetname: "beam09"
        position: Qt.vector3d(2.04, 6.56, -7.62)
        source: "sprites/laserbeam.png"
        lightningStart: "beam09a"
        lightningEnd: "beam09b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(8.03, 6.42, -12.48)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_74
        killtarget: "c1a3watcher"
    }

    MusicTrigger {
        body: map.model_75
        health: 10
    }

    Pushable {
        body: map.model_76
        globalname: "c1a3_slippery"
        mins: Qt.vector3d(-0.12, -0.16, -0.12)
        maxs: Qt.vector3d(0.12, 0.16, 0.12)
    }

    ExplosiveBarrel {
        body: map.model_77
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_78
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_79
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_80
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Door {
        body: map.model_81
        solid: true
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
        mins: Qt.vector3d(3.6, 7.68, -9.68)
        maxs: Qt.vector3d(7.12, 8.88, -5.92)
    }

    Sentry {
        targetname: "c1a3_turret03"
        target: "c1a3_turret03"
        position: Qt.vector3d(2.56, 6.4, -9.44)
        eulerRotation: Qt.vector3d(0, -178, 0)
    }

    Friction {
        body: map.model_82
        modifier: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(1.84, 6.4, -6.24)
        maxs: Qt.vector3d(5.36, 6.41, -3.52)
    }

    Door {
        body: map.model_83
        targetname: "sl08_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.08
        lip: 0.24
        wait: -1
        dmg: 1000
        movesnd: 3
        stopsnd: 7
        lockedSound: 10
        spawnflags: 33
        mins: Qt.vector3d(7.92, 6.32, -0.16)
        maxs: Qt.vector3d(9.2, 7.68, 0)
    }

    HealthCharger {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(5.76, 6.72, -16.48)
        maxs: Qt.vector3d(6.08, 7.2, -16.4)
    }
}
