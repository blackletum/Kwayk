import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On Your Own"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c3a1b/maps/lightmap.png")
    }

    Assets.C3a1b_map {
        id: map
    }

    Assets.C3a1b_map_hull0 {
        id: hull
    }

    Assets.C3a1b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a1b/meshes/solid_0_hull0_mesh.mesh")
    }

    Door {
        body: map.model_1
        targetname: "grunts"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 5
        lip: 0
        wait: 1
        rendermode: 4
        renderamt: 0
        mins: Qt.vector3d(10.24, -3.52, 1.44)
        maxs: Qt.vector3d(14.08, -2.24, 3.76)
    }

    HumanGrunt {
        position: Qt.vector3d(9.68, -3.52, 1.6)
        eulerRotation: Qt.vector3d(0, 25, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(9.68, -3.52, 2.24)
        eulerRotation: Qt.vector3d(0, 25, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(9.68, -3.52, 2.88)
        eulerRotation: Qt.vector3d(0, 25, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(2.44, -3.2, -2.32)
        eulerRotation: Qt.vector3d(0, -162, 0)
        spawnflags: 512
    }

    AlienGrunt {
        position: Qt.vector3d(-0.64, -3.2, -1.68)
        eulerRotation: Qt.vector3d(0, -162, 0)
        spawnflags: 512
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(3.41, -0.81, -0.37)
        style: 32
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(3.43, -0.74, -0.37)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(3.41, -0.66, -0.37)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(3.42, -0.81, -3.3)
        style: 32
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(3.44, -0.74, -3.3)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(3.42, -0.66, -3.3)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(3.41, -0.81, 2.67)
        style: 32
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(3.43, -0.74, 2.67)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(3.41, -0.66, 2.67)
        style: 32
    }

    Illusionary {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-0.46, -0.81, -3.3)
        style: 32
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-0.44, -0.74, -3.3)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-0.46, -0.66, -3.3)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-0.46, -0.81, -0.37)
        style: 32
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-0.44, -0.74, -0.37)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-0.46, -0.66, -0.37)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-0.46, -0.81, 2.67)
        style: 32
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-0.44, -0.74, 2.67)
        style: 32
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-0.46, -0.66, 2.67)
        style: 32
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 16
        spawnflags: 256
        mins: Qt.vector3d(5.76, -3.52, -0.32)
        maxs: Qt.vector3d(6.4, -2.4, 0.32)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 18
        spawnflags: 256
        mins: Qt.vector3d(5.76, -3.52, -0.96)
        maxs: Qt.vector3d(6.4, -2.4, -0.32)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(5.12, -3.52, -0.96)
        maxs: Qt.vector3d(5.76, -2.4, -0.32)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 16
        spawnflags: 256
        mins: Qt.vector3d(5.12, -3.52, -0.32)
        maxs: Qt.vector3d(5.76, -2.4, 0.32)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 15
        spawnflags: 256
        mins: Qt.vector3d(-2.88, -3.52, -0.32)
        maxs: Qt.vector3d(-2.24, -2.4, 0.32)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 18
        spawnflags: 256
        mins: Qt.vector3d(-2.88, -3.52, -0.96)
        maxs: Qt.vector3d(-2.24, -2.4, -0.32)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-3.52, -3.52, -0.96)
        maxs: Qt.vector3d(-2.88, -2.4, -0.32)
    }

    Breakable {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(-3.52, -3.52, -0.32)
        maxs: Qt.vector3d(-2.88, -2.4, 0.32)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_14
        targetname: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.06
        wait: 2
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-14.56, -2.64, 6.56)
        maxs: Qt.vector3d(-14.52, -1.68, 7.24)
    }

    Button {
        body: map.model_15
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-14.66, -2.24, 7.42)
        maxs: Qt.vector3d(-14.64, -1.98, 7.58)
    }

    Button {
        body: map.model_16
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        lip: 0
        wait: 4
        sounds: 1
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(-14.2, -2.24, 5.6)
        maxs: Qt.vector3d(-14.18, -2, 5.76)
    }

    Button {
        body: map.model_17
        target: "c3a1transdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0.02
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(8.78, -3.16, -7.14)
        maxs: Qt.vector3d(8.9, -2.9, -7.12)
    }

    Door {
        body: map.model_18
        targetname: "baydoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0
        wait: 4
        movesnd: 7
        stopsnd: 5
        lockedSound: 12
        mins: Qt.vector3d(10.32, -3.52, 1.44)
        maxs: Qt.vector3d(10.44, -2.24, 3.76)
    }

    Door {
        body: map.model_19
        targetname: "baydoor2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        movesnd: 7
        stopsnd: 5
        lockedSound: 12
        mins: Qt.vector3d(10.32, -3.52, -4.52)
        maxs: Qt.vector3d(10.4, -2.24, -2.2)
    }

    Door {
        body: map.model_20
        targetname: "c3a1transdoor"
        netname: "c3a1toc3a2"
        globalname: "c3a1transdoorglobal"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.45
        lip: 0.48
        wait: 4
        movesnd: 5
        stopsnd: 5
        lockedSound: 8
        spawnflags: 32
        mins: Qt.vector3d(7.36, -3.52, -8.64)
        maxs: Qt.vector3d(7.68, -0.8, -6.88)
    }

    Door {
        body: map.model_21
        targetname: "c3a1transdoor"
        globalname: "c3a1transdoorglobal"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.45
        lip: 0.48
        wait: 4
        movesnd: 5
        stopsnd: 5
        lockedSound: 8
        spawnflags: 32
        mins: Qt.vector3d(7.36, -3.52, -10.4)
        maxs: Qt.vector3d(7.68, -0.8, -8.64)
    }

    MultiManager {
        targetname: "hgvsag"
        position: Qt.vector3d(1.04, -1.08, 5.76)
        targets: [{ name: "doorkill", delay: 2 }, { name: "grunts", delay: 0 }]
    }

    RelayTrigger {
        targetname: "doorkill"
        position: Qt.vector3d(0.8, -1.08, 5.76)
        triggerstate: 2
        killtarget: "grunts"
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_26
        mins: Qt.vector3d(3.92, -3.52, 5.36)
        maxs: Qt.vector3d(4.24, -1.56, 5.4)
    }

    EnvSound {
        position: Qt.vector3d(-14.04, -1.84, 6.56)
        radius: 1.28
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-9.24, -1.76, 6.56)
        radius: 0.64
        roomtype: 12
    }

    Player {
        id: player
        position: Qt.vector3d(-13.32, -2.24, 6.56)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-7.76, -1.26, 1.52)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.46, -1.8, 1.02)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.6, -1.87, 1.08)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.13, -1.9, 1.44)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.83, -1.7, 1.44)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.78, -2.08, 1.44)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.4, -1, -0.28)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.52, -1.86, 1.44)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.63, -2.15, 1.08)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.03, -2.4, 1.52)
        source: "decals/_shot3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.12, -1.69, 1.44)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.04, -1.76, 1.17)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.79, -2.64, 1.16)
        source: "decals/_blood3.png"
    }

    BarneyDead {
        position: Qt.vector3d(-7.64, -2.6, 2.36)
        eulerRotation: Qt.vector3d(0, 38, 0)
        pose: 2
    }

    EnvSound {
        position: Qt.vector3d(-8.48, -1.48, 6.56)
        radius: 1.28
        roomtype: 18
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.08, -1.48, 2.48)
        message: "ambience/warn3.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    HumanGrunt {
        position: Qt.vector3d(-1.48, -1.56, 9.12)
        eulerRotation: Qt.vector3d(0, -37, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-2.72, -1.56, 7.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Spark {
        position: Qt.vector3d(-7.92, -1.9, 1.54)
        maxDelay: 2
    }

    InfoDecal {
        position: Qt.vector3d(-8.73, -2.39, 1.52)
        source: "decals/_dent4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.9, -1.83, 1.44)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.93, -0.59, 11.68)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.29, -0.49, 11.48)
        source: "decals/_crack1.png"
    }

    Spark {
        position: Qt.vector3d(-5.92, -0.58, 10.62)
        maxDelay: 3
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.78, -1.48, 16.2)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    InfoDecal {
        position: Qt.vector3d(-7.61, -2.64, 1.84)
        source: "decals/_scorch1.png"
    }

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 120
        rendercolor: "#00d705"
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 120
        rendercolor: "#00d705"
    }

    Illusionary {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 180
        rendercolor: "#00d705"
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 120
        rendercolor: "#00d705"
    }

    EnvSound {
        position: Qt.vector3d(0.88, -0.92, 5.64)
        radius: 0.32
        roomtype: 24
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.2, -1.92, 9.92)
        message: "ambience/techamb1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.76, -1.92, 12.24)
        message: "ambience/techamb2.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6, -1.92, 12.24)
        message: "ambience/techamb2.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    Illusionary {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
        rendercolor: "#00d705"
    }

    HurtTrigger {
        body: map.model_32
        dmg: 5
        damagetype: 262144
        mins: Qt.vector3d(-6.92, -2.6, 10.52)
        maxs: Qt.vector3d(-5.62, -2.58, 12.06)
    }

    HurtTrigger {
        body: map.model_33
        dmg: 5
        damagetype: 262144
        mins: Qt.vector3d(-8.2, -2.6, 5.39)
        maxs: Qt.vector3d(-5.71, -2.58, 8.28)
    }

    HurtTrigger {
        body: map.model_34
        dmg: 5
        damagetype: 262144
        mins: Qt.vector3d(-8.82, -2.6, 1.2)
        maxs: Qt.vector3d(-5.85, -2.58, 5.15)
    }

    HurtTrigger {
        body: map.model_35
        dmg: 5
        damagetype: 262144
        mins: Qt.vector3d(-9.56, -2.6, 5.44)
        maxs: Qt.vector3d(-8.84, -2.58, 7.68)
    }

    HurtTrigger {
        body: map.model_36
        dmg: 5
        damagetype: 262144
        mins: Qt.vector3d(-11.24, -2.6, 5.44)
        maxs: Qt.vector3d(-10.6, -2.58, 7.68)
    }

    OnceTrigger {
        body: map.model_37
        target: "hgvsag"
    }

    EnvSound {
        position: Qt.vector3d(0.88, -0.92, 6.2)
        radius: 0.32
        roomtype: 18
    }

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(8.8, -2.92, 1.6)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(8.8, -2.92, 1.6)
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
        position: Qt.vector3d(8.8, -2.92, 1.6)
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
        position: Qt.vector3d(8.8, -3.36, 1.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(8.8, -2.92, 1.6)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(8.8, -2.92, 1.6)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(8.8, -2.92, 1.6)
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

    Button {
        body: map.model_38
        targetname: "boombutton"
        target: "boommm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.44, -2.6, 2.68)
        maxs: Qt.vector3d(-0.42, -2.28, 2.84)
    }

    MultiManager {
        targetname: "boommm"
        position: Qt.vector3d(0.14, -3.05, 4.24)
        targets: [{ name: "boomexp#1", delay: 0.05 }, { name: "boomexp3", delay: 0.1 }, { name: "bayexpkill", delay: 0.4 }, { name: "boomtargetdebris", delay: 0.1 }, { name: "boomstrike#1", delay: 0.2 }, { name: "boomstrike", delay: 0 }, { name: "boomexp2", delay: 0.1 }, { name: "boomshake", delay: 0 }, { name: "baydoorkill", delay: 0.1 }, { name: "baydoor1gib", delay: 0.1 }, { name: "boomflash#1", delay: 0.2 }, { name: "boomsound", delay: 0 }, { name: "boombeam", delay: 0 }, { name: "boomflash", delay: 0 }, { name: "boomexp", delay: 0 }]
    }

    Light {
        targetname: "boomflash"
        position: Qt.vector3d(2.59, -2.63, 2.5)
        style: 34
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "boomsound"
        position: Qt.vector3d(2.74, -2.63, 2.5)
        message: "weapons/sbarrel1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 33
    }

    Breakable {
        body: map.model_39
        targetname: "baydoor1gib"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 9999
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(10.48, -3.52, 1.44)
        maxs: Qt.vector3d(10.56, -2.24, 3.76)
    }

    RelayTrigger {
        targetname: "baydoorkill"
        position: Qt.vector3d(0.3, -3.05, 4.24)
        triggerstate: 1
        killtarget: "baydoor1"
        spawnflags: 1
    }

    Shake {
        targetname: "boomshake"
        position: Qt.vector3d(-0.56, -2.08, 2.72)
        amplitude: 16
        frequency: 75
        duration: 1
        radius: 15
    }

    Sprite {
        targetname: "boomexp2"
        position: Qt.vector3d(10.2, -3.44, 2.64)
        source: "sprites/explode1.png"
        frameCount: 9
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    Laser {
        targetname: "boomstrike"
        position: Qt.vector3d(2.94, -2.63, 2.5)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/laserbeam.png"
        endFrames: 1
        laserTarget: "boomtarget"
        damage: 9999
        width: 24
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        spawnflags: 112
    }

    InfoTarget {
        targetname: "boomtarget"
        position: Qt.vector3d(13.59, -2.79, 2.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 112
    }

    EnvSound {
        position: Qt.vector3d(-16.03, -2.36, 6.56)
        radius: 2.56
        roomtype: 8
    }

    Shake {
        targetname: "elescreenshake"
        position: Qt.vector3d(-14.9, -2.31, 5.41)
        amplitude: 2
        frequency: 1
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "elemovesound"
        position: Qt.vector3d(-14.9, -1.82, 5.41)
        message: "plats/elevmove2.wav"
        looped: true
        health: 8
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "elestartsound"
        position: Qt.vector3d(-14.9, -1.64, 5.41)
        message: "plats/talkstop1.wav"
        soundLength: 1
        health: 10
        spawnflags: 50
    }

    MultiManager {
        targetname: "elestartmm"
        position: Qt.vector3d(-15.52, -1.63, 5.42)
        targets: [{ name: "startele1", delay: 8.5 }, { name: "eleding", delay: 7 }, { name: "elestartsound#1", delay: 6 }, { name: "elescreenshake#1", delay: 6 }, { name: "elemovesound#1", delay: 6 }, { name: "elestartsound", delay: 1 }, { name: "elescreenshake", delay: 1 }, { name: "elemovesound", delay: 1.5 }]
    }

    MultiManager {
        targetname: "eledoordelaymm"
        position: Qt.vector3d(-14.81, -1.48, 6.16)
        targets: [{ name: "changetoc1a2", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "eleding"
        position: Qt.vector3d(-14.76, -1.47, 6.57)
        message: "plats/elevbell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    InfoLandmark {
        targetname: "a1a2"
        position: Qt.vector3d(-14.91, -2.08, 6.6)
    }

    ChangeLevelTrigger {
        body: map.model_40
        targetname: "changetoc1a2"
        nextMap: "c3a1a"
        landmark: "a1a2"
        changetarget: "elestartmm"
        changedelay: 1
        spawnflags: 2
    }

    Trigger {
        body: map.model_41
    }

    Breakable {
        body: map.model_42
        targetname: "baydoor1gib"
        target: "smtele_spawnermm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 9999
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(10.64, -3.52, 2.16)
        maxs: Qt.vector3d(10.68, -2.24, 3.04)
    }

    Shooter {
        targetname: "boomtargetdebris"
        position: Qt.vector3d(13.32, -2.79, 2.48)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1
        count: 3
        speed: 3
        variance: 0.35
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_43
        targetname: "baydoor1gib"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 9999
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(10.68, -3.52, 2.6)
        maxs: Qt.vector3d(10.72, -2.24, 3.04)
    }

    Shooter {
        targetname: "baydoor1gib"
        position: Qt.vector3d(10.12, -2.79, 3.2)
        movedir: Qt.vector3d(-0.9135, 0, -0.4067)
        count: 7
        speed: 3.5
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "baydoor1gib"
        position: Qt.vector3d(10.08, -2.79, 1.72)
        movedir: Qt.vector3d(-0.7986, 0, 0.6018)
        count: 2
        speed: 3.5
        variance: 0.15
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    InfoDecal {
        position: Qt.vector3d(13.6, -2.84, 2.48)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.6, -3.2, 1.86)
        source: "decals/_crack2.png"
    }

    RelayTrigger {
        targetname: "bayexpkill"
        position: Qt.vector3d(0.48, -3.05, 4.24)
        triggerstate: 1
        killtarget: "boomexp2"
        spawnflags: 1
    }

    Sprite {
        targetname: "boomexp3"
        position: Qt.vector3d(13.48, -2.8, 2.48)
        source: "sprites/explode1.png"
        frameCount: 9
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    Door {
        body: map.model_44
        targetname: "startele1"
        netname: "eledoordelaymm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.06
        wait: 2
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-14.56, -2.64, 5.88)
        maxs: Qt.vector3d(-14.52, -1.68, 6.56)
    }

    TransitionTrigger {
        body: map.model_45
        targetname: "a1a2"
    }

    OnceTrigger {
        body: map.model_46
        targetname: "mortar_triggers"
        target: "artillery_deploy1_mm"
    }

    Explosion {
        targetname: "artillery_deploy1_expl"
        position: Qt.vector3d(11.88, -2.68, 7.76)
        magnitude: 200
    }

    MultiManager {
        targetname: "artillery_deploy1_mm"
        position: Qt.vector3d(12, -3, -0.96)
        targets: [{ name: "artillery_shotexpl", delay: 0.05 }, { name: "alien_turret_2_sound", delay: 0 }, { name: "artillery_deploy1_mm2", delay: 2 }, { name: "fallarchmm", delay: 0.5 }]
    }

    Sprite {
        targetname: "boomexp"
        position: Qt.vector3d(2.52, -2.6, 2.5)
        source: "sprites/stmbal1.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "boomexp"
        position: Qt.vector3d(2.52, -2.72, 2.5)
        source: "sprites/muz8.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "artillery_deploy1_expl"
        position: Qt.vector3d(11.88, -2.68, 7.76)
        source: "sprites/explode1.png"
        frameCount: 9
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    Shooter {
        targetname: "artillery_deploy1_expl"
        position: Qt.vector3d(11.88, -2.79, 7.68)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 3
        speed: 3
        variance: 0.35
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "fallarch1"
        position: Qt.vector3d(10.72, -1.28, 4.12)
        movedir: Qt.vector3d(0, -1, 0)
        spawnflags: 1
        count: 3
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "fallarch2"
        position: Qt.vector3d(13.12, -1.24, 4.12)
        movedir: Qt.vector3d(0, -1, 0)
        spawnflags: 1
        count: 3
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    RotatingDoor {
        body: map.model_47
        targetname: "fallarchrot1"
        position: Qt.vector3d(10.72, -2.88, 4.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 115
        speed: 145
        wait: -1
        spawnflags: 320
    }

    RotatingDoor {
        body: map.model_48
        targetname: "fallarchrot2"
        position: Qt.vector3d(13.4, -1.28, 4.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 40
        speed: 145
        wait: -1
        spawnflags: 450
    }

    MultiManager {
        targetname: "fallarchmm"
        position: Qt.vector3d(11.84, -3, 4.36)
        targets: [{ name: "fallarchlight", delay: 1.51 }, { name: "fallarchshake2", delay: 1.4 }, { name: "fallarchshake1", delay: 0.6 }, { name: "fallarchrot2", delay: 1.5 }, { name: "fallarchrot1", delay: 0.5 }, { name: "fallarch2", delay: 1 }, { name: "fallarch1", delay: 0 }]
    }

    Shake {
        targetname: "artillery_shotexpl"
        position: Qt.vector3d(12, -2.6, -1.2)
        amplitude: 12
        frequency: 75
        duration: 1
        radius: 15
    }

    Shake {
        targetname: "fallarchshake1"
        position: Qt.vector3d(10.8, -1.56, 4.36)
        amplitude: 6
        frequency: 172
        duration: 1
        radius: 15
    }

    Shake {
        targetname: "fallarchshake2"
        position: Qt.vector3d(13.36, -1.48, 4.36)
        amplitude: 6
        frequency: 172
        duration: 2
        radius: 15
    }

    Shooter {
        targetname: "artillery_deploy2_expl"
        position: Qt.vector3d(13.44, -2.79, 3.92)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 3
        speed: 3
        variance: 0.35
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Explosion {
        targetname: "artillery_deploy2_expl"
        position: Qt.vector3d(13.44, -2.68, 3.92)
        magnitude: 100
    }

    Sprite {
        targetname: "artillery_deploy2_expl"
        position: Qt.vector3d(13.48, -2.68, 3.92)
        source: "sprites/explode1.png"
        frameCount: 9
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    RotatingDoor {
        body: map.model_49
        targetname: "fallwall"
        position: Qt.vector3d(13.62, -3.51, 2.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 90
        wait: -1
        dmg: 9999999
        spawnflags: 66
    }

    Shake {
        targetname: "fallwall"
        position: Qt.vector3d(13.52, -1.28, 3.4)
        amplitude: 10
        frequency: 172
        duration: 2
        radius: 15
    }

    Shooter {
        targetname: "fallwall"
        position: Qt.vector3d(13.48, -1.24, 3.8)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1
        count: 3
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "fallwall"
        position: Qt.vector3d(13.52, -1.24, 1.36)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1
        count: 3
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "fallwall"
        position: Qt.vector3d(13.52, -1.24, 2.96)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1
        count: 3
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Explosion {
        targetname: "boomexp2"
        position: Qt.vector3d(10.12, -3, 2.6)
        magnitude: 100
    }

    Explosion {
        targetname: "boomexp3"
        position: Qt.vector3d(13.32, -2.76, 2.48)
        magnitude: 100
    }

    Shooter {
        targetname: "fallwallupgibs"
        position: Qt.vector3d(11.88, -3.4, 3.8)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "fallwallupgibs"
        position: Qt.vector3d(11.92, -3.4, 1.36)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    Shake {
        targetname: "fallwall"
        position: Qt.vector3d(13.52, -1.28, 2.12)
        amplitude: 16
        frequency: 48
        duration: 1
        radius: 15
    }

    Shake {
        targetname: "artillery_deploy2_expl"
        position: Qt.vector3d(13.28, -3.04, 3.8)
        amplitude: 8
        frequency: 225
        duration: 2
        radius: 15
    }

    Shooter {
        targetname: "fallwallupgibs"
        position: Qt.vector3d(10.56, -3.2, 3.12)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 3
        speed: 1.1
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    LightSpot {
        targetname: "fallarchlight"
        position: Qt.vector3d(11.2, -1.56, 4.36)
        style: 35
    }

    LightSpot {
        targetname: "fallarchlight"
        position: Qt.vector3d(11.2, -1.4, 4.36)
        style: 35
    }

    LightSpot {
        targetname: "fallarchlight"
        position: Qt.vector3d(12.96, -1.56, 4.36)
        style: 35
    }

    LightSpot {
        targetname: "fallarchlight"
        position: Qt.vector3d(12.96, -1.4, 4.36)
        style: 35
    }

    WallToggle {
        body: map.model_50
        targetname: "fakewall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(13.6, -3.44, 1.32)
        maxs: Qt.vector3d(13.62, -0.88, 4.04)
    }

    AlienGrunt {
        position: Qt.vector3d(11.88, -3.2, 7)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 512
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-4.04, -2.64, 13.88)
        maxs: Qt.vector3d(-3.4, -1.52, 14.52)
    }

    TransitionTrigger {
        body: map.model_52
        targetname: "c3a1c3a2"
    }

    InfoLandmark {
        targetname: "c3a1c3a2"
        position: Qt.vector3d(5.28, -2.56, -8.64)
    }

    ChangeLevelTrigger {
        body: map.model_53
        targetname: "c3a1toc3a2"
        nextMap: "c3a2e"
        landmark: "c3a1c3a2"
        changetarget: "c3a2startdoors"
        spawnflags: 2
    }

    Button {
        body: map.model_54
        target: "c3a1transdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        sounds: 8
        mins: Qt.vector3d(5.3, -3.1, -7.24)
        maxs: Qt.vector3d(5.44, -2.94, -7.2)
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Battery {
        position: Qt.vector3d(-9.16, -2.6, 0.32)
    }

    InfoDecal {
        position: Qt.vector3d(8.84, -3.11, 5.2)
        source: "decals/_scorch1.png"
    }

    Spark {
        position: Qt.vector3d(8.72, -3.07, 5.28)
    }

    Tank {
        body: map.model_56
        targetname: "biggun"
        target: "siloguardgunwav"
        position: Qt.vector3d(-0.31, -2.39, 2.13)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 120
        yawrange: 75
        pitchrate: 120
        pitchrange: 15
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
        mins: Qt.vector3d(-0.19, -0.05, -0.75)
        maxs: Qt.vector3d(0.06, 0.05, 0.23)
    }

    TankControls {
        brush: map.model_57
        target: "biggun"
        mins: Qt.vector3d(-0.64, -2.92, 1.8)
        maxs: Qt.vector3d(-0.56, -1.76, 2.36)
    }

    Shooter {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(-0.48, -2.4, 1.95)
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

    TankControls {
        brush: map.model_58
        target: "biggun"
        mins: Qt.vector3d(-0.56, -2.92, 2.28)
        maxs: Qt.vector3d(-0.24, -1.76, 2.36)
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_60
        mins: Qt.vector3d(-0.6, -3.52, 3.52)
        maxs: Qt.vector3d(-0.28, -2.92, 3.89)
    }

    Illusionary {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightSpot {
        targetname: "fallarchlight"
        position: Qt.vector3d(12.96, -1.48, 4.36)
        style: 35
    }

    LightSpot {
        targetname: "fallarchlight"
        position: Qt.vector3d(11.2, -1.48, 4.36)
        style: 35
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(0.28, -2.4, 2.28)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(9.76, -2.92, 3.56)
        style: 36
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(9.76, -2.92, 3.56)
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
        position: Qt.vector3d(9.76, -2.92, 3.56)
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
        position: Qt.vector3d(9.76, -3.36, 3.56)
        eulerRotation: Qt.vector3d(0, 90, 0)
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
        position: Qt.vector3d(9.76, -2.92, 3.56)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(9.76, -2.92, 3.56)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(9.76, -2.92, 3.56)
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

    Light {
        targetname: "smtele_light05"
        position: Qt.vector3d(4.68, -2.92, -0.84)
        style: 37
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite05a"
        position: Qt.vector3d(4.68, -2.92, -0.84)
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
        position: Qt.vector3d(4.68, -2.92, -0.84)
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
        targetname: "smtele_spawner05"
        target: "mm05_flash"
        position: Qt.vector3d(4.68, -3.36, -0.84)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound05a"
        position: Qt.vector3d(4.68, -2.92, -0.84)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound05b"
        position: Qt.vector3d(4.68, -2.92, -0.84)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams05"
        position: Qt.vector3d(4.68, -2.92, -0.84)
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

    Light {
        targetname: "smtele_light01"
        position: Qt.vector3d(9.4, -2.92, 2.92)
        style: 38
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(9.4, -2.92, 2.92)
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
        position: Qt.vector3d(9.4, -2.92, 2.92)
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
        position: Qt.vector3d(9.4, -3.36, 2.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(9.4, -2.92, 2.92)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(9.4, -2.92, 2.92)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(9.4, -2.92, 2.92)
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

    Light {
        targetname: "smtele_light04"
        position: Qt.vector3d(8.4, -2.92, 3.56)
        style: 39
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite04a"
        position: Qt.vector3d(8.4, -2.92, 3.56)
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
        position: Qt.vector3d(8.4, -2.92, 3.56)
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
        targetname: "smtele_spawner04"
        target: "mm04_flash"
        position: Qt.vector3d(8.4, -3.36, 3.56)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "smtele_sound04a"
        position: Qt.vector3d(8.4, -2.92, 3.56)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound04b"
        position: Qt.vector3d(8.4, -2.92, 3.56)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams04"
        position: Qt.vector3d(8.4, -2.92, 3.56)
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

    MultiManager {
        targetname: "smtele_spawnermm"
        position: Qt.vector3d(8.4, -3.36, 3.16)
        targets: [{ name: "smtele_spawner05", delay: 14 }, { name: "smtele_spawner04", delay: 9 }, { name: "smtele_spawner03", delay: 5 }, { name: "smtele_spawner02", delay: 1 }, { name: "smtele_spawner01", delay: 0 }]
    }

    TankLaser {
        body: map.model_62
        targetname: "alien_turret_2"
        target: "alien_turret_2_sound"
        position: Qt.vector3d(12.71, -3.08, -4.44)
        eulerRotation: Qt.vector3d(0, 180, 0)
        yawrate: 120
        yawrange: 90
        pitchrate: 60
        pitchrange: 180
        firerate: 2
        spritescale: 1
        bullet_damage: 0
        persistence: 1
        yawtolerance: 5
        pitchtolerance: 5
        firespread: 3
        barrel: 1.36
        barrely: 0
        barrelz: 0
        laserentity: "alien_turret_2_beam"
        spawnflags: 7
        mins: Qt.vector3d(-0.2, -0.16, -1.37)
        maxs: Qt.vector3d(0.2, 0.16, 0.24)
    }

    Breakable {
        body: map.model_63
        target: "kill_alien_turret_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 3
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(12.47, -3.33, -4.78)
        maxs: Qt.vector3d(12.95, -2.79, -4.11)
    }

    RelayTrigger {
        targetname: "kill_alien_turret_2"
        position: Qt.vector3d(12.83, -3.07, -3.83)
        killtarget: "alien_turret_2"
    }

    Sprite {
        targetname: "kill_alien_turret_2"
        position: Qt.vector3d(12.71, -2.85, -4.51)
        source: "sprites/explode1.png"
        frameCount: 9
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#9494d6"
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "kill_alien_turret_2"
        position: Qt.vector3d(12.83, -3.07, -3.6)
        killtarget: "alien_turret_2_beam"
    }

    AlienGrunt {
        position: Qt.vector3d(11.4, -3.2, -5.88)
        eulerRotation: Qt.vector3d(0, -177, 0)
        triggerCondition: 3
        triggerTarget: "smtele_spawner04"
        spawnflags: 512
    }

    AlienGrunt {
        position: Qt.vector3d(12.2, -3.2, -7.72)
        eulerRotation: Qt.vector3d(0, -177, 0)
        spawnflags: 512
    }

    MultiManager {
        targetname: "mm03_flash"
        position: Qt.vector3d(8.56, -2.84, 1.68)
        targets: [{ name: "smtele_beams03#1", delay: 1 }, { name: "smtele_beams03", delay: 0 }, { name: "smtele_spawner03#1", delay: 1 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_spawner03", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sound03a", delay: 0 }]
    }

    MultiManager {
        targetname: "mm01_flash"
        position: Qt.vector3d(9.16, -2.84, 3)
        targets: [{ name: "smtele_light01", delay: 0 }, { name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_spawner01#1", delay: 1 }, { name: "smtele_beams01", delay: 0 }, { name: "smtele_beams01#1", delay: 1 }, { name: "smtele_light01#1", delay: 1 }, { name: "smtele_spawner01", delay: 0 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sound01a", delay: 0 }]
    }

    MultiManager {
        targetname: "mm02_flash"
        position: Qt.vector3d(9.52, -2.84, 3.56)
        targets: [{ name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sprite02b", delay: 0 }, { name: "smtele_spawner02", delay: 0 }, { name: "smtele_light02", delay: 0 }, { name: "smtele_light02#1", delay: 1 }, { name: "smtele_spawner02#1", delay: 1 }, { name: "smtele_beams02", delay: 0 }, { name: "smtele_beams02#1", delay: 1 }, { name: "smtele_sound02a", delay: 0 }]
    }

    MultiManager {
        targetname: "mm04_flash"
        position: Qt.vector3d(8.16, -2.84, 3.64)
        targets: [{ name: "smtele_light04#1", delay: 1 }, { name: "smtele_sprite04b", delay: 0 }, { name: "smtele_beams04", delay: 0 }, { name: "smtele_sprite04a", delay: 0 }, { name: "smtele_light04", delay: 0 }, { name: "smtele_sound04b", delay: 0.5 }, { name: "smtele_spawner04#1", delay: 1 }, { name: "smtele_beams04#1", delay: 1 }, { name: "smtele_spawner04", delay: 0 }, { name: "smtele_sound04a", delay: 0 }]
    }

    MultiManager {
        targetname: "mm05_flash"
        position: Qt.vector3d(4.44, -2.84, -0.76)
        targets: [{ name: "smtele_sprite05a", delay: 0 }, { name: "smtele_light05#1", delay: 1 }, { name: "smtele_beams05", delay: 0 }, { name: "smtele_sound05b", delay: 0.5 }, { name: "smtele_light05", delay: 0 }, { name: "smtele_sprite05b", delay: 0 }, { name: "smtele_spawner05#1", delay: 1 }, { name: "smtele_beams05#1", delay: 1 }, { name: "smtele_spawner05", delay: 0 }, { name: "smtele_sound05a", delay: 0 }]
    }

    Laser {
        targetname: "alien_turret_2_beam"
        position: Qt.vector3d(12.72, -3.08, -3.36)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/laserbeam.png"
        endFrames: 1
        laserTarget: "player"
        damage: 20
        width: 30
        noiseAmplitude: 5
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#0000ff"
        spawnflags: 96
    }

    AmbientGeneric {
        targetname: "alien_turret_2_sound"
        position: Qt.vector3d(12.64, -3.08, -3.12)
        message: "ambience/alienlaser1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "alien_turret_2_sound"
        position: Qt.vector3d(12.84, -3.08, -3.12)
        message: "debris/beamstart4.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 57
    }

    MusicTrigger {
        body: map.model_64
        health: 18
    }

    HurtTrigger {
        body: map.model_65
        dmg: 10
        damagetype: 262144
        mins: Qt.vector3d(-14.2, -2.98, 5)
        maxs: Qt.vector3d(-8.64, -2.56, 5.44)
    }

    HurtTrigger {
        body: map.model_66
        dmg: 10
        damagetype: 262144
        mins: Qt.vector3d(-14.2, -2.96, 7.68)
        maxs: Qt.vector3d(-8.64, -2.54, 8.12)
    }

    MultiManager {
        targetname: "artillery_deploy1_mm2"
        position: Qt.vector3d(12.2, -3, -0.96)
        targets: [{ name: "alien_turret_2_sound", delay: 0 }, { name: "fakewall", delay: 0.5 }, { name: "fallwall", delay: 0.5 }, { name: "artillery_shotexpl", delay: 0.05 }, { name: "fallwallupgibs", delay: 1.1 }]
    }

    Battery {
        position: Qt.vector3d(-2.96, -2.64, 18.12)
    }
}
