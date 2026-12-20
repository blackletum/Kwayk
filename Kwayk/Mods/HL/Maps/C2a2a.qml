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
        value: Qt.resolvedUrl("../Assets/maps/c2a2a/maps/lightmap.png")
    }

    Assets.C2a2a_map {
        id: map
    }

    Assets.C2a2a_map_hull0 {
        id: hull
    }

    Assets.C2a2a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2a/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#0a1302"
        fogDensity: 0.0375
    }

    PathTrack {
        targetname: "z3track1a"
        target: "z3track1b"
        position: Qt.vector3d(17.16, 0, -1.2)
        altpath: "z3track2n"
        spawnflags: 4
    }

    PathTrack {
        targetname: "z3track1b"
        target: "z3track1c"
        position: Qt.vector3d(18.44, 0, -0.56)
    }

    PathTrack {
        targetname: "z3track1c"
        target: "z3track1d"
        position: Qt.vector3d(19.08, 0, 0.72)
    }

    PathTrack {
        targetname: "z3track1f"
        target: "z3track1g"
        position: Qt.vector3d(19.08, 1.08, 21.64)
    }

    PathTrack {
        targetname: "z3track1g"
        target: "z3track1h"
        position: Qt.vector3d(18.44, 1.08, 22.92)
    }

    PathTrack {
        targetname: "z3track1h"
        target: "z3trackend1"
        position: Qt.vector3d(17.16, 1.08, 23.56)
    }

    PathTrack {
        targetname: "z3track1i"
        target: "z3track1j"
        position: Qt.vector3d(-10.36, 1.08, 23.56)
    }

    PathTrack {
        targetname: "z3track1j"
        target: "z3track1k"
        position: Qt.vector3d(-11.64, 1.08, 22.92)
    }

    PathTrack {
        targetname: "z3track1k"
        target: "z3track1l"
        position: Qt.vector3d(-12.28, 1.08, 21.64)
    }

    PathTrack {
        targetname: "z3track1n"
        target: "z3track1o"
        position: Qt.vector3d(-12.28, 0, 0.72)
    }

    PathTrack {
        targetname: "z3track1o"
        target: "z3track1p"
        position: Qt.vector3d(-11.64, 0, -0.56)
    }

    PathTrack {
        targetname: "z3track1p"
        target: "z3track1"
        position: Qt.vector3d(-10.36, 0, -1.2)
    }

    PathTrack {
        targetname: "z3track2n"
        target: "z3track1a"
        position: Qt.vector3d(5.36, 0.04, -1.2)
        altpath: "z2track2a"
    }

    PathTrack {
        targetname: "z3track1"
        target: "z3track1sc1"
        position: Qt.vector3d(-5.16, 0.04, -1.2)
    }

    PathTrack {
        targetname: "z2track2d"
        target: "z2track2e"
        position: Qt.vector3d(-12.28, 1.08, 21.64)
    }

    PathTrack {
        targetname: "z3track1d"
        target: "z3track1e"
        position: Qt.vector3d(19.08, 0, 2.48)
    }

    PathTrack {
        targetname: "z3track1e"
        target: "z3track1f"
        position: Qt.vector3d(19.08, 1.08, 7.72)
    }

    PathTrack {
        targetname: "z3track1l"
        target: "z3track1m"
        position: Qt.vector3d(-12.28, 1.08, 7.72)
    }

    PathTrack {
        targetname: "z3track1m"
        target: "z3track1n"
        position: Qt.vector3d(-12.28, 0, 2.48)
        altpath: "z3track3"
    }

    PathTrack {
        targetname: "z3track1sc2"
        target: "z3track1a"
        position: Qt.vector3d(14.36, 0.04, -1.2)
        message: "z3scaf2"
    }

    PathTrack {
        targetname: "z3track1sc1"
        target: "z3track1sc2"
        position: Qt.vector3d(11.64, 0.04, -1.2)
        message: "z3scaf1"
    }

    Breakable {
        body: map.model_1
        targetname: "z3scaf1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        spawnflags: 2
        mins: Qt.vector3d(11.68, 0.08, -1.76)
        maxs: Qt.vector3d(12.16, 0.16, -0.64)
    }

    Breakable {
        body: map.model_2
        targetname: "z3scaf2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(14.36, 0.08, -1.76)
        maxs: Qt.vector3d(14.84, 0.16, -0.64)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, -0.16, -0.64)
        maxs: Qt.vector3d(12.64, 0.16, -0.16)
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, 0.16, -0.64)
        maxs: Qt.vector3d(12.64, 1.92, -0.48)
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, -0.16, -2.24)
        maxs: Qt.vector3d(12.64, 0.16, -1.76)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(11.2, 0.16, -1.92)
        maxs: Qt.vector3d(12.64, 1.92, -1.76)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, -0.16, -2.24)
        maxs: Qt.vector3d(15.32, 0.16, -1.76)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, 0.16, -1.92)
        maxs: Qt.vector3d(15.32, 1.92, -1.76)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, 0.16, -0.64)
        maxs: Qt.vector3d(15.32, 1.92, -0.48)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(13.88, -0.16, -0.64)
        maxs: Qt.vector3d(15.32, 0.16, -0.16)
    }

    Illusionary {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PathTrack {
        targetname: "start1"
        target: "start2"
        position: Qt.vector3d(3.44, -1.48, 32.04)
    }

    PathTrack {
        targetname: "z3track1k"
        target: "z3track1l"
        position: Qt.vector3d(-12.28, 1.08, 13.36)
    }

    PathTrack {
        targetname: "z2track2d"
        target: "z2track2e"
        position: Qt.vector3d(-12.28, 1.08, 13.36)
    }

    PathTrack {
        targetname: "start3"
        target: "start4"
        position: Qt.vector3d(3.44, -1.48, 10.44)
    }

    PathTrack {
        targetname: "z3track3a"
        target: "z3track3b"
        position: Qt.vector3d(-12.28, 1.08, -8.48)
    }

    PathTrack {
        targetname: "z3track3"
        target: "z3track3a"
        position: Qt.vector3d(-12.28, 0, -3.24)
    }

    PathTrack {
        targetname: "start6"
        target: "z3track2n"
        position: Qt.vector3d(4.12, 0.04, -0.56)
    }

    PathTrack {
        targetname: "start5"
        target: "start6"
        position: Qt.vector3d(3.48, 0.04, 0.72)
    }

    RotatingButton {
        body: map.model_12
        targetname: "z3track1-3switch"
        target: "z3track1-3mm"
        position: Qt.vector3d(-11.48, 0.86, 1.7)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 125
        wait: 2
        health: 1
        sounds: 24
        spawnflags: 162
        mins: Qt.vector3d(-0.12, -0.38, -0.02)
        maxs: Qt.vector3d(0.12, 0.38, 0.03)
    }

    MultiManager {
        targetname: "z3track1-3mm"
        position: Qt.vector3d(-11.32, 1.36, 1.8)
        targets: [{ name: "z3track1m", delay: 0 }]
    }

    PathTrack {
        targetname: "z3track3b"
        target: "z3track3c"
        position: Qt.vector3d(-12.28, 1.08, -11.16)
    }

    PathTrack {
        targetname: "z3track3c"
        target: "z3track3d"
        position: Qt.vector3d(-12.92, 1.08, -12.44)
    }

    PathTrack {
        targetname: "z3track3d"
        target: "z3track3e"
        position: Qt.vector3d(-14.2, 1.08, -13.08)
    }

    PathTrack {
        targetname: "z3track3e"
        target: "z3track3f"
        position: Qt.vector3d(-22.92, 1.08, -13.08)
    }

    PathTrack {
        targetname: "z3track3f"
        target: "z3track3g"
        position: Qt.vector3d(-24.2, 1.08, -12.44)
    }

    PathTrack {
        targetname: "z3track3g"
        target: "z3track3g2"
        position: Qt.vector3d(-24.84, 1.08, -11.16)
    }

    PathTrack {
        targetname: "z3track3h"
        target: "z3track3i"
        position: Qt.vector3d(-24.84, 1.08, 13.36)
    }

    PathTrack {
        targetname: "z3track3i"
        target: "z3track3j"
        position: Qt.vector3d(-24.2, 1.08, 14.64)
    }

    PathTrack {
        targetname: "z3track3j"
        target: "z3track3k"
        position: Qt.vector3d(-22.92, 1.08, 15.28)
    }

    PathTrack {
        targetname: "z3track3k"
        target: "z3track3l"
        position: Qt.vector3d(17.16, 1.08, 15.28)
    }

    PathTrack {
        targetname: "z3track3l"
        target: "z3track3m"
        position: Qt.vector3d(18.44, 1.08, 15.92)
    }

    PathTrack {
        targetname: "z3track3m"
        target: "z3track1f"
        position: Qt.vector3d(19.08, 1.08, 17.2)
        spawnflags: 4
    }

    HurtTrigger {
        body: map.model_13
        dmg: 5
        damagetype: 256
    }

    Beam {
        position: Qt.vector3d(3.76, -0.28, 30.48)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood7b"
        lightningEnd: "flood7a"
        life: 2
        strikeTime: 5
        boltWidth: 16
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 1
    }

    PathTrack {
        targetname: "flood7b"
        position: Qt.vector3d(3.16, -1.24, 31)
    }

    PathTrack {
        targetname: "flood7a"
        position: Qt.vector3d(2.47, -0.12, 30.34)
    }

    PathTrack {
        targetname: "flood8a"
        position: Qt.vector3d(3.04, 0.44, 15.24)
    }

    Beam {
        position: Qt.vector3d(4.08, -0.28, 14.16)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood8b"
        lightningEnd: "flood8a"
        life: 3
        strikeTime: 5
        boltWidth: 24
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#5078c8"
        spawnflags: 1
    }

    PathTrack {
        targetname: "flood8b"
        position: Qt.vector3d(2.68, -1.24, 15.48)
    }

    PathTrack {
        targetname: "flood9a"
        position: Qt.vector3d(4, 0.44, 15.48)
    }

    PathTrack {
        targetname: "flood9b"
        position: Qt.vector3d(4.28, -1.24, 15.08)
    }

    Beam {
        position: Qt.vector3d(4.44, -0.28, 14.14)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood9b"
        lightningEnd: "flood9a"
        life: 3
        strikeTime: 5
        boltWidth: 24
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#5078c8"
        spawnflags: 1
    }

    PathTrack {
        targetname: "flood10b"
        position: Qt.vector3d(3.84, -1.24, 9.84)
    }

    PathTrack {
        targetname: "flood10a"
        position: Qt.vector3d(4.44, 0.2, 8.64)
    }

    Beam {
        position: Qt.vector3d(3.15, -0.28, 8.76)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood10b"
        lightningEnd: "flood10a"
        life: 2
        strikeTime: 5
        boltWidth: 16
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 1
    }

    Player {
        id: player
        position: Qt.vector3d(2.16, -0.72, 25.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PathTrack {
        targetname: "z3track3g2"
        target: "z3track3g3"
        position: Qt.vector3d(-24.84, 1.08, -3.24)
    }

    PathTrack {
        targetname: "z3track3g3"
        target: "z3track3g4"
        position: Qt.vector3d(-24.84, 1.72, -0.6)
    }

    PathTrack {
        targetname: "z3track3g4"
        target: "z3track3g5"
        position: Qt.vector3d(-24.84, 1.72, 4.44)
    }

    PathTrack {
        targetname: "z3track3g5"
        target: "z3track3h"
        position: Qt.vector3d(-24.84, 1.08, 7.08)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c2a2ac2a2b2"
        position: Qt.vector3d(-8.48, 0.76, -6)
    }

    ChangeLevelTrigger {
        body: map.model_17
        nextMap: "c2a2b2"
        landmark: "c2a2ac2a2b2"
    }

    Illusionary {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingButton {
        body: map.model_19
        target: "cranemm"
        position: Qt.vector3d(-6.86, 3.04, 26.75)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 20
        speed: 22
        wait: -1
        sounds: 24
        spawnflags: 64
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.08, 0.01)
    }

    Door {
        body: map.model_20
        targetname: "crane"
        globalname: "c2a2a_crane"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.15
        lip: 1.9
        wait: 2
        movesnd: 6
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-4.26, 1.28, 25.86)
        maxs: Qt.vector3d(-3.7, 3.32, 26.26)
    }

    Illusionary {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_23
        mins: Qt.vector3d(-4.6, -0.12, 28.36)
        maxs: Qt.vector3d(-4.28, 0.92, 28.4)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_25
        mins: Qt.vector3d(-9.72, -0.12, 15.56)
        maxs: Qt.vector3d(-9.68, 0.92, 15.88)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_27
        mins: Qt.vector3d(-7.48, -1.2, -1.88)
        maxs: Qt.vector3d(-7.16, 0.16, -1.84)
    }

    EnvSound {
        position: Qt.vector3d(-4, 1.76, 28.64)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-4, 1.76, 27.68)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.76, 7.72)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.76, 6.76)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.76, -3.92)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.76, -2.96)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(19.6, 1.76, 9.36)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(3.36, -0.84, 28.44)
        message: "ambience/drips.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(3.36, -0.84, 15.88)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(3.48, -0.84, 10.72)
        radius: 0.32
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(3.36, -0.84, 26.68)
        radius: 0.32
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(3.44, 0.72, 2.6)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.68, 1.68, 15.04)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.8, 0.96, -1.56)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-25.16, 0.2, 0.96)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-26.28, 1.28, 2.08)
        message: "ambience/breather.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-24.16, 1.36, 2.08)
        message: "ambience/breather.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-22.36, 0.52, 2.08)
        message: "ambience/breather.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Houndeye {
        position: Qt.vector3d(-5, 1.4, 25.04)
        eulerRotation: Qt.vector3d(0, -49, 0)
    }

    Houndeye {
        position: Qt.vector3d(-5.72, 1.4, 24.64)
        eulerRotation: Qt.vector3d(0, 12, 0)
    }

    Headcrab {
        position: Qt.vector3d(-7.44, 1.24, 20.24)
        eulerRotation: Qt.vector3d(0, -69, 0)
        spawnflags: 3
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.56, 1.24, 19.72)
        eulerRotation: Qt.vector3d(0, -69, 0)
        spawnflags: 3
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.24, 1.24, 19.56)
        eulerRotation: Qt.vector3d(0, -69, 0)
        spawnflags: 3
    }

    Ladder {
        brush: map.model_28
        mins: Qt.vector3d(-27.52, -1.12, -0.64)
        maxs: Qt.vector3d(-27.44, 0.92, -0.32)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_31
        mins: Qt.vector3d(-3.64, -0.12, 16.08)
        maxs: Qt.vector3d(-3.32, 1.24, 16.12)
    }

    RotatingButton {
        body: map.model_32
        targetname: "z3trackendswitch"
        target: "z3trackend"
        position: Qt.vector3d(-0.78, 1.82, 24.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 125
        wait: 2
        health: 2
        sounds: 24
        spawnflags: 98
        mins: Qt.vector3d(-0.03, -0.38, -0.12)
        maxs: Qt.vector3d(0.03, 0.38, 0.12)
    }

    MultiManager {
        targetname: "z3trackend"
        position: Qt.vector3d(-0.67, 2.32, 24.52)
        targets: [{ name: "z3trackend1", delay: 0 }]
    }

    PathTrack {
        targetname: "z3trackend1"
        target: "z3track1i"
        position: Qt.vector3d(-2.08, 1.08, 23.56)
        altpath: "z3trackend2"
    }

    PathTrack {
        targetname: "z3trackend2"
        target: "z3trackend3"
        position: Qt.vector3d(-3.36, 1.08, 24.2)
    }

    PathTrack {
        targetname: "z3trackend3"
        target: "z3trackend4"
        position: Qt.vector3d(-4, 1.08, 25.48)
        spawnflags: 1
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_34
        nextMap: "c2a2"
        landmark: "c2a2c2a2a"
    }

    Spark {
        position: Qt.vector3d(13.04, 1.92, 23.56)
    }

    HurtTrigger {
        body: map.model_35
        dmg: 25
        damagetype: 256
    }

    Illusionary {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathTrack {
        targetname: "z3trackend5"
        target: "z3trackend6"
        position: Qt.vector3d(-3.36, 1.08, 33.88)
    }

    PathTrack {
        targetname: "z3trackend6"
        target: "z3trackend7"
        position: Qt.vector3d(-2.08, 1.08, 34.52)
    }

    InfoLandmark {
        targetname: "c2a2ac2a2b1"
        position: Qt.vector3d(-4, 2.56, 29.88)
    }

    ChangeLevelTrigger {
        body: map.model_37
        nextMap: "c2a2b1"
        landmark: "c2a2ac2a2b1"
    }

    EnvSound {
        position: Qt.vector3d(-8.44, 0.6, -3.8)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-7.48, 0.6, -3.8)
        radius: 0.32
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-3.08, 0.6, -1.28)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-0.72, 1.76, 23.56)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.12, 1.76, 23.56)
        message: "ambience/wind2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-1.68, 1.76, 23.56)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-6.84, 1.76, 23.56)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.48, 1.76, 23.56)
        message: "ambience/wind2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-5.88, 1.76, 23.56)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.52, 7.68)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-24.84, 1.52, 7.28)
        message: "ambience/wind2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.52, 6.72)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.52, -2.92)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-24.84, 1.52, -3.88)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(-24.84, 1.52, -3.48)
        message: "ambience/wind2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "c2a2c2a2a"
        position: Qt.vector3d(3.44, -1, 29.76)
    }

    HurtTrigger {
        body: map.model_38
        dmg: 20
        damagetype: 256
    }

    Leech {
        position: Qt.vector3d(-0.56, 0.36, 15.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-3.28, 0.36, 15.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-6, 0.36, 15.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-8.68, 0.36, 15.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-2.28, -0.76, -1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-2.08, -0.76, -0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-1.08, -0.76, -1.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-0.64, -0.76, -0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-3.44, -0.76, -0.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(1.92, -0.76, -1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(14.24, -0.36, -1.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(14.84, -0.36, -1.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(14.96, -0.36, -1.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(18.16, -0.84, 5.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(17.72, -0.84, 5.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(18.72, -0.84, 4.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-24.36, -1.64, 1.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-24.36, -1.64, 0.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-25.28, -1.64, 1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-23.84, -1.64, 3.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGruntDead {
        position: Qt.vector3d(-26.28, 1.44, -6.16)
        eulerRotation: Qt.vector3d(0, 144, 0)
        pose: 1
        modelBody: 3
    }

    Healthkit {
        position: Qt.vector3d(-26.56, 1.44, -6.8)
    }

    HealthCharger {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-7.52, 1.56, 16.64)
        maxs: Qt.vector3d(-7.2, 2.04, 16.72)
    }

    BarneyDead {
        position: Qt.vector3d(19.24, -1.64, 6.72)
        eulerRotation: Qt.vector3d(0, 148, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(18.72, -1.64, 6.64)
        eulerRotation: Qt.vector3d(0, 43, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(19.04, -1.64, 7.16)
        eulerRotation: Qt.vector3d(0, -54, 0)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(22.04, 1.24, 17.88)
        maxs: Qt.vector3d(23.84, 1.28, 18.16)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(22.03, 1.24, 16.85)
        maxs: Qt.vector3d(23.85, 1.28, 17.59)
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

    Bullsquid {
        position: Qt.vector3d(-26.6, 1.4, -3.88)
        eulerRotation: Qt.vector3d(0, -29, 0)
    }

    HumanGruntDead {
        position: Qt.vector3d(-24.68, -2.36, 2.72)
        eulerRotation: Qt.vector3d(0, 64, 0)
        pose: 1
        modelBody: 3
    }

    PythonItem {
        position: Qt.vector3d(-24.28, -2.36, 3.08)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    Pushable {
        body: map.model_44
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_45
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Bullsquid {
        position: Qt.vector3d(-5.12, 1.24, 17.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sentry {
        position: Qt.vector3d(-7.32, 2.68, 26.28)
        eulerRotation: Qt.vector3d(0, -2, 0)
        spawnflags: 35
    }

    Pushable {
        body: map.model_46
        mins: Qt.vector3d(-0.24, -0.48, -0.24)
        maxs: Qt.vector3d(0.24, 0.48, 0.24)
    }

    MultiManager {
        targetname: "cranemm"
        position: Qt.vector3d(-6.84, 2.68, 27)
        targets: [{ name: "cranesound#1", delay: 6.5 }, { name: "cranesound", delay: 1 }, { name: "crane", delay: 0 }, { name: "z3trackend3", delay: 0 }]
    }

    Battery {
        position: Qt.vector3d(14.6, 0.16, -0.4)
    }

    Battery {
        position: Qt.vector3d(-21.88, -2.36, 2.64)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    Barnacle {
        position: Qt.vector3d(-24.08, 4.56, 5.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-24.84, 4.56, 2.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-25.64, 4.56, -0.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(-25.52, 4.56, 5)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGruntDead {
        position: Qt.vector3d(-3.97, 1.24, 17.87)
        eulerRotation: Qt.vector3d(0, 31, 0)
        pose: 1
        modelBody: 3
    }

    InfoDecal {
        position: Qt.vector3d(-3.48, 1.24, 17.46)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.83, 1.24, 17.29)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.13, 1.24, 17.6)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.25, 1.24, 17.91)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.99, 1.24, 18.11)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.34, 1.24, 17.74)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.81, 1.24, 17.55)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.67, 1.24, 18.12)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.41, 1.24, 17.99)
        source: "decals/_blood6.png"
    }

    Battery {
        position: Qt.vector3d(-3.96, 1.43, 18.36)
    }

    BuckshotItem {
        position: Qt.vector3d(-4.14, 1.43, 17.34)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-3.2, 1.43, 17.96)
    }

    InfoDecal {
        position: Qt.vector3d(-5.88, 1.24, 18.83)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.19, 1.26, 19.39)
        source: "decals/_blood1.png"
    }

    HumanGruntDead {
        position: Qt.vector3d(-6.64, 1.24, 19.84)
        eulerRotation: Qt.vector3d(0, -69, 0)
    }

    Bullsquid {
        position: Qt.vector3d(-2.24, 1.24, 26.76)
        eulerRotation: Qt.vector3d(0, 37, 0)
    }

    Headcrab {
        position: Qt.vector3d(3.6, 0.96, 16.92)
        eulerRotation: Qt.vector3d(0, 61, 0)
        spawnflags: 3
    }

    Houndeye {
        position: Qt.vector3d(-7.68, 0.2, -3.8)
        eulerRotation: Qt.vector3d(0, -106, 0)
    }

    Houndeye {
        position: Qt.vector3d(-6.24, 0.2, -2.8)
        eulerRotation: Qt.vector3d(0, -168, 0)
    }

    Houndeye {
        position: Qt.vector3d(-5, 0.2, -2.4)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    OnceTrigger {
        body: map.model_47
        target: "ambience_screams1"
    }

    AmbientGeneric {
        targetname: "ambience_screams1"
        position: Qt.vector3d(3.44, -0.52, 21.6)
        message: "ambience/the_horror1.wav"
        soundLength: 7.3
        health: 2
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_48
        target: "rumble1mm"
    }

    MultiManager {
        targetname: "rumble1mm"
        position: Qt.vector3d(10.16, 1.4, -1.2)
        targets: [{ name: "rumble1sound", delay: 0 }, { name: "rumble1shake", delay: 0 }, { name: "rumble1debris", delay: 0 }]
    }

    Shake {
        targetname: "rumble1shake"
        position: Qt.vector3d(10.36, 1.76, -0.96)
        amplitude: 3
        frequency: 225
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shooter {
        targetname: "rumble1debris"
        position: Qt.vector3d(12.88, 1.76, -1.2)
        movedir: Qt.vector3d(0, -1, 0)
        count: 7
        speed: 2
        variance: 0.2
        life: 1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    AmbientGeneric {
        targetname: "rumble1sound"
        position: Qt.vector3d(10.36, 1.76, -1.44)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 4
        spawnflags: 52
    }

    MultiManager {
        targetname: "rumble2mm"
        position: Qt.vector3d(-17.68, 2.4, -13.08)
        targets: [{ name: "rumble2shake", delay: 0 }, { name: "rumble2sound", delay: 0 }, { name: "rumble2debris", delay: 0 }]
    }

    Shake {
        targetname: "rumble2shake"
        position: Qt.vector3d(-17.88, 2.8, -12.8)
        amplitude: 3
        frequency: 225
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shooter {
        targetname: "rumble2debris"
        position: Qt.vector3d(-19.4, 2.8, -13.04)
        movedir: Qt.vector3d(0, -1, 0)
        count: 7
        speed: 2
        variance: 0.2
        life: 1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Concrete_gibs {}
            }
            part: Math.floor(Math.random() * 17)
            hitSoundChance: 1 / 3
        }
    }

    AmbientGeneric {
        targetname: "rumble2sound"
        position: Qt.vector3d(-17.88, 2.8, -13.28)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 4
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_49
        target: "rumble2mm"
    }

    PathTrack {
        targetname: "start2"
        target: "start3"
        position: Qt.vector3d(3.44, -1.48, 29.04)
    }

    TrackTrain {
        body: map.model_50
        targetname: "train"
        target: "z3track1"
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

    PathTrack {
        targetname: "start4"
        target: "start5"
        position: Qt.vector3d(3.44, 0, 3.48)
    }

    Trigger {
        body: map.model_51
    }

    AmbientGeneric {
        targetname: "cranesound"
        position: Qt.vector3d(-4.68, 1.76, 26.04)
        message: "plats/railmove1.wav"
        looped: true
        health: 4
        spawnflags: 24
    }

    Water {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#0a1302"
        fogDensity: 0.0375
        mins: Qt.vector3d(-4.88, -0.12, 28.2)
        maxs: Qt.vector3d(-3.12, 0.6, 32.44)
    }

    PathTrack {
        targetname: "z3trackend4"
        target: "z3trackend5"
        position: Qt.vector3d(-4, 1.08, 32.6)
        spawnflags: 4
    }
}
