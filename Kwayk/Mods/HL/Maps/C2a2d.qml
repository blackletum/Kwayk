import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On A Rail"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a2d/maps/lightmap.png")
    }

    Assets.C2a2d_map {
        id: map
    }

    Assets.C2a2d_map_hull0 {
        id: hull
    }

    Assets.C2a2d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2d/meshes/solid_0_hull0_mesh.mesh")
    }

    RotatingDoor {
        body: map.model_1
        position: Qt.vector3d(-22.52, -5.8, 22)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 9
        stopsnd: 6
    }

    PathTrack {
        targetname: "c2a2dbottom9"
        target: "c2a2dbottom10"
        position: Qt.vector3d(-14.28, -6.44, 30.16)
    }

    PathTrack {
        targetname: "c2a2dbottom8"
        target: "c2a2dbottom9"
        position: Qt.vector3d(-14.92, -6.44, 31.44)
    }

    PathTrack {
        targetname: "c2a2dbottom7"
        target: "c2a2dbottom8"
        position: Qt.vector3d(-16.2, -6.44, 32.08)
    }

    PathTrack {
        targetname: "c2a2dbottom6"
        target: "c2a2dbottom7"
        position: Qt.vector3d(-23.16, -6.44, 32.08)
        altpath: "z2track5a"
    }

    PathTrack {
        targetname: "c2a2dbottom5"
        target: "c2a2dbottom6"
        position: Qt.vector3d(-24.44, -6.44, 31.44)
    }

    PathTrack {
        targetname: "c2a2dbottom4"
        target: "c2a2dbottom5"
        position: Qt.vector3d(-25.08, -6.44, 30.16)
    }

    PathTrack {
        targetname: "c2a2dbottom3"
        target: "c2a2dbottom4"
        position: Qt.vector3d(-25.08, -6.44, 18.6)
    }

    PathTrack {
        targetname: "c2a2dbottom2"
        target: "c2a2dbottom3"
        position: Qt.vector3d(-25.08, -6.44, 10.08)
        message: "loadbooster"
    }

    Illusionary {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -6.04, 19.72)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-25.08, -6.04, 20.28)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -6.04, 20.68)
        radius: 0.32
        roomtype: 4
    }

    PathTrack {
        targetname: "c2a2dbottom1"
        target: "c2a2dbottom2"
        position: Qt.vector3d(-25.08, -6.44, -3.52)
        message: "loadtorocket"
    }

    ChangeLevelTrigger {
        body: map.model_3
        nextMap: "c2a2e"
        landmark: "c2a2dc2a2e"
    }

    InfoLandmark {
        targetname: "c2a2dc2a2e"
        position: Qt.vector3d(-19.36, -4.8, 32.08)
    }

    Door {
        body: map.model_4
        targetname: "midbaydoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.35
        lip: 0.24
        wait: 4
        movesnd: 5
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-25.96, -6.28, -5.6)
        maxs: Qt.vector3d(-25.08, -5, -5.44)
    }

    Door {
        body: map.model_5
        targetname: "midbaydoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.35
        lip: 0.24
        wait: 4
        movesnd: 5
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-25.08, -6.28, -5.6)
        maxs: Qt.vector3d(-24.2, -5, -5.44)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_8
        targetname: "upperbaydoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.15
        lip: 0.24
        wait: 4
        movesnd: 5
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-25.96, -3.04, -12.24)
        maxs: Qt.vector3d(-25.08, -1.76, -12.08)
    }

    Door {
        body: map.model_9
        targetname: "upperbaydoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.35
        lip: 0.24
        wait: 4
        movesnd: 5
        stopsnd: 2
        spawnflags: 32
        mins: Qt.vector3d(-25.08, -3.04, -12.24)
        maxs: Qt.vector3d(-24.2, -1.76, -12.08)
    }

    Illusionary {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_11
        mins: Qt.vector3d(-23.06, -6.6, -8.98)
        maxs: Qt.vector3d(-23.04, -2.6, -8.7)
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -5.72, -4.84)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -5.72, -6)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-25.12, -2.68, -11.44)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-25.12, -2.44, -12.6)
        radius: 0.32
        roomtype: 4
    }

    Player {
        id: player
        position: Qt.vector3d(-30.36, -2.44, -18.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathTrack {
        targetname: "train23"
        target: "train24"
        position: Qt.vector3d(-25.08, -3.2, -33.64)
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -2.8, -37.2)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-25.08, -2.8, -36.64)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -2.8, -36.24)
        radius: 0.32
        roomtype: 4
    }

    PathTrack {
        targetname: "z2track4g"
        target: "z2track4h"
        position: Qt.vector3d(-23.16, -3.2, -39.24)
        altpath: "z2track5a"
    }

    PathTrack {
        targetname: "z2track4h"
        target: "z2track4i"
        position: Qt.vector3d(-24.44, -3.2, -38.6)
    }

    PathTrack {
        targetname: "z2track4i"
        target: "train23"
        position: Qt.vector3d(-25.08, -3.2, -37.32)
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(-27.46, -3.04, -23.8)
        maxs: Qt.vector3d(-27.24, -2.88, -23.58)
    }

    Breakable {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(-27.46, -3.04, -21.92)
        maxs: Qt.vector3d(-27.24, -2.84, -21.62)
    }

    Breakable {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(-27.5, -2.88, -23.7)
        maxs: Qt.vector3d(-27.24, -2.72, -23.44)
    }

    Breakable {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(-28.32, -3.08, -21.98)
        maxs: Qt.vector3d(-27.92, -2.84, -21.58)
    }

    Barney {
        targetname: "trappedbarney"
        position: Qt.vector3d(-27.36, -3, -22.2)
        eulerRotation: Qt.vector3d(0, 78, 0)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_18
        target: "upperbaydoors"
    }

    OnceTrigger {
        body: map.model_19
        target: "midbaydoors"
    }

    ChangeLevelTrigger {
        body: map.model_20
        nextMap: "c2a2c"
        landmark: "c2a2cc2a2d"
    }

    InfoLandmark {
        targetname: "c2a2cc2a2d"
        position: Qt.vector3d(-25.12, -2.72, -35.24)
    }

    HurtTrigger {
        body: map.model_21
        dmg: 20
        damagetype: 256
    }

    EnvSound {
        position: Qt.vector3d(-29.4, -2.8, -27.96)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-30.44, -2.8, -27.96)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-27.72, -2.8, -17.4)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-26.8, -2.8, -17.4)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -2.8, -24.36)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -2.8, -25.32)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -2.8, -20.08)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -2.8, -19.12)
        radius: 0.32
        roomtype: 4
    }

    HurtTrigger {
        body: map.model_22
        dmg: 20
        damagetype: 256
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -5.48, 2.36)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-25.08, -5.48, 1.8)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -5.48, 1.4)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -5.48, 6.68)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-25.08, -5.48, 7.64)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-25.08, -5.48, 7.24)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    HumanGruntDead {
        position: Qt.vector3d(-19.28, -6.2, 21.52)
        eulerRotation: Qt.vector3d(0, -139, 0)
    }

    InfoTarget {
        targetname: "b_1"
        position: Qt.vector3d(-25.76, -11.28, -7.68)
    }

    InfoTarget {
        targetname: "b_2"
        position: Qt.vector3d(-25.76, -13.04, -7.64)
    }

    Beam {
        position: Qt.vector3d(-26.04, -11.24, -7.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b_2"
        lightningEnd: "b_1"
        life: 0
        strikeTime: 10
        boltWidth: 120
        noiseAmplitude: 3
        textureScroll: 15
        framestart: 3
        framerate: 0
        renderamt: 60
        rendercolor: "#3c3c3c"
        spawnflags: 1
    }

    Illusionary {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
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

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Beam {
        position: Qt.vector3d(-25.68, -4.36, -7.48)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "a_2"
        lightningEnd: "a_1"
        life: 0
        strikeTime: 10
        boltWidth: 120
        noiseAmplitude: 3
        textureScroll: 15
        framestart: 3
        framerate: 0
        renderamt: 60
        rendercolor: "#3c3c3c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "a_1"
        position: Qt.vector3d(-25.4, -4.4, -7.72)
    }

    InfoTarget {
        targetname: "a_2"
        position: Qt.vector3d(-25.4, -7.2, -7.68)
    }

    InfoTarget {
        targetname: "c_2"
        position: Qt.vector3d(-25.48, -4.36, -10.11)
    }

    Beam {
        position: Qt.vector3d(-25.6, -1.72, -10.43)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c_2"
        lightningEnd: "c_1"
        life: 0
        strikeTime: 10
        boltWidth: 120
        noiseAmplitude: 3
        textureScroll: 15
        framestart: 3
        framerate: 0
        renderamt: 60
        rendercolor: "#3c3c3c"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "c_1"
        position: Qt.vector3d(-25.44, -1.76, -10.1)
    }

    CyclerSprite {
        position: Qt.vector3d(-25.12, -12.56, -9.24)
        source: "sprites/steam1.png"
        frameCount: 16
        framerate: 10
        rendermode: 4
        renderamt: 255
        rendercolor: "#000000"
    }

    CyclerSprite {
        position: Qt.vector3d(-24.04, -8.16, -8.32)
        source: "sprites/steam1.png"
        frameCount: 16
        framerate: 10
        rendermode: 4
        renderamt: 255
        rendercolor: "#000000"
    }

    Speaker {
        position: Qt.vector3d(-23.28, -7.88, -8.8)
        health: 5
        phrases: [
            { record: "ambience/steamburst1.wav", length: 1.3 },
            { record: "ambience/steamburst1.wav", length: 1.3 },
            { record: "ambience/steamburst1.wav", length: 1.3 },
            { record: "ambience/rocket_groan1.wav", length: 3.6 },
            { record: "ambience/rocket_groan2.wav", length: 1.5 },
            { record: "ambience/rocket_groan3.wav", length: 2.1 },
            { record: "ambience/rocket_groan4.wav", length: 7.8 }
        ]
    }

    AmbientGeneric {
        position: Qt.vector3d(-25.08, -12.52, -8.84)
        message: "ambience/rocket_steam1.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "rocksound1"
        position: Qt.vector3d(-25.08, -5.28, -7.64)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        spawnflags: 56
    }

    OnceTrigger {
        body: map.model_27
        target: "rocksound1"
    }

    OnceTrigger {
        body: map.model_28
        target: "rocksound2"
    }

    AmbientGeneric {
        targetname: "rocksound2"
        position: Qt.vector3d(-23.68, -5.28, -8.84)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    OnceTrigger {
        body: map.model_29
        target: "rocksound3"
    }

    AmbientGeneric {
        targetname: "rocksound3"
        position: Qt.vector3d(-25.08, -2, -10.24)
        message: "ambience/rocket_groan4.wav"
        soundLength: 7.8
        health: 10
        spawnflags: 56
    }

    OnceTrigger {
        body: map.model_30
        target: "rocksound4"
    }

    AmbientGeneric {
        targetname: "rocksound4"
        position: Qt.vector3d(-25.08, -12.44, -7.56)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(-28.92, -5.96, -4.1)
        maxs: Qt.vector3d(-28.7, -5.8, -3.88)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(-28.94, -5.72, -4)
        maxs: Qt.vector3d(-28.68, -5.56, -3.74)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(-28.96, -6.2, -3.6)
        maxs: Qt.vector3d(-28.68, -6.04, -3.32)
    }

    Battery {
        position: Qt.vector3d(-26.48, -0.36, -12.08)
    }

    HumanGrunt {
        position: Qt.vector3d(-23.04, -2.32, -29.64)
        eulerRotation: Qt.vector3d(0, 95, 0)
        weapons: 5
        spawnflags: 2
    }

    Healthkit {
        position: Qt.vector3d(-28.2, -2.64, -24.08)
    }

    Pushable {
        body: map.model_35
        mins: Qt.vector3d(-0.24, -0.48, -0.24)
        maxs: Qt.vector3d(0.24, 0.48, 0.24)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 1
        mins: Qt.vector3d(-29.08, -2.29, -23.85)
        maxs: Qt.vector3d(-29.04, -2.03, -22.95)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 1
        mins: Qt.vector3d(-29.08, -2.48, -23.84)
        maxs: Qt.vector3d(-29.04, -2.32, -22.96)
    }

    Breakable {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 1
        mins: Qt.vector3d(-29.08, -2.68, -23.84)
        maxs: Qt.vector3d(-29.04, -2.52, -22.96)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 1
        mins: Qt.vector3d(-29.08, -2.99, -23.85)
        maxs: Qt.vector3d(-29.04, -2.71, -22.95)
    }

    HumanGrunt {
        position: Qt.vector3d(-29.52, -3.04, -24.08)
        eulerRotation: Qt.vector3d(0, 79, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-29.48, -3.04, -22.72)
        eulerRotation: Qt.vector3d(0, 119, 0)
    }

    Pushable {
        body: map.model_40
        mins: Qt.vector3d(-0.24, -0.48, -0.24)
        maxs: Qt.vector3d(0.24, 0.48, 0.24)
    }

    Pushable {
        body: map.model_41
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    TripmineMine {
        position: Qt.vector3d(-26.04, -1.96, -22.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-26.04, -2.28, -21.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-26.04, -2.6, -22.12)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ArmorCharger {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-29.8, -5.96, -3.16)
        maxs: Qt.vector3d(-29.48, -5.48, -3.08)
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(-29, -6.28, -4.96)
        maxs: Qt.vector3d(-28.52, -5.8, -4.48)
    }

    Healthkit {
        position: Qt.vector3d(-27.72, -6.28, -3.08)
    }

    Bullsquid {
        position: Qt.vector3d(-22.64, -6.2, 11.88)
        eulerRotation: Qt.vector3d(0, 71, 0)
        spawnflags: 1
    }

    Bullsquid {
        position: Qt.vector3d(-27.72, -5.64, 18.72)
        eulerRotation: Qt.vector3d(0, -20, 0)
        spawnflags: 1
    }

    GlockclipItem {
        position: Qt.vector3d(-19.24, -6.2, 21.2)
        eulerRotation: Qt.vector3d(0, -26, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(-18.84, -6.2, 21.52)
        eulerRotation: Qt.vector3d(0, -119, 0)
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(-22.76, -6.28, 8.32)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(-24.76, -5.16, 3.68)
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
        position: Qt.vector3d(-24.12, -5.4, 3.68)
    }

    MultipleTrigger {
        body: map.model_44
        target: "c2a2d_relay01"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(-26.04, -5.4, 3.68)
    }

    AmbientGeneric {
        targetname: "c2a2d_relay01"
        position: Qt.vector3d(-25.08, -5.2, 3.7)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c2a2d_relay01"
        target: "c2a2d_turret01"
        position: Qt.vector3d(-25.28, -5.2, 3.7)
        triggerstate: 1
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(-28.16, -5.64, 8)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(-23.44, -6.28, 23.52)
        eulerRotation: Qt.vector3d(0, 31, 0)
    }

    Beam {
        targetname: "beam02"
        position: Qt.vector3d(-24.76, -5.16, 5.28)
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
        position: Qt.vector3d(-24.12, -5.4, 5.28)
    }

    MultipleTrigger {
        body: map.model_45
        target: "c2a2d_relay01"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam02a"
        position: Qt.vector3d(-26.04, -5.4, 5.28)
    }

    HumanGrunt {
        position: Qt.vector3d(-23.24, -3.02, -18.32)
        eulerRotation: Qt.vector3d(0, 88, 0)
        triggerCondition: 4
        triggerTarget: "siloguardgun"
        spawnflags: 16
    }

    Tank {
        body: map.model_46
        targetname: "siloguardgun"
        target: "siloguardgunwav"
        position: Qt.vector3d(-23.9, -2.48, -18.32)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 45
        yawrange: 35
        pitchrate: 45
        pitchrange: 20
        firerate: 4
        spritescale: 0.75
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 1
        barrel: 0.56
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 3
        mins: Qt.vector3d(-0.27, -0.18, -0.58)
        maxs: Qt.vector3d(0.27, 0.17, 0.35)
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(-24.64, -2.54, -18.36)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    Light {
        targetname: "smtele_light01"
        position: Qt.vector3d(-30.68, -2.48, -20.12)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(-30.68, -2.48, -20.12)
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
        position: Qt.vector3d(-30.68, -2.48, -20.12)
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
        position: Qt.vector3d(-30.68, -2.92, -20.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(-30.68, -2.48, -20.12)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(-30.68, -2.48, -20.12)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(-30.68, -2.48, -20.12)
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

    MultiManager {
        targetname: "smtele_spawnermm"
        position: Qt.vector3d(-30.04, -2.96, -23.36)
        targets: [{ name: "smtele_spawner03", delay: 4 }, { name: "smtele_spawner02", delay: 1 }, { name: "smtele_spawner01", delay: 0 }]
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(-31, -2.48, -25.76)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(-31, -2.48, -25.76)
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
        position: Qt.vector3d(-31, -2.48, -25.76)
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
        position: Qt.vector3d(-31, -2.92, -25.76)
        eulerRotation: Qt.vector3d(0, -174, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(-31, -2.48, -25.76)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(-31, -2.48, -25.76)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(-31, -2.48, -25.76)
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
        targetname: "smtele_light03"
        position: Qt.vector3d(-28.36, -2.48, -20.88)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(-28.36, -2.48, -20.88)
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
        position: Qt.vector3d(-28.36, -2.48, -20.88)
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
        position: Qt.vector3d(-28.36, -2.92, -20.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(-28.36, -2.48, -20.88)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(-28.36, -2.48, -20.88)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(-28.36, -2.48, -20.88)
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

    PathTrack {
        targetname: "train24"
        position: Qt.vector3d(-25.08, -3.2, -28.08)
    }

    Beverage {
        targetname: "soda2"
        position: Qt.vector3d(-33.61, -2.55, -24.35)
        eulerRotation.y: -90
        health: 10
    }

    Breakable {
        body: map.model_47
        target: "soda_frame_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-33.56, -3, -24.67)
        maxs: Qt.vector3d(-33.53, -2.05, -24.05)
    }

    RotatingDoor {
        body: map.model_48
        targetname: "soda_frame_2"
        position: Qt.vector3d(-33.54, -3.02, -24.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 200
        wait: -1
        spawnflags: 88
    }

    Button {
        body: map.model_49
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.56, -2.42, -24.64)
        maxs: Qt.vector3d(-33.53, -2.34, -24.52)
    }

    Button {
        body: map.model_50
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.56, -2.5, -24.64)
        maxs: Qt.vector3d(-33.53, -2.42, -24.52)
    }

    Button {
        body: map.model_51
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.56, -2.57, -24.64)
        maxs: Qt.vector3d(-33.53, -2.5, -24.52)
    }

    Button {
        body: map.model_52
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.56, -2.66, -24.64)
        maxs: Qt.vector3d(-33.53, -2.57, -24.52)
    }

    Button {
        body: map.model_53
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.56, -2.74, -24.64)
        maxs: Qt.vector3d(-33.53, -2.66, -24.52)
    }

    Beverage {
        targetname: "soda_spawner_2"
        position: Qt.vector3d(-33.61, -2.55, -24.35)
        skin: 6
    }

    RelayTrigger {
        targetname: "soda_frame_2"
        position: Qt.vector3d(-33.8, -2.33, -24.34)
        triggerstate: 1
        killtarget: "soda_spawner_2"
    }

    Beverage {
        targetname: "soda"
        position: Qt.vector3d(-33.6, -2.55, -23.19)
        eulerRotation.y: -90
        health: 10
    }

    Breakable {
        body: map.model_54
        target: "soda_frame_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-33.55, -3, -23.51)
        maxs: Qt.vector3d(-33.52, -2.05, -22.89)
    }

    RotatingDoor {
        body: map.model_55
        targetname: "soda_frame_1"
        position: Qt.vector3d(-33.53, -3.02, -23.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 200
        wait: -1
        spawnflags: 88
    }

    Button {
        body: map.model_56
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.55, -2.42, -23.48)
        maxs: Qt.vector3d(-33.52, -2.34, -23.36)
    }

    Button {
        body: map.model_57
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.55, -2.5, -23.48)
        maxs: Qt.vector3d(-33.52, -2.42, -23.36)
    }

    Button {
        body: map.model_58
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.55, -2.57, -23.48)
        maxs: Qt.vector3d(-33.52, -2.5, -23.36)
    }

    Button {
        body: map.model_59
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.55, -2.66, -23.48)
        maxs: Qt.vector3d(-33.52, -2.57, -23.36)
    }

    Button {
        body: map.model_60
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-33.55, -2.74, -23.48)
        maxs: Qt.vector3d(-33.52, -2.66, -23.36)
    }

    Beverage {
        targetname: "soda_spawner_2"
        position: Qt.vector3d(-33.6, -2.55, -23.19)
        skin: 6
    }

    RelayTrigger {
        targetname: "soda_frame_1"
        position: Qt.vector3d(-33.79, -2.33, -23.18)
        killtarget: "soda_spawner_2"
    }

    HealthCharger {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-32.96, -2.72, -25.08)
        maxs: Qt.vector3d(-32.64, -2.24, -25)
    }

    Breakable {
        body: map.model_62
        targetname: "ceilingbreak1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(-33.44, -1.76, -24.68)
        maxs: Qt.vector3d(-32.12, -1.68, -23.08)
    }

    Headcrab {
        position: Qt.vector3d(-33.08, -1.64, -23.44)
        eulerRotation: Qt.vector3d(0, -173, 0)
    }

    Headcrab {
        position: Qt.vector3d(-33.24, -1.64, -24.28)
        eulerRotation: Qt.vector3d(0, -173, 0)
    }

    Headcrab {
        position: Qt.vector3d(-32.6, -1.64, -23.84)
        eulerRotation: Qt.vector3d(0, -173, 0)
    }

    OnceTrigger {
        body: map.model_63
        target: "ceilingbreak1"
    }

    Breakable {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-33.44, -1.76, -24.68)
        maxs: Qt.vector3d(-33.08, -1.68, -24.52)
    }

    Breakable {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-33.24, -1.76, -23.2)
        maxs: Qt.vector3d(-32.88, -1.68, -23.08)
    }

    Breakable {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-32.44, -1.76, -23.2)
        maxs: Qt.vector3d(-32.2, -1.68, -23.08)
    }

    OnceTrigger {
        body: map.model_67
        target: "smtele_spawnermm"
    }

    HumanGrunt {
        position: Qt.vector3d(-24.96, -6.56, -7.08)
        eulerRotation: Qt.vector3d(0, -24, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-25.64, -2.68, -11.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-24.52, -2.36, -11.48)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-28.08, -5.64, 19.36)
        eulerRotation: Qt.vector3d(0, -20, 0)
        spawnflags: 1
    }

    HumanGruntDead {
        position: Qt.vector3d(-27.32, -5.64, 19.36)
        eulerRotation: Qt.vector3d(0, -51, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-17.85, -6.28, 21.3)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.2, -6.28, 21.14)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.5, -6.28, 21.44)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.13, -6.28, 22.44)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.93, -6.28, 22.11)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.71, -6.28, 21.58)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.18, -6.28, 21.4)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.04, -6.28, 21.96)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.51, -6.28, 21.03)
        source: "decals/_blood6.png"
    }

    BuckshotItem {
        position: Qt.vector3d(-18.28, -6.09, 22.2)
    }

    GlockclipItem {
        position: Qt.vector3d(-18.51, -6.09, 21.18)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    Mp5Item {
        position: Qt.vector3d(-17.57, -6.09, 21.8)
    }

    HumanGruntDead {
        position: Qt.vector3d(-17.13, -6.28, 22.36)
        eulerRotation: Qt.vector3d(0, 87, 0)
        pose: 2
        modelBody: 3
    }

    HumanGruntDead {
        position: Qt.vector3d(-17.56, -6.28, 22.2)
        eulerRotation: Qt.vector3d(0, 127, 0)
        modelBody: 2
    }

    Mp5clipItem {
        position: Qt.vector3d(-17.68, -6.09, 22.52)
        eulerRotation: Qt.vector3d(0, -29, 0)
    }

    Headcrab {
        position: Qt.vector3d(-18.17, -6.25, 22.52)
        eulerRotation: Qt.vector3d(0, 52, 0)
        spawnflags: 3
    }

    Headcrab {
        position: Qt.vector3d(-22.13, -6.25, 20.91)
        eulerRotation: Qt.vector3d(0, -112, 0)
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_68
        target: "smtele_spawner04"
    }

    Bullsquid {
        position: Qt.vector3d(-19.72, -6.2, 21.6)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-23.4, -2.32, -28.6)
        eulerRotation: Qt.vector3d(0, 95, 0)
        weapons: 8
        spawnflags: 2
    }

    HumanGrunt {
        position: Qt.vector3d(-23.28, -2.32, -27.36)
        eulerRotation: Qt.vector3d(0, 95, 0)
        weapons: 8
        spawnflags: 2
    }

    Breakable {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        mins: Qt.vector3d(-28.52, -3.08, -18.12)
        maxs: Qt.vector3d(-27.88, -1.96, -17.48)
    }

    Breakable {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        mins: Qt.vector3d(-26.76, -3.08, -17.12)
        maxs: Qt.vector3d(-26.12, -1.96, -16.48)
    }

    Barnacle {
        position: Qt.vector3d(-17.24, -4.28, 22.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-21.77, -5.5, 22.8)
        source: "decals/_graf002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23, -2.29, -17.16)
        source: "decals/_graf003.png"
    }

    Headcrab {
        position: Qt.vector3d(-33.2, -1.64, -22.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 3
    }

    Battery {
        position: Qt.vector3d(-33.6, -1.6, -21.84)
        spawnflags: 3
    }

    Battery {
        position: Qt.vector3d(-33.16, -1.6, -21.84)
        spawnflags: 3
    }

    Battery {
        position: Qt.vector3d(-32.76, -1.6, -21.8)
        spawnflags: 3
    }

    TrackTrain {
        body: map.model_71
        targetname: "train"
        target: "train23"
        globalname: "zone3train1"
        position: Qt.vector3d(36.66, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.3
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    TrackTrain {
        body: map.model_72
        targetname: "z3train1"
        target: "c2a2dbottom1"
        globalname: "zone3train2"
        position: Qt.vector3d(29.46, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.3
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    MonsterClip {
        body: map.model_73
    }

    MultiManager {
        targetname: "mm02_flash"
        position: Qt.vector3d(-31.08, -2.48, -25.52)
        targets: [{ name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sprite02b", delay: 0 }, { name: "smtele_spawner02", delay: 0 }, { name: "smtele_light02", delay: 0 }, { name: "smtele_light02#1", delay: 1 }, { name: "smtele_spawner02#1", delay: 1 }, { name: "smtele_beams02", delay: 0 }, { name: "smtele_beams02#1", delay: 1 }, { name: "smtele_sound02a", delay: 0 }]
    }

    MultiManager {
        targetname: "mm01_flash"
        position: Qt.vector3d(-30.76, -2.48, -20.36)
        targets: [{ name: "smtele_light01", delay: 0 }, { name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_spawner01#1", delay: 1 }, { name: "smtele_beams01", delay: 0 }, { name: "smtele_beams01#1", delay: 1 }, { name: "smtele_light01#1", delay: 1 }, { name: "smtele_spawner01", delay: 0 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sound01a", delay: 0 }]
    }

    MultiManager {
        targetname: "mm03_flash"
        position: Qt.vector3d(-28.6, -2.48, -20.8)
        targets: [{ name: "smtele_beams03#1", delay: 1 }, { name: "smtele_beams03", delay: 0 }, { name: "smtele_spawner03#1", delay: 1 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_spawner03", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sound03a", delay: 0 }]
    }

    Trigger {
        body: map.model_74
    }

    Trigger {
        body: map.model_75
    }

    Light {
        targetname: "smtele_light04"
        position: Qt.vector3d(-30.32, -2.48, -24.24)
        style: 35
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite04a"
        position: Qt.vector3d(-30.32, -2.48, -24.24)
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
        position: Qt.vector3d(-30.32, -2.48, -24.24)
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
        position: Qt.vector3d(-30.32, -2.92, -24.24)
        eulerRotation: Qt.vector3d(0, -174, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 2
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound04a"
        position: Qt.vector3d(-30.32, -2.48, -24.24)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound04b"
        position: Qt.vector3d(-30.32, -2.48, -24.24)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams04"
        position: Qt.vector3d(-30.32, -2.48, -24.24)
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
        targetname: "mm04_flash"
        position: Qt.vector3d(-30.4, -2.48, -24)
        targets: [{ name: "smtele_beams04#1", delay: 1 }, { name: "smtele_beams04", delay: 0 }, { name: "smtele_spawner04#1", delay: 1 }, { name: "smtele_light04#1", delay: 1 }, { name: "smtele_light04", delay: 0 }, { name: "smtele_spawner04", delay: 0 }, { name: "smtele_sprite04b", delay: 0 }, { name: "smtele_sprite04a", delay: 0 }, { name: "smtele_sound04b", delay: 0.5 }, { name: "smtele_sound04a", delay: 0 }]
    }
}
