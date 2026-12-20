import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On Your Own"
    skyname: "desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c3a1a/maps/lightmap.png")
    }

    Assets.C3a1a_map {
        id: map
    }

    Assets.C3a1a_map_hull0 {
        id: hull
    }

    Assets.C3a1a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a1a/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#252834"
        fogDensity: 0.08
    }

    Ladder {
        brush: map.model_1
        mins: Qt.vector3d(-2.44, 2.96, 35)
        maxs: Qt.vector3d(-2.4, 8.24, 35.32)
    }

    EnvSound {
        position: Qt.vector3d(-12.84, 4.16, 20.56)
        radius: 1.28
        roomtype: 8
    }

    Headcrab {
        position: Qt.vector3d(-12.84, 3.24, 23.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(-14, 3.24, 24.4)
        eulerRotation: Qt.vector3d(0, -78, 0)
    }

    Headcrab {
        position: Qt.vector3d(-14.8, 3.16, 29.16)
        eulerRotation: Qt.vector3d(0, -78, 0)
    }

    Headcrab {
        position: Qt.vector3d(-11.04, 3.16, 29)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    EnvSound {
        position: Qt.vector3d(-12.88, 4.16, 24.64)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-7.24, 3.44, 25.96)
        radius: 1.28
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(2.28, 3.44, 25.96)
        radius: 1.28
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(-7.24, 3.44, 30.68)
        radius: 1.28
        roomtype: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(-17.4, 3.64, 25.96)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-12.8, 3.64, 25.96)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.4, 3.64, 25.92)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.16, 3.64, 25.92)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(0.72, 3.64, 25.96)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.16, 3.64, 30.64)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.44, 3.64, 30.68)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-12.84, 3.64, 30.68)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-17.32, 3.64, 30.76)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-14.12, 3.64, 32.6)
        message: "ambience/pumper.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.12, 3.64, 32.6)
        message: "ambience/pumper.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(4.56, 3.64, 25.88)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(4.52, 3.64, 29.88)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(4.56, 3.64, 34.64)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    MultiManager {
        targetname: "ts2"
        position: Qt.vector3d(4.52, 4.44, 30.16)
        targets: [{ name: "turret2", delay: 0 }, { name: "turret1", delay: 0 }]
    }

    Headcrab {
        position: Qt.vector3d(1.12, 3.04, 22.16)
        eulerRotation: Qt.vector3d(0, -177, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-12.81, 4.34, 19.2)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.87, 4.39, 22.08)
        source: "decals/_drip2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.04, 4.56, 26.69)
        source: "decals/_drip2.png"
    }

    HumanGrunt {
        position: Qt.vector3d(-1.68, 3.04, 34)
        eulerRotation: Qt.vector3d(0, -121, 0)
        weapons: 3
        spawnflags: 3
    }

    EnvSound {
        position: Qt.vector3d(0.82, 3.44, 35.16)
        radius: 1.28
        roomtype: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(0.48, 3.64, 22.16)
        message: "ambience/drips.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "a1a1a"
        position: Qt.vector3d(-12.84, 5.28, 20.68)
    }

    Rotating {
        body: map.model_2
        position: Qt.vector3d(7.84, 3.38, 34.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 35
        fanfriction: 20
        sounds: 3
        looped: true
        volume: 5
        spawnflags: 133
    }

    Player {
        id: player
        position: Qt.vector3d(-12.8, 3.4, 21.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    EnvSound {
        position: Qt.vector3d(0.6, 3.44, 23.64)
        radius: 1.28
        roomtype: 24
    }

    PushTrigger {
        brush: map.model_3
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.25
        mins: Qt.vector3d(-20.08, 2.24, 29.76)
        maxs: Qt.vector3d(-2.16, 2.88, 31.6)
    }

    PushTrigger {
        brush: map.model_4
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.25
        mins: Qt.vector3d(-20.08, 2.24, 25.04)
        maxs: Qt.vector3d(1.84, 2.88, 26.88)
    }

    Bubbles {
        body: map.model_5
        density: 2
        frequency: 2
        mins: Qt.vector3d(2.6, 0.52, 34.02)
        maxs: Qt.vector3d(2.66, 2.84, 34.08)
    }

    Bubbles {
        body: map.model_6
        density: 2
        frequency: 2
        mins: Qt.vector3d(4.98, 0.52, 29.1)
        maxs: Qt.vector3d(5.04, 2.84, 29.16)
    }

    Bubbles {
        body: map.model_7
        density: 2
        frequency: 2
        mins: Qt.vector3d(3.9, 0.52, 27.86)
        maxs: Qt.vector3d(3.96, 2.84, 27.92)
    }

    Bubbles {
        body: map.model_8
        density: 2
        frequency: 2
        mins: Qt.vector3d(4.84, 1.4, 24.84)
        maxs: Qt.vector3d(4.92, 2.84, 24.92)
    }

    Rotating {
        body: map.model_9
        position: Qt.vector3d(11.02, 3.3, 24.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 15
        fanfriction: 20
        sounds: 3
        looped: true
        volume: 5
        spawnflags: 133
    }

    RotatingDoor {
        body: map.model_10
        targetname: "secsewdoor"
        position: Qt.vector3d(8.84, 3.52, 28.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 8
        stopsnd: 8
        lockedSound: 12
        unlockedSound: 13
        spawnflags: 34
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_13
        target: "secsewmast"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 2
        mins: Qt.vector3d(8.92, 3.36, 28.94)
        maxs: Qt.vector3d(8.98, 3.48, 29.08)
    }

    MultiSource {
        targetname: "secsewmast"
        target: "secsewdoor"
        position: Qt.vector3d(9.04, 3.38, 29.14)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Sprite {
        position: Qt.vector3d(10.44, 3, 27.36)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(11.28, 3, 27.36)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(11, 3, 27.8)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(10.32, 3, 27.8)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(10.08, 3, 29.96)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(10.96, 3, 30.44)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(11.4, 3, 29.96)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    HurtTrigger {
        body: map.model_22
        dmg: 20
        damagetype: 2097152
    }

    HurtTrigger {
        body: map.model_23
        dmg: 20
        damagetype: 2097152
    }

    AmbientGeneric {
        position: Qt.vector3d(10.8, 2.84, 27.56)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(10.8, 2.84, 30.16)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    Ladder {
        brush: map.model_24
        mins: Qt.vector3d(-13, 2.76, 20.96)
        maxs: Qt.vector3d(-12.68, 8.08, 21)
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_26
        nextMap: "c3a1"
        landmark: "a1a1a"
    }

    Pushable {
        body: map.model_27
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_28
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_29
        mins: Qt.vector3d(-0.32, -0.24, -0.32)
        maxs: Qt.vector3d(0.32, 0.24, 0.32)
    }

    Leech {
        position: Qt.vector3d(10.48, 2.4, 27.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(10.88, 2.08, 27.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(11.16, 2.08, 26.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(11.36, 1.72, 27.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(10.92, 1.72, 30.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(10.24, 2.12, 29.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(11.32, 1.76, 29.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(10.04, 2, 30.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(9.76, 2.36, 34.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(10.64, 2.36, 33.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Leech {
        position: Qt.vector3d(10.8, 2.36, 34.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Cockroach {
        position: Qt.vector3d(7.16, 2.76, 31.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(6.6, 2.76, 30.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(6.6, 2.76, 32.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(7.08, 2.76, 31.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(8.04, 2.76, 30.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(7.76, 2.76, 31.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(7.6, 2.76, 31.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Leech {
        position: Qt.vector3d(10.76, 2.08, 28.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(0.6, 3.44, 25.16)
        radius: 1.28
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(9.68, 3.44, 28.76)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(8.72, 3.44, 28.76)
        radius: 1.28
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(6.88, 3.44, 23.2)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(5.6, 3.44, 23.2)
        radius: 1.28
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(6.88, 3.44, 34.28)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(5.6, 3.44, 34.28)
        radius: 1.28
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(2.04, 3.44, 35.16)
        radius: 1.28
        roomtype: 24
    }

    Door {
        body: map.model_31
        targetname: "jump_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        wait: 1
        lockedSound: 10
        spawnflags: 4
        mins: Qt.vector3d(6, 7.76, 27.68)
        maxs: Qt.vector3d(6.32, 9.68, 29.92)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-45, 45, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-5.04, 7.84, 27.64)
        eulerRotation: Qt.vector3d(0, 120, 0)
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

    Sprite {
        position: Qt.vector3d(8.24, 3.6, 23.92)
        source: "sprites/sdrip1.png"
        frameCount: 13
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Sprite {
        position: Qt.vector3d(8.24, 2.68, 23.92)
        source: "sprites/wsplash3.png"
        frameCount: 14
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(-14.16, 3.38, 21.42)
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

    InfoTarget {
        targetname: "beam01b"
        position: Qt.vector3d(-14.28, 3.4, 21.42)
    }

    MultipleTrigger {
        body: map.model_35
        target: "c3a1_relay01"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(-11.36, 3.4, 21.42)
    }

    AmbientGeneric {
        targetname: "c3a1_relay01"
        position: Qt.vector3d(-13.92, 3.28, 21.4)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c3a1_relay01"
        target: "c3a1_turret01"
        position: Qt.vector3d(-13.72, 3.52, 21.4)
        triggerstate: 1
    }

    Sentry {
        targetname: "c3a1_turret01"
        position: Qt.vector3d(-12.84, 3.04, 24.64)
        eulerRotation: Qt.vector3d(0, -2, 0)
    }

    Beam {
        targetname: "beam02"
        position: Qt.vector3d(0.62, 3.9, 35.72)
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
        targetname: "beam02b"
        position: Qt.vector3d(0.62, 3.92, 35.84)
    }

    MultipleTrigger {
        body: map.model_36
        target: "c3a1_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam02a"
        position: Qt.vector3d(0.62, 3.36, 34.52)
    }

    AmbientGeneric {
        targetname: "c3a1_relay02"
        position: Qt.vector3d(0.6, 3.24, 35.48)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c3a1_relay02"
        target: "c3a1_turret02"
        position: Qt.vector3d(0.6, 3.48, 35.28)
        triggerstate: 1
    }

    Sentry {
        targetname: "c3a1_turret02"
        position: Qt.vector3d(1.52, 3.12, 36.12)
        eulerRotation: Qt.vector3d(0, -2, 0)
    }

    Beam {
        targetname: "beam02-2"
        position: Qt.vector3d(-0.41, 3.34, 35.72)
        source: "sprites/laserbeam.png"
        lightningStart: "beam02-2a"
        lightningEnd: "beam02-2b"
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
        targetname: "beam02-2b"
        position: Qt.vector3d(-0.4, 3.36, 35.84)
    }

    MultipleTrigger {
        body: map.model_37
        target: "c3a1_relay02"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam02-2a"
        position: Qt.vector3d(-0.4, 3.92, 34.52)
    }

    AmbientGeneric {
        targetname: "c3a1_relay02"
        position: Qt.vector3d(-0.42, 3.8, 35.48)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c3a1_relay02"
        target: "c3a1_turret02"
        position: Qt.vector3d(-0.42, 4.04, 35.28)
        triggerstate: 1
    }

    Barnacle {
        position: Qt.vector3d(-7.24, 3.92, 30.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-3.16, 3.92, 25.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(10.92, 4.76, 31.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(3.28, 6.16, 28.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RpgItem {
        position: Qt.vector3d(-3.04, 3.04, 34.24)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-1.32, 3.04, 34.2)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    Door {
        body: map.model_38
        targetname: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.06
        wait: 2
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-20.4, 7.84, 28.12)
        maxs: Qt.vector3d(-20.36, 8.8, 28.8)
    }

    Door {
        body: map.model_39
        targetname: "startele1"
        netname: "eledoordelaymm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.06
        wait: 2
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-20.4, 7.84, 28.8)
        maxs: Qt.vector3d(-20.36, 8.8, 29.48)
    }

    Button {
        body: map.model_40
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-20.5, 8.24, 29.66)
        maxs: Qt.vector3d(-20.48, 8.5, 29.82)
    }

    Button {
        body: map.model_41
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        lip: 0
        wait: 4
        sounds: 1
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(-20.04, 8.24, 27.84)
        maxs: Qt.vector3d(-20.02, 8.48, 28)
    }

    HumanGrunt {
        position: Qt.vector3d(-7.24, 7.84, 29.96)
        eulerRotation: Qt.vector3d(0, 37, 0)
    }

    Sentry {
        position: Qt.vector3d(-16.56, 7.84, 30.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    AmbientGeneric {
        targetname: "hit1incoming1"
        position: Qt.vector3d(-1.72, 9.4, 33.36)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 6
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "hit1exp1"
        position: Qt.vector3d(-1.74, 9.4, 33.1)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 6
        spawnflags: 33
    }

    Shake {
        targetname: "hit1shake1"
        position: Qt.vector3d(-1.74, 9.6, 32.86)
        amplitude: 6
        frequency: 156
        duration: 2
        radius: 15
        spawnflags: 1
    }

    MultiManager {
        targetname: "hitsmm"
        position: Qt.vector3d(-1.72, 9.6, 32.56)
        targets: [{ name: "hits2mm", delay: 35 }, { name: "hit3incoming1", delay: 20 }, { name: "hit3shake1", delay: 22 }, { name: "hit3exp1", delay: 22 }, { name: "hit2exp1", delay: 10 }, { name: "hit2shake1", delay: 10 }, { name: "hit2incoming1", delay: 8 }, { name: "hit1incoming1", delay: 0 }, { name: "hit1shake1", delay: 2 }, { name: "hit1exp1", delay: 2 }]
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_42
        target: "hitsmm"
    }

    Shake {
        targetname: "hit2shake1"
        position: Qt.vector3d(-2.02, 9.6, 32.84)
        amplitude: 4
        frequency: 128
        duration: 2
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "hit2exp1"
        position: Qt.vector3d(-2.02, 9.4, 33.08)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 4
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "hit2incoming1"
        position: Qt.vector3d(-2, 9.4, 33.34)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 4
        spawnflags: 33
    }

    Shake {
        targetname: "hit3shake1"
        position: Qt.vector3d(-2.32, 9.6, 32.82)
        amplitude: 10
        frequency: 225
        duration: 2
        radius: 15
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "hit3exp1"
        position: Qt.vector3d(-2.32, 9.4, 33.06)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 8
        spawnflags: 33
    }

    AmbientGeneric {
        targetname: "hit3incoming1"
        position: Qt.vector3d(-2.3, 9.4, 33.32)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 8
        spawnflags: 33
    }

    TransitionTrigger {
        body: map.model_43
        targetname: "a1a2"
    }

    EnvSound {
        position: Qt.vector3d(-21.87, 8.12, 28.8)
        radius: 2.56
        roomtype: 8
    }

    Shake {
        targetname: "elescreenshake"
        position: Qt.vector3d(-20.74, 8.17, 27.65)
        amplitude: 2
        frequency: 1
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "elemovesound"
        position: Qt.vector3d(-20.74, 8.66, 27.65)
        message: "plats/elevmove2.wav"
        looped: true
        health: 8
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "elestartsound"
        position: Qt.vector3d(-20.74, 8.84, 27.65)
        message: "plats/talkstop1.wav"
        soundLength: 1
        health: 10
        spawnflags: 50
    }

    MultiManager {
        targetname: "elestartmm"
        position: Qt.vector3d(-21.36, 8.85, 27.66)
        targets: [{ name: "startele1", delay: 8.5 }, { name: "eleding", delay: 7 }, { name: "elestartsound#1", delay: 6 }, { name: "elescreenshake#1", delay: 6 }, { name: "elemovesound#1", delay: 6 }, { name: "elestartsound", delay: 1 }, { name: "elescreenshake", delay: 1 }, { name: "elemovesound", delay: 1.5 }]
    }

    MultiManager {
        targetname: "eledoordelaymm"
        position: Qt.vector3d(-20.65, 9, 28.4)
        targets: [{ name: "changetoc1a2", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "eleding"
        position: Qt.vector3d(-20.6, 9.01, 28.81)
        message: "plats/elevbell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    InfoLandmark {
        targetname: "a1a2"
        position: Qt.vector3d(-20.75, 8.4, 28.84)
    }

    ChangeLevelTrigger {
        body: map.model_44
        targetname: "changetoc1a2"
        nextMap: "c3a1b"
        landmark: "a1a2"
        changetarget: "elestartmm"
        changedelay: 1
        spawnflags: 2
    }

    Trigger {
        body: map.model_45
    }

    Healthkit {
        position: Qt.vector3d(7.68, 3.06, 27.16)
    }

    ArmorCharger {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(7.16, 3.04, 32.88)
        maxs: Qt.vector3d(7.48, 3.52, 32.96)
    }

    MultiManager {
        targetname: "hits2mm"
        position: Qt.vector3d(-2.04, 9.6, 32.56)
        targets: [{ name: "hits3mm", delay: 30 }, { name: "hit3incoming1", delay: 20 }, { name: "hit3shake1", delay: 22 }, { name: "hit3exp1", delay: 22 }, { name: "hit2exp1", delay: 6 }, { name: "hit2shake1", delay: 6 }, { name: "hit2incoming1", delay: 4 }, { name: "hit1incoming1", delay: 0 }, { name: "hit1shake1", delay: 2 }, { name: "hit1exp1", delay: 2 }]
        spawnflags: 2
    }

    MultiManager {
        targetname: "hits3mm"
        position: Qt.vector3d(-2.32, 9.6, 32.56)
        targets: [{ name: "hit3incoming1", delay: 20 }, { name: "hit3shake1", delay: 22 }, { name: "hit3exp1", delay: 22 }, { name: "hit2exp1", delay: 16 }, { name: "hit2shake1", delay: 16 }, { name: "hit2incoming1", delay: 14 }, { name: "hit1incoming1", delay: 0 }, { name: "hit1shake1", delay: 2 }, { name: "hit1exp1", delay: 2 }]
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.96, 8.64, 28.77)
        message: "ambience/tankidle2.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    HealthCharger {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-18.16, 8.16, 27.16)
        maxs: Qt.vector3d(-17.84, 8.64, 27.24)
    }

    MonsterClip {
        body: map.model_48
    }

    Battery {
        position: Qt.vector3d(-3.16, 2.28, 25.96)
    }

    Healthkit {
        position: Qt.vector3d(-7.2, 2.28, 30.72)
    }

    Explosion {
        targetname: "tank_break_explo2"
        position: Qt.vector3d(-12.32, 9.04, 29.16)
        magnitude: 150
    }

    Tank {
        body: map.model_49
        targetname: "tank_turret"
        position: Qt.vector3d(-12.68, 9.32, 28.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 10
        yawrange: 25
        pitchrate: 0
        pitchrange: 0
        firerate: 0.4
        spritescale: 1
        bullet_damage: 0
        persistence: 2
        yawtolerance: 5
        pitchtolerance: 0
        bullet: 0
        firespread: 3
        barrel: 2.72
        barrely: 0
        barrelz: 0
        rotatesound: "ambience/turretrot1.wav"
        spawnflags: 3
        mins: Qt.vector3d(-0.92, -0.89, -1.02)
        maxs: Qt.vector3d(0.94, -0.53, 1.24)
    }

    Explosion {
        targetname: "tank_break_explo"
        position: Qt.vector3d(-13.92, 8.72, 29.16)
        magnitude: 150
    }

    Sprite {
        targetname: "tank_break_explo2"
        position: Qt.vector3d(-12.8, 9.52, 28.84)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Explosion {
        targetname: "tank_break_explo1"
        position: Qt.vector3d(-13.12, 9.04, 28.2)
        magnitude: 150
    }

    TankMortar {
        body: map.model_50
        targetname: "tank_turret"
        target: "tank_fire_wav"
        position: Qt.vector3d(-12.68, 8.66, 28.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 10
        yawrange: 25
        pitchrate: 4
        pitchrange: 5
        firerate: 0.4
        spritescale: 3
        persistence: 2
        yawtolerance: 5
        pitchtolerance: 10
        firespread: 3
        magnitude: 100
        barrel: 2.72
        spriteflash: "sprites/muz3.png"
        flashFrames: 1
        spritesmoke: "sprites/steam1.png"
        smokeFrames: 16
        spawnflags: 3
        mins: Qt.vector3d(-0.05, -0.05, -2.76)
        maxs: Qt.vector3d(0.07, 0.06, -0.8)
    }

    Explosion {
        targetname: "tank_break_explo3"
        position: Qt.vector3d(-11.36, 8.72, 28.36)
        magnitude: 150
    }

    MultiManager {
        targetname: "tank_break_mm"
        position: Qt.vector3d(-12.32, 8.08, 29.96)
        targets: [{ name: "tank_break_relay2", delay: 0.1 }, { name: "tank_break_relay1", delay: 0 }, { name: "biggun", delay: 0 }, { name: "tank_fire_wav1", delay: 0.5 }, { name: "tank_break_fire3", delay: 0.8 }, { name: "tank_break_fire2", delay: 0.6 }, { name: "tank_break_fire1", delay: 0.4 }, { name: "tank_decals", delay: 0.4 }, { name: "tank_break_explo2", delay: 0.4 }, { name: "tank_break_explo3", delay: 0.8 }, { name: "tank_break_explo1", delay: 0.2 }, { name: "tank_break_explo", delay: 0 }, { name: "tank_wav", delay: 0 }]
    }

    RelayTrigger {
        targetname: "tank_break_relay1"
        target: "tank_turret"
        position: Qt.vector3d(-12.32, 8.08, 30.28)
    }

    AmbientGeneric {
        targetname: "tank_fire_wav"
        position: Qt.vector3d(-12.64, 8.24, 30.28)
        message: "ambience/biggun3.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "tank_wav"
        position: Qt.vector3d(-11.36, 8.24, 28.84)
        message: "ambience/tankidle2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-12.94, 8.36, 28.66)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-12.05, 8.37, 28.41)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-12.23, 8.35, 29.09)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-13.05, 8.35, 29.31)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-12.86, 8.35, 28.12)
        source: "decals/_scorch1.png"
    }

    Breakable {
        body: map.model_51
        targetname: "tank_break_explo"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 600
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-13.36, 8.4, 28.04)
        maxs: Qt.vector3d(-12, 8.64, 29.88)
    }

    WallToggle {
        body: map.model_52
        targetname: "tank_break_explo"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-13.52, 8.32, 28.2)
        maxs: Qt.vector3d(-12.32, 8.56, 29.4)
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-13.44, 8.35, 29.32)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-13.6, 8.35, 29.05)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-13.68, 8.35, 28.41)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(-13.53, 8.35, 28.17)
        source: "decals/_scorch1.png"
    }

    Sprite {
        targetname: "tank_break_fire3"
        position: Qt.vector3d(-12.8, 8.52, 29.08)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 13
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "tank_break_fire1"
        position: Qt.vector3d(-13.28, 8.52, 28.76)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 12
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "tank_break_fire2"
        position: Qt.vector3d(-12.76, 8.52, 28.6)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "tank_fire_wav1"
        position: Qt.vector3d(-12.92, 8.68, 28.84)
        message: "ambience/burning1.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    Breakable {
        body: map.model_53
        target: "tank_break_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 200
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-13.88, 8.44, 27.88)
        maxs: Qt.vector3d(-11.68, 8.8, 29.72)
    }

    Tank {
        body: map.model_54
        targetname: "biggun"
        target: "siloguardgunwav"
        position: Qt.vector3d(-11.66, 8.33, 28.74)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 90
        yawrange: 60
        pitchrate: 120
        pitchrange: 15
        firerate: 6
        spritescale: 0.5
        bullet_damage: 12
        persistence: 5
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 3
        barrel: 0.55
        barrely: 0
        barrelz: 0
        maxRange: 10.24
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 3
        mins: Qt.vector3d(-0.03, -0.02, -0.4)
        maxs: Qt.vector3d(0.03, 0.04, -0.09)
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(-11.08, 8.36, 28.76)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-0.96, 3.04, 34.44)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-1.32, 3.04, 34.56)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-3.24, 3.04, 34.84)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-2.8, 3.04, 34.84)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-3.08, 3.04, 35.56)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-3.4, 3.04, 35.64)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    Illusionary {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ichthyosaur {
        targetname: "ichy"
        position: Qt.vector3d(3.84, 1.36, 26.48)
        eulerRotation: Qt.vector3d(0, 37, 0)
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_57
        target: "ichy"
    }

    MonsterClip {
        body: map.model_58
    }

    MonsterClip {
        body: map.model_59
    }

    MusicTrigger {
        body: map.model_60
        health: 7
    }

    HandgrenadeItem {
        position: Qt.vector3d(4, 0.56, 32.2)
    }

    HandgrenadeItem {
        position: Qt.vector3d(4.44, 0.56, 31.84)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-14.96, 7.96, 25.96)
    }

    Healthkit {
        position: Qt.vector3d(-1.52, 3.04, 36.28)
    }

    Healthkit {
        position: Qt.vector3d(-1.12, 3.04, 35.92)
    }

    RelayTrigger {
        targetname: "tank_break_relay2"
        position: Qt.vector3d(-12.32, 8.08, 30.44)
        killtarget: "tank_turret"
    }
}
