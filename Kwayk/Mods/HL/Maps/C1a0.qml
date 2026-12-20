import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Anomalous Materials"
    chaptertitle: "C0A1TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a0/maps/lightmap.png")
    }

    Assets.C1a0_map {
        id: map
    }

    Assets.C1a0_map_hull0 {
    }

    Assets.C1a0_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a0/meshes/solid_0_hull0_mesh.mesh")
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.8, -1.6, 4.24)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.64, -1.12, 8.72)
        message: "ambience/wind1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.36, -1.6, 6.32)
        message: "ambience/computalk1.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.16, -1.76, 6.4)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.96, -1.6, 6.56)
        message: "ambience/computalk2.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(-3.12, -0.32, -1.44)
        radius: 2.56
        roomtype: 1
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    SittingScientist {
        targetname: "sittingtalker1"
        position: Qt.vector3d(-5.14, -1.76, 7.62)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 256
    }

    SittingScientist {
        targetname: "sittingtalker2"
        position: Qt.vector3d(-5.14, -1.76, 5.98)
        eulerRotation: Qt.vector3d(0, 90, 0)
        modelBody: 2
        spawnflags: 256
    }

    SittingScientist {
        targetname: "sittingtalker3"
        position: Qt.vector3d(-2.86, -1.76, 3.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
        spawnflags: 256
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Scientist {
        targetname: "study"
        position: Qt.vector3d(-1.04, -2.16, 7.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        modelBody: 2
        spawnflags: 256
    }

    Barney {
        targetname: "leaningbarney"
        position: Qt.vector3d(10.83, -2.16, 1.32)
        eulerRotation: Qt.vector3d(0, 177, 0)
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_4
        target: "pond1"
    }

    ScriptedSequence {
        targetname: "lg1"
        target: "lg2"
        position: Qt.vector3d(-1.64, -2.4, 7.52)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 90
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg2"
        target: "lg3"
        position: Qt.vector3d(-0.72, -2.4, 7.52)
        entity: "study"
        play: "pondering3"
        moveTo: 1
        radius: 40.98
        angle: 270
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg3"
        target: "lg4"
        position: Qt.vector3d(-0.72, -2.4, 4.4)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 270
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg4"
        target: "lg5"
        position: Qt.vector3d(-2.4, -2.4, 3.8)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 45
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg5"
        target: "lg6"
        position: Qt.vector3d(-2.48, -2.4, 6.64)
        entity: "study"
        play: "pondering2"
        moveTo: 1
        radius: 40.98
        angle: 270
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg6"
        target: "lg7"
        position: Qt.vector3d(-5.12, -2.4, 6.51)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg7"
        target: "lg8"
        position: Qt.vector3d(-2.48, -2.4, 6.32)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 270
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg8"
        target: "lg9"
        position: Qt.vector3d(-3.12, -2.4, 4.18)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg9"
        target: "lg10"
        position: Qt.vector3d(-0.72, -2.4, 4.88)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 270
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lg10"
        target: "lg1"
        position: Qt.vector3d(-1.65, -2.4, 5.36)
        entity: "study"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 90
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_5
        target: "lg1"
    }

    OnceTrigger {
        body: map.model_6
        target: "argument"
    }

    OnceTrigger {
        body: map.model_7
        target: "write"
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

    AmbientGeneric {
        position: Qt.vector3d(2.56, -1.6, 2.56)
        message: "ambience/computalk2.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    FileCabinet {
        targetname: "headcrab_file"
        position: Qt.vector3d(4.24, -2.15, 1.92)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 384
    }

    Scientist {
        targetname: "arguments"
        position: Qt.vector3d(2.72, -2.15, 3.64)
        eulerRotation: Qt.vector3d(0, 273, 0)
        modelBody: -1
        spawnflags: 384
    }

    GMan {
        targetname: "argumentg"
        position: Qt.vector3d(3.16, -2.15, 3.6)
        eulerRotation: Qt.vector3d(0, 93, 0)
        spawnflags: 384
    }

    ScriptedSequence {
        targetname: "argument"
        target: "gno"
        position: Qt.vector3d(3.16, -2.15, 3.6)
        entity: "argumentg"
        play: "listen"
        idle: "idle01"
        moveTo: 4
        radius: 5.12
        angle: 93
        delay: 1
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "gno"
        target: "listen"
        position: Qt.vector3d(3.16, -2.15, 3.6)
        entity: "argumentg"
        play: "bigno"
        radius: 5.12
        angle: 93
        delay: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "listen"
        target: "gyes"
        position: Qt.vector3d(3.16, -2.15, 3.6)
        entity: "argumentg"
        play: "listen"
        radius: 5.12
        angle: 93
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "gyes"
        target: "gno"
        position: Qt.vector3d(3.16, -2.15, 3.6)
        entity: "argumentg"
        play: "bigyes"
        radius: 5.12
        angle: 93
        delay: 1
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "argument"
        target: "no1"
        position: Qt.vector3d(2.72, -2.15, 3.64)
        entity: "arguments"
        play: "converse1"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 273
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "no1"
        target: "con2"
        position: Qt.vector3d(2.72, -2.15, 3.64)
        entity: "arguments"
        play: "no"
        radius: 5.12
        angle: 273
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "con2"
        target: "think"
        position: Qt.vector3d(2.72, -2.15, 3.64)
        entity: "arguments"
        play: "converse2"
        radius: 5.12
        angle: 273
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "think"
        target: "no2"
        position: Qt.vector3d(2.72, -2.15, 3.64)
        entity: "arguments"
        play: "idle1"
        radius: 5.12
        angle: 273
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "no2"
        target: "no1"
        position: Qt.vector3d(2.72, -2.15, 3.64)
        entity: "arguments"
        play: "no"
        radius: 5.12
        angle: 273
        spawnflags: 4
    }

    Player {
        id: player
        position: Qt.vector3d(-3.18, -2.04, -4.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    InfoLandmark {
        targetname: "c0a0toc1a0"
        position: Qt.vector3d(-3.61, -1.45, -4.27)
    }

    ChangeLevelTrigger {
        body: map.model_12
        targetname: "changetoc1a0"
        nextMap: "c0a0e"
        landmark: "c0a0toc1a0"
    }

    MultiManager {
        targetname: "changetoc1a0mm"
        position: Qt.vector3d(-3.18, -1.27, -4.14)
        targets: [{ name: "doors", delay: 0 }, { name: "changetoc1a0", delay: 5 }]
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.14, -1.85, -1.9)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
    }

    AutoTrigger {
        position: Qt.vector3d(-3.65, -1.45, -3.92)
        target: "entrymm"
        triggerstate: 1
        spawnflags: 1
    }

    Button {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "buzzerlightsonmm"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-3.54, -2.12, 0.47)
        maxs: Qt.vector3d(-3.48, -2.08, 0.49)
    }

    Barney {
        targetname: "barneyatdesk"
        position: Qt.vector3d(-4.08, -2.22, 1.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    ScriptedSequence {
        position: Qt.vector3d(-3.23, -2.04, 0.34)
        entity: "barneyatdesk"
        idle: "sit1"
        moveTo: 4
        radius: 5.12
        angle: 0
        spawnflags: 48
    }

    ScriptedSequence {
        targetname: "enterbarney2"
        target: "enterbarney3"
        position: Qt.vector3d(-3.23, -2.04, 0.34)
        entity: "barneyatdesk"
        play: "sit2"
        radius: 5.12
        angle: 0
        spawnflags: 48
    }

    ScriptedSequence {
        targetname: "enterbarney3"
        position: Qt.vector3d(-3.23, -2.04, 0.34)
        entity: "barneyatdesk"
        play: "sit3"
        radius: 5.12
        angle: 0
        spawnflags: 48
    }

    MultiManager {
        targetname: "buzzerlightsonmm"
        position: Qt.vector3d(-3.56, -2.18, 0.37)
        targets: [{ name: "entry_light_toggle2", delay: 4.5 }, { name: "entry_light_toggle", delay: 0 }, { name: "buzzerbarneyspeak2", delay: 3 }, { name: "buzzerlightsoffmm", delay: 4.5 }, { name: "introroomleanersci1", delay: 0 }, { name: "buzzerscispeak", delay: 0 }, { name: "buzzerbarneyspeak", delay: 0.5 }, { name: "white", delay: 0 }, { name: "red", delay: 0 }]
    }

    RotatingDoor {
        body: map.model_17
        targetname: "introchair"
        position: Qt.vector3d(-3.23, -2.2, 0.74)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 65
        wait: -1
        spawnflags: 58
    }

    Button {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "introroomgizmomm"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-0.56, -2.06, -2.08)
        maxs: Qt.vector3d(-0.48, -1.93, -2)
    }

    MultiManager {
        targetname: "introroomgizmomm"
        position: Qt.vector3d(-0.4, -1.54, -2.16)
        targets: [{ name: "gizmoscilean1", delay: 3 }, { name: "introroomgizmokeys", delay: 0 }, { name: "introroomgizmoblip", delay: 0 }, { name: "introroomgizmoscreen", delay: 0 }]
    }

    Door {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "introroomgizmoscreen"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.2
        wait: 4
        movesnd: 4
        spawnflags: 32
        mins: Qt.vector3d(-0.47, -2.08, -2.2)
        maxs: Qt.vector3d(-0.36, -1.92, -2.09)
    }

    AmbientGeneric {
        targetname: "introroomgizmoblip"
        position: Qt.vector3d(-0.54, -1.77, -2.02)
        message: "buttons/blip2.wav"
        soundLength: 0.3
        health: 5
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "introroomgizmoblip"
        position: Qt.vector3d(-0.54, -1.6, -2.02)
        message: "ambience/signalgear2.wav"
        looped: true
        health: 1
        fadein: 80
        fadeout: 80
        spawnflags: 18
    }

    RotatingDoor {
        body: map.model_20
        targetname: "introroomgizmokeys"
        position: Qt.vector3d(-0.47, -1.92, -2.09)
        eulerRotation: Qt.vector3d(0, 315, 0)
        distance: 185
        speed: 250
        wait: 4
        spawnflags: 170
    }

    Scientist {
        targetname: "introroomgizmosci"
        position: Qt.vector3d(-5, -2.23, 2.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    MultiManager {
        targetname: "introroomgizmoscimm"
        position: Qt.vector3d(-1.17, -1.42, 1.83)
        targets: [{ name: "gizmoscilean2", delay: 0.5 }, { name: "speak", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "gizmoscilean1"
        target: "introroomgizmoscimm"
        position: Qt.vector3d(-0.96, -2.4, 0.08)
        entity: "introroomgizmosci"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "gizmoscilean3a"
        target: "gizmoscilean4"
        position: Qt.vector3d(-0.69, -2.4, -1.87)
        entity: "introroomgizmosci"
        play: "push_button"
        moveTo: 1
        angle: 315
    }

    ScriptedSequence {
        targetname: "gizmoscilean4"
        position: Qt.vector3d(-2.4, -2.4, 0.08)
        entity: "introroomgizmosci"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 90
    }

    ScriptedSentence {
        targetname: "speak"
        position: Qt.vector3d(-0.97, -2.39, -1.52)
        entity: "introroomgizmosci"
        sentence: "!SC_GETAWAY"
        listener: "player"
        duration: 3
        refire: 3
        radius: 0.5
        soundLength: 3.7
        spawnflags: 5
    }

    ScriptedSequence {
        targetname: "gizmoscilean2"
        target: "gizmoscilean3"
        position: Qt.vector3d(-0.6, -2.4, -1.41)
        entity: "introroomgizmosci"
        moveTo: 2
        radius: 5.12
        angle: 0
    }

    Scientist {
        targetname: "introwalkerguy1"
        position: Qt.vector3d(-1.84, -2.23, -1.48)
        eulerRotation: Qt.vector3d(0, 168, 0)
        modelBody: 2
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "introwalkerguy2start"
        position: Qt.vector3d(-4.12, -2.4, 1.18)
        entity: "introwalkerguy2"
        moveTo: 1
        angle: 267
    }

    Scientist {
        targetname: "introwalkerguy2"
        position: Qt.vector3d(-6.44, -2.23, 10.6)
        eulerRotation: Qt.vector3d(0, 95, 0)
        modelBody: 3
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_21
        target: "introwalkerguy2start"
    }

    ScriptedSequence {
        targetname: "gizmoscilean3"
        target: "introroomgizmomm2"
        position: Qt.vector3d(-0.69, -2.4, -1.87)
        entity: "introroomgizmosci"
        moveTo: 1
        angle: 315
    }

    MultiManager {
        targetname: "introroomgizmomm2"
        position: Qt.vector3d(-0.4, -1.31, -2.16)
        targets: [{ name: "gizmoscilean3a", delay: 0 }, { name: "introroomgizmokeys", delay: 1.2 }, { name: "introroomgizmoblip", delay: 1.2 }, { name: "introroomgizmoscreen", delay: 1.2 }]
    }

    ScriptedSequence {
        target: "barneyguardspeak"
        position: Qt.vector3d(11.07, -2.16, 0.08)
        entity: "leaningbarney"
        idle: "standing_idle"
        moveTo: 4
        radius: 5.12
        angle: 180
    }

    MultipleTrigger {
        body: map.model_22
        target: "barneyguardspeak"
        wait: 20
    }

    ScriptedSentence {
        targetname: "barneyguardspeak"
        position: Qt.vector3d(9.86, -1.78, 0.82)
        entity: "leaningbarney"
        sentence: "!BA_headdown"
        listener: "player"
        duration: 3
        refire: 3
        radius: 0.5
        soundLength: 3.4
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "introroomleanersci1"
        target: "introroomleanersci2"
        position: Qt.vector3d(-2.69, -2.4, 0.65)
        entity: "introroomleaner"
        play: "handrail"
        idle: "deskidle"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    Scientist {
        targetname: "introroomleaner"
        position: Qt.vector3d(-2.4, -2.23, 1.66)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_23
        target: "sittingtalker1sentence"
    }

    ScriptedSentence {
        targetname: "sittingtalker1sentence"
        position: Qt.vector3d(-5.16, -1.65, 8.14)
        entity: "sittingtalker1"
        sentence: "!SC_gmorn"
        listener: "player"
        duration: 5
        refire: 3
        radius: 0.5
        soundLength: 1.8
        spawnflags: 5
    }

    OnceTrigger {
        body: map.model_24
        target: "sittingtalker2sentence"
    }

    ScriptedSentence {
        targetname: "sittingtalker2sentence"
        position: Qt.vector3d(-5.11, -1.65, 5.4)
        entity: "sittingtalker2"
        sentence: "!SC_bigday"
        listener: "player"
        duration: 5
        refire: 3
        radius: 0.5
        soundLength: 1.4
        spawnflags: 5
    }

    OnceTrigger {
        body: map.model_25
        target: "sittingtalker3sentence"
    }

    ScriptedSentence {
        targetname: "sittingtalker3sentence"
        position: Qt.vector3d(-3.53, -1.65, 3.78)
        entity: "sittingtalker3"
        sentence: "!SC_sample"
        listener: "player"
        duration: 5
        refire: 3
        radius: 0.5
        soundLength: 2.6
        spawnflags: 5
    }

    ScriptedSequence {
        targetname: "gizmoscistart"
        position: Qt.vector3d(-0.96, -2.4, 0.51)
        entity: "introroomgizmosci"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    OnceTrigger {
        body: map.model_26
        target: "enterbarneyspeak"
    }

    ScriptedSentence {
        targetname: "enterbarneyspeak"
        position: Qt.vector3d(-3.2, -2.11, 1.09)
        entity: "barneyatdesk"
        sentence: "!BA_DESK"
        duration: 17
        refire: 3
        radius: 0.5
        soundLength: 16.9
        spawnflags: 5
    }

    MultiManager {
        targetname: "buzzerlightsoffmm"
        position: Qt.vector3d(-3.9, -2.34, 0.68)
        targets: [{ name: "white", delay: 0 }, { name: "red", delay: 0 }]
    }

    ScriptedSentence {
        targetname: "buzzerscispeak"
        position: Qt.vector3d(-2.79, -2.39, 1.5)
        entity: "introroomleaner"
        sentence: "!SC_PLFEAR0"
        duration: 3
        refire: 3
        radius: 0.5
        soundLength: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "introroomleanersci2"
        target: "introroomleanersci3"
        position: Qt.vector3d(-2.68, -2.4, 2.04)
        entity: "introroomleaner"
        moveTo: 2
        radius: 5.12
        angle: 270
    }

    ScriptedSequence {
        targetname: "introroomleanersci3"
        position: Qt.vector3d(-4.34, -2.4, 2.2)
        entity: "introroomleaner"
        play: "idle1"
        moveTo: 2
        radius: 5.12
        angle: 34
    }

    ScriptedSentence {
        targetname: "buzzerbarneyspeak"
        position: Qt.vector3d(-3.64, -2.39, 1.34)
        entity: "barneyatdesk"
        sentence: "!BA_SCARED0"
        duration: 10
        refire: 3
        radius: 0.5
        soundLength: 1.2
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "buzzerbarneyspeak2"
        position: Qt.vector3d(-3.64, -2.39, 0.99)
        entity: "barneyatdesk"
        sentence: "!BA_button"
        duration: 10
        refire: 3
        radius: 0.5
        soundLength: 2.9
        spawnflags: 4
    }

    HealthCharger {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-6.08, -1.92, 4.2)
        maxs: Qt.vector3d(-6, -1.44, 4.52)
    }

    HealthCharger {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(9.76, -1.75, 3.2)
        maxs: Qt.vector3d(10.08, -1.27, 3.28)
    }

    InfoLandmark {
        targetname: "c1a0toc1a0d"
        position: Qt.vector3d(-3.18, -1.96, 13.67)
    }

    ChangeLevelTrigger {
        body: map.model_29
        nextMap: "c1a0d"
        landmark: "c1a0toc1a0d"
    }

    ScriptedSequence {
        targetname: "introwalkerguy1mm"
        position: Qt.vector3d(-1.56, -2.4, 10.31)
        entity: "introwalkerguy1"
        moveTo: 1
        angle: 214
    }

    ScriptedSequence {
        targetname: "introwalkerguy1mm"
        position: Qt.vector3d(-0.86, -2.4, 10.3)
        entity: "introwalkerguy1b"
        moveTo: 1
        angle: 108
    }

    Scientist {
        targetname: "introwalkerguy1b"
        position: Qt.vector3d(5.28, -2.15, 6.08)
        eulerRotation: Qt.vector3d(0, 168, 0)
        modelBody: 3
        spawnflags: 256
    }

    Render {
        targetname: "entry_light_toggle"
        target: "entry_light"
        position: Qt.vector3d(-3.98, -1.56, -0.12)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "entry_light_toggle2"
        target: "entry_light"
        position: Qt.vector3d(-3.96, -1.56, -0.5)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "entrymm"
        position: Qt.vector3d(-3.12, -1.27, -2.74)
        targets: [{ name: "entry_light", delay: 1 }, { name: "gizmoscistart", delay: 10 }, { name: "introwalkerguy1mm", delay: 10 }, { name: "doorunlock1b", delay: 0.5 }, { name: "doorunlock2b", delay: 1 }, { name: "doorunlock2", delay: 0.5 }, { name: "doorunlock1", delay: 0 }, { name: "doorbuttonlight", delay: 0 }, { name: "doors", delay: 9 }, { name: "doorbars", delay: 5 }, { name: "doorwheels", delay: 5 }]
    }

    AmbientGeneric {
        targetname: "doorunlock2"
        position: Qt.vector3d(-3.76, -1.31, -2.74)
        message: "doors/doorstop2.wav"
        soundLength: 1.5
        health: 8
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "doorunlock2b"
        position: Qt.vector3d(-3.76, -1.31, -2.74)
        message: "doors/doorstop6.wav"
        soundLength: 1.3
        health: 8
        preset: 14
        spawnflags: 18
    }

    Door {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        wait: -1
        movesnd: 3
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(-3.96, -2.4, -3.28)
        maxs: Qt.vector3d(-2.36, -1.76, -2.96)
    }

    Door {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorbars"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.55
        lip: 0.16
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 36
        mins: Qt.vector3d(-3.96, -2.24, -2.96)
        maxs: Qt.vector3d(-2.36, -2.12, -2.84)
    }

    AmbientGeneric {
        targetname: "doorunlock1b"
        position: Qt.vector3d(-2.57, -2.18, -2.75)
        message: "doors/doorstop6.wav"
        soundLength: 1.3
        health: 8
        preset: 14
        spawnflags: 18
    }

    Door {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.4
        wait: -1
        movesnd: 3
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(-3.96, -1.76, -3.28)
        maxs: Qt.vector3d(-2.36, -1.12, -2.96)
    }

    Door {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorbars"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.55
        lip: 0.16
        wait: 4
        spawnflags: 36
        mins: Qt.vector3d(-3.96, -1.4, -2.96)
        maxs: Qt.vector3d(-2.36, -1.28, -2.84)
    }

    Door {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorbars"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.55
        lip: 0.16
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 36
        mins: Qt.vector3d(-3.96, -2.24, -3.4)
        maxs: Qt.vector3d(-2.36, -2.12, -3.28)
    }

    Door {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorbars"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.55
        lip: 0.16
        wait: 4
        spawnflags: 36
        mins: Qt.vector3d(-3.96, -1.4, -3.4)
        maxs: Qt.vector3d(-2.36, -1.28, -3.28)
    }

    RotatingDoor {
        body: map.model_36
        targetname: "doorwheels"
        position: Qt.vector3d(-2.42, -2.34, -3.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    RotatingDoor {
        body: map.model_37
        targetname: "doorwheels"
        position: Qt.vector3d(-3.89, -1.17, -3.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    RotatingDoor {
        body: map.model_38
        targetname: "doorwheels"
        position: Qt.vector3d(-3.89, -1.17, -2.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    RotatingDoor {
        body: map.model_39
        targetname: "doorwheels"
        position: Qt.vector3d(-2.42, -2.34, -2.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 148
        speed: 55
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 96
    }

    Door {
        body: map.model_40
        globalname: "c1a0_lab_door_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 4
        stopsnd: 5
        mins: Qt.vector3d(-3.52, -2.4, 9.32)
        maxs: Qt.vector3d(-2.88, -1.28, 9.4)
    }

    Door {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 4
        stopsnd: 5
        mins: Qt.vector3d(7.76, -2.16, 7.72)
        maxs: Qt.vector3d(8.4, -1.04, 7.8)
    }

    Door {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "nevergonnaopen"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 4
        stopsnd: 5
        lockedSound: 10
        mins: Qt.vector3d(4.48, -2.16, 4.52)
        maxs: Qt.vector3d(5.12, -1.04, 4.6)
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 96
        health: 1
        spawnflags: 256
        mins: Qt.vector3d(4.48, -1.76, 7.72)
        maxs: Qt.vector3d(5.28, -0.88, 7.8)
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 96
        health: 1
        spawnflags: 256
        mins: Qt.vector3d(6.08, -1.76, 7.72)
        maxs: Qt.vector3d(6.88, -0.88, 7.8)
    }

    Breakable {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 96
        health: 1
        spawnflags: 256
        mins: Qt.vector3d(2.24, -1.76, 4.52)
        maxs: Qt.vector3d(3, -0.88, 4.6)
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 96
        health: 1
        spawnflags: 256
        mins: Qt.vector3d(3.08, -1.76, 4.52)
        maxs: Qt.vector3d(3.84, -0.88, 4.6)
    }

    EnvSound {
        position: Qt.vector3d(-5.26, -0.32, -2.08)
        radius: 1.28
        roomtype: 1
    }

    Sprite {
        targetname: "red"
        position: Qt.vector3d(-5.24, -0.32, -2.16)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff0000"
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-5.24, -0.32, -2.16)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-5.24, -0.32, -2.1)
        style: 32
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "red"
        position: Qt.vector3d(-5.24, -0.62, -1.83)
        message: "ambience/warn1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSentence {
        targetname: "argue_1"
        position: Qt.vector3d(2.78, -1.72, 2.83)
        entity: "arguments"
        sentence: "!SC_1MUMBLE"
        listener: "argumentg"
        duration: 3
        refire: 3
        radius: 5.12
        volume: 4
        soundLength: 6.5
    }

    ScriptedSentence {
        targetname: "argue_2"
        position: Qt.vector3d(2.77, -1.72, 2.22)
        entity: "argumentg"
        sentence: "!GM_1MUMBLE"
        listener: "arguments"
        duration: 3
        refire: 3
        radius: 5.12
        volume: 4
        soundLength: 2.6
        spawnflags: 12
    }

    AutoTrigger {
        position: Qt.vector3d(2.58, -1.11, 1.87)
        target: "argument_mm"
        triggerstate: 1
        delay: 2
        spawnflags: 1
    }

    MultiManager {
        targetname: "argument_mm"
        position: Qt.vector3d(2.89, -1.33, 1.85)
        targets: [{ name: "argument_loop", delay: 26 }, { name: "argue_4", delay: 22 }, { name: "argue_1#2", delay: 17 }, { name: "argue_3", delay: 14 }, { name: "argue_1#1", delay: 8 }, { name: "argue_2", delay: 6 }, { name: "argue_1", delay: 0 }]
    }

    ScriptedSentence {
        targetname: "argue_3"
        position: Qt.vector3d(3.15, -1.72, 2.22)
        entity: "argumentg"
        sentence: "!GM_5MUMBLE"
        listener: "arguments"
        duration: 3
        refire: 3
        radius: 5.12
        volume: 5
        soundLength: 2.8
    }

    ScriptedSentence {
        targetname: "argue_4"
        position: Qt.vector3d(3.55, -1.72, 2.22)
        entity: "argumentg"
        sentence: "!GM_4MUMBLE"
        listener: "arguments"
        duration: 3
        refire: 3
        radius: 5.12
        volume: 4
        soundLength: 3.6
    }

    MultiManager {
        targetname: "argument_loop"
        position: Qt.vector3d(3.09, -1.52, 1.85)
        targets: [{ name: "argument_mm", delay: 0 }]
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "office1"
        position: Qt.vector3d(5.45, -0.51, 9.01)
        style: 33
    }

    Light {
        targetname: "office1"
        position: Qt.vector3d(7.45, -0.51, 9.01)
        style: 33
    }

    Light {
        targetname: "office1"
        position: Qt.vector3d(7.45, -0.51, 10.59)
        style: 33
    }

    Light {
        targetname: "office1"
        position: Qt.vector3d(5.46, -0.51, 10.57)
        style: 33
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "office1mm"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.2
        lip: 0
        wait: 4
        sounds: 14
        spawnflags: 1
        mins: Qt.vector3d(8.94, -1.75, 8.5)
        maxs: Qt.vector3d(8.96, -1.65, 8.56)
    }

    Pushable {
        body: map.model_64
        mins: Qt.vector3d(-0.22, -0.27, -0.22)
        maxs: Qt.vector3d(0.22, 0.27, 0.22)
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "office1"
        position: Qt.vector3d(7.44, -1.2, 9.76)
        style: 33
    }

    Light {
        targetname: "office1"
        position: Qt.vector3d(4.96, -1.2, 9.76)
        style: 33
    }

    SittingScientist {
        position: Qt.vector3d(4.51, -1.73, 10.54)
        eulerRotation: Qt.vector3d(0, 140, 0)
        modelBody: 1
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "write"
        target: "lookatboard"
        position: Qt.vector3d(6.36, -2.16, 11.12)
        entity: "mad"
        play: "writeboard"
        moveTo: 1
        radius: 5.12
        angle: 180
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "write"
        target: "no"
        position: Qt.vector3d(5.92, -2.16, 10.96)
        entity: "bucky"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 220
        delay: 8
    }

    ScriptedSequence {
        targetname: "no"
        target: "away"
        position: Qt.vector3d(5.92, -2.16, 10.96)
        entity: "bucky"
        play: "no"
        moveTo: 1
        radius: 5.12
        angle: 246
        delay: 4
    }

    ScriptedSequence {
        targetname: "lookatboard"
        target: "yes1"
        position: Qt.vector3d(6.36, -2.16, 11.12)
        entity: "mad"
        play: "pondering2"
        moveTo: 1
        radius: 5.12
        angle: 182
    }

    ScriptedSequence {
        targetname: "yes1"
        target: "scribble"
        position: Qt.vector3d(6.36, -2.16, 11.12)
        entity: "mad"
        play: "yes"
        moveTo: 1
        radius: 5.12
        angle: 83
    }

    ScriptedSequence {
        targetname: "scribble"
        target: "lagain"
        position: Qt.vector3d(6.36, -2.16, 11.12)
        entity: "mad"
        play: "writeboard"
        moveTo: 1
        radius: 5.12
        angle: 182
        delay: 1
        spawnflags: 4
    }

    Scientist {
        targetname: "bucky"
        position: Qt.vector3d(5.36, -2.16, 10.08)
        eulerRotation: Qt.vector3d(0, 201, 0)
        modelBody: 2
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "stare"
        target: "filecab"
        position: Qt.vector3d(4.56, -2.16, 10)
        entity: "bucky"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 134
        delay: 1
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "away"
        target: "stare"
        position: Qt.vector3d(5.68, -2.16, 9.06)
        entity: "bucky"
        play: "pondering3"
        moveTo: 1
        radius: 5.12
        angle: 191
        delay: 2
        spawnflags: 4
    }

    Scientist {
        targetname: "mad"
        position: Qt.vector3d(6.74, -2.16, 10.28)
        eulerRotation: Qt.vector3d(0, 129, 0)
        modelBody: 1
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "filecab"
        target: "away"
        position: Qt.vector3d(4.32, -2.16, 8.72)
        entity: "bucky"
        play: "pondering2"
        moveTo: 1
        radius: 5.12
        angle: 92
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "lagain"
        target: "scribble"
        position: Qt.vector3d(6.36, -2.16, 11.12)
        entity: "mad"
        play: "pondering3"
        moveTo: 1
        radius: 5.12
        angle: 182
        delay: 1
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "buckylightson"
        target: "buckylightsonmm"
        position: Qt.vector3d(8.73, -2.16, 8.56)
        entity: "bucky"
        moveTo: 1
        radius: 5.12
        angle: 270
        spawnflags: 4
    }

    MultiManager {
        targetname: "office1mm"
        position: Qt.vector3d(8.4, -0.65, 8.5)
        targets: [{ name: "officespeak", delay: 4 }, { name: "officemultisource", delay: 0 }, { name: "buckylightson", delay: 1 }, { name: "office1", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "buckylightson2"
        target: "away"
        position: Qt.vector3d(8.73, -2.16, 8.56)
        entity: "bucky"
        play: "push_button"
        moveTo: 1
        radius: 5.12
        angle: 270
        spawnflags: 4
    }

    MultiManager {
        targetname: "buckylightsonmm"
        position: Qt.vector3d(8.4, -0.69, 8.49)
        targets: [{ name: "officerelay", delay: 0 }, { name: "officelightsw1", delay: 1.3 }, { name: "buckylightson2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "officelightsw1"
        position: Qt.vector3d(8.4, -0.87, 8.51)
        message: "buttons/lightswitch2.wav"
        soundLength: 0.1
        health: 3
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "officerelay"
        target: "office1"
        position: Qt.vector3d(8.7, -1.28, 8.58)
        triggerstate: 1
        delay: 1.3
    }

    ScriptedSentence {
        targetname: "officespeak"
        position: Qt.vector3d(8.8, -1.34, 8.56)
        entity: "bucky"
        sentence: "!SC_PLFEAR0"
        duration: 3
        refire: 3
        radius: 0.5
        soundLength: 2
        spawnflags: 5
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(5.8, -1.68, 11.34)
        maxs: Qt.vector3d(6.76, -1.04, 11.36)
    }

    Illusionary {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(11.04, -1.6, -0.64)
        message: "ambience/computalk2.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    Breakable {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 96
        health: 100
        mins: Qt.vector3d(10.54, -2, -2.32)
        maxs: Qt.vector3d(11.54, -1.12, -2.26)
    }

    Breakable {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 96
        health: 100
        mins: Qt.vector3d(10.54, -2, -0.26)
        maxs: Qt.vector3d(11.54, -1.12, -0.2)
    }

    Rotating {
        body: map.model_74
        position: Qt.vector3d(11.03, -0.81, -1.46)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        fanfriction: 45
        spawnflags: 1
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
