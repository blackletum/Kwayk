import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Black Mesa Inbound"
    skyname: "2desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c0a0b/maps/lightmap.png")
    }

    Assets.C0a0b_map {
        id: map
    }

    Assets.C0a0b_map_hull0 {
    }

    Assets.C0a0b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c0a0b/meshes/solid_0_hull0_mesh.mesh")
    }

    AutoTrigger {
        target: "audiomm"
        position: Qt.vector3d(-32.91, -3.12, 26.8)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "audiomm"
        position: Qt.vector3d(-32.6, -3.12, 26.8)
        targets: [{ name: "wav2", delay: 16 }, { name: "wav1", delay: 2 }]
    }

    AmbientGeneric {
        targetname: "wav1"
        position: Qt.vector3d(-32.33, -3.12, 26.8)
        message: "tride/c0a0_tr_noeat.wav"
        soundLength: 12.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "wav2"
        position: Qt.vector3d(-32.08, -3.12, 26.8)
        message: "tride/c0a0_tr_emerg.wav"
        soundLength: 34.2
        health: 10
        spawnflags: 49
    }

    PathTrack {
        targetname: "lower1"
        target: "lower2"
        position: Qt.vector3d(-29.46, -17.44, 35.43)
        speed: 0
    }

    PathTrack {
        targetname: "upper1"
        position: Qt.vector3d(-31.38, -4.73, 35.43)
        speed: 0
        netname: "goingdown"
    }

    PathTrack {
        targetname: "lower2"
        target: "lower3"
        position: Qt.vector3d(-27.82, -17.44, 35.43)
        speed: 0
    }

    PathTrack {
        targetname: "lower3"
        target: "lower4"
        position: Qt.vector3d(-26.98, -17.44, 34.98)
        speed: 0
    }

    PathTrack {
        targetname: "lower4"
        target: "lower5"
        position: Qt.vector3d(-26.25, -17.44, 34.05)
        speed: 0
    }

    PathTrack {
        targetname: "lower5"
        target: "lower6"
        position: Qt.vector3d(-25.7, -17.44, 32.79)
        speed: 3
    }

    PathTrack {
        targetname: "lower6"
        target: "lower7"
        position: Qt.vector3d(-25.26, -17.44, 31.2)
        speed: 4
    }

    PathTrack {
        targetname: "lower7"
        target: "lower8"
        position: Qt.vector3d(-25.04, -17.44, 29.44)
        speed: 4.5
    }

    PathTrack {
        targetname: "lower8"
        target: "lower9"
        position: Qt.vector3d(-25.04, -17.44, 27.52)
        speed: 5
    }

    PathTrack {
        targetname: "lower9"
        target: "lower10"
        position: Qt.vector3d(-25.04, -17.44, 20.5)
        speed: 0
    }

    PathTrack {
        targetname: "lower10"
        target: "lower11"
        position: Qt.vector3d(-25.04, -17.44, 10.62)
        speed: 0
    }

    PathTrack {
        targetname: "lower11"
        target: "lower12"
        position: Qt.vector3d(-25.04, -17.44, 0.72)
        speed: 0
    }

    PathTrack {
        targetname: "lower12"
        target: "lower13"
        position: Qt.vector3d(-25.04, -17.44, -9.28)
        speed: 0
    }

    PathTrack {
        targetname: "trainstop55"
        target: "trainstop56"
        position: Qt.vector3d(-31.38, -4.73, 20.22)
    }

    PathTrack {
        targetname: "trainstop56"
        target: "upper1"
        position: Qt.vector3d(-31.38, -4.73, 32)
    }

    PathTrack {
        targetname: "lower28"
        target: "lower29a"
        position: Qt.vector3d(10, -17.48, -28.57)
        speed: 3
        message: "scatter"
    }

    PathTrack {
        targetname: "lower19"
        target: "lower20"
        position: Qt.vector3d(-17.3, -17.49, -27.36)
        speed: 0
    }

    PathTrack {
        targetname: "lower13"
        target: "lower14"
        position: Qt.vector3d(-25.04, -17.49, -19.2)
        speed: 4
    }

    PathTrack {
        targetname: "lower14"
        target: "lower15"
        position: Qt.vector3d(-25.04, -17.49, -22.56)
        speed: 3.3
    }

    PathTrack {
        targetname: "lower15"
        target: "lower16"
        position: Qt.vector3d(-24.58, -17.49, -24.32)
        speed: 0
    }

    PathTrack {
        targetname: "lower16"
        target: "lower17"
        position: Qt.vector3d(-23.56, -17.49, -25.8)
        speed: 0
    }

    PathTrack {
        targetname: "lower17"
        target: "lower18"
        position: Qt.vector3d(-22.17, -17.49, -26.97)
        speed: 0
    }

    PathTrack {
        targetname: "lower18"
        target: "lower19"
        position: Qt.vector3d(-20.41, -17.49, -27.36)
        speed: 0
    }

    PathTrack {
        targetname: "lower20"
        target: "lower20a"
        position: Qt.vector3d(-16.74, -17.49, -27.36)
        speed: 0
    }

    PathTrack {
        targetname: "lower20a"
        target: "lower28"
        position: Qt.vector3d(-13.98, -17.49, -27.51)
        speed: 0
        message: "helirun1"
    }

    PathTrack {
        targetname: "lower28"
        target: "lower29a"
        position: Qt.vector3d(18.56, -17.48, -28.96)
        speed: 3
        message: "scatter"
    }

    PathTrack {
        targetname: "lower33"
        target: "lower34"
        position: Qt.vector3d(26.2, -17.48, -11.92)
        speed: 1
        message: "connectionmm"
    }

    PathTrack {
        targetname: "lower34"
        target: "lower34a"
        position: Qt.vector3d(26.2, -17.48, -11.43)
        speed: 0
        message: "train"
    }

    PathTrack {
        targetname: "lower35"
        target: "lower36"
        position: Qt.vector3d(26.2, -17.48, 0.43)
        speed: 0
        message: "connection2mm"
    }

    PathTrack {
        targetname: "lower34a"
        target: "lower35"
        position: Qt.vector3d(26.2, -17.48, -11.34)
        speed: 1
    }

    PathTrack {
        targetname: "lower36"
        target: "lower37"
        position: Qt.vector3d(26.2, -17.48, 0.95)
        speed: 0
        message: "transitionmm"
        netname: "transitionmm"
    }

    PathTrack {
        targetname: "lower37"
        position: Qt.vector3d(26.2, -17.48, 1.17)
        speed: 0
    }

    PathTrack {
        targetname: "lower32"
        target: "lower33"
        position: Qt.vector3d(26.2, -17.48, -24.27)
        speed: 0
    }

    PathTrack {
        targetname: "lower31"
        target: "lower32"
        position: Qt.vector3d(25.79, -17.48, -26.08)
        speed: 0
        message: "mountain1"
    }

    PathTrack {
        targetname: "lower30"
        target: "lower31"
        position: Qt.vector3d(24.81, -17.48, -27.67)
        speed: 0
    }

    PathTrack {
        targetname: "lower29"
        target: "lower30"
        position: Qt.vector3d(23.24, -17.48, -28.68)
        speed: 1.5
    }

    PathTrack {
        targetname: "lower29a"
        target: "lower29"
        position: Qt.vector3d(22.37, -17.48, -28.91)
        speed: 2
    }

    TrackTrain {
        body: map.model_15
        targetname: "train"
        target: "lower19"
        globalname: "intro_train"
        spawnflags: trainFixedPitch | trainRailSpeed
        position: Qt.vector3d(26.37, -25.16, 30.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3.0
        startspeed: 3.0
        height: 0.04
        wheels: 1.7
        sounds: 1
        volume: 4
    }

    TrackAutoChange {
        body: map.model_5
        targetname: "goingdown"
        position: Qt.vector3d(-31.38, -4.89, 35.43)
        eulerRotation: Qt.vector3d(0, 0, 0)
        toptrack: "upper1"
        bottomtrack: "lower1"
        train: "train"
        angle: -90
        height: 12.71
        speed: 1
        mins: Qt.vector3d(-1.74, -0.08, -0.12)
        maxs: Qt.vector3d(1.74, 0.08, 0.12)
    }

    Door {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "mountain1"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        wait: 4
        movesnd: 6
        stopsnd: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(21.95, -20, -15.54)
        maxs: Qt.vector3d(26.21, -16.44, -15.39)
    }

    Door {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "mountain1"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        wait: 4
        movesnd: 6
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(26.21, -20, -15.54)
        maxs: Qt.vector3d(30.47, -16.44, -15.39)
    }

    Door {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "rails"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        wait: 10
        movesnd: 8
        stopsnd: 6
        mins: Qt.vector3d(25.89, -15.19, -4.82)
        maxs: Qt.vector3d(26.53, -15.03, -1.62)
    }

    Door {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(23.67, -17.32, -6.57)
        maxs: Qt.vector3d(23.84, -16.68, -6.41)
    }

    Door {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(28.58, -17.32, -6.57)
        maxs: Qt.vector3d(28.75, -16.68, -6.41)
    }

    Door {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(25.89, -14.63, -6.57)
        maxs: Qt.vector3d(26.53, -14.46, -6.41)
    }

    Door {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(25.89, -19.54, -6.57)
        maxs: Qt.vector3d(26.53, -19.37, -6.41)
    }

    Door {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(26.55, -17.76, -5.4)
        maxs: Qt.vector3d(28.57, -16.24, -5.28)
    }

    Door {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(23.85, -16.66, -5.4)
        maxs: Qt.vector3d(28.57, -14.64, -5.28)
    }

    Door {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(23.85, -17.76, -5.4)
        maxs: Qt.vector3d(25.87, -16.24, -5.28)
    }

    Door {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(23.85, -19.36, -5.4)
        maxs: Qt.vector3d(28.57, -17.34, -5.28)
    }

    RotatingDoor {
        body: map.model_28
        targetname: "lockdoor"
        position: Qt.vector3d(26.21, -19.66, -4.53)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 2
        stopsnd: 6
        spawnflags: 162
    }

    RotatingDoor {
        body: map.model_29
        targetname: "lockdoor"
        position: Qt.vector3d(23.48, -16.81, -4.53)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 2
        stopsnd: 6
        spawnflags: 34
    }

    RotatingDoor {
        body: map.model_30
        targetname: "lockdoor"
        position: Qt.vector3d(28.94, -16.81, -4.53)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 2
        stopsnd: 6
        spawnflags: 34
    }

    Door {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "door_to_c0a0b"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.25
        wait: -1
        movesnd: 6
        stopsnd: 7
        mins: Qt.vector3d(-33.2, -7.13, 31.92)
        maxs: Qt.vector3d(-29.56, -6.73, 38.94)
    }

    AutoTrigger {
        position: Qt.vector3d(-32.2, -5.48, 38.32)
        target: "door_to_c0a0b"
        delay: 0.2
        spawnflags: 1
    }

    MultiManager {
        targetname: "sparksmm"
        position: Qt.vector3d(25.71, -14.82, -8.04)
        targets: [{ name: "train", delay: 3.5 }, { name: "sparks#1", delay: 2 }, { name: "sparks", delay: 0 }]
    }

    MultiManager {
        targetname: "connectionmm"
        position: Qt.vector3d(25.51, -14.82, -8.04)
        targets: [{ name: "steamjet#1", delay: 1.5 }, { name: "steamjet", delay: 0.8 }, { name: "sparksmm", delay: 6.5 }, { name: "lockdoor", delay: 1 }, { name: "rails", delay: 4 }, { name: "doors", delay: 2 }, { name: "doorlights", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "steamjet"
        position: Qt.vector3d(26.21, -16.88, -5.49)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 18
    }

    MultiManager {
        targetname: "connection2mm"
        position: Qt.vector3d(25.34, -14.82, -8.04)
        targets: [{ name: "lockdoor", delay: 1.5 }, { name: "doors", delay: 0 }, { name: "doorlights", delay: 2 }]
    }

    MultiManager {
        targetname: "transitionmm"
        position: Qt.vector3d(25.36, -15.62, 1.95)
        targets: [{ name: "fade_out", delay: 0 }, { name: "transition", delay: 5 }, { name: "train", delay: 0 }]
    }

    // docking lights
    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(28.25, -17, -5.48)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(24.17, -17, -5.48)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(26.21, -19.04, -5.48)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(26.21, -14.96, -5.48)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(28.25, -17, -5.49)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(24.17, -17, -5.49)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(26.21, -14.96, -5.49)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(26.21, -19.04, -5.49)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(26.21, -17, -5.48)
        style: 32
        spawnflags: 1
    }

    Spark {
        targetname: "sparks"
        position: Qt.vector3d(26.37, -15.12, -8.02)
        spawnflags: 32
    }

    Spark {
        targetname: "sparks"
        position: Qt.vector3d(26.05, -15.12, -8.02)
        spawnflags: 32
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, 15.56)
        source: "sprites/flare1.png"
        rendercolor: "#ffff82"
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, 15.56)
        source: "sprites/glow01.png"
        rendercolor: "#ffffff"
        renderamt: 255
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, 5.64)
        source: "sprites/flare1.png"
        rendercolor: "#ffff82"
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, 5.64)
        source: "sprites/glow01.png"
        rendercolor: "#ffffff"
        renderamt: 255
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, -4.28)
        source: "sprites/flare1.png"
        rendercolor: "#ffff82"
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, -4.28)
        source: "sprites/glow01.png"
        rendercolor: "#ffffff"
        renderamt: 255
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, -14.2)
        source: "sprites/flare1.png"
        rendercolor: "#ffff82"
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, -14.2)
        source: "sprites/glow01.png"
        rendercolor: "#ffffff"
        renderamt: 255
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, 24.79)
        source: "sprites/flare1.png"
        rendercolor: "#ffff82"
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-24.56, -15.3, 24.79)
        source: "sprites/glow01.png"
        rendercolor: "#ffffff"
        renderamt: 255
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(-8.08, -22.97, -24.72)
        source: "sprites/blueflare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#6e8ceb"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(-0.88, -22.97, -24.72)
        source: "sprites/blueflare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#6e8ceb"
        renderfx: 14
    }

    // helicopter pad

    ApacheCycler {
        position: Qt.vector3d(-4.48, -21.56, -21.2)
        eulerRotation: Qt.vector3d(0, -60, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.48, -20, -21.2)
        message: "apache/ap_rotor2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.52, -20.32, -21.2)
        message: "apache/ap_rotor3.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    Barney {
        targetname: "helibarn1"
        position: Qt.vector3d(-6.32, -23.12, -20.7)
        eulerRotation: Qt.vector3d(0, 31, 0)
    }

    Scientist {
        targetname: "helisci1"
        position: Qt.vector3d(-2.82, -23.12, -19.9)
        eulerRotation: Qt.vector3d(0, 31, 0)
        modelBody: 1
    }

    ScriptedSequence {
        targetname: "helirun1"
        position: Qt.vector3d(-4.91, -23.36, -10.24)
        entity: "helibarn1"
        moveTo: 2
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "helirun1"
        target: "helirun2"
        position: Qt.vector3d(-4.02, -23.36, -16.2)
        entity: "helisci1"
        play: "wave"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 16
    }

    ScriptedSequence {
        targetname: "helirun2"
        target: "helirun3"
        position: Qt.vector3d(-4.02, -23.36, -16.2)
        entity: "helisci1"
        play: "wave"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 16
    }

    ScriptedSequence {
        targetname: "helirun3"
        position: Qt.vector3d(-3.31, -23.36, -10.08)
        entity: "helisci1"
        moveTo: 2
        radius: 5.12
        angle: 0
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 50
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 50
    }

    Illusionary {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 25
    }

    Illusionary {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 25
    }

    Illusionary {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    ChangeLevelTrigger {
        body: map.model_7
        nextMap: "c0a0a"
        landmark: "c0a0tob"
    }

    InfoLandmark {
        targetname: "c0a0tob"
        position: Qt.vector3d(-31.77, -2.98, 25.43)
    }

    ChangeLevelTrigger {
        body: map.model_23
        targetname: "transition"
        nextMap: "c0a0c"
        landmark: "c0a0btoc"
    }

    InfoLandmark {
        targetname: "c0a0btoc"
        position: Qt.vector3d(26, -15.44, 1.94)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-30, 141, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-45, 180, 0)
    }

    AutoTrigger {
        target: "title_manager"
        position: Qt.vector3d(-38.94, -5.2, 11.92)
        triggerstate: 1
        spawnflags: 1
    }

    Message {
        targetname: "OPENTITLE3"
        position: Qt.vector3d(-37.98, -5.2, 12.4)
        message: "OPENTITLE4"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "fade_out"
        target: "OPENTITLE3"
        position: Qt.vector3d(-38.14, -5.44, 12.24)
        delay: 2
    }

    Message {
        targetname: "cr10"
        position: Qt.vector3d(-37.36, -5.2, 11.93)
        message: "CR21"
        spawnflags: 1
    }

    Message {
        targetname: "cr12"
        position: Qt.vector3d(-37.04, -5.2, 11.93)
        message: "CR23"
        spawnflags: 1
    }

    Message {
        targetname: "cr11"
        position: Qt.vector3d(-37.2, -5.2, 11.93)
        message: "CR22"
        spawnflags: 1
    }

    Message {
        targetname: "cr13"
        position: Qt.vector3d(-36.88, -5.2, 11.93)
        message: "CR24"
        spawnflags: 1
    }

    Message {
        targetname: "cr14"
        position: Qt.vector3d(-36.72, -5.2, 11.93)
        message: "CR25"
        spawnflags: 1
    }

    Message {
        targetname: "cr15"
        position: Qt.vector3d(-36.56, -5.2, 11.93)
        message: "CR26"
        spawnflags: 1
    }

    MultiManager {
        targetname: "title_manager"
        position: Qt.vector3d(-37.86, -5.2, 11.24)
        targets: [{ name: "cr19", delay: 37 }, { name: "cr18", delay: 34 }, { name: "cr9", delay: 7 }, { name: "cr17", delay: 31 }, { name: "cr16", delay: 28 }, { name: "cr15", delay: 25 }, { name: "cr14", delay: 22 }, { name: "cr13", delay: 19 }, { name: "cr12", delay: 16 }, { name: "cr11", delay: 13 }, { name: "cr10", delay: 10 }, { name: "fade_in", delay: 0 }]
    }

    Message {
        targetname: "cr9"
        position: Qt.vector3d(-37.52, -5.2, 11.93)
        message: "CR20"
        spawnflags: 1
    }

    Message {
        targetname: "cr16"
        position: Qt.vector3d(-36.4, -5.2, 11.93)
        message: "CR35"
        spawnflags: 1
    }

    Message {
        targetname: "cr17"
        position: Qt.vector3d(-36.24, -5.2, 11.93)
        message: "CR36"
        spawnflags: 1
    }

    Message {
        targetname: "cr18"
        position: Qt.vector3d(-36.08, -5.2, 11.93)
        message: "CR37"
        spawnflags: 1
    }

    Message {
        targetname: "cr19"
        position: Qt.vector3d(-35.92, -5.2, 11.93)
        message: "CR38"
        spawnflags: 1
    }

    Player {
        id: player
        position: Qt.vector3d(-17.3, -16.85, -27.41)
        eulerRotation: Qt.vector3d(0, -88, 0)
    }
}
