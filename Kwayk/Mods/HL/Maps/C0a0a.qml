import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Black Mesa Inbound"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c0a0a/maps/lightmap.png")
    }

    Assets.C0a0a_map {
        id: map
    }

    Assets.C0a0a_map_hull0 {
    }

    Assets.C0a0a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c0a0a/meshes/solid_0_hull0_mesh.mesh")
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-45, 180, 0)
    }

    // announcer

    AutoTrigger {
        target: "audiomm"
        position: Qt.vector3d(13.81, 2.5, 28.8)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "audiomm"
        position: Qt.vector3d(14.12, 2.5, 28.8)
        targets: [{ name: "wav1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "wav1"
        position: Qt.vector3d(14.39, 2.5, 28.8)
        message: "tride/c0a0_tr_dest.wav"
        soundLength: 38.3
        health: 10
        spawnflags: 49
    }

    // titles

    AutoTrigger {
        target: "title_manager"
        position: Qt.vector3d(0.88, 2.24, 31.12)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "title_manager"
        position: Qt.vector3d(2.03, 2.24, 30.45)
        targets: [{ name: "cr21", delay: 43 }, { name: "cr20", delay: 40 }, { name: "cr19", delay: 37 }, { name: "cr18", delay: 34 }, { name: "cr9", delay: 7 }, { name: "cr17", delay: 31 }, { name: "cr16", delay: 28 }, { name: "cr15", delay: 25 }, { name: "cr14", delay: 22 }, { name: "cr13", delay: 19 }, { name: "cr12", delay: 16 }, { name: "cr11", delay: 13 }, { name: "cr10", delay: 10 }, { name: "fade_in", delay: 0 }]
    }

    Message {
        targetname: "cr9"
        position: Qt.vector3d(2.3, 2.24, 31.13)
        message: "CR9"
        spawnflags: 1
    }

    Message {
        targetname: "cr10"
        position: Qt.vector3d(2.46, 2.24, 31.13)
        message: "CR10"
        spawnflags: 1
    }

    Message {
        targetname: "cr11"
        position: Qt.vector3d(2.62, 2.24, 31.13)
        message: "CR11"
        spawnflags: 1
    }

    Message {
        targetname: "cr12"
        position: Qt.vector3d(2.78, 2.24, 31.13)
        message: "CR12"
        spawnflags: 1
    }

    Message {
        targetname: "cr13"
        position: Qt.vector3d(2.94, 2.24, 31.13)
        message: "CR13"
        spawnflags: 1
    }

    Message {
        targetname: "cr14"
        position: Qt.vector3d(3.1, 2.24, 31.13)
        message: "CR14"
        spawnflags: 1
    }

    Message {
        targetname: "cr15"
        position: Qt.vector3d(3.26, 2.24, 31.13)
        message: "CR15"
        spawnflags: 1
    }

    Message {
        targetname: "cr16"
        position: Qt.vector3d(3.42, 2.24, 31.13)
        message: "CR16"
        spawnflags: 1
    }

    Message {
        targetname: "cr17"
        position: Qt.vector3d(3.58, 2.24, 31.13)
        message: "CR17"
        spawnflags: 1
    }

    Message {
        targetname: "cr18"
        position: Qt.vector3d(3.74, 2.24, 31.13)
        message: "CR18"
        spawnflags: 1
    }

    Message {
        targetname: "cr19"
        position: Qt.vector3d(3.9, 2.24, 31.13)
        message: "CR19"
        spawnflags: 1
    }

    Message {
        targetname: "OPENTITLE3"
        position: Qt.vector3d(1.84, 2.24, 31.6)
        message: "OPENTITLE3"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "fade_out"
        target: "OPENTITLE3"
        position: Qt.vector3d(1.68, 2, 31.44)
        delay: 2
    }

    PathTrack {
        targetname: "trainstop10"
        target: "trainstop11"
        position: Qt.vector3d(6.88, 0, 31.32)
    }

    PathTrack {
        targetname: "trainstop11"
        target: "trainstop12"
        position: Qt.vector3d(9.1, 0, 31.32)
    }

    PathTrack {
        targetname: "trainstop12"
        target: "trainstop13"
        position: Qt.vector3d(11.37, 0, 30.43)
    }

    PathTrack {
        targetname: "trainstop13"
        target: "trainstop14"
        position: Qt.vector3d(12.65, 0, 29.37)
    }

    PathTrack {
        targetname: "trainstop14"
        target: "trainstop15"
        position: Qt.vector3d(13.83, 0, 27.88)
    }

    PathTrack {
        targetname: "trainstop15"
        target: "trainstop16"
        position: Qt.vector3d(14.55, 0, 26.33)
    }

    PathTrack {
        targetname: "trainstop16"
        target: "trainstop17"
        position: Qt.vector3d(14.76, 0, 25.25)
    }

    PathTrack {
        targetname: "trainstop17"
        target: "trainstop18"
        position: Qt.vector3d(14.76, 0, 22.22)
        speed: 0
    }

    PathTrack {
        targetname: "trainstop18"
        target: "trainstop19"
        position: Qt.vector3d(14.76, 0, 19.99)
    }

    PathTrack {
        targetname: "trainstop19"
        target: "trainstop21"
        position: Qt.vector3d(14.76, 0, 13.93)
    }

    PathTrack {
        targetname: "trainstop21"
        target: "trainstop22"
        position: Qt.vector3d(14.76, 0, 9.97)
    }

    PathTrack {
        targetname: "trainstop22"
        target: "trainstop23"
        position: Qt.vector3d(14.76, 0, 5.99)
    }

    PathTrack {
        targetname: "trainstop23"
        target: "trainstop24"
        position: Qt.vector3d(14.29, 0, 4.24)
    }

    PathTrack {
        targetname: "trainstop24"
        target: "trainstop25"
        position: Qt.vector3d(13.39, 0, 2.67)
    }

    PathTrack {
        targetname: "trainstop25"
        target: "trainstop26"
        position: Qt.vector3d(12.11, 0, 1.39)
    }

    PathTrack {
        targetname: "trainstop26"
        target: "trainstop27"
        position: Qt.vector3d(10.52, 0, 0.48)
    }

    PathTrack {
        targetname: "trainstop27"
        target: "trainstop28"
        position: Qt.vector3d(8.76, 0, 0)
        speed: 0
    }

    PathTrack {
        targetname: "trainstop28"
        target: "trainstop28b"
        position: Qt.vector3d(5.92, 0, 0)
        speed: 1.5
        message: "cratestart"
    }

    PathTrack {
        targetname: "trainstop28b"
        target: "trainstop28c"
        position: Qt.vector3d(4.58, 0, 0)
        speed: 1
    }

    PathTrack {
        targetname: "trainstop28c"
        target: "trainstop28d"
        position: Qt.vector3d(3.74, 0, 0)
        speed: 0.5
    }

    PathTrack {
        targetname: "trainstop28d"
        target: "trainstop29"
        position: Qt.vector3d(2.57, 0, 0)
        speed: 1
    }

    PathTrack {
        targetname: "trainstop29"
        target: "trainstop30"
        position: Qt.vector3d(1, 0, 0)
        speed: 1
    }

    PathTrack {
        targetname: "trainstop30"
        target: "trainstop31"
        position: Qt.vector3d(-1.18, 0, 0)
        speed: 2
    }

    PathTrack {
        targetname: "trainstop31"
        target: "trainstop32"
        position: Qt.vector3d(-3.64, 0, 0.01)
        speed: 2
    }

    PathTrack {
        targetname: "trainstop32"
        target: "trainstop33"
        position: Qt.vector3d(-5.04, 0, 0)
        speed: 3
    }

    PathTrack {
        targetname: "trainstop33"
        target: "trainstop34"
        position: Qt.vector3d(-6.79, 0, -0.46)
        speed: 4
    }

    PathTrack {
        targetname: "trainstop34"
        target: "trainstop35"
        position: Qt.vector3d(-8.36, 0, -1.36)
    }

    PathTrack {
        targetname: "trainstop35"
        target: "trainstop36"
        position: Qt.vector3d(-9.64, 0, -2.65)
    }

    PathTrack {
        targetname: "trainstop36"
        target: "trainstop37"
        position: Qt.vector3d(-10.56, 0, -4.24)
    }

    PathTrack {
        targetname: "trainstop37"
        target: "trainstop38b"
        position: Qt.vector3d(-11.05, 0, -5.99)
    }

    PathTrack {
        targetname: "trainstop38b"
        target: "trainstop39b"
        position: Qt.vector3d(-11.03, 0, -14.88)
    }

    PathTrack {
        targetname: "trainstop39b"
        target: "trainstop40b"
        position: Qt.vector3d(-10.56, 0, -16.63)
    }

    PathTrack {
        targetname: "trainstop40b"
        target: "trainstop41b"
        position: Qt.vector3d(-9.65, 0, -18.22)
    }

    PathTrack {
        targetname: "trainstop41b"
        target: "trainstop42b"
        position: Qt.vector3d(-8.36, 0, -19.51)
    }

    PathTrack {
        targetname: "trainstop42b"
        target: "trainstop43b"
        position: Qt.vector3d(-6.79, 0, -20.4)
    }

    PathTrack {
        targetname: "trainstop43b"
        target: "trainstop44b"
        position: Qt.vector3d(-5.04, 0, -20.87)
        speed: 0
    }

    PathTrack {
        targetname: "trainstop44b"
        target: "trainstop39"
        position: Qt.vector3d(-3.07, 0, -20.89)
    }

    PathTrack {
        targetname: "trainstop39"
        target: "trainstop40"
        position: Qt.vector3d(-1.32, 0, -21.35)
        speed: 0
    }

    PathTrack {
        targetname: "trainstop40"
        target: "trainstop41"
        position: Qt.vector3d(0.28, 0, -22.26)
        message: "ftruck_a"
    }

    PathTrack {
        targetname: "trainstop41"
        target: "trainstop42"
        position: Qt.vector3d(1.55, 0, -23.56)
    }

    PathTrack {
        targetname: "trainstop42"
        target: "trainstop43"
        position: Qt.vector3d(2.46, 0, -25.11)
    }

    PathTrack {
        targetname: "trainstop43"
        target: "trainstop44"
        position: Qt.vector3d(2.92, 0, -25.57)
    }

    PathTrack {
        targetname: "trainstop44"
        target: "trainstop45"
        position: Qt.vector3d(4.52, 0, -26.48)
    }

    PathTrack {
        targetname: "trainstop45"
        target: "trainstop46"
        position: Qt.vector3d(6.27, 0, -26.95)
        speed: 2.5
    }

    PathTrack {
        targetname: "trainstop46"
        target: "trainstop47"
        position: Qt.vector3d(19.67, 0, -26.95)
    }

    PathTrack {
        targetname: "trainstop47"
        target: "trainstop48"
        position: Qt.vector3d(21.56, 0, -26.95)
    }

    PathTrack {
        targetname: "trainstop48"
        target: "trainstop49"
        position: Qt.vector3d(26.92, 0, -26.95)
        speed: 0
    }

    PathTrack {
        targetname: "trainstop49"
        target: "trainstop50"
        position: Qt.vector3d(30.35, 0, -26.95)
        speed: 3
    }

    PathTrack {
        targetname: "trainstop50"
        target: "trainstop51"
        position: Qt.vector3d(31.16, 0, -26.73)
    }

    PathTrack {
        targetname: "trainstop51"
        target: "trainstop52"
        position: Qt.vector3d(32.02, 0, -26.47)
    }

    PathTrack {
        targetname: "trainstop52"
        target: "trainstop53"
        position: Qt.vector3d(33.61, 0, -25.56)
        message: "fade_out"
    }

    PathTrack {
        targetname: "trainstop53"
        target: "trainstop54"
        position: Qt.vector3d(34.9, 0, -24.26)
    }

    PathTrack {
        targetname: "trainstop54"
        target: "trainstop55"
        position: Qt.vector3d(35.78, 0, -22.7)
    }

    PathTrack {
        targetname: "trainstop55"
        target: "trainstop56"
        position: Qt.vector3d(36.25, 0, -20.96)
    }

    PathTrack {
        targetname: "trainstop56"
        position: Qt.vector3d(36.27, 0, -9.18)
        speed: 0
    }
    TrackTrain {
        body: map.model_24
        targetname: "train"
        target: "trainstop27"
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

    Train {
        body: map.model_16
        targetname: "cratestart"
        target: "crate1"
        position: Qt.vector3d(-1.8, 1.93, -0.65)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.6
        mins: Qt.vector3d(-0.49, -1.7, -0.65)
        maxs: Qt.vector3d(0.47, 2.44, 0.63)
    }

    PathCorner {
        targetname: "crate1"
        target: "crate2"
        position: Qt.vector3d(-1.81, 2.34, -0.66)
    }

    PathCorner {
        targetname: "crate2"
        target: "crate3"
        position: Qt.vector3d(-1.81, 2.34, 2)
    }

    PathCorner {
        targetname: "crate3"
        position: Qt.vector3d(-1.81, 3.86, 2)
    }

    Door {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "cratestart"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.6
        lip: 3.3
        wait: -1
        movesnd: 6
        stopsnd: 6
        mins: Qt.vector3d(-2.06, 4.37, -0.95)
        maxs: Qt.vector3d(-1.54, 6, -0.31)
    }

    Door {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "door_to_c0a0b"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.75
        wait: 4
        movesnd: 6
        stopsnd: 7
        mins: Qt.vector3d(34.44, -2.4, -9.26)
        maxs: Qt.vector3d(38.08, -2, -2.24)
    }

    Pendulum {
        body: map.model_3
        position: Qt.vector3d(-1.8, 3.73, -2.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        speed: 35
        spawnflags: 65
    }

    AutoTrigger {
        position: Qt.vector3d(0.52, 5.12, 3.06)
        target: "cranemm"
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "cranemm"
        position: Qt.vector3d(0.52, 4.94, 3.06)
        targets: [{ name: "crane2", delay: 4 }, { name: "cranemm2", delay: 6 }, { name: "crane1", delay: 5 }]
    }

    MultiManager {
        targetname: "cranemm2"
        position: Qt.vector3d(0.52, 4.73, 3.06)
        targets: [{ name: "crane2", delay: 4 }, { name: "cranemm", delay: 6 }]
    }

    // welder

    Light {
        targetname: "welderlights1"
        position: Qt.vector3d(-0.82, 1.17, 3.44)
        style: 32
        pattern: "amammamaamamama"
        spawnflags: 1
    }

    Light {
        targetname: "welderlights1"
        position: Qt.vector3d(0.18, 0.16, 3.44)
        style: 32
        pattern: "amammamaamamama"
        spawnflags: 1
    }

    Light {
        targetname: "welderlights1"
        position: Qt.vector3d(-0.46, 0.15, 3.44)
        style: 32
        pattern: "amammamaamamama"
        spawnflags: 1
    }

    RotatingDoor {
        body: map.model_4
        targetname: "welder1"
        position: Qt.vector3d(0.39, 1.28, 3.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 70
        speed: 100
        wait: 4
        movesnd: 1
        stopsnd: 8
        spawnflags: 64
    }

    AutoTrigger {
        position: Qt.vector3d(-0.63, 1.11, 3.42)
        target: "welder1mm"
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "welder1mm"
        position: Qt.vector3d(-0.63, 0.77, 3.42)
        targets: [{ name: "welderlights1#1", delay: 5 }, { name: "welderlights1", delay: 0.7 }, { name: "welder1mm2", delay: 6 },
                  { name: "welderbeams1#1", delay: 4 }, { name: "welder1", delay: 0 }, { name: "welderbeams1", delay: 0.7 }]
    }

    MultiManager {
        targetname: "welder1mm2"
        position: Qt.vector3d(-0.63, 0.94, 3.42)
        targets: [{ name: "welder1mm", delay: 1 }]
    }

    InfoTarget {
        targetname: "weldstart1"
        position: Qt.vector3d(-0.73, 1.09, 3.44)
    }

    InfoTarget {
        targetname: "weldstart1b"
        position: Qt.vector3d(-0.75, 0.99, 3.44)
    }

    InfoTarget {
        targetname: "weldend1"
        position: Qt.vector3d(-0.84, 1.17, 3.44)
    }

    Beam {
        targetname: "welderbeams1"
        position: Qt.vector3d(-0.62, 0.49, 3.59)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "weldstart1"
        lightningEnd: "weldend1"
        life: 4
        strikeTime: 0
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#645bff"
        spawnflags: 2
    }

    Beam {
        targetname: "welderbeams1"
        position: Qt.vector3d(-0.62, 0.49, 3.26)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "weldstart1"
        lightningEnd: "weldend1"
        life: 4
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#ffffff"
        spawnflags: 2
    }

    Beam {
        targetname: "welderbeams1"
        position: Qt.vector3d(-0.62, 0.17, 3.26)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "weldstart1b"
        lightningEnd: "weldend1"
        life: 4
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 50
        textureScroll: 10
        framestart: 2
        framerate: 200
        renderamt: 255
        rendercolor: "#3434b8"
        spawnflags: 2
    }

    Spark {
        targetname: "welderbeams1"
        position: Qt.vector3d(-0.84, 1.17, 3.44)
        spawnflags: 32
    }

    Spark {
        targetname: "welderbeams1"
        position: Qt.vector3d(-0.84, 1.17, 3.44)
        spawnflags: 32
    }

    Spark {
        targetname: "welderbeams1"
        position: Qt.vector3d(-0.84, 1.2, 3.44)
        spawnflags: 32
    }

    Forklift {
        targetname: "forko"
        position: Qt.vector3d(21.56, -1.52, -30.26)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    ScriptedSequence {
        targetname: "ftruck_a"
        position: Qt.vector3d(21.56, -1.88, -30.26)
        entity: "forko"
        play: "pathb"
        idle: "idle2"
        moveTo: 4
        radius: 5.12
        angle: 90
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_2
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

    Wall {
        body: map.model_20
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

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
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
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_30
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    ChangeLevelTrigger {
        body: map.model_14
        nextMap: "c0a0"
        landmark: "c0a0toa"
    }

    InfoLandmark {
        targetname: "c0a0toa"
        position: Qt.vector3d(14.76, 1.75, 23.45)
    }

    InfoLandmark {
        targetname: "c0a0toa"
        position: Qt.vector3d(14.77, 1.7, 23.45)
    }

    ChangeLevelTrigger {
        body: map.model_21
        nextMap: "c0a0b"
        landmark: "c0a0tob"
    }

    InfoLandmark {
        targetname: "c0a0tob"
        position: Qt.vector3d(35.87, 1.75, -15.75)
    }

    Player {
        id: player
        position: Qt.vector3d(8.75, 0.7, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }
}
