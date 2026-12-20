import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "'We've Got Hostiles'"
    chaptertitle: "C1A3TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a3/maps/lightmap.png")
    }

    Assets.C1a3_map {
        id: map
    }

    Assets.C1a3_map_hull0 {
        id: hull
    }

    Assets.C1a3_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a3/meshes/solid_0_hull0_mesh.mesh")
    }

    Door {
        body: map.model_1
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
        mins: Qt.vector3d(7.92, -1.36, -0.16)
        maxs: Qt.vector3d(9.2, 0, 0)
    }

    Door {
        body: map.model_2
        targetname: "sl09_door"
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
        mins: Qt.vector3d(-5.52, -0.08, 13.04)
        maxs: Qt.vector3d(-4.24, 1.28, 13.2)
    }

    Rotating {
        body: map.model_3
        targetname: "sl09_lightrot"
        position: Qt.vector3d(-5.51, 0.72, 14.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 390
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Rotating {
        body: map.model_4
        targetname: "sl09_lightrot"
        position: Qt.vector3d(-5.51, 0.72, 12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 390
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Rotating {
        body: map.model_5
        targetname: "sl08_lightrot"
        position: Qt.vector3d(9.19, -0.56, -1.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 410
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Rotating {
        body: map.model_6
        targetname: "sl08_lightrot"
        position: Qt.vector3d(9.19, -0.56, 0.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 410
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Rotating {
        body: map.model_7
        targetname: "sl10_lightrot"
        position: Qt.vector3d(-6.4, 0.72, -1.93)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 410
        fanfriction: 20
        volume: 10
        spawnflags: 86
        rendermode: 5
        renderamt: 0
    }

    Light {
        targetname: "sl10_light"
        position: Qt.vector3d(-6.4, 0.72, -2.04)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Door {
        body: map.model_8
        targetname: "sl10_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.08
        lip: 0.24
        wait: -1
        dmg: 1000
        movesnd: 2
        stopsnd: 7
        lockedSound: 2
        spawnflags: 33
        mins: Qt.vector3d(-7.42, -0.08, -3.2)
        maxs: Qt.vector3d(-7.28, 1.28, -1.92)
    }

    Rotating {
        body: map.model_9
        targetname: "sl10_lightrot"
        position: Qt.vector3d(-8.32, 0.72, -1.93)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 390
        fanfriction: 20
        volume: 10
        spawnflags: 86
        rendermode: 5
        renderamt: 0
    }

    Light {
        targetname: "sl10_light"
        position: Qt.vector3d(-8.32, 0.72, -2.04)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Door {
        body: map.model_10
        targetname: "c1a3_security01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        spawnflags: 32
        mins: Qt.vector3d(-12.48, 0, -1.72)
        maxs: Qt.vector3d(-11.84, 0.96, -1.64)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-11.16, 0.34, -1.72)
        maxs: Qt.vector3d(-10.64, 0.94, -1.64)
    }

    Sentry {
        targetname: "c1a3_turret01"
        target: "c1a3_turret01"
        position: Qt.vector3d(4, -1.28, 2.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    MultipleTrigger {
        body: map.model_12
        target: "c1a3_relay01"
        wait: 2
        spawnflags: 5
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(0.92, -1.12, 6.92)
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
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(0.76, -1.12, 6.54)
    }

    InfoTarget {
        targetname: "beam01b"
        position: Qt.vector3d(2.28, -1.12, 6.54)
    }

    InfoTarget {
        targetname: "beam02b"
        position: Qt.vector3d(7.8, -1.12, -1.84)
    }

    MultipleTrigger {
        body: map.model_13
        target: "c1a3_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam02a"
        position: Qt.vector3d(9.32, -1.12, -2.08)
    }

    Beam {
        targetname: "beam02"
        position: Qt.vector3d(7.92, -1.12, -1.12)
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
        position: Qt.vector3d(7.92, -1.12, -2.08)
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
        position: Qt.vector3d(7.8, -0.48, -1.06)
    }

    MultipleTrigger {
        body: map.model_14
        target: "c1a3_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam03a"
        position: Qt.vector3d(9.32, -1.12, -1.46)
    }

    InfoTarget {
        targetname: "beam04b"
        position: Qt.vector3d(7.8, -1.12, -2.08)
    }

    MultipleTrigger {
        body: map.model_15
        target: "c1a3_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam04a"
        position: Qt.vector3d(9.32, -0.48, -2.72)
    }

    Beam {
        targetname: "beam04"
        position: Qt.vector3d(7.92, -1.12, -2.72)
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
        position: Qt.vector3d(3.52, -1.12, -3.72)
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
        position: Qt.vector3d(3.12, -1.12, -3.56)
    }

    MultipleTrigger {
        body: map.model_16
        target: "c1a3_relay03"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam05a"
        position: Qt.vector3d(3.76, -1.12, -5.88)
    }

    Beam {
        targetname: "beam06"
        position: Qt.vector3d(3.56, -1.12, -6.64)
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
        position: Qt.vector3d(2.04, -1.12, -6.24)
    }

    InfoTarget {
        targetname: "beam06b"
        position: Qt.vector3d(3.56, -0.48, -6.24)
    }

    MultipleTrigger {
        body: map.model_17
        target: "c1a3_relay03"
        wait: 2
        spawnflags: 5
    }

    Rotating {
        body: map.model_18
        position: Qt.vector3d(6.47, 1.44, 0.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        fanfriction: 20
        sounds: 4
        looped: true
        volume: 8
        spawnflags: 3
    }

    Ladder {
        brush: map.model_19
        mins: Qt.vector3d(-9.62, -0.78, 1.3)
        maxs: Qt.vector3d(-9.3, 1.76, 1.34)
    }

    Ladder {
        brush: map.model_20
        mins: Qt.vector3d(5.6, -0.78, 1.28)
        maxs: Qt.vector3d(5.92, 2, 1.32)
    }

    ChangeLevelTrigger {
        body: map.model_21
        nextMap: "c1a3c"
        landmark: "lm_c1a3_c0"
    }

    Button {
        body: map.model_22
        target: "c1a3_silodoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.05
        lip: 0.1
        wait: 3
        sounds: 3
        spawnflags: 1
        mins: Qt.vector3d(-9.99, 0.36, -0.84)
        maxs: Qt.vector3d(-9.91, 0.46, -0.76)
    }

    Door {
        body: map.model_23
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        mins: Qt.vector3d(7.48, 0, 9.52)
        maxs: Qt.vector3d(7.5, 0.96, 10.16)
    }

    ScientistDead {
        position: Qt.vector3d(2, 0.16, 12.72)
        eulerRotation: Qt.vector3d(0, 47, 0)
    }

    BarneyDead {
        position: Qt.vector3d(9.28, 0, 13.92)
        eulerRotation: Qt.vector3d(0, 31, 0)
        pose: 1
    }

    Spark {
        position: Qt.vector3d(0.72, 0.16, -4.72)
        maxDelay: 2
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
        mins: Qt.vector3d(6.24, 0.32, 6.4)
        maxs: Qt.vector3d(7.12, 1.52, 6.44)
    }

    Render {
        targetname: "sl10_on"
        target: "sl10_lightrot"
        position: Qt.vector3d(-8.32, 0.16, -3.16)
        rendermode: 5
        renderamt: 16
        renderfx: 0
        rendercolor: "#000000"
    }

    InfoDecal {
        position: Qt.vector3d(1.99, 0, 12.62)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.28, 0, 13.92)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.13, 0, 13.36)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.79, -1.28, 6)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.72, -0.69, 7.43)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.72, -0.69, 6.98)
        source: "decals/_blood5.png"
    }

    HurtTrigger {
        body: map.model_25
        dmg: 500
        damagetype: 4
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_27
        mins: Qt.vector3d(4.34, -0.08, -7.32)
        maxs: Qt.vector3d(4.38, 0.66, -6.92)
    }

    Ladder {
        brush: map.model_28
        mins: Qt.vector3d(6.62, 1.16, 6.6)
        maxs: Qt.vector3d(6.64, 1.62, 7)
    }

    Ladder {
        brush: map.model_29
        mins: Qt.vector3d(7.86, 0.54, 10.1)
        maxs: Qt.vector3d(8.26, 1.6, 10.14)
    }

    Door {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        mins: Qt.vector3d(9.76, 0, 8.4)
        maxs: Qt.vector3d(10.4, 1.12, 8.44)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_32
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
        mins: Qt.vector3d(-5.52, 0, 8.92)
        maxs: Qt.vector3d(-3.6, 1.2, 8.96)
    }

    Door {
        body: map.model_33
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
        mins: Qt.vector3d(-7.6, 1.28, 6.88)
        maxs: Qt.vector3d(-7.56, 2.48, 10.52)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Render {
        targetname: "sl10_off"
        target: "sl10_lightrot"
        position: Qt.vector3d(-7.96, 0.16, -3.16)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Button {
        body: map.model_36
        targetname: "firedoor_opener"
        target: "sl10_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 40
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-8.04, 0.46, -1.7)
        maxs: Qt.vector3d(-7.96, 0.54, -1.68)
    }

    AmbientGeneric {
        targetname: "sl10_sound"
        position: Qt.vector3d(-7.56, 1, -2.56)
        message: "ambience/warn3.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "sl09_sound"
        position: Qt.vector3d(-4.88, 1, 12.92)
        message: "ambience/warn3.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    Render {
        targetname: "sl09_off"
        target: "sl09_lightrot"
        position: Qt.vector3d(-3.96, 0.16, 12.4)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "sl09_on"
        target: "sl09_lightrot"
        position: Qt.vector3d(-3.96, 0.16, 12.04)
        rendermode: 5
        renderamt: 16
        renderfx: 0
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "sl09_mm"
        position: Qt.vector3d(-4.04, 0.08, 11.76)
        targets: [{ name: "sl09_glass", delay: 0 }, { name: "sl09_sound#1", delay: 16 }, { name: "sl09_sound", delay: 0 }, { name: "sl09_light#1", delay: 16 }, { name: "sl09_light", delay: 0 }, { name: "sl09_lightrot#1", delay: 16 }, { name: "sl09_lightrot", delay: 0 }, { name: "sl09_off", delay: 16 }, { name: "sl09_on", delay: 0 }, { name: "sl09_door", delay: 1 }]
    }

    Light {
        targetname: "sl09_light"
        position: Qt.vector3d(-5.4, 0.72, 12.16)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Light {
        targetname: "sl09_light"
        position: Qt.vector3d(-5.4, 0.72, 14.08)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    MultiManager {
        targetname: "sl10_mm"
        position: Qt.vector3d(-8.6, 0.08, -3.24)
        targets: [{ name: "sl10_glass", delay: 0 }, { name: "sl10_lightrot#1", delay: 16 }, { name: "sl10_sound#1", delay: 16 }, { name: "sl10_sound", delay: 0 }, { name: "sl10_light#1", delay: 16 }, { name: "sl10_light", delay: 0 }, { name: "sl10_lightrot", delay: 0 }, { name: "sl10_off", delay: 16 }, { name: "sl10_on", delay: 0 }, { name: "sl10_door", delay: 1 }]
    }

    Door {
        body: map.model_37
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-3.26, 1.6, 10.56)
        maxs: Qt.vector3d(-2.78, 1.62, 11)
    }

    Door {
        body: map.model_38
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-5.14, 1.6, 10.56)
        maxs: Qt.vector3d(-4.66, 1.62, 11)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(-6.24, 0, 7.76)
        maxs: Qt.vector3d(-5.28, 1.28, 8.72)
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

    Pushable {
        body: map.model_42
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_43
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Door {
        body: map.model_44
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
        mins: Qt.vector3d(-3.28, 0, 4.2)
        maxs: Qt.vector3d(-1.36, 1.2, 4.24)
    }

    Pushable {
        body: map.model_45
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_46
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    MultiManager {
        targetname: "c1a3_vent01_mm"
        position: Qt.vector3d(-14.4, 0.24, -3.16)
        targets: [{ name: "c1a3_spawn01", delay: 1 }, { name: "c1a3_vent01", delay: 0 }]
    }

    Pushable {
        body: map.model_47
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_48
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-3.12, 0, 8.64)
        maxs: Qt.vector3d(-2.48, 1.12, 9.28)
    }

    Pushable {
        body: map.model_50
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_51
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_53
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
        mins: Qt.vector3d(5.36, 0.32, 6.4)
        maxs: Qt.vector3d(6.24, 1.52, 6.44)
    }

    Door {
        body: map.model_54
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
        mins: Qt.vector3d(8.04, 0.32, 6.4)
        maxs: Qt.vector3d(8.36, 1.52, 6.44)
    }

    Door {
        body: map.model_55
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
        mins: Qt.vector3d(7.76, 0.32, 6.4)
        maxs: Qt.vector3d(8.04, 1.52, 6.44)
    }

    Door {
        body: map.model_56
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
        mins: Qt.vector3d(9.12, 0.32, 6.4)
        maxs: Qt.vector3d(9.4, 1.52, 6.44)
    }

    Door {
        body: map.model_57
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
        mins: Qt.vector3d(8.36, 0.32, 6.4)
        maxs: Qt.vector3d(9.12, 1.52, 6.44)
    }

    Door {
        body: map.model_58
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
        mins: Qt.vector3d(9.36, 0.32, 5.28)
        maxs: Qt.vector3d(9.4, 1.52, 6.4)
    }

    Door {
        body: map.model_59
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
        mins: Qt.vector3d(9.36, 0.32, 4.16)
        maxs: Qt.vector3d(9.4, 1.52, 5.28)
    }

    Light {
        targetname: "sl08_light"
        position: Qt.vector3d(9.08, -0.56, 0.88)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Render {
        targetname: "sl08_off"
        target: "sl08_lightrot"
        position: Qt.vector3d(8, -1.08, 2.32)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "sl08_on"
        target: "sl08_lightrot"
        position: Qt.vector3d(8, -1.08, 1.92)
        rendermode: 5
        renderamt: 16
        renderfx: 0
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "sl08_mm"
        position: Qt.vector3d(7.92, -1.16, 2.64)
        targets: [{ name: "sl08_glass", delay: 0 }, { name: "sl08_sound#1", delay: 16 }, { name: "sl08_sound", delay: 0 }, { name: "sl08_light#1", delay: 16 }, { name: "sl08_light", delay: 0 }, { name: "sl08_lightrot#1", delay: 16 }, { name: "sl08_lightrot", delay: 0 }, { name: "sl08_off", delay: 16 }, { name: "sl08_on", delay: 0 }, { name: "sl08_door", delay: 1 }]
    }

    Light {
        targetname: "sl08_light"
        position: Qt.vector3d(9.08, -0.56, -1.04)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "sl08_sound"
        position: Qt.vector3d(8.56, -0.28, 0.12)
        message: "ambience/warn3.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    Button {
        body: map.model_60
        target: "sl08_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 40
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(9.42, -0.82, 0.52)
        maxs: Qt.vector3d(9.44, -0.74, 0.6)
    }

    RelayTrigger {
        targetname: "c1a3_relay01"
        target: "c1a3_turret01"
        position: Qt.vector3d(1.28, -0.96, 5.12)
        triggerstate: 1
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_63
        nextMap: "c1a4"
        landmark: "c1a3toc1a4"
    }

    Sentry {
        targetname: "c1a3_turret02"
        target: "c1a3_turret02"
        position: Qt.vector3d(8.8, -1.28, 5.92)
        eulerRotation: Qt.vector3d(0, -2, 0)
    }

    Breakable {
        body: map.model_64
        targetname: "sl10_glass"
        target: "sl10_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-8.12, 0.38, -1.74)
        maxs: Qt.vector3d(-7.88, 0.62, -1.72)
    }

    RelayTrigger {
        targetname: "c1a3_relay02"
        target: "c1a3_turret02"
        position: Qt.vector3d(8.2, -0.96, 3.44)
        triggerstate: 1
    }

    Breakable {
        body: map.model_65
        targetname: "sl09_glass"
        target: "sl09_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-5.72, 0.38, 12.36)
        maxs: Qt.vector3d(-5.7, 0.62, 12.6)
    }

    Button {
        body: map.model_66
        target: "sl09_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 40
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-5.76, 0.46, 12.44)
        maxs: Qt.vector3d(-5.74, 0.54, 12.52)
    }

    Breakable {
        body: map.model_67
        targetname: "sl08_glass"
        target: "sl08_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(9.38, -0.9, 0.44)
        maxs: Qt.vector3d(9.4, -0.66, 0.68)
    }

    Door {
        body: map.model_68
        targetname: "c1a3_silodoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.2
        lip: 0.16
        wait: 4
        movesnd: 6
        stopsnd: 6
        lockedSound: 10
        spawnflags: 32
        mins: Qt.vector3d(-11.92, -0.08, -5.12)
        maxs: Qt.vector3d(-9.04, 1.76, -4.8)
    }

    InfoDecal {
        position: Qt.vector3d(-3.12, 0.75, 1.17)
        source: "decals/_c1a3_grn1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.72, -0.52, 8.37)
        source: "decals/_c1a3_red1.png"
    }

    Breakable {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(6.08, -1.28, 3.28)
        maxs: Qt.vector3d(6.72, -0.16, 3.92)
    }

    Breakable {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 17
        spawnflags: 256
        mins: Qt.vector3d(5.44, -1.28, 3.28)
        maxs: Qt.vector3d(6.08, -0.16, 3.92)
    }

    AmbientGeneric {
        position: Qt.vector3d(3.2, 0.88, 3.04)
        message: "ambience/industrial2.wav"
        looped: true
        health: 3
        volstart: 6
        spawnflags: 1
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_72
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        mins: Qt.vector3d(7.54, 0, 9.52)
        maxs: Qt.vector3d(7.56, 0.96, 10.16)
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Scientist {
        targetname: "glassman"
        position: Qt.vector3d(-11.04, 0, -4.22)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "beatglass"
        target: "bang"
        position: Qt.vector3d(-10.3, 0, -1.93)
        entity: "glassman"
        play: "wave"
        moveTo: 2
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "bang"
        target: "runaway"
        position: Qt.vector3d(-10.3, 0, -1.93)
        entity: "glassman"
        play: "beatdoor"
        radius: 5.12
        angle: 180
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "runaway"
        target: "keeprunning"
        position: Qt.vector3d(-2.4, 0, -2.2)
        entity: "glassman"
        play: "pause"
        moveTo: 2
        radius: 22
        angle: 243
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "keeprunning"
        target: "keeprunning"
        position: Qt.vector3d(-2.24, 0, 3.44)
        entity: "glassman"
        play: "pondering2"
        moveTo: 2
        radius: 20
        angle: 183
        spawnflags: 32
    }

    OnceTrigger {
        body: map.model_74
        target: "c1a3_security01"
    }

    HealthCharger {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(8.32, 0.32, 8.64)
        maxs: Qt.vector3d(8.64, 0.8, 8.72)
    }

    GlockclipItem {
        position: Qt.vector3d(9.52, 0.48, 13.84)
        eulerRotation: Qt.vector3d(0, -57, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(9.52, 0.48, 14.2)
    }

    HealthCharger {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-12.16, 0.32, -0.08)
        maxs: Qt.vector3d(-11.84, 0.8, 0)
    }

    InfoLandmark {
        targetname: "lm_c1a3_c0"
        position: Qt.vector3d(17.44, 2.48, 1.16)
    }

    BuckshotItem {
        position: Qt.vector3d(-11.2, 0.32, -1.4)
        eulerRotation: Qt.vector3d(0, -69, 0)
    }

    ShotgunItem {
        position: Qt.vector3d(-10.82, 0.32, -1.4)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    HurtTrigger {
        body: map.model_77
        dmg: 500
        damagetype: 32
    }

    Mp5Item {
        position: Qt.vector3d(10.8, 0.64, 8.88)
    }

    Mp5clipItem {
        position: Qt.vector3d(10.48, 0.64, 10.16)
    }

    Breakable {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(6.24, -1.28, 5.76)
        maxs: Qt.vector3d(6.88, -0.16, 6.4)
    }

    InfoDecal {
        position: Qt.vector3d(8.73, 1.03, 7.2)
        source: "decals/_c1a3_red1.png"
    }

    ScientistDead {
        position: Qt.vector3d(10.07, 0, 7.76)
        eulerRotation: Qt.vector3d(0, 180, 0)
        pose: 2
        modelBody: 3
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    BuckshotItem {
        position: Qt.vector3d(-10.44, 0.32, -1.4)
        eulerRotation: Qt.vector3d(0, 133, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(9.92, 0.64, 10.16)
        eulerRotation: Qt.vector3d(0, 42, 0)
    }

    Button {
        body: map.model_82
        target: "ele_doors_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(-14.41, 0.4, -1.62)
        maxs: Qt.vector3d(-14.33, 0.48, -1.6)
    }

    Pushable {
        body: map.model_83
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Glow {
        position: Qt.vector3d(-4.88, 2.44, 3.04)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-2.96, 2.44, 3.04)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-2, 2.44, 3.04)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-2, 2.44, 5.36)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-3.92, 2.44, 5.36)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-3.92, 2.44, 7.76)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-2, 2.44, 7.76)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-2.96, 2.44, 10.16)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    HumanGruntDead {
        position: Qt.vector3d(-5.08, 0, 3.48)
        eulerRotation: Qt.vector3d(0, -133, 0)
        modelBody: 2
    }

    Light {
        targetname: "c1a3_silodoor"
        position: Qt.vector3d(-10.48, 1.84, -4.4)
        style: 35
        pattern: "aaaaaaaazzzzzzzz"
    }

    TripmineMine {
        position: Qt.vector3d(-3.28, 0.24, -3.28)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Beam {
        targetname: "beam20"
        position: Qt.vector3d(-2.64, 0.16, -1.44)
        source: "sprites/laserbeam.png"
        lightningStart: "beam20a"
        lightningEnd: "beam20b"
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

    MultipleTrigger {
        body: map.model_84
        target: "c1a3_relay00"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam20a"
        position: Qt.vector3d(-1.24, 0.16, -0.8)
    }

    InfoTarget {
        targetname: "beam20b"
        position: Qt.vector3d(-2.76, 0.16, -0.56)
    }

    InfoTarget {
        targetname: "beam21b"
        position: Qt.vector3d(-1.24, 0.68, -0.56)
    }

    InfoTarget {
        targetname: "beam21a"
        position: Qt.vector3d(-2.76, 0.68, -0.8)
    }

    MultipleTrigger {
        body: map.model_85
        target: "c1a3_relay00"
        wait: 2
        spawnflags: 5
    }

    Beam {
        targetname: "beam21"
        position: Qt.vector3d(-2.64, 0.16, -1.04)
        source: "sprites/laserbeam.png"
        lightningStart: "beam21a"
        lightningEnd: "beam21b"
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

    EnvSound {
        position: Qt.vector3d(-13.04, 0.44, -2.56)
        radius: 1.28
        roomtype: 18
    }

    AmbientGeneric {
        targetname: "c1a3_relay00"
        position: Qt.vector3d(-2, 0.68, -0.4)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    TripmineMine {
        position: Qt.vector3d(-3.92, 0.24, 14.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-1.28, 0.48, 13.76)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Glow {
        position: Qt.vector3d(1.52, 1.16, 5.6)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(1.52, 1.16, 3.68)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(3.76, 1.16, 3.68)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(3.76, 1.16, 5.6)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(6.24, 2.28, 5.6)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(6.24, 2.28, 3.68)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(8.56, 2.28, 5.6)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    AmbientGeneric {
        targetname: "c1a3_relay01"
        position: Qt.vector3d(1.52, -0.92, 6.56)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "c1a3_relay02"
        position: Qt.vector3d(8.56, -0.92, -1.72)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "c1a3_relay03"
        position: Qt.vector3d(2.84, -0.92, -5.44)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Glow {
        position: Qt.vector3d(3.76, 1.16, 8.4)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    ScientistDead {
        position: Qt.vector3d(1.76, -1.28, 5.92)
        eulerRotation: Qt.vector3d(0, -62, 0)
    }

    Headcrab {
        position: Qt.vector3d(5.38, 1.66, 7.94)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    EnvSound {
        position: Qt.vector3d(-11.2, 0.44, -0.16)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-7.68, 1.76, 10.72)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-7.84, 1.76, 10.24)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(8, 1.76, 10.4)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(8.16, 0.96, 9.28)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(5.92, 0.96, 6.88)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(6.88, 1.76, 7.2)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-15.23, 0.48, -0.84)
        radius: 1.28
        roomtype: 8
    }

    Door {
        body: map.model_87
        targetname: "ele_doors_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.06
        wait: 4
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(-15.81, 0, -1.52)
        maxs: Qt.vector3d(-15.17, 0.96, -1.44)
    }

    Door {
        body: map.model_88
        targetname: "ele_doors_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.06
        wait: 4
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(-15.17, 0, -1.52)
        maxs: Qt.vector3d(-14.53, 0.96, -1.44)
    }

    Button {
        body: map.model_89
        target: "broken_ele_button_sound"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 0
        lockedSound: 10
        spawnflags: 65
        mins: Qt.vector3d(-15.94, 0.32, -1.36)
        maxs: Qt.vector3d(-15.86, 0.48, -1.34)
    }

    InfoLandmark {
        targetname: "c1a2_to_c1a3"
        position: Qt.vector3d(-15.89, 0.96, 0.16)
    }

    ChangeLevelTrigger {
        body: map.model_90
        targetname: "transition_to_c1a3"
        nextMap: "c1a2b"
        landmark: "c1a2_to_c1a3"
    }

    AutoTrigger {
        target: "ele_doors_1"
        position: Qt.vector3d(-15.8, 0.93, -0.14)
        triggerstate: 1
        spawnflags: 1
    }

    MultipleTrigger {
        body: map.model_91
        target: "ele_doors_1"
        wait: 2
    }

    AmbientGeneric {
        targetname: "broken_ele_button_sound"
        position: Qt.vector3d(-15.89, 0.52, -1.17)
        message: "buttons/button10.wav"
        soundLength: 0.4
        health: 4
        spawnflags: 50
    }

    Player {
        id: player
        position: Qt.vector3d(-15.17, 0.47, -0.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sentry {
        targetname: "c1a3_turret00"
        target: "c1a3_turret00"
        position: Qt.vector3d(-3.36, 0, 6.56)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    RelayTrigger {
        targetname: "c1a3_relay00"
        target: "c1a3_turret00"
        position: Qt.vector3d(-3.36, 0.48, 6.08)
        triggerstate: 1
    }

    Trigger {
        body: map.model_92
    }

    Trigger {
        body: map.model_93
    }

    OnceTrigger {
        body: map.model_94
        target: "ventgrabmm"
    }

    Barney {
        targetname: "scrapper"
        position: Qt.vector3d(-10.47, 0, -0.35)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        targetname: "bully"
        position: Qt.vector3d(-10.88, 0, -0.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 16
    }

    ScriptedSequence {
        targetname: "ventgrab"
        position: Qt.vector3d(-10.47, 0, -0.35)
        entity: "scrapper"
        play: "c1a3_ventb"
        idle: "c1a3_bidle"
        moveTo: 4
        radius: 5.12
        angle: 270
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "ventgrab"
        position: Qt.vector3d(-10.88, 0.71, -0.28)
        entity: "bully"
        play: "vent_c1a3"
        idle: "vent_zidle"
        moveTo: 4
        radius: 5.12
        angle: 270
        spawnflags: 32
    }

    MultiManager {
        targetname: "ventgrabmm"
        position: Qt.vector3d(-11.2, 0.57, -1.96)
        targets: [{ name: "beatglass", delay: 0 }, { name: "ventshotsound#3", delay: 11.6 }, { name: "ventshotsound#2", delay: 10.8 }, { name: "ventshotsound#1", delay: 9 }, { name: "ventshotsound", delay: 9.6 }, { name: "ventshot#7", delay: 11.7 }, { name: "ventshot#6", delay: 10.9 }, { name: "ventshot#5", delay: 9.7 }, { name: "ventshot#4", delay: 9.1 }, { name: "ventshot#3", delay: 11.6 }, { name: "ventshot#2", delay: 10.8 }, { name: "ventshot#1", delay: 9.6 }, { name: "ventshot", delay: 9 }, { name: "ventgrab", delay: 1.8 }]
    }

    AmbientGeneric {
        targetname: "ventshotsound"
        position: Qt.vector3d(-10.92, 0.84, -0.92)
        message: "barney/ba_attack2.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 50
    }

    Light {
        targetname: "ventshot"
        position: Qt.vector3d(-10.32, 0.88, 0.84)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "smtele_light01"
        position: Qt.vector3d(-4.48, 0.64, 2.4)
        style: 37
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(-4.48, 0.64, 2.4)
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
        position: Qt.vector3d(-4.48, 0.64, 2.4)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "mm01_flash"
        position: Qt.vector3d(-4.48, 0.64, 2.4)
        targets: [{ name: "smtele_beams01#1", delay: 1 }, { name: "smtele_beams01", delay: 0 }, { name: "smtele_spawner01#1", delay: 1 }, { name: "smtele_light01#1", delay: 1 }, { name: "smtele_light01", delay: 0 }, { name: "smtele_spawner01", delay: 0 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_sound01a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner01"
        target: "mm01_flash"
        position: Qt.vector3d(-4.48, 0.64, 2.4)
        eulerRotation: Qt.vector3d(0, -126, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(-4.48, 0.64, 2.4)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(-4.48, 0.64, 2.4)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(-4.48, 0.64, 2.4)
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

    OnceTrigger {
        body: map.model_95
        target: "smtele_spawner01"
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(-4.48, 0.8, 9.76)
        style: 38
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(-4.48, 0.8, 9.76)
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
        position: Qt.vector3d(-4.48, 0.8, 9.76)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "mm02_flash"
        position: Qt.vector3d(-4.48, 0.8, 9.76)
        targets: [{ name: "smtele_beams02#1", delay: 1 }, { name: "smtele_beams02", delay: 0 }, { name: "smtele_spawner02#1", delay: 1 }, { name: "smtele_light02#1", delay: 1 }, { name: "smtele_light02", delay: 0 }, { name: "smtele_spawner02", delay: 0 }, { name: "smtele_sprite02b", delay: 0 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_sound02a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner02"
        target: "mm02_flash"
        position: Qt.vector3d(-4.48, 0.8, 9.76)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(-4.48, 0.8, 9.76)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(-4.48, 0.8, 9.76)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(-4.48, 0.8, 9.76)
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

    OnceTrigger {
        body: map.model_96
        target: "smtele_spawner02"
    }

    OnceTrigger {
        body: map.model_97
        target: "smtele_spawner03"
    }

    Light {
        targetname: "smtele_light04"
        position: Qt.vector3d(1.2, -0.84, 7.52)
        style: 39
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite04a"
        position: Qt.vector3d(1.2, -0.84, 7.52)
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
        targetname: "smtele_sprite04b"
        position: Qt.vector3d(1.2, -0.84, 7.52)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "mm04_flash"
        position: Qt.vector3d(1.2, -0.84, 7.52)
        targets: [{ name: "smtele_beams04#1", delay: 1 }, { name: "smtele_beams04", delay: 0 }, { name: "smtele_spawner04#1", delay: 1 }, { name: "smtele_light04#1", delay: 1 }, { name: "smtele_light04", delay: 0 }, { name: "smtele_spawner04", delay: 0 }, { name: "smtele_sprite04b", delay: 0 }, { name: "smtele_sprite04a", delay: 0 }, { name: "smtele_sound04b", delay: 0.5 }, { name: "smtele_sound04a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner04"
        target: "mm04_flash"
        position: Qt.vector3d(1.2, -1.08, 7.52)
        eulerRotation: Qt.vector3d(0, -38, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound04a"
        position: Qt.vector3d(1.2, -0.84, 7.52)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound04b"
        position: Qt.vector3d(1.2, -0.84, 7.52)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams04"
        position: Qt.vector3d(1.2, -0.84, 7.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams04"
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

    OnceTrigger {
        body: map.model_98
        target: "smtele_spawner04"
    }

    OnceTrigger {
        body: map.model_99
        target: "smtele_spawner01"
    }

    Light {
        targetname: "smtele_light05"
        position: Qt.vector3d(8.96, -0.2, 5.04)
        style: 40
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite05a"
        position: Qt.vector3d(8.96, -0.2, 5.04)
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
        targetname: "smtele_sprite05b"
        position: Qt.vector3d(8.96, -0.2, 5.04)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "mm05_flash"
        position: Qt.vector3d(8.96, -0.2, 5.04)
        targets: [{ name: "smtele_beams05#1", delay: 1 }, { name: "smtele_beams05", delay: 0 }, { name: "smtele_spawner05#1", delay: 1 }, { name: "smtele_light05#1", delay: 1 }, { name: "smtele_light05", delay: 0 }, { name: "smtele_spawner05", delay: 0 }, { name: "smtele_sprite05b", delay: 0 }, { name: "smtele_sprite05a", delay: 0 }, { name: "smtele_sound05b", delay: 0.5 }, { name: "smtele_sound05a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner05"
        target: "mm05_flash"
        position: Qt.vector3d(8.96, -0.2, 5.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 5
        maxLiveChildren: 3
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound05a"
        position: Qt.vector3d(8.96, -0.2, 5.04)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound05b"
        position: Qt.vector3d(8.96, -0.2, 5.04)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams05"
        position: Qt.vector3d(8.96, -0.2, 5.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams05"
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

    OnceTrigger {
        body: map.model_100
        target: "smtele_spawner05"
    }

    ArmorCharger {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-9.12, 0.32, -4.32)
        maxs: Qt.vector3d(-9.04, 0.8, -4)
    }

    Mp5Item {
        position: Qt.vector3d(-5.2, 0.24, 2.96)
        eulerRotation: Qt.vector3d(0, 62, 0)
    }

    MultiManager {
        targetname: "beatglass"
        position: Qt.vector3d(-11.52, 0.64, -2.56)
        targets: [{ name: "gmanlook", delay: 4 }, { name: "c1a3_sci_silo2a", delay: 5.5 }, { name: "c1a3_sci_silo1a", delay: 0.1 }]
    }

    ScriptedSentence {
        targetname: "c1a3_sci_silo1a"
        position: Qt.vector3d(-11.52, 0.32, -2.88)
        entity: "glassman"
        sentence: "!SC_SILO1A"
        duration: 3
        radius: 5.12
        attenuation: 1
        soundLength: 5.1
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "c1a3_sci_silo2a"
        position: Qt.vector3d(-11.52, 0.32, -3.27)
        entity: "glassman"
        sentence: "!SC_SILO2A"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 2.2
        spawnflags: 5
    }

    ChangeLevelTrigger {
        body: map.model_102
        nextMap: "c1a3d"
        landmark: "lm_c1a3_0d"
    }

    InfoLandmark {
        targetname: "lm_c1a3_0d"
        position: Qt.vector3d(7.68, 1.2, -3.6)
    }

    ChangeLevelTrigger {
        body: map.model_103
        nextMap: "c1a3d"
        landmark: "lm_c1a3_0d2"
    }

    InfoLandmark {
        targetname: "lm_c1a3_0d2"
        position: Qt.vector3d(6.88, 0.76, -1.4)
    }

    Pushable {
        body: map.model_104
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Door {
        body: map.model_105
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
        mins: Qt.vector3d(5.36, 1.52, 6.4)
        maxs: Qt.vector3d(6, 2.4, 6.44)
    }

    Door {
        body: map.model_106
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
        mins: Qt.vector3d(6, 1.52, 6.4)
        maxs: Qt.vector3d(6.64, 2.4, 6.44)
    }

    OnceTrigger {
        body: map.model_107
        target: "smtele_spawner03"
    }

    Pushable {
        body: map.model_108
        globalname: "c1a3_slippery"
        mins: Qt.vector3d(-0.12, -0.16, -0.12)
        maxs: Qt.vector3d(0.12, 0.16, 0.12)
    }

    OnceTrigger {
        body: map.model_109
        target: "smtele_spawner02"
    }

    OnceTrigger {
        body: map.model_110
        target: "smtele_spawner03"
    }

    OnceTrigger {
        body: map.model_111
        target: "smtele_spawner04"
    }

    OnceTrigger {
        body: map.model_112
        target: "smtele_spawner05"
    }

    OnceTrigger {
        body: map.model_113
        target: "smtele_spawner05"
    }

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(10.72, 0.64, 13.44)
        style: 41
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(10.72, 0.64, 13.44)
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
        position: Qt.vector3d(10.72, 0.64, 13.44)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "mm03_flash"
        position: Qt.vector3d(10.72, 0.64, 13.44)
        targets: [{ name: "smtele_beams03#1", delay: 1 }, { name: "smtele_beams03", delay: 0 }, { name: "smtele_spawner03#1", delay: 1 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_spawner03", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sound03a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "smtele_spawner03"
        target: "mm03_flash"
        position: Qt.vector3d(10.72, 0.2, 13.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 3
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(10.72, 0.64, 13.44)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(10.72, 0.64, 13.44)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(10.72, 0.64, 13.44)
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

    MonsterMaker {
        position: Qt.vector3d(4.38, 0.01, 14.46)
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

    MonsterMaker {
        position: Qt.vector3d(8.96, 2.41, 0.08)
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

    AmbientGeneric {
        targetname: "ventscream"
        position: Qt.vector3d(-10.88, 0.84, 0.56)
        message: "barney/ba_die1.WAV"
        soundLength: 0.8
        health: 10
        spawnflags: 50
    }

    GibShooter {
        targetname: "ventgibs"
        position: Qt.vector3d(-10.64, 0.88, 0.88)
        movedir: Qt.vector3d(-0.7431, 0, -0.6691)
        count: 6
        speed: 2
        variance: 0.15
        life: 4
    }

    AmbientGeneric {
        targetname: "venthit"
        position: Qt.vector3d(-10.92, 0.84, 0.84)
        message: "common/bodysplat.wav"
        soundLength: 2
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "ventno"
        position: Qt.vector3d(-10.92, 0.84, 0.32)
        message: "scientist/scream15.WAV"
        soundLength: 0.3
        health: 10
        spawnflags: 50
    }

    MultiManager {
        targetname: "ventgrabmm"
        position: Qt.vector3d(-11.2, 0.57, -2.2)
        targets: [{ name: "ventyell", delay: 7 }, { name: "ventno", delay: 8.4 }, { name: "ventgibs", delay: 13.3 }, { name: "venthit", delay: 13.2 }, { name: "ventscream", delay: 12 }]
    }

    AmbientGeneric {
        targetname: "ventyell"
        position: Qt.vector3d(-11.16, 0.84, -0.36)
        message: "barney/ba_die1.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 50
    }

    OnceTrigger {
        body: map.model_114
        target: "smtele_spawner02"
    }

    Button {
        body: map.model_115
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(3.7, 0.62, 14.13)
        maxs: Qt.vector3d(3.82, 0.7, 14.17)
    }

    Button {
        body: map.model_116
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(3.7, 0.54, 14.13)
        maxs: Qt.vector3d(3.82, 0.62, 14.17)
    }

    Button {
        body: map.model_117
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(3.7, 0.47, 14.13)
        maxs: Qt.vector3d(3.82, 0.54, 14.17)
    }

    Button {
        body: map.model_118
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(3.7, 0.38, 14.13)
        maxs: Qt.vector3d(3.82, 0.47, 14.17)
    }

    Button {
        body: map.model_119
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(3.7, 0.3, 14.13)
        maxs: Qt.vector3d(3.82, 0.38, 14.17)
    }

    Breakable {
        body: map.model_120
        target: "busted_soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(3.82, 0.18, 14.13)
        maxs: Qt.vector3d(4.3, 1, 14.17)
    }

    Beverage {
        targetname: "soda_spawner_2"
        position: Qt.vector3d(3.99, 0.49, 14.22)
        health: 10
        skin: 6
        spillSounds: 2
    }

    RelayTrigger {
        targetname: "busted_soda_spawner_2"
        target: "soda_spawner_2"
        position: Qt.vector3d(3.99, 0.71, 14.41)
    }

    Button {
        body: map.model_121
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(4.54, 0.62, 14.14)
        maxs: Qt.vector3d(4.66, 0.7, 14.18)
    }

    Button {
        body: map.model_122
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(4.54, 0.54, 14.14)
        maxs: Qt.vector3d(4.66, 0.62, 14.18)
    }

    Button {
        body: map.model_123
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(4.54, 0.47, 14.14)
        maxs: Qt.vector3d(4.66, 0.54, 14.18)
    }

    Button {
        body: map.model_124
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(4.54, 0.38, 14.14)
        maxs: Qt.vector3d(4.66, 0.47, 14.18)
    }

    Button {
        body: map.model_125
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(4.54, 0.3, 14.14)
        maxs: Qt.vector3d(4.66, 0.38, 14.18)
    }

    Breakable {
        body: map.model_126
        target: "busted_soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(4.66, 0.18, 14.14)
        maxs: Qt.vector3d(5.14, 1, 14.18)
    }

    Beverage {
        targetname: "soda_spawner_1"
        position: Qt.vector3d(4.83, 0.49, 14.23)
        health: 10
        skin: 6
        spillSounds: 2
    }

    RelayTrigger {
        targetname: "busted_soda_spawner_1"
        target: "soda_spawner_1"
        position: Qt.vector3d(4.83, 0.71, 14.42)
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-4.8, 0.32, 4.96)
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

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-6.2, 0.32, 9.1)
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

    ExplosiveBarrel {
        body: map.model_127
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_128
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Explosion {
        targetname: "crateexpl2"
        position: Qt.vector3d(-4.92, 0.32, 7.86)
        magnitude: 100
    }

    Breakable {
        body: map.model_129
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-5.24, 0, 7.54)
        maxs: Qt.vector3d(-4.6, 0.64, 8.18)
    }

    ExplosiveBarrel {
        body: map.model_130
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_131
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Friction {
        body: map.model_132
        modifier: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(1.84, -1.28, -6.24)
        maxs: Qt.vector3d(5.36, -1.27, -3.52)
    }

    Sentry {
        targetname: "c1a3_turret01"
        target: "c1a3_turret01"
        position: Qt.vector3d(1.92, -1.28, 2.72)
        eulerRotation: Qt.vector3d(0, -173, 0)
    }

    Sentry {
        targetname: "c1a3_turret02"
        target: "c1a3_turret02"
        position: Qt.vector3d(7.68, -1.28, 2.56)
        eulerRotation: Qt.vector3d(0, -88, 0)
    }

    Door {
        body: map.model_133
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
        mins: Qt.vector3d(3.6, 0, -9.68)
        maxs: Qt.vector3d(7.12, 1.2, -5.92)
    }

    Breakable {
        body: map.model_134
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-10.6, 0.34, -1.72)
        maxs: Qt.vector3d(-10.08, 0.94, -1.64)
    }

    Explosion {
        targetname: "crateexpl1"
        position: Qt.vector3d(-5.16, 0.32, 4.14)
        magnitude: 100
    }

    Breakable {
        body: map.model_135
        target: "crateexpl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-5.48, 0, 3.82)
        maxs: Qt.vector3d(-4.84, 0.64, 4.46)
    }

    BuckshotItem {
        position: Qt.vector3d(9.9, 0.7, 6.46)
        eulerRotation: Qt.vector3d(0, -49, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(-8.48, 1.76, 8.4)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(9.84, 0.7, 6.8)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(10.96, 0.64, 10.16)
    }

    Mp5clipItem {
        position: Qt.vector3d(-8.48, 1.76, 8.96)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-4.9, 0, 3.19)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.68, 0.59, 2.78)
        source: "decals/_blood2.png"
    }

    Pushable {
        body: map.model_136
        mins: Qt.vector3d(-0.16, -0.18, -0.36)
        maxs: Qt.vector3d(0.16, 0.18, 0.36)
    }

    Pushable {
        body: map.model_137
        mins: Qt.vector3d(-0.34, -0.16, -0.4)
        maxs: Qt.vector3d(0.34, 0.16, 0.4)
    }

    InfoLandmark {
        targetname: "c1a3toc1a4"
        position: Qt.vector3d(-10.72, 0.9, -10.66)
    }

    Breakable {
        body: map.model_138
        globalname: "c1a4_breakable_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-9.62, 0.05, -12.04)
        maxs: Qt.vector3d(-7.86, 0.16, -12)
    }

    Breakable {
        body: map.model_139
        globalname: "c1a4_breakable_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-9.62, 0.28, -12.16)
        maxs: Qt.vector3d(-7.86, 0.39, -12.12)
    }

    Breakable {
        body: map.model_140
        globalname: "c1a4_breakable_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-9.62, 0.24, -12.04)
        maxs: Qt.vector3d(-7.86, 0.8, -12)
    }

    Breakable {
        body: map.model_141
        globalname: "c1a4_breakable_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-9.62, 0.61, -12.16)
        maxs: Qt.vector3d(-7.86, 1.42, -12.12)
    }

    Breakable {
        body: map.model_142
        globalname: "c1a4_breakable_12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-9.62, 0.61, -12.04)
        maxs: Qt.vector3d(-7.86, 1.42, -12)
    }

    Breakable {
        body: map.model_143
        globalname: "c1a4_breakable_7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-9.62, 1.1, -12.04)
        maxs: Qt.vector3d(-7.86, 1.91, -12)
    }

    Breakable {
        body: map.model_144
        globalname: "c1a4_breakable_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 1
        mins: Qt.vector3d(-9.44, 0.01, -11.97)
        maxs: Qt.vector3d(-8.68, 0.59, -11.71)
    }

    Breakable {
        body: map.model_145
        globalname: "c1a4_breakable_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 1
        mins: Qt.vector3d(-8.61, 0.01, -11.98)
        maxs: Qt.vector3d(-7.85, 0.59, -11.72)
    }

    Trigger {
        body: map.model_146
    }

    Door {
        body: map.model_147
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
        mins: Qt.vector3d(9.52, 1.6, 12.3)
        maxs: Qt.vector3d(11.92, 2.08, 12.32)
    }

    Battery {
        position: Qt.vector3d(9.49, 0.57, 10.16)
        eulerRotation: Qt.vector3d(0, -68, 0)
    }

    Battery {
        position: Qt.vector3d(9.11, 0.57, 10.16)
        eulerRotation: Qt.vector3d(0, 161, 0)
    }

    MonsterMaker {
        position: Qt.vector3d(10.4, 0.01, 10.32)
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

    Scientist {
        targetname: "c1a3_siloscientist"
        position: Qt.vector3d(-12.08, 0.08, 1.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSentence {
        targetname: "c1a3_silosent"
        position: Qt.vector3d(-12.64, 0.24, -0.8)
        entity: "c1a3_siloscientist"
        sentence: "!SC_TRUST"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 36.4
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "c1a3_movesci"
        position: Qt.vector3d(-12.64, 0, -1.28)
        entity: "c1a3_siloscientist"
        play: "idle1"
        moveTo: 4
        radius: 20
        angle: 248
        spawnflags: 64
    }

    OnceTrigger {
        body: map.model_148
        target: "c1a3_silosent"
    }

    OnceTrigger {
        body: map.model_149
        target: "c1a3_movesci"
    }

    WallToggle {
        body: map.model_150
        targetname: "firedoor_locked"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-8.04, 0.46, -1.7)
        maxs: Qt.vector3d(-7.96, 0.54, -1.68)
    }

    Door {
        body: map.model_151
        targetname: "firedoor_locked"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 5
        lip: 0
        wait: -1
        dmg: 1000
        lockedSound: 2
        spawnflags: 33
        mins: Qt.vector3d(-7.44, -0.08, -3.2)
        maxs: Qt.vector3d(-7.42, 1.28, -1.92)
    }

    OnceTrigger {
        body: map.model_152
        target: "closefiredoor"
    }

    MultiManager {
        targetname: "closefiredoor"
        position: Qt.vector3d(-7.66, -0.66, 0.72)
        targets: [{ name: "c1a3_killspeaker", delay: 0 }, { name: "firedoor_sparks", delay: 0 }, { name: "c1a3_killbutton", delay: 0 }, { name: "firedoor_locked", delay: 0 }]
    }

    RelayTrigger {
        targetname: "c1a3_killbutton"
        position: Qt.vector3d(-7.86, -0.66, 0.72)
        triggerstate: 1
        killtarget: "firedoor_opener"
    }

    Spark {
        targetname: "firedoor_sparks"
        position: Qt.vector3d(-8, 0.5, -1.7)
        spawnflags: 32
    }

    RelayTrigger {
        targetname: "c1a3_killspeaker"
        position: Qt.vector3d(-8.06, -0.66, 0.72)
        triggerstate: 1
        killtarget: "c1a3_speaker"
    }

    Wall {
        body: map.model_153
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_154
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-12.04, 1.84, -9.88)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-12.04, 1.84, -11.56)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-13.64, 1.84, -11.56)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-9.54, 1.84, -11.52)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-7.94, 1.84, -11.52)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    Glow {
        position: Qt.vector3d(-7.94, 1.84, -9.84)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffe67d"
    }

    HealthCharger {
        body: map.model_155
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(8.32, 0.32, 14.56)
        maxs: Qt.vector3d(8.64, 0.8, 14.64)
    }

    HealthCharger {
        body: map.model_156
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-9.12, 0.32, -3.76)
        maxs: Qt.vector3d(-9.04, 0.8, -3.44)
    }

    HumanGrunt {
        targetname: "c1a3_grunt1"
        position: Qt.vector3d(-15.2, 0.08, 10.86)
        eulerRotation: Qt.vector3d(0, 33, 0)
        weapons: 3
    }

    HumanGrunt {
        targetname: "c1a3_grunt2"
        position: Qt.vector3d(-15.68, 0.08, 10.38)
        eulerRotation: Qt.vector3d(0, -146, 0)
        weapons: 3
    }

    ScriptedSequence {
        targetname: "c1a3_movegrunt"
        position: Qt.vector3d(-4.48, 0, 10.88)
        entity: "c1a3_grunt1"
        play: "idle1"
        moveTo: 4
        radius: 20
        angle: 52
    }

    ScriptedSentence {
        targetname: "c1a3_grunttalk"
        position: Qt.vector3d(-4.32, 0.24, 10.24)
        entity: "c1a3_grunt1"
        sentence: "!HG_SUCKS"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 6.4
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "c1a3_movegrunt"
        position: Qt.vector3d(-5.12, 0, 10.56)
        entity: "c1a3_grunt2"
        play: "idle1"
        moveTo: 4
        radius: 20
        angle: 239
    }

    OnceTrigger {
        body: map.model_157
        target: "c1a3_movegrunt"
    }

    OnceTrigger {
        body: map.model_158
        target: "c1a3_grunttalk"
    }

    Door {
        body: map.model_159
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        spawnflags: 264
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.66, 1.6, 4.64)
        maxs: Qt.vector3d(7.1, 1.62, 5.12)
    }
}
