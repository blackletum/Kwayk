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
        value: Qt.resolvedUrl("../Assets/maps/c0a0d/maps/lightmap.png")
    }

    Assets.C0a0d_map {
        id: map
    }

    Assets.C0a0d_map_hull0 {
        id: hull
    }

    Assets.C0a0d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c0a0d/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#7ba56b"
        fogDensity: 0.2875
    }

    // train and lift

    TrackTrain {
        body: map.model_10
        targetname: "train"
        target: "lower76"
        globalname: "intro_train"
        spawnflags: trainFixedPitch | trainRailSpeed
        position: Qt.vector3d(26.37, -25.16, 30.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3
        startspeed: 3
        height: 0.04
        wheels: 1.7
        sounds: 1
        volume: 4
    }

    TrackAutoChange {
        body: map.model_8
        targetname: "goingdown"
        position: Qt.vector3d(-14.79, 15.61, -27.74)
        eulerRotation: Qt.vector3d(0, 0, 0)
        toptrack: "lower88"
        bottomtrack: "lower89"
        train: "train"
        height: 15.82
        speed: 2
        mins: Qt.vector3d(-0.32, -0.08, -1.74)
        maxs: Qt.vector3d(0.32, 0.08, 1.74)
    }

    PathTrack {
        targetname: "lower76"
        target: "lower84"
        position: Qt.vector3d(-21.68, 13.24, -34.95)
        speed: 1
    }

    PathTrack {
        targetname: "lower84"
        target: "lower85a"
        position: Qt.vector3d(-19.62, 13.24, -34.95)
        speed: 1.5
    }

    PathTrack {
        targetname: "lower85a"
        target: "lower85"
        position: Qt.vector3d(-17.8, 13.24, -34.49)
        speed: 1.5
    }

    PathTrack {
        targetname: "lower85"
        target: "lower86"
        position: Qt.vector3d(-16.24, 13.24, -33.51)
        speed: 2
    }

    PathTrack {
        targetname: "lower86"
        target: "lower87"
        position: Qt.vector3d(-15.24, 13.24, -31.98)
        speed: 3
    }

    PathTrack {
        targetname: "lower87"
        target: "lower88"
        position: Qt.vector3d(-14.8, 13.24, -30.16)
        speed: 0
    }

    PathTrack {
        targetname: "lower88"
        position: Qt.vector3d(-14.8, 13.24, -27.73)
        speed: 0
        netname: "goingdown"
    }

    PathTrack {
        targetname: "lower89"
        target: "lower90"
        position: Qt.vector3d(-14.8, -2.58, -27.73)
        speed: 0
    }

    PathTrack {
        targetname: "lower90"
        target: "lower91"
        position: Qt.vector3d(-14.8, -2.58, -25.84)
        speed: 0
    }

    PathTrack {
        targetname: "lower91"
        target: "lower92"
        position: Qt.vector3d(-14.8, -2.58, -22.44)
        speed: 2
    }

    PathTrack {
        targetname: "lower92"
        target: "lower93"
        position: Qt.vector3d(-13.13, -2.58, -19.32)
        speed: 1
    }

    PathTrack {
        targetname: "lower93"
        target: "lower94"
        position: Qt.vector3d(-12.66, -2.58, -17.3)
        speed: 0
        message: "pausemm"
    }

    PathTrack {
        targetname: "lower94"
        target: "lower95"
        position: Qt.vector3d(-13.28, -2.58, -11.49)
        speed: 2
    }

    PathTrack {
        targetname: "lower95"
        target: "lower96"
        position: Qt.vector3d(-13.7, -2.58, -9.68)
        speed: 2.5
    }

    PathTrack {
        targetname: "lower96"
        target: "lower97"
        position: Qt.vector3d(-14.69, -2.58, -8.11)
        speed: 0
    }

    PathTrack {
        targetname: "lower97"
        target: "lower98"
        position: Qt.vector3d(-16.23, -2.58, -7.1)
        speed: 3
    }

    PathTrack {
        targetname: "lower98"
        target: "lower99"
        position: Qt.vector3d(-18.06, -2.58, -6.67)
        speed: 0
    }

    PathTrack {
        targetname: "lower99"
        target: "lower100"
        position: Qt.vector3d(-19.89, -2.58, -6.22)
        speed: 0
    }

    PathTrack {
        targetname: "lower100"
        target: "lower101"
        position: Qt.vector3d(-20.87, -2.58, -4.52)
        speed: 0
    }

    PathTrack {
        targetname: "lower101"
        target: "lower102"
        position: Qt.vector3d(-21.86, -2.58, -2.96)
        speed: 0
    }

    PathTrack {
        targetname: "lower102"
        target: "lower103"
        position: Qt.vector3d(-22.27, -2.58, -1.15)
        speed: 0
    }

    PathTrack {
        targetname: "lower103"
        target: "lower104"
        position: Qt.vector3d(-22.43, -2.58, 5.26)
        speed: 0
    }

    PathTrack {
        targetname: "lower104"
        target: "lower105"
        position: Qt.vector3d(-22.03, -2.58, 7.07)
        speed: 0
    }

    PathTrack {
        targetname: "lower105"
        target: "lower106"
        position: Qt.vector3d(-21.01, -2.58, 8.8)
        speed: 0
    }

    PathTrack {
        targetname: "lower106"
        target: "lower107"
        position: Qt.vector3d(-19.64, -2.58, 10.22)
        speed: 0
    }

    PathTrack {
        targetname: "lower107"
        target: "lower108"
        position: Qt.vector3d(-18.02, -2.58, 11.02)
        speed: 0
    }

    PathTrack {
        targetname: "lower108"
        target: "lower109"
        position: Qt.vector3d(-16.32, -2.58, 11.25)
        speed: 0
    }

    PathTrack {
        targetname: "lower109"
        target: "lower109a"
        position: Qt.vector3d(-0.96, -2.58, 11.25)
        speed: 2.5
    }

    PathTrack {
        targetname: "lower109a"
        target: "lower109b"
        position: Qt.vector3d(0.79, -2.58, 11.25)
        speed: 2
    }

    PathTrack {
        targetname: "lower109b"
        target: "lower109c"
        position: Qt.vector3d(2.24, -2.58, 11.25)
        speed: 1.5
    }

    PathTrack {
        targetname: "lower109c"
        target: "lower109d"
        position: Qt.vector3d(3.72, -2.58, 11.25)
        speed: 1
    }

    PathTrack {
        targetname: "lower109d"
        target: "lower109e"
        position: Qt.vector3d(4.86, -2.58, 11.25)
        speed: 0.5
    }

    PathTrack {
        targetname: "lower109e"
        target: "lower110"
        position: Qt.vector3d(5.98, -2.58, 11.25)
        speed: 0.25
        message: "cd_audio_stop"
    }

    PathTrack {
        targetname: "lower110"
        position: Qt.vector3d(6.14, -2.58, 11.25)
        speed: 0
        netname: "levelchangetoemm"
        spawnflags: 2
    }

    // managers

    MultiManager {
        targetname: "pausemm"
        position: Qt.vector3d(-12.94, -2.48, -17.32)
        targets: [{ name: "train#1", delay: 5 }, { name: "gmanlook", delay: 1 }, { name: "train", delay: 0 }]
    }

    MusicTrigger {
        body: map.model_30
        targetname: "cd_audio_stop"
        health: -1
    }

    MultiManager {
        targetname: "levelchangetoemm"
        position: Qt.vector3d(6.24, -2.13, 5.98)
        targets: [{ name: "levelchangetoe", delay: 3 }]
    }

    MultiManager {
        targetname: "drip_1b"
        position: Qt.vector3d(-20.56, 1.92, -2.4)
        targets: [{ name: "drip_1a", delay: 0 }]
    }

    MultiManager {
        targetname: "drip_1a"
        position: Qt.vector3d(-20.72, 1.92, -2.4)
        targets: [{ name: "drip_1b", delay: 14 }, { name: "drip_1#5", delay: 12 }, { name: "drip_1#4", delay: 9 }, { name: "drip_1#3", delay: 5 }, { name: "drip_1#2", delay: 2 }, { name: "drip_1#1", delay: 1 }, { name: "drip_1", delay: 0 }]
    }

    MultiManager {
        targetname: "title_manager"
        position: Qt.vector3d(-9.46, 0.56, -9.74)
        targets: [{ name: "fade_in", delay: 0 }]
    }

    AutoTrigger {
        position: Qt.vector3d(-22.39, 14.8, -32.45)
        target: "train"
        delay: 3
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "audiomm"
        position: Qt.vector3d(-21.68, 14.16, -36.56)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "audiomm"
        position: Qt.vector3d(-21.37, 14.16, -36.56)
        targets: [{ name: "wav2", delay: 42 }, { name: "wav1", delay: 3 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(5.7, -5.57, 9.34)
        message: "Ambience/wind1.wav"
        looped: true
        health: 5
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "wav1"
        position: Qt.vector3d(-21.1, 14.16, -36.56)
        message: "tride/c0a0_tr_haz.wav"
        soundLength: 36.3
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "wav2"
        position: Qt.vector3d(-20.85, 14.16, -36.56)
        message: "tride/c0a0_tr_arrive.wav"
        soundLength: 5.5
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        position: Qt.vector3d(-16.01, -3.77, -1.54)
        message: "ambience/waterfall2.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    AutoTrigger {
        position: Qt.vector3d(-20.88, 1.92, -2.4)
        target: "drip_1a"
        delay: 0
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "title_manager"
        position: Qt.vector3d(-10.12, 0.56, -9.48)
        triggerstate: 1
        spawnflags: 1
    }

    // gman

    GMan {
        targetname: "gman"
        position: Qt.vector3d(-10.3, -2.1, -17.98)
        eulerRotation: Qt.vector3d(0, 90, 0)
        movetype: "none"
    }

    GenericScientist {
        position: Qt.vector3d(-10.24, -2.1, -16.8)
        eulerRotation: Qt.vector3d(0, 80, 0)
    }

    PowerLoader {
        targetname: "lo"
        position: Qt.vector3d(-18.2, -2.24, -11.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "gmanlook"
        position: Qt.vector3d(-9.95, -2.11, -17.98)
        entity: "gman"
        play: "idlebrush"
        angle: 0
    }

    ScriptedSequence {
        targetname: "goingdown"
        position: Qt.vector3d(-13.76, -2.64, -6.8)
        entity: "lo"
        idle: "idle"
        play: "rampwalk"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    // drips

    Shooter {
        targetname: "drip_1"
        position: Qt.vector3d(-20.32, 2, -2.4)
        movedir: Qt.vector3d(0, -1, 0)
        spawnflags: 1
        count: 6
        speed: 2
        variance: 0.45
        life: 4
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 200
            rendercolor: "#0ede0e"
        }
    }

    Shooter {
        targetname: "drip_1"
        position: Qt.vector3d(-15.6, -3.12, -1.28)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1
        count: 10
        speed: 0.5
        variance: 0.85
        life: 4
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.5
            rendermode: 5
            renderamt: 200
            rendercolor: "#0ede0e"
        }
    }

    // gate doors

    Door {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorbars"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.55
        lip: 0.16
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 36
        mins: Qt.vector3d(5.1, -2.37, 20.86)
        maxs: Qt.vector3d(6.7, -2.25, 20.98)
    }

    Door {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorbars"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.55
        lip: 0.16
        wait: 4
        spawnflags: 36
        mins: Qt.vector3d(5.1, -1.53, 20.86)
        maxs: Qt.vector3d(6.7, -1.41, 20.98)
    }

    Door {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        wait: -1
        movesnd: 3
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(5.1, -2.53, 20.98)
        maxs: Qt.vector3d(6.7, -1.89, 21.3)
    }

    Door {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.4
        wait: -1
        movesnd: 3
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(5.1, -1.89, 20.98)
        maxs: Qt.vector3d(6.7, -1.25, 21.3)
    }

    RotatingDoor {
        body: map.model_14
        targetname: "doorwheels"
        position: Qt.vector3d(6.64, -2.46, 20.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    RotatingDoor {
        body: map.model_15
        targetname: "doorwheels"
        position: Qt.vector3d(5.16, -1.31, 20.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    // guard

    Barney {
        targetname: "barney1"
        position: Qt.vector3d(4.58, -2.21, 20.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    // crates

    Pushable {
        body: map.model_20
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_21
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_22
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_23
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_24
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_25
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_27
        mins: Qt.vector3d(-0.16, -0.21, -0.16)
        maxs: Qt.vector3d(0.16, 0.21, 0.16)
    }

    Pushable {
        body: map.model_28
        mins: Qt.vector3d(-0.16, -0.21, -0.16)
        maxs: Qt.vector3d(0.16, 0.21, 0.16)
    }

    Pushable {
        body: map.model_29
        mins: Qt.vector3d(-0.16, -0.21, -0.16)
        maxs: Qt.vector3d(0.16, 0.21, 0.16)
    }

    PushTrigger {
        brush: map.model_26
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.1
        spawnflags: 4
        mins: Qt.vector3d(-26.52, -6.4, -7.28)
        maxs: Qt.vector3d(-12.08, -5.2, 2.12)
    }

    // walls

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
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
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_17
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_9
        targetname: "transition2"
        nextMap: "c0a0c"
        landmark: "c0a0ctod"
    }

    InfoLandmark {
        targetname: "c0a0ctod"
        position: Qt.vector3d(-20.11, 14.86, -32.71)
    }

    ChangeLevelTrigger {
        body: map.model_11
        targetname: "levelchangetoe"
        nextMap: "c0a0e"
        landmark: "c0a0dtoe"
    }

    InfoLandmark {
        targetname: "c0a0dtoe"
        position: Qt.vector3d(6.24, 0.77, 5.64)
    }

    Player {
        id: player
        position: Qt.vector3d(-21.61, 13.97, -34.95)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }
}
