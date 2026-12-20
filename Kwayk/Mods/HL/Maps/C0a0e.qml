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
        value: Qt.resolvedUrl("../Assets/maps/c0a0e/maps/lightmap.png")
    }

    Assets.C0a0e_map {
        id: map
    }

    Assets.C0a0e_map_hull0 {
    }

    Assets.C0a0e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c0a0e/meshes/solid_0_hull0_mesh.mesh")
    }

    // train

    TrackTrain {
        body: map.model_1
        targetname: "train"
        target: "lower110"
        globalname: "intro_train"
        spawnflags: trainRailSpeed
        position: Qt.vector3d(26.37, -25.16, 30.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        height: 0.04
        wheels: 1.7
        sounds: 1
        volume: 4
    }

    // exit sign: the train's own lightmap

    Light {
        targetname: "trainredlight"
        position: Qt.vector3d(25.78, -24.17, 31.9)
        style: 32
        pattern: "aaaaeeee"
    }

    Light {
        targetname: "trainredlight"
        position: Qt.vector3d(25.78, -24.17, 31.85)
        style: 32
        pattern: "aaaaeeee"
    }

    Light {
        targetname: "traingreenlight"
        position: Qt.vector3d(25.78, -24.17, 31.9)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "traingreenlight"
        position: Qt.vector3d(25.78, -24.17, 31.85)
        style: 33
        spawnflags: 1
    }

    PathTrack {
        targetname: "lower103"
        target: "lower104"
        position: Qt.vector3d(-22.28, -2.58, 5.26)
        speed: 0
    }

    PathTrack {
        targetname: "lower104"
        target: "lower105"
        position: Qt.vector3d(-21.88, -2.58, 7.07)
        speed: 0
    }

    PathTrack {
        targetname: "lower105"
        target: "lower106"
        position: Qt.vector3d(-20.87, -2.58, 8.65)
        speed: 0
    }

    PathTrack {
        targetname: "lower106"
        target: "lower107"
        position: Qt.vector3d(-19.63, -2.58, 10.01)
        speed: 0
    }

    PathTrack {
        targetname: "lower107"
        target: "lower108"
        position: Qt.vector3d(-18.04, -2.58, 10.85)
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
        target: "lower109e"
        position: Qt.vector3d(1.92, -2.58, 11.25)
        speed: 0
    }

    PathTrack {
        targetname: "lower109e"
        target: "lower110"
        position: Qt.vector3d(5.98, -2.58, 11.25)
        speed: 0.25
    }

    PathTrack {
        targetname: "lower110"
        position: Qt.vector3d(6.14, -2.58, 11.25)
        speed: 0
    }

    // train door

    Train {
        body: map.model_3
        targetname: "traindoor"
        target: "traindoor1"
        position: Qt.vector3d(25.64, -24.71, 31.51)
        eulerRotation: Qt.vector3d(0, 90, 0)
        speed: 0.32
        mins: Qt.vector3d(-0.02, -0.43, -0.29)
        maxs: Qt.vector3d(0.09, 0.51, 0.28)
    }

    PathCorner {
        targetname: "traindoor1"
        target: "traindoor2"
        position: Qt.vector3d(7.15, -2.05, 11.97)
    }

    PathCorner {
        targetname: "traindoor2"
        target: "traindoor3"
        position: Qt.vector3d(7.15, -2.05, 12.03)
    }

    PathCorner {
        targetname: "traindoor3"
        message: "traindoorsoundstop"
        position: Qt.vector3d(6.57, -2.05, 12.03)
    }

    // managers

    AutoTrigger {
        position: Qt.vector3d(7.16, -2.04, 12.2)
        target: "barnwalkmm"
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "audiomm"
        position: Qt.vector3d(-23.6, -2.48, 4.56)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "audiomm"
        position: Qt.vector3d(-23.29, -2.48, 4.56)
        targets: [{ name: "wav1", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(5.7, -5.57, 9.34)
        message: "Ambience/wind1.wav"
        looped: true
        health: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "traindoorsound"
        position: Qt.vector3d(6.87, -2.03, 12.21)
        message: "doors/doormove2.wav"
        soundLength: 1.9
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "traindoorsoundstop"
        position: Qt.vector3d(6.87, -2.03, 12.38)
        message: "doors/doorstop7.wav"
        soundLength: 1.4
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "wav1"
        position: Qt.vector3d(-23.02, -2.48, 4.56)
        message: "tride/c0a0_tr_exit.wav"
        soundLength: 17.2
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "traindoording"
        position: Qt.vector3d(7.77, -2.03, 11.76)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        position: Qt.vector3d(6.95, -1.98, 20.4)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
    }

    AmbientGeneric {
        targetname: "blip1"
        position: Qt.vector3d(6.83, -1.98, 20.4)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip2"
        position: Qt.vector3d(6.83, -1.98, 20.4)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip3"
        position: Qt.vector3d(6.83, -1.98, 20.4)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip4"
        position: Qt.vector3d(6.83, -1.98, 20.4)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip5"
        position: Qt.vector3d(6.83, -1.98, 20.4)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip6"
        position: Qt.vector3d(6.83, -1.98, 20.4)
        message: "buttons/button3.wav"
        soundLength: 0.3
        health: 6
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "doorunlock1"
        position: Qt.vector3d(6.5, -2.31, 20.77)
        message: "plats/bigstop1.wav"
        soundLength: 2.2
        health: 8
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "doorunlock2"
        position: Qt.vector3d(5.31, -1.44, 20.76)
        message: "plats/bigstop1.wav"
        soundLength: 2.2
        health: 8
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "doorunlock2b"
        position: Qt.vector3d(5.31, -1.44, 20.76)
        message: "doors/doorstop6.wav"
        soundLength: 1.3
        health: 8
        preset: 14
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "doorunlock1b"
        position: Qt.vector3d(6.49, -2.31, 20.77)
        message: "doors/doorstop6.wav"
        soundLength: 1.3
        health: 8
        preset: 14
        spawnflags: 18
    }

    MultiManager {
        targetname: "barnwalkmm"
        position: Qt.vector3d(7.76, -2.04, 12.18)
        targets: [{ name: "barnwalk", delay: 2 }]
    }

    MultiManager {
        targetname: "barnspeakmm"
        position: Qt.vector3d(7.76, -2.04, 12.61)
        targets: [{ name: "barnwalk1", delay: 2 }, { name: "barnspeak", delay: 0 }]
    }

    MultiManager {
        targetname: "traindoormm"
        position: Qt.vector3d(7.76, -2.04, 12.42)
        targets: [{ name: "traindoording", delay: 0 }, { name: "trainredlight", delay: 0 }, { name: "traingreenlight", delay: 0 }, { name: "barnwalk2", delay: 0 }, { name: "traindoorsound", delay: 1 }, { name: "traindoor", delay: 1 }]
    }

    MultiManager {
        targetname: "entrymm"
        position: Qt.vector3d(5.95, -1.4, 20.76)
        targets: [{ name: "doorunlock1b", delay: 3.5 }, { name: "doorunlock2b", delay: 4 }, { name: "doorunlock2", delay: 3.5 }, { name: "doorunlock1", delay: 3 }, { name: "keyblipmm", delay: 0 }, { name: "doorbuttonlight", delay: 2 }, { name: "doors", delay: 11 }, { name: "doorbars", delay: 7 }, { name: "doorwheels", delay: 7 }]
    }

    MultiManager {
        targetname: "changetoc1a0mm"
        position: Qt.vector3d(5.89, -1.4, 25.02)
        targets: [{ name: "doors", delay: 0 }, { name: "changetoc1a0", delay: 4 }]
    }

    MultiManager {
        targetname: "keyblipmm"
        position: Qt.vector3d(7.1, -1.97, 20.36)
        targets: [{ name: "blip6", delay: 2 }, { name: "blip5", delay: 1.6 }, { name: "blip4", delay: 1.2 }, { name: "blip3", delay: 0.8 }, { name: "blip2", delay: 0.4 }, { name: "blip1", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "barnwalk"
        target: "barnspeakmm"
        position: Qt.vector3d(7.38, -2.53, 12.6)
        entity: "barney1"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "barnwalk1"
        target: "traindoormm"
        position: Qt.vector3d(7.38, -2.53, 12.22)
        entity: "barney1"
        play: "intropush"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "barnwalk2"
        position: Qt.vector3d(6.83, -2.53, 20)
        entity: "barney1"
        moveTo: 1
        radius: 5.12
        angle: 90
    }

    ScriptedSequence {
        targetname: "barnwalk3"
        target: "entrymm"
        position: Qt.vector3d(6.83, -2.53, 20.23)
        entity: "barney1"
        play: "intropush"
        moveTo: 1
        radius: 5.12
        angle: 180
    }

    ScriptedSentence {
        targetname: "barnspeak"
        position: Qt.vector3d(5.4, -2.34, 12.27)
        entity: "barney1"
        sentence: "!BA_LATE"
        duration: 6
        refire: 3
        radius: 5.12
        soundLength: 2.4
        spawnflags: 5
    }

    // gate doors

    Door {
        body: map.model_8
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
        body: map.model_9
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
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        lip: 0
        wait: -1
        movesnd: 3
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(5.1, -2.53, 20.98)
        maxs: Qt.vector3d(6.7, -1.89, 21.3)
    }

    Door {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.4
        lip: 0
        wait: -1
        movesnd: 3
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(5.1, -1.89, 20.98)
        maxs: Qt.vector3d(6.7, -1.25, 21.3)
    }

    RotatingDoor {
        body: map.model_10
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
        body: map.model_11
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

    // wheels of the far gate

    RotatingDoor {
        body: map.model_21
        position: Qt.vector3d(6.64, -2.46, 25.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    RotatingDoor {
        body: map.model_22
        position: Qt.vector3d(5.16, -1.31, 25.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    // triggers

    OnceTrigger {
        body: map.model_17
        target: "barnwalk3"
    }

    OnceTrigger {
        body: map.model_4
        target: "changetoc1a0mm"
    }

    HurtTrigger {
        body: map.model_7
        dmg: 100
        damagetype: 1
    }

    ChangeLevelTrigger {
        body: map.model_2
        targetname: "levelchangetoe"
        nextMap: "c0a0d"
        landmark: "c0a0dtoe"
    }

    InfoLandmark {
        targetname: "c0a0dtoe"
        position: Qt.vector3d(6.24, 0.77, 5.64)
    }

    ChangeLevelTrigger {
        body: map.model_5
        targetname: "changetoc1a0"
        nextMap: "c1a0"
        landmark: "c0a0toc1a0"
    }

    InfoLandmark {
        targetname: "c0a0toc1a0"
        position: Qt.vector3d(5.45, -1.58, 24.89)
    }

    Trigger {
        body: map.model_6
        targetname: "audiomm"
    }

    // walls

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_14
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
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
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    Illusionary {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Player {
        id: player
        position: Qt.vector3d(7.15, -2.01, 11.12)
        eulerRotation: Qt.vector3d(0, -177, 0)
    }
}
