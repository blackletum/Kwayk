import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Black Mesa Inbound"
    gametitle: true
    startdark: true
    sounds: 3

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c0a0/maps/lightmap.png")
    }

    Assets.C0a0_map {
        id: map
    }

    Assets.C0a0_map_hull0 {
    }

    Assets.C0a0_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c0a0/meshes/solid_0_hull0_mesh.mesh")
    }

    // start

    AutoTrigger {
        position: Qt.vector3d(-26.24, 7.04, -27.52)
        target: "start_titles"
        triggerstate: 1
        delay: 0.3
        spawnflags: 1
    }

    MultiManager {
        targetname: "start_titles"
        position: Qt.vector3d(-26.24, 7.04, -28.16)
        targets: [{ name: "title_manager", delay: 6 }, { name: "fade_in", delay: 0 }, { name: "train", delay: 3 }]
    }

    Fade {
        targetname: "fade_in"
        position: Qt.vector3d(-25.6, 7.04, -26.72)
        rendercolor: "black"
        renderamt: 255
        holdtime: 3
        duration: 2
        spawnflags: 1
    }

    AutoTrigger {
        target: "audiomm"
        position: Qt.vector3d(-26.5, 5.25, -29.86)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "audiomm"
        position: Qt.vector3d(-26.19, 5.25, -29.86)
        targets: [{ name: "wav2", delay: 14 }, { name: "wav1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "wav1"
        position: Qt.vector3d(-25.92, 5.25, -29.86)
        message: "tride/c0a0_tr_gmorn.wav"
        soundLength: 11.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "wav2"
        position: Qt.vector3d(-25.67, 5.25, -29.86)
        message: "tride/c0a0_tr_time.wav"
        soundLength: 21.1
        health: 10
        spawnflags: 49
    }

    // titles

    RelayTrigger {
        targetname: "fade_in"
        target: "fade_in_cr27"
        position: Qt.vector3d(-25.63, 7.04, -27.13)
        triggerstate: 1
        delay: 5
        spawnflags: 1
    }

    MultiManager {
        targetname: "title_manager"
        position: Qt.vector3d(-25.6, 7.04, -28.16)
        targets: [{ name: "cr8", delay: 28 }, { name: "cr7", delay: 25 }, { name: "cr6", delay: 22 }, { name: "cr5", delay: 19 }, { name: "cr4", delay: 16 }, { name: "cr3", delay: 13 }, { name: "cr2", delay: 10 }, { name: "cr1", delay: 7 }]
    }

    Message {
        targetname: "fade_in_cr27"
        position: Qt.vector3d(-25.43, 7.04, -27.13)
        message: "CR27"
        spawnflags: 1
    }

    Message {
        targetname: "cr1"
        position: Qt.vector3d(-24.96, 7.04, -27.52)
        message: "CR1"
        spawnflags: 1
    }

    Message {
        targetname: "cr3"
        position: Qt.vector3d(-24.64, 7.04, -27.52)
        message: "CR3"
        spawnflags: 1
    }

    Message {
        targetname: "cr2"
        position: Qt.vector3d(-24.8, 7.04, -27.52)
        message: "CR2"
        spawnflags: 1
    }

    Message {
        targetname: "cr4"
        position: Qt.vector3d(-24.48, 7.04, -27.52)
        message: "CR4"
        spawnflags: 1
    }

    Message {
        targetname: "cr5"
        position: Qt.vector3d(-24.32, 7.04, -27.52)
        message: "CR5"
        spawnflags: 1
    }

    Message {
        targetname: "cr6"
        position: Qt.vector3d(-24.16, 7.04, -27.52)
        message: "CR6"
        spawnflags: 1
    }

    Message {
        targetname: "cr7"
        position: Qt.vector3d(-24, 7.04, -27.52)
        message: "CR7"
        spawnflags: 1
    }

    Message {
        targetname: "cr8"
        position: Qt.vector3d(-23.84, 7.04, -27.52)
        message: "CR8"
        spawnflags: 1
    }

    PathTrack {
        targetname: "trainstop1"
        target: "trainstop1a"
        position: Qt.vector3d(-28.36, 4.49, -29.83)
    }

    PathTrack {
        targetname: "trainstop1a"
        target: "trainstop1b"
        position: Qt.vector3d(-28.36, 4.49, -27.96)
        speed: 2
    }

    PathTrack {
        targetname: "trainstop1b"
        target: "trainstop1c"
        position: Qt.vector3d(-28.36, 4.49, -26.32)
        speed: 3
    }

    PathTrack {
        targetname: "trainstop1c"
        target: "trainstop1d"
        position: Qt.vector3d(-28.36, 4.49, -23.9)
        speed: 3.5
    }

    PathTrack {
        targetname: "trainstop1d"
        target: "trainstop2"
        position: Qt.vector3d(-28.36, 4.49, -21.66)
        speed: 4
    }

    PathTrack {
        targetname: "trainstop2"
        target: "trainstop3"
        position: Qt.vector3d(-28.36, 4.49, -13.79)
    }

    PathTrack {
        targetname: "trainstop3"
        target: "trainstop4"
        position: Qt.vector3d(-28.36, 4.49, 25.33)
    }

    PathTrack {
        targetname: "trainstop4"
        target: "trainstop5"
        position: Qt.vector3d(-27.9, 4.49, 27.09)
    }

    PathTrack {
        targetname: "trainstop5"
        target: "trainstop6"
        position: Qt.vector3d(-26.99, 4.49, 28.66)
    }

    PathTrack {
        targetname: "trainstop6"
        target: "trainstop7"
        position: Qt.vector3d(-25.71, 4.49, 29.93)
        speed: 3.5
    }

    PathTrack {
        targetname: "trainstop7"
        target: "trainstop8"
        position: Qt.vector3d(-24.12, 4.49, 30.85)
    }

    PathTrack {
        targetname: "trainstop8"
        target: "trainstop8a"
        position: Qt.vector3d(-22.37, 4.49, 31.32)
        speed: 3
        message: "room2train"
    }

    PathTrack {
        targetname: "trainstop8a"
        target: "trainstop9"
        position: Qt.vector3d(-16.64, 4.49, 31.32)
        speed: 2.5
        message: "room2start"
    }

    PathTrack {
        targetname: "trainstop9"
        target: "trainstop10"
        position: Qt.vector3d(7.74, 4.49, 31.32)
        speed: 3
        message: "execute_sci"
    }

    PathTrack {
        targetname: "trainstop10"
        target: "trainstop11"
        position: Qt.vector3d(15.04, 4.49, 31.32)
    }

    PathTrack {
        targetname: "trainstop11"
        target: "trainstop12"
        position: Qt.vector3d(17.26, 4.49, 31.32)
        message: "fade_out"
    }

    PathTrack {
        targetname: "trainstop12"
        target: "trainstop13"
        position: Qt.vector3d(19.53, 4.49, 30.43)
    }

    PathTrack {
        targetname: "trainstop13"
        target: "trainstop14"
        position: Qt.vector3d(20.81, 4.49, 29.37)
    }

    PathTrack {
        targetname: "trainstop14"
        target: "trainstop15"
        position: Qt.vector3d(21.99, 4.49, 27.88)
    }

    PathTrack {
        targetname: "trainstop15"
        target: "trainstop16"
        position: Qt.vector3d(22.71, 4.49, 26.33)
    }

    PathTrack {
        targetname: "trainstop16"
        target: "trainstop17"
        position: Qt.vector3d(22.92, 4.49, 25.25)
    }

    PathTrack {
        targetname: "trainstop17"
        target: "trainstop18"
        position: Qt.vector3d(22.92, 4.49, 22.22)
        speed: 0
    }

    PathTrack {
        targetname: "trainstop18"
        target: "trainstop19"
        position: Qt.vector3d(22.92, 4.49, 19.99)
    }

    PathTrack {
        targetname: "trainstop19"
        target: "trainstop21"
        position: Qt.vector3d(22.92, 4.49, 13.93)
    }

    PathTrack {
        targetname: "trainstop21"
        target: "trainstop22"
        position: Qt.vector3d(22.92, 4.49, 9.97)
    }

    PathTrack {
        targetname: "trainstop22"
        target: "trainstop23"
        position: Qt.vector3d(22.92, 4.49, 5.99)
    }

    PathTrack {
        targetname: "trainstop23"
        target: "trainstop24"
        position: Qt.vector3d(22.45, 4.49, 4.24)
    }

    PathTrack {
        targetname: "trainstop24"
        target: "trainstop25"
        position: Qt.vector3d(21.55, 4.49, 2.67)
    }

    PathTrack {
        targetname: "trainstop25"
        target: "trainstop26"
        position: Qt.vector3d(20.27, 4.49, 1.39)
    }

    PathTrack {
        targetname: "trainstop26"
        target: "trainstop27"
        position: Qt.vector3d(18.68, 4.49, 0.48)
    }

    TrackTrain {
        id: train
        body: map.model_12
        targetname: "train"
        target: "trainstop1"
        globalname: "intro_train"
        spawnflags: trainFixedPitch | trainRailSpeed
        position: Qt.vector3d(26.37, -25.16, 30.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3.0
        height: 0.04
        wheels: 1.7
        sounds: 1
        volume: 4
    }

    // first hall

    AutoTrigger {
        position: Qt.vector3d(-37.97, 5.94, -28.44)
        target: "walker1mm"
    }

    MultiManager {
        targetname: "walker1mm"
        position: Qt.vector3d(-37.97, 6.15, -28.23)
        targets: [{ name: "ftruck_a", delay: 2 }, { name: "walk3", delay: 0 }, { name: "walk1", delay: 0 }]
    }

    Scientist {
        targetname: "walker1"
        position: Qt.vector3d(-37.04, 5.67, -27.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
        modelBody: 1
    }

    ScriptedSequence {
        targetname: "walk1"
        target: "walk2"
        position: Qt.vector3d(-37.2, 5.6, -26.64)
        entity: "walker1"
        idle: "idle1"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "walk2"
        target: "walk1"
        position: Qt.vector3d(-37.28, 5.6, -14.72)
        entity: "walker1"
        idle: "idle1"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    Scientist {
        targetname: "walker2"
        position: Qt.vector3d(-37.6, 5.67, -19.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "walk3"
        target: "walk4"
        position: Qt.vector3d(-37.52, 5.6, -19.84)
        entity: "walker2"
        idle: "idle1"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "walk4"
        target: "walk3"
        position: Qt.vector3d(-37.84, 5.6, -29.68)
        entity: "walker2"
        idle: "idle1"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    Barney {
        position: Qt.vector3d(-36.8, 5.67, -22.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Scientist {
        position: Qt.vector3d(-36.8, 5.67, -23.24)
        eulerRotation: Qt.vector3d(0, 171, 0)
        modelBody: 2
    }

    Forklift {
        targetname: "forky"
        position: Qt.vector3d(-24.88, 3.21, -31.67)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSequence {
        targetname: "ftruck_a"
        position: Qt.vector3d(-24.88, 2.85, -31.67)
        entity: "forky"
        play: "patha"
        idle: "idle2"
        moveTo: 4
        radius: 5.12
        angle: -90
    }

    Forklift {
        targetname: "forko"
        position: Qt.vector3d(-10.45, 3.21, -26.4)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    ScriptedSequence {
        targetname: "ftruck_a"
        position: Qt.vector3d(-10.45, 2.85, -26.4)
        entity: "forko"
        play: "pathb"
        idle: "idle2"
        moveTo: 4
        radius: 5.12
        angle: 90
    }

    TrackTrain {
        body: map.model_6
        targetname: "ftruck_a"
        target: "flatbedstart"
        position: Qt.vector3d(-16.17, 2.66, -22.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        height: 0.32
        wheels: 2.24
        sounds: 1
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 40
        health: 15
        mins: Qt.vector3d(-35.71, 5.68, -29.13)
        maxs: Qt.vector3d(-34.47, 8.53, -19.01)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-17.92, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-16.82, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-15.72, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-14.62, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-13.52, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-12.42, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-11.32, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-10.22, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-9.12, 5.36, -24.13)
        source: "sprites/flare1.png"
        rendercolor: "#f4f188"
        renderamt: 100
        renderfx: 14
    }

    // barney with a flashlight

    Barney {
        targetname: "flashlight"
        position: Qt.vector3d(-26.67, 4.84, 8.98)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        position: Qt.vector3d(-26.72, 4.81, 9.57)
        entity: "flashlight"
        idle: "flashlight"
        moveTo: 4
        radius: 5.12
        angle: -90
    }

    Illusionary {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 40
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

    // brush driving away below the second hall

    Door {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "room2train"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2.75
        lip: -33
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(10.23, -0.51, 23.39)
        maxs: Qt.vector3d(13.11, 0.8, 24.9)
    }

    // second hall

    MultiManager {
        targetname: "room2start"
        position: Qt.vector3d(5, -4.63, 16.32)
        targets: [{ name: "room2_runner3", delay: 0 }, { name: "room2_runner2", delay: 0 }, { name: "room2_runner", delay: 0 }]
    }

    Scientist {
        targetname: "runnerguy"
        position: Qt.vector3d(-0.24, -5, 17.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSequence {
        targetname: "room2_runner"
        position: Qt.vector3d(5.14, -2.62, 19.74)
        entity: "runnerguy"
        play: "wave"
        moveTo: 2
        radius: 5.12
        angle: 132
    }

    Scientist {
        targetname: "runnerguy2"
        position: Qt.vector3d(-11.34, -5.01, 17.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: -1
    }

    ScriptedSequence {
        targetname: "room2_runner3"
        position: Qt.vector3d(6.96, -2.62, 19.72)
        entity: "runnerguy2"
        moveTo: 2
        angle: 135
    }

    Barney {
        targetname: "runnerguy3"
        position: Qt.vector3d(-11.88, -4.49, 14.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSequence {
        targetname: "room2_runner2"
        position: Qt.vector3d(6.92, -2.62, 18.84)
        entity: "runnerguy3"
        moveTo: 2
        angle: 144
    }

    Scientist {
        targetname: "trainwalk"
        position: Qt.vector3d(-8.82, 5.31, 27.98)
        eulerRotation: Qt.vector3d(0, 87, 0)
    }

    ScriptedSequence {
        targetname: "room2start"
        target: "trainwalka"
        position: Qt.vector3d(-12.55, 5.27, 27.16)
        entity: "trainwalk"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "trainwalka"
        position: Qt.vector3d(-11.78, 5.27, 23.18)
        entity: "trainwalk"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: -4
    }

    Wall {
        body: map.model_1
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

    AutoTrigger {
        position: Qt.vector3d(4, 5.29, 21.24)
        target: "room2_walker1mm"
        triggerstate: 1
    }

    MultiManager {
        targetname: "room2_walker1mm"
        position: Qt.vector3d(4.05, 5.5, 21.25)
        targets: [{ name: "ponderstart", delay: 0 }, { name: "room2_walk1", delay: 0 }]
    }

    Scientist {
        targetname: "room2_walker1"
        position: Qt.vector3d(4.47, 5.03, 22.07)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "room2_walk1"
        target: "room2_walk2"
        position: Qt.vector3d(4.04, 5.03, 22.04)
        entity: "room2_walker1"
        moveTo: 1
        radius: 5.12
        angle: 90
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "room2_walk2"
        target: "room2_walk3"
        position: Qt.vector3d(1.28, 5.03, 22)
        entity: "room2_walker1"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 97
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "room2_walk3"
        target: "room2_walk1"
        position: Qt.vector3d(3.54, 5.03, 19.66)
        entity: "room2_walker1"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    Scientist {
        targetname: "ponderguy"
        position: Qt.vector3d(-1.18, 5.08, 21.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "ponderstart"
        target: "ponder1"
        position: Qt.vector3d(-1.6, 5.05, 19.88)
        entity: "ponderguy"
        play: "pondering"
        moveTo: 1
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "ponder1"
        target: "ponderstart"
        position: Qt.vector3d(-2.53, 5.05, 19.9)
        entity: "ponderguy"
        play: "pondering"
        moveTo: 1
        angle: 0
        spawnflags: 4
    }

    SittingScientist {
        position: Qt.vector3d(-5.12, 5.7, 21.41)
        eulerRotation: Qt.vector3d(0, 140, 0)
        modelBody: 1
    }

    SittingScientist {
        position: Qt.vector3d(5.18, 5.7, 20.23)
        eulerRotation: Qt.vector3d(0, -40, 0)
        modelBody: 1
    }

    ChangeLevelTrigger {
        body: map.model_7
        nextMap: "c0a0a"
        landmark: "c0a0toa"
    }

    InfoLandmark {
        targetname: "c0a0toa"
        position: Qt.vector3d(22.92, 6.24, 23.45)
    }

    // names with nothing behind them

    RelayTrigger {
        targetname: "execute_sci"
        position: Qt.vector3d(-17.44, 0.96, 23)
        killtarget: "train_sci"
    }

    Player {
        id: player
        position: Qt.vector3d(-28.04, 5.14, -28.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }
}
