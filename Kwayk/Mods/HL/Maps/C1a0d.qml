import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Anomalous Materials"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a0d/maps/lightmap.png")
    }

    Assets.C1a0d_map {
        id: map
    }

    Assets.C1a0d_map_hull0 {
    }

    Assets.C1a0d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a0d/meshes/solid_0_hull0_mesh.mesh")
    }

    Scientist {
        targetname: "scientist1"
        position: Qt.vector3d(-5.28, -2.56, 18.4)
        eulerRotation: Qt.vector3d(0, -165, 0)
        modelBody: 1
        spawnflags: 256
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.64, -2, 22.4)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    InfoLandmark {
        targetname: "c1a0dtoa"
        position: Qt.vector3d(7.52, -2.8, 24.6)
    }

    ChangeLevelTrigger {
        body: map.model_1
        targetname: "airlocktransition1"
        nextMap: "c1a0a"
        landmark: "c1a0dtoa"
    }

    Scientist {
        targetname: "cartguy"
        position: Qt.vector3d(0.16, -2.88, 22.4)
        eulerRotation: Qt.vector3d(0, -177, 0)
        modelBody: 2
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "pond1"
        target: "pond2"
        position: Qt.vector3d(-2.48, -2.88, 18.82)
        entity: "scientist1"
        play: "pondering3"
        moveTo: 1
        radius: 40.98
        angle: 180
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_2
        target: "pond1"
    }

    ScriptedSequence {
        targetname: "pond2"
        target: "pond3"
        position: Qt.vector3d(0.12, -2.88, 17.28)
        entity: "scientist1"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "pond3"
        target: "pond4"
        position: Qt.vector3d(-2.48, -2.88, 18.82)
        entity: "scientist1"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 180
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "pond4"
        target: "pond5"
        position: Qt.vector3d(-3.36, -2.88, 18.8)
        entity: "scientist1"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 180
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "pond5"
        target: "pond6"
        position: Qt.vector3d(-1.44, -2.88, 17.28)
        entity: "scientist1"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "pond6"
        target: "pond7"
        position: Qt.vector3d(-5.04, -2.88, 17.24)
        entity: "scientist1"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 0
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "pond7"
        target: "pond8"
        position: Qt.vector3d(-4.24, -2.88, 18.84)
        entity: "scientist1"
        play: "pondering2"
        moveTo: 1
        radius: 40.98
        angle: 180
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "pond8"
        target: "pond1"
        position: Qt.vector3d(-5.12, -2.88, 18.84)
        entity: "scientist1"
        play: "pondering3"
        moveTo: 1
        radius: 40.98
        angle: 180
        spawnflags: 4
    }

    MultiSource {
        targetname: "ms1"
        position: Qt.vector3d(7.04, -1.76, 25.92)
    }

    Barney {
        targetname: "airlockbarney"
        position: Qt.vector3d(7.06, -2.72, 25.79)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "cartstudy"
        target: "befuddle"
        position: Qt.vector3d(0.26, -2.88, 23.42)
        entity: "cartguy"
        play: "studycart"
        moveTo: 1
        radius: 5.12
        angle: 272
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "befuddle"
        target: "befuddle2"
        position: Qt.vector3d(0.26, -2.88, 23.42)
        entity: "cartguy"
        play: "pondering3"
        moveTo: 1
        radius: 5.12
        angle: 272
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "befuddle2"
        target: "cartstudy"
        position: Qt.vector3d(0.26, -2.88, 23.42)
        entity: "cartguy"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 272
        spawnflags: 4
    }

    Scientist {
        targetname: "airlockwalkersci"
        position: Qt.vector3d(7.08, -2.72, 26.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
        modelBody: -1
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_3
        target: "airlockwalker"
    }

    ScriptedSequence {
        targetname: "airlockwalker"
        position: Qt.vector3d(0.6, -2.88, 23.93)
        entity: "airlockwalkersci"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "airlockbarneylean1"
        target: "control_retinal"
        position: Qt.vector3d(8.3, -2.88, 27.11)
        entity: "airlockbarney"
        idle: "relaxstand"
        moveTo: 4
        radius: 5.12
        angle: 90
    }

    MultipleTrigger {
        body: map.model_4
        targetname: "hevnotrigger"
        target: "airlockbarneyleanspeak1"
        wait: 20
    }

    ScriptedSentence {
        targetname: "airlockbarneyleanspeak1"
        position: Qt.vector3d(6.84, -2.88, 26.72)
        entity: "airlockbarney"
        sentence: "!BA_hevno"
        duration: 3
        refire: 20
        radius: 5.12
        volume: 10
        soundLength: 4.3
        spawnflags: 4
    }

    MultiManager {
        targetname: "airlockbarneymm1"
        position: Qt.vector3d(6.76, -1.92, 26.22)
        targets: [{ name: "killhevnotrigger", delay: 0 }, { name: "airlockbarneyleanspeak2", delay: 0 }, { name: "airlockbarneylean1", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_5
        target: "airlockbarneymm1"
        master: "hevmaster1"
    }

    MultiSource {
        targetname: "hevmaster1"
        position: Qt.vector3d(7.28, -2.32, 26.88)
    }

    ScriptedSentence {
        targetname: "airlockbarneyleanspeak2"
        position: Qt.vector3d(6.84, -2.88, 27.08)
        entity: "airlockbarney"
        sentence: "!BA_hevyes"
        duration: 3
        refire: 3
        radius: 5.12
        soundLength: 2.7
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "barneyairlockblip2"
        position: Qt.vector3d(8.22, -2.14, 26.68)
        message: "buttons/button3.wav"
        soundLength: 0.3
        health: 5
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "killhevnotrigger"
        position: Qt.vector3d(6.76, -1.76, 26.04)
        triggerstate: 1
        killtarget: "hevnotrigger"
    }

    AmbientGeneric {
        targetname: "airlockdoorbuzz1"
        position: Qt.vector3d(7.52, -1.64, 25.2)
        message: "buttons/button8.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MultiManager {
        targetname: "airlockdoorbuzzmm1"
        position: Qt.vector3d(8.36, -1.68, 26.97)
        targets: [{ name: "airlockdoorbuzz1", delay: 0 }, { name: "lk1lock1", delay: 0 }, { name: "lk1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "barneyairlockblip1"
        position: Qt.vector3d(8.22, -2.32, 26.68)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 8
        spawnflags: 50
    }

    MultiManager {
        targetname: "barneyairlockblip1mm"
        position: Qt.vector3d(7.92, -1.68, 26.81)
        targets: [{ name: "airlockbarneyleanspeak1", delay: 1 }, { name: "barneyairlockblip1", delay: 0 }]
    }

    MultiManager {
        targetname: "airlockdoormm1"
        position: Qt.vector3d(7.2, -1.79, 25)
        targets: [{ name: "transitioncamera1", delay: 0 }, { name: "airlockdoorbuzz1", delay: 0 }, { name: "airlocktransition1", delay: 3 }]
    }

    MultipleTrigger {
        body: map.model_6
        target: "lk1"
        wait: 2
        master: "lk1lock1"
    }

    MultipleTrigger {
        body: map.model_7
        target: "lk2"
        wait: 2
    }

    MultiSource {
        targetname: "lk1lock1"
        position: Qt.vector3d(7.6, -2.33, 25.81)
    }

    Door {
        body: map.model_8
        targetname: "lk2"
        globalname: "c1a0_lk2d2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(6.92, -2.8, 23.86)
        maxs: Qt.vector3d(7.44, -1.88, 23.9)
    }

    Door {
        body: map.model_9
        targetname: "lk2"
        globalname: "c1a0_lk2d1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(6.84, -2.88, 23.84)
        maxs: Qt.vector3d(7.52, -1.8, 23.92)
    }

    Door {
        body: map.model_10
        targetname: "lk2"
        globalname: "c1a0_lk2d3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(7.52, -2.88, 23.84)
        maxs: Qt.vector3d(8.2, -1.8, 23.92)
    }

    Door {
        body: map.model_11
        targetname: "lk2"
        globalname: "c1a0_lk2d4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(7.6, -2.8, 23.86)
        maxs: Qt.vector3d(8.12, -1.88, 23.9)
    }

    Door {
        body: map.model_12
        targetname: "lk1"
        globalname: "c1a0_lk1d4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(7.6, -2.8, 25.3)
        maxs: Qt.vector3d(8.12, -1.88, 25.34)
    }

    Door {
        body: map.model_13
        targetname: "lk1"
        globalname: "c1a0_lk1d3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(7.52, -2.88, 25.28)
        maxs: Qt.vector3d(8.2, -1.8, 25.36)
    }

    Door {
        body: map.model_14
        targetname: "lk1"
        globalname: "c1a0_lk1d1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: 10
        movesnd: 5
        stopsnd: 5
        spawnflags: 4
        mins: Qt.vector3d(6.84, -2.88, 25.28)
        maxs: Qt.vector3d(7.52, -1.8, 25.36)
    }

    Door {
        body: map.model_15
        targetname: "lk1"
        globalname: "c1a0_lk1d2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: -0.12
        wait: 10
        spawnflags: 4
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(6.92, -2.8, 25.3)
        maxs: Qt.vector3d(7.44, -1.88, 25.34)
    }

    Breakable {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-11.84, -2.44, 24.62)
        maxs: Qt.vector3d(-10.88, -1.8, 24.64)
    }

    ScriptedSequence {
        targetname: "machine1"
        target: "m2"
        position: Qt.vector3d(-12.32, -2.87, 24.08)
        entity: "soda"
        play: "buysoda"
        moveTo: 1
        radius: 40.98
        angle: 90
        spawnflags: 4
    }

    Scientist {
        targetname: "soda"
        position: Qt.vector3d(-11.68, -2.87, 24)
        eulerRotation: Qt.vector3d(0, 88, 0)
        spawnflags: 256
    }

    ScriptedSequence {
        targetname: "m2"
        target: "m3"
        position: Qt.vector3d(-11.48, -2.88, 24.24)
        entity: "soda"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 180
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "m3"
        target: "m4"
        position: Qt.vector3d(-11.88, -2.88, 21.84)
        entity: "soda"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 45
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "m4"
        target: "m5"
        position: Qt.vector3d(-11.88, -2.88, 24.08)
        entity: "soda"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 90
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "m5"
        target: "m6"
        position: Qt.vector3d(-12.32, -2.87, 23.36)
        entity: "soda"
        play: "buysoda"
        moveTo: 1
        radius: 40.98
        angle: 90
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "m6"
        target: "machine1"
        position: Qt.vector3d(-11.12, -2.87, 24.36)
        entity: "soda"
        play: "pondering"
        moveTo: 1
        radius: 40.98
        angle: 180
        spawnflags: 4
    }

    MultipleTrigger {
        body: map.model_17
        target: "rr1"
        wait: 4
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 125
    }

    Rotating {
        body: map.model_19
        targetname: "stew"
        position: Qt.vector3d(-12.35, -2.5, 21.61)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 0
        spawnflags: 1
    }

    MultiManager {
        targetname: "microwavepopmm1"
        position: Qt.vector3d(-11.97, -2.37, 21.47)
        targets: [{ name: "microwavespeak", delay: 1 }, { name: "beep5", delay: 0 }, { name: "smoke", delay: 1 }, { name: "stewgibs", delay: 1 }, { name: "renderstewon", delay: 1 }, { name: "renderstewoff", delay: 1 }, { name: "microwavegoop", delay: 1 }]
    }

    Render {
        targetname: "renderstewoff"
        target: "stew"
        position: Qt.vector3d(-12.32, -2.29, 22.58)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "renderstewon"
        target: "stew2"
        position: Qt.vector3d(-12.33, -2.29, 22.24)
        rendermode: 0
        renderamt: 255
        renderfx: 0
        rendercolor: "#000000"
    }

    Rotating {
        body: map.model_20
        targetname: "stew2"
        position: Qt.vector3d(-12.35, -2.5, 21.61)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 0
        spawnflags: 1
    }

    Wall {
        body: map.model_21
        targetname: "stew2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_22
        targetname: "stewgibs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-12.41, -2.4, 21.54)
        maxs: Qt.vector3d(-12.29, -2.33, 21.68)
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.44, -2.36, 21.72)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.22, -2.36, 21.54)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.38, -2.42, 21.5)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.48, -2.46, 21.6)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.28, -2.51, 21.52)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.48, -2.33, 21.6)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.4, -2.51, 21.69)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.28, -2.51, 21.52)
        source: "decals/_yblood4.png"
    }

    InfoDecal {
        targetname: "microwavegoop"
        position: Qt.vector3d(-12.31, -2.51, 21.64)
        source: "decals/_yblood2.png"
    }

    Beam {
        targetname: "smoke"
        position: Qt.vector3d(-11.97, -1.86, 22.41)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s1b"
        lightningEnd: "s1a"
        life: 0
        strikeTime: 1
        boltWidth: 100
        noiseAmplitude: 2
        textureScroll: 5
        framestart: 0
        framerate: 0
        renderamt: 70
        radius: 2.56
        rendercolor: "#46463c"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "s1a"
        position: Qt.vector3d(-12.35, -2.45, 21.61)
    }

    InfoTarget {
        targetname: "s1b"
        position: Qt.vector3d(-12.35, -2.28, 21.61)
    }

    AmbientGeneric {
        targetname: "beep1"
        position: Qt.vector3d(-12.17, -2.01, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    MultiSource {
        targetname: "beep1ms"
        target: "beep1"
        position: Qt.vector3d(-12.33, -2.01, 21.34)
    }

    AmbientGeneric {
        targetname: "beep2"
        position: Qt.vector3d(-12.17, -1.99, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    MultiSource {
        targetname: "beep2ms"
        target: "beep2"
        position: Qt.vector3d(-12.33, -1.99, 21.34)
    }

    AmbientGeneric {
        targetname: "beep3"
        position: Qt.vector3d(-12.17, -1.97, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    MultiSource {
        targetname: "beep3ms"
        target: "beep3"
        position: Qt.vector3d(-12.33, -1.97, 21.34)
    }

    AmbientGeneric {
        targetname: "beep4"
        position: Qt.vector3d(-12.17, -2.03, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    MultiSource {
        targetname: "beep4ms"
        target: "beep4"
        position: Qt.vector3d(-12.33, -2.03, 21.34)
    }

    AmbientGeneric {
        targetname: "beep5"
        position: Qt.vector3d(-12.17, -2.05, 21.49)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 10
        spawnflags: 52
    }

    MultiSource {
        targetname: "beep5ms"
        target: "microwavepopmm1"
        position: Qt.vector3d(-12.33, -2.05, 21.34)
    }

    ScriptedSentence {
        targetname: "microwavespeak"
        target: "m3"
        position: Qt.vector3d(-11.86, -2.89, 23.07)
        entity: "coffee"
        sentence: "!SC_PLFEAR0"
        duration: 3
        refire: 3
        radius: 0.5
        soundLength: 2
        spawnflags: 5
    }

    Button {
        body: map.model_23
        target: "beep1ms"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 10
        lip: -0.4
        wait: -1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-12.16, -2.52, 21.53)
        maxs: Qt.vector3d(-12.04, -2.24, 21.64)
    }

    Button {
        body: map.model_24
        target: "beep2ms"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 10
        lip: -0.4
        wait: -1
        master: "beep1ms"
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-12.16, -2.52, 21.53)
        maxs: Qt.vector3d(-12.04, -2.24, 21.64)
    }

    Button {
        body: map.model_25
        target: "beep3ms"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 10
        lip: -0.4
        wait: -1
        master: "beep2ms"
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-12.16, -2.52, 21.53)
        maxs: Qt.vector3d(-12.04, -2.24, 21.64)
    }

    Button {
        body: map.model_26
        target: "beep4ms"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 10
        lip: -0.4
        wait: -1
        master: "beep3ms"
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-12.16, -2.52, 21.53)
        maxs: Qt.vector3d(-12.04, -2.24, 21.64)
    }

    Button {
        body: map.model_27
        target: "beep5ms"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 10
        lip: -0.4
        wait: -1
        master: "beep4ms"
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-12.16, -2.52, 21.53)
        maxs: Qt.vector3d(-12.04, -2.24, 21.64)
    }

    Player {
        id: player
        position: Qt.vector3d(-3.04, -1.88, 17.44)
        eulerRotation: Qt.vector3d(0, 169, 0)
    }

    ScriptedSequence {
        targetname: "control_retinal_done"
        position: Qt.vector3d(8.3, -2.88, 27.11)
        entity: "airlockbarney"
        moveTo: 1
        radius: 5.12
        angle: 90
    }

    OnceTrigger {
        body: map.model_28
        target: "cartstudy"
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
        position: Qt.vector3d(-4.96, -1.6, 6.56)
        message: "ambience/computalk2.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HealthCharger {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-6.08, -2.08, 4.2)
        maxs: Qt.vector3d(-6, -1.6, 4.52)
    }

    InfoLandmark {
        targetname: "c1a0toc1a0d"
        position: Qt.vector3d(-3.18, -1.96, 13.67)
    }

    Door {
        body: map.model_36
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

    ChangeLevelTrigger {
        body: map.model_37
        nextMap: "c1a0"
        landmark: "c1a0toc1a0d"
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_39
        targetname: "rr1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 4
        stopsnd: 5
        mins: Qt.vector3d(-12, -2.92, 26.28)
        maxs: Qt.vector3d(-11.36, -1.76, 26.36)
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
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Button {
        body: map.model_45
        target: "hand_dryermm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 5
        sounds: 14
        spawnflags: 1
        mins: Qt.vector3d(-15.7, -2.48, 36.04)
        maxs: Qt.vector3d(-15.52, -2.24, 36.32)
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-16.66, -2.52, 30.36)
        maxs: Qt.vector3d(-15.7, -1.88, 30.38)
    }

    ScriptedSequence {
        targetname: "start1"
        target: "tie"
        position: Qt.vector3d(-14.08, -2.88, 28.75)
        entity: "tim"
        play: "tieshoe"
        moveTo: 1
        radius: 5.12
        angle: 271
        delay: 1
    }

    OnceTrigger {
        body: map.model_47
        target: "start1"
    }

    ScriptedSequence {
        targetname: "locker"
        target: "shoes"
        position: Qt.vector3d(-12.1, -2.88, 30.62)
        entity: "tim"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 180
        delay: 1
    }

    ScriptedSequence {
        targetname: "shoes"
        target: "standing"
        position: Qt.vector3d(-12.46, -2.88, 29.58)
        entity: "tim"
        play: "tieshoe"
        moveTo: 1
        radius: 5.12
        angle: 0
        delay: 1
    }

    ScriptedSequence {
        targetname: "wait"
        target: "locker"
        position: Qt.vector3d(-14.2, -2.88, 27.72)
        entity: "tim"
        play: "pondering"
        moveTo: 1
        radius: 5.12
        angle: 254
    }

    ScriptedSequence {
        targetname: "standing"
        target: "preen"
        position: Qt.vector3d(-11.52, -2.88, 28.52)
        entity: "tim"
        play: "pondering2"
        moveTo: 1
        radius: 5.12
        angle: 44
        delay: 2
    }

    Scientist {
        targetname: "tim"
        position: Qt.vector3d(-14.68, -2.88, 29.08)
        eulerRotation: Qt.vector3d(0, 86, 0)
        modelBody: 1
        spawnflags: 384
    }

    ScriptedSequence {
        targetname: "tie"
        target: "wait"
        position: Qt.vector3d(-14.08, -2.88, 28.75)
        entity: "tim"
        play: "checktie"
        moveTo: 1
        radius: 5.12
        angle: 271
        delay: 1
    }

    Wall {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 100
    }

    Door {
        body: map.model_50
        targetname: "stall2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 0
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(-16.98, -2.72, 33.57)
        maxs: Qt.vector3d(-16.94, -1.92, 34.23)
    }

    HealthCharger {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-15.6, -2.56, 33.56)
        maxs: Qt.vector3d(-15.52, -2.08, 33.88)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_53
        targetname: "stall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 0
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(-16.98, -2.72, 32.73)
        maxs: Qt.vector3d(-16.94, -1.92, 33.39)
    }

    SittingScientist {
        targetname: "sittingtalker2"
        position: Qt.vector3d(-17.58, -1.99, 33.02)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 2
        spawnflags: 256
    }

    Button {
        body: map.model_54
        target: "step"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: -1
        sounds: 4
        spawnflags: 33
        mins: Qt.vector3d(-9.78, -2.58, 33.56)
        maxs: Qt.vector3d(-9.72, -2.54, 33.62)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-11.24, -2, 36.24)
        maxs: Qt.vector3d(-10.52, -1.84, 36.45)
    }

    Door {
        body: map.model_56
        targetname: "step"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.18
        wait: -1
        movesnd: 4
        stopsnd: 5
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-9.96, -3.12, 36.24)
        maxs: Qt.vector3d(-9.24, -1.84, 36.45)
    }

    SuitItem {
        target: "hevmaster1"
        position: Qt.vector3d(-9.6, -2.48, 36.48)
    }

    Wall {
        body: map.model_57
        targetname: "step"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_59
        targetname: "freeman_locker"
        position: Qt.vector3d(-14.44, -2.28, 32.78)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 150
        wait: -1
        movesnd: 10
        unlockedSound: 13
        spawnflags: 24
    }

    Battery {
        position: Qt.vector3d(-14.78, -2.5, 33.16)
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    SittingScientist {
        targetname: "sittingtalker2"
        position: Qt.vector3d(-17.58, -1.99, 33.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 2
        spawnflags: 256
    }

    AmbientGeneric {
        targetname: "hand_dryer_sound"
        position: Qt.vector3d(-15.77, -2.35, 36.19)
        message: "ambience/industrial4.wav"
        looped: true
        health: 10
        spawnflags: 18
    }

    MultiManager {
        targetname: "hand_dryermm"
        position: Qt.vector3d(-15.78, -2.16, 35.96)
        targets: [{ name: "hand_dryer_sound#1", delay: 5 }, { name: "hand_dryer_sound", delay: 0 }]
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-14.87, -2.16, 35.57)
        maxs: Qt.vector3d(-14.75, -2.05, 35.69)
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-14.86, -2.05, 35.52)
        maxs: Qt.vector3d(-14.74, -1.94, 35.64)
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-14.84, -2.16, 35.45)
        maxs: Qt.vector3d(-14.72, -2.05, 35.57)
    }

    Breakable {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        mins: Qt.vector3d(-14.86, -2.16, 35.32)
        maxs: Qt.vector3d(-14.74, -2.05, 35.44)
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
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

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "preen"
        target: "suit_watch"
        position: Qt.vector3d(-15.54, -2.88, 35.1)
        entity: "tim"
        play: "pondering2"
        moveTo: 1
        radius: 5.12
        angle: 270
        delay: 2
    }

    ScriptedSequence {
        targetname: "suit_watch"
        position: Qt.vector3d(-10.27, -2.88, 33.38)
        entity: "tim"
        play: "pondering2"
        moveTo: 1
        radius: 5.12
        angle: 180
        delay: 2
    }

    AmbientGeneric {
        targetname: "stall_ahem"
        position: Qt.vector3d(-17.2, -2.22, 33.02)
        message: "*scientist/c1a0_sci_stall.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 52
    }

    MultipleTrigger {
        body: map.model_70
        target: "stall_ahem"
        wait: 30
        delay: 1
    }

    Breakable {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-8.68, -2, 36.24)
        maxs: Qt.vector3d(-7.96, -1.84, 36.45)
    }

    LightSpot {
        targetname: "redspot"
        position: Qt.vector3d(-9.6, -1.95, 36.48)
        style: 32
        spawnflags: 1
    }

    Button {
        body: map.model_72
        targetname: "hevmaster1"
        target: "redspot"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-9.68, -1.88, 36.4)
        maxs: Qt.vector3d(-9.52, -1.85, 36.56)
    }

    LightSpot {
        targetname: "hevmaster1"
        position: Qt.vector3d(-9.6, -1.96, 36.48)
        style: 33
    }

    OnceTrigger {
        body: map.model_73
        target: "freeman_locker"
    }

    MusicTrigger {
        body: map.model_74
        targetname: "suit_cd_audio"
        health: 4
    }

    OnceTrigger {
        body: map.model_75
        target: "suit_cd_audio"
    }

    MultipleTrigger {
        body: map.model_76
        target: "rr1"
        wait: 4
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_78
        target: "machine1"
    }

    Beverage {
        targetname: "soda_machine_2"
        position: Qt.vector3d(-12.56, -2.39, 24.17)
        health: 2
        skin: 6
    }

    Button {
        body: map.model_79
        target: "soda_machine_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.26, 23.88)
        maxs: Qt.vector3d(-12.48, -2.18, 24)
    }

    Button {
        body: map.model_80
        target: "soda_machine_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.34, 23.88)
        maxs: Qt.vector3d(-12.48, -2.26, 24)
    }

    Button {
        body: map.model_81
        target: "soda_machine_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.41, 23.88)
        maxs: Qt.vector3d(-12.48, -2.34, 24)
    }

    Button {
        body: map.model_82
        target: "soda_machine_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.5, 23.88)
        maxs: Qt.vector3d(-12.48, -2.41, 24)
    }

    Button {
        body: map.model_83
        target: "soda_machine_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.58, 23.88)
        maxs: Qt.vector3d(-12.48, -2.5, 24)
    }

    Beverage {
        targetname: "soda_machine_1"
        position: Qt.vector3d(-12.56, -2.39, 23.45)
        health: 2
        skin: 6
    }

    Button {
        body: map.model_84
        target: "soda_machine_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.26, 23.16)
        maxs: Qt.vector3d(-12.48, -2.18, 23.28)
    }

    Button {
        body: map.model_85
        target: "soda_machine_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.34, 23.16)
        maxs: Qt.vector3d(-12.48, -2.26, 23.28)
    }

    Button {
        body: map.model_86
        target: "soda_machine_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.41, 23.16)
        maxs: Qt.vector3d(-12.48, -2.34, 23.28)
    }

    Button {
        body: map.model_87
        target: "soda_machine_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.5, 23.16)
        maxs: Qt.vector3d(-12.48, -2.41, 23.28)
    }

    Button {
        body: map.model_88
        target: "soda_machine_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(-12.51, -2.58, 23.16)
        maxs: Qt.vector3d(-12.48, -2.5, 23.28)
    }

    Scientist {
        targetname: "coffee"
        position: Qt.vector3d(-11.04, -2.88, 24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 2
        spawnflags: 256
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Beam {
        targetname: "smoke"
        position: Qt.vector3d(-10.22, -2.55, 23.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "java_top"
        lightningEnd: "java_bottom"
        life: 0
        strikeTime: 1
        boltWidth: 100
        noiseAmplitude: 2
        textureScroll: 5
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#46463c"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "java_bottom"
        position: Qt.vector3d(-10.53, -2.53, 23.23)
    }

    InfoTarget {
        targetname: "java_top"
        position: Qt.vector3d(-10.53, -2.38, 23.23)
    }

    ScriptedSequence {
        targetname: "coffeebreak"
        position: Qt.vector3d(-10.55, -2.88, 23.5)
        entity: "coffee"
        idle: "coffee"
        moveTo: 4
        radius: 5.12
        angle: 0
        spawnflags: 256
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_91
        targetname: "retinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "control_retinal"
        target: "control_retinal1mm"
        position: Qt.vector3d(8.23, -2.88, 26.39)
        entity: "airlockbarney"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    AmbientGeneric {
        targetname: "retinal_blip1"
        position: Qt.vector3d(7.83, -1.75, 26.4)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "control_retinal1mm"
        position: Qt.vector3d(7.98, -2.07, 26)
        targets: [{ name: "airlockdoorbuzzmm1", delay: 5 }, { name: "retinal_scannermm", delay: 0 }, { name: "control_retinal2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "retinal_blip2"
        position: Qt.vector3d(7.65, -1.75, 26.4)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 7
        volstart: 5
        spawnflags: 50
    }

    ScriptedSequence {
        targetname: "control_retinal2"
        target: "control_retinal_done"
        position: Qt.vector3d(8.23, -2.88, 26.39)
        entity: "airlockbarney"
        play: "retina"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    MultiManager {
        targetname: "retinal_scannermm"
        position: Qt.vector3d(8.23, -2.08, 26.38)
        targets: [{ name: "retinal_scanner_door", delay: 4 }, { name: "retinal_scanner#11", delay: 2 }, { name: "retinal_scanner#10", delay: 5.8 }, { name: "retinal_scanner#9", delay: 5.5 }, { name: "retinal_scanner#8", delay: 5.3 }, { name: "retinal_scanner#7", delay: 5 }, { name: "retinal_scanner#6", delay: 4.7 }, { name: "retinal_scanner#5", delay: 4.4 }, { name: "retinal_scanner#4", delay: 4.1 }, { name: "retinal_scanner#3", delay: 3.8 }, { name: "retinal_scanner#2", delay: 3.5 }, { name: "retinal_blip2", delay: 3.5 }, { name: "retinal_blip1#18", delay: 3 }, { name: "retinal_blip1#17", delay: 2.9 }, { name: "retinal_blip1#16", delay: 2.8 }, { name: "retinal_blip1#15", delay: 2.7 }, { name: "retinal_blip1#14", delay: 2.6 }, { name: "retinal_blip1#13", delay: 2.5 }, { name: "retinal_blip1#12", delay: 2.4 }, { name: "retinal_blip1#11", delay: 2.3 }, { name: "retinal_blip1#10", delay: 2.2 }, { name: "retinal_blip1#9", delay: 2.1 }, { name: "retinal_blip1#8", delay: 2 }, { name: "retinal_blip1#7", delay: 1.8 }, { name: "retinal_blip1#6", delay: 1.6 }, { name: "retinal_blip1#5", delay: 1.4 }, { name: "retinal_blip1#4", delay: 1.2 }, { name: "retinal_blip1#3", delay: 1 }, { name: "retinal_blip1#2", delay: 0.7 }, { name: "retinal_blip1#1", delay: 0.4 }, { name: "retinal_blip1", delay: 0.1 }, { name: "retinal_scanner#1", delay: 2 }, { name: "retinal_scanner", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(8.24, -2.07, 25.92)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "denied_retinalmmx"
        position: Qt.vector3d(8.24, -2.08, 26.13)
        targets: [{ name: "barneyairlockblip1mm", delay: 0 }, { name: "retinal_scanner#1", delay: 3 }, { name: "retinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_92
        target: "denied_retinalmmx"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 3
        lockedSound: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.39, -2.53, 26.26)
        maxs: Qt.vector3d(8.4, -2.22, 26.5)
    }

    RelayTrigger {
        targetname: "airlockbarneymm1"
        position: Qt.vector3d(7.14, -1.88, 26.68)
        killtarget: "airlockbarneyleanspeak1"
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
