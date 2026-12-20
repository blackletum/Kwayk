import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Lambda Core"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c3a2/maps/lightmap.png")
    }

    Assets.C3a2_map {
        id: map
    }

    Assets.C3a2_map_hull0 {
        id: hull
    }

    Assets.C3a2_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a2/meshes/solid_0_hull0_mesh.mesh")
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c3a2a"
        landmark: "c3a2f"
    }

    InfoLandmark {
        targetname: "c3a2f"
        target: "c3a2as"
        position: Qt.vector3d(-12.4, -2.64, 10.96)
    }

    Button {
        body: map.model_2
        target: "c3a2_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        lip: 0
        sounds: 3
        spawnflags: 1
        mins: Qt.vector3d(-12.4, 3, 8.94)
        maxs: Qt.vector3d(-12.32, 3.12, 8.96)
    }

    Door {
        body: map.model_3
        targetname: "c3a2_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-11.52, 2.56, 9)
        maxs: Qt.vector3d(-10.84, 3.76, 9.08)
    }

    Door {
        body: map.model_4
        targetname: "c3a2_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-12.2, 2.64, 9.02)
        maxs: Qt.vector3d(-11.52, 3.68, 9.06)
    }

    Door {
        body: map.model_5
        targetname: "c3a2_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-12.2, 2.56, 9)
        maxs: Qt.vector3d(-11.52, 3.76, 9.08)
    }

    Door {
        body: map.model_6
        targetname: "c3a2_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: 3
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-11.52, 2.64, 9.02)
        maxs: Qt.vector3d(-10.84, 3.68, 9.06)
    }

    PathCorner {
        targetname: "lift1"
        target: "lift2"
        position: Qt.vector3d(-11.52, 3.2, 10.08)
        spawnflags: 1
    }

    PathCorner {
        targetname: "lift2"
        target: "lift1"
        position: Qt.vector3d(-11.52, -7.04, 10.04)
        spawnflags: 1
    }

    Train {
        body: map.model_7
        targetname: "c3a2lift"
        target: "lift1"
        globalname: "c3a2lift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        movesnd: 6
        stopsnd: 3
        volume: 0.85
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-12.32, 2.48, 9.2)
        maxs: Qt.vector3d(-10.72, 3.92, 10.88)
    }

    MultipleTrigger {
        body: map.model_8
        target: "c3a2lift"
        wait: 30
        delay: 3
    }

    MultipleTrigger {
        body: map.model_9
        target: "c3a2_ele02"
        wait: 10
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-10.52, 1.8, 1.48)
        maxs: Qt.vector3d(-10.12, 2.2, 1.53)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-11, 1.8, 1.48)
        maxs: Qt.vector3d(-10.6, 2.2, 1.53)
    }

    Breakable {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-11.48, 1.8, 1.48)
        maxs: Qt.vector3d(-11.08, 2.2, 1.53)
    }

    Door {
        body: map.model_13
        targetname: "slidey"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 5
        stopsnd: 5
        lockedSound: 2
        spawnflags: 32
        mins: Qt.vector3d(-12.96, 1.28, 1.52)
        maxs: Qt.vector3d(-12.32, 2.24, 1.56)
    }

    EnvSound {
        position: Qt.vector3d(-10.16, 1.44, -8.08)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-5.68, 1.44, -8.08)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-10.32, 0.24, 1.04)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-5.84, 0.24, 1.04)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-13.36, 1.44, 1.28)
        radius: 2.56
        roomtype: 18
    }

    ScriptedSentence {
        targetname: "speak"
        position: Qt.vector3d(-13.22, 1.28, 2.2)
        entity: "scientist_c3a2"
        sentence: "!SC_STRAWS"
        listener: "player"
        duration: 15
        refire: 3
        radius: 0.64
        volume: 10
        soundLength: 38
        spawnflags: 4
    }

    Door {
        body: map.model_14
        targetname: "door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.64
        wait: -1
        movesnd: 6
        stopsnd: 7
        mins: Qt.vector3d(-8, 1.28, -9.28)
        maxs: Qt.vector3d(-6.24, 3.68, -8.96)
    }

    Door {
        body: map.model_15
        targetname: "door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.64
        wait: -1
        movesnd: 6
        stopsnd: 7
        mins: Qt.vector3d(-9.76, 1.28, -9.28)
        maxs: Qt.vector3d(-8, 4, -8.96)
    }

    OnceTrigger {
        body: map.model_16
        target: "openmm"
    }

    InfoLandmark {
        targetname: "c3a2e"
        position: Qt.vector3d(-4.4, 1.36, -18.8)
    }

    ChangeLevelTrigger {
        body: map.model_17
        nextMap: "c3a2e"
        landmark: "c3a2e"
    }

    Door {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.04
        wait: 5
        movesnd: 5
        mins: Qt.vector3d(-18.24, 2.56, 7.16)
        maxs: Qt.vector3d(-17.28, 3.52, 7.24)
    }

    EnvSound {
        position: Qt.vector3d(-17.12, 2.72, 6.4)
        radius: 1.28
        roomtype: 3
    }

    AmbientGeneric {
        position: Qt.vector3d(-17.92, 3.04, 4.16)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    EgonItem {
        position: Qt.vector3d(-19.9, 3.04, 5.5)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-26.56, 3.28, 5.1)
        source: "decals/_target2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-26.56, 3.27, 3.25)
        source: "decals/_target2.png"
    }

    Door {
        body: map.model_19
        targetname: "retinal_scanner_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 5
        stopsnd: 6
        killtarget: "c3a2_restart"
        spawnflags: 32
        mins: Qt.vector3d(-15.52, 1.28, 4.28)
        maxs: Qt.vector3d(-14.56, 2.24, 4.36)
    }

    Door {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-14.4, 2.56, 7.36)
        maxs: Qt.vector3d(-13.12, 2.88, 7.38)
    }

    Player {
        id: player
        position: Qt.vector3d(-5.2, 1.84, -19.52)
        eulerRotation: Qt.vector3d(0, -176, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.9, 3.04, -13.16)
        message: "ambience/industrial1.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    Door {
        body: map.model_21
        targetname: "c3a2_piston"
        globalname: "c3a2_piston"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.2
        lip: 0.08
        wait: 5
        movesnd: 5
        stopsnd: 6
        mins: Qt.vector3d(-3.6, 1.2, -20.24)
        maxs: Qt.vector3d(-2.16, 3.84, -18.8)
    }

    Button {
        body: map.model_22
        target: "c3a2_piston"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(-3.4, 4.24, -18.72)
        maxs: Qt.vector3d(-3.32, 4.32, -18.68)
    }

    Button {
        body: map.model_23
        target: "c3a2_piston"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        spawnflags: 1
        mins: Qt.vector3d(-3.4, 1.72, -18.72)
        maxs: Qt.vector3d(-3.32, 1.8, -18.68)
    }

    Door {
        body: map.model_24
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        mins: Qt.vector3d(-9.76, 1.28, -19.84)
        maxs: Qt.vector3d(-6.24, 4, -19.68)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_26
        mins: Qt.vector3d(-14, 0, 0.4)
        maxs: Qt.vector3d(-13.96, 2.08, 0.72)
    }

    AlienGrunt {
        targetname: "grunt2"
        position: Qt.vector3d(-7.2, 0.48, 2.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "grunt4_mm"
    }

    AlienGrunt {
        targetname: "opener"
        position: Qt.vector3d(-8, 1.44, -8.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "grunt3_mm"
        spawnflags: 32
    }

    ExplosiveBarrel {
        body: map.model_27
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_28
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_29
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_30
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_31
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_32
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_33
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Light {
        targetname: "smtele_light04"
        position: Qt.vector3d(-7.68, 2.24, -18.08)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite04a"
        position: Qt.vector3d(-7.68, 2.24, -18.08)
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
        position: Qt.vector3d(-7.68, 2.24, -18.08)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "grunt3_act"
        position: Qt.vector3d(-7.68, 2.24, -18.08)
        targets: [{ name: "smtele_beams04#1", delay: 1 }, { name: "smtele_beams04", delay: 0 }, { name: "smtele_spawner04#1", delay: 1 }, { name: "smtele_light04#1", delay: 1 }, { name: "smtele_light04", delay: 0 }, { name: "smtele_spawner04", delay: 0 }, { name: "smtele_sprite04b", delay: 0 }, { name: "smtele_sprite04a", delay: 0 }, { name: "smtele_sound04b", delay: 0.5 }, { name: "smtele_sound04a", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "smtele_sound04a"
        position: Qt.vector3d(-7.68, 2.24, -18.08)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound04b"
        position: Qt.vector3d(-7.68, 2.24, -18.08)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams04"
        position: Qt.vector3d(-7.68, 2.24, -18.08)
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

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(-8, 0.68, 4)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(-8, 0.68, 4)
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
        position: Qt.vector3d(-8, 0.68, 4)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "grunt4_act"
        position: Qt.vector3d(-8, 0.68, 4)
        targets: [{ name: "smtele_beams03#1", delay: 1 }, { name: "smtele_beams03", delay: 0 }, { name: "smtele_spawner03#1", delay: 1 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_spawner03", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sound03a", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(-8, 0.68, 4)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(-8, 0.68, 4)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(-8, 0.68, 4)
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

    Door {
        body: map.model_34
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-13.3, 1.28, 0.8)
        maxs: Qt.vector3d(-11.84, 1.6, 1.44)
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.8, 3.04, -1.7)
        message: "ambience/industrial1.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    Trigger {
        body: map.model_35
    }

    GaussclipItem {
        position: Qt.vector3d(-16.36, 3, 4.24)
        eulerRotation: Qt.vector3d(0, -48, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(-16.36, 2.6, 4.58)
        eulerRotation: Qt.vector3d(0, 15, 0)
    }

    Scientist {
        targetname: "c3a2_gluonguy"
        position: Qt.vector3d(-19.6, 2.56, 6.24)
        eulerRotation: Qt.vector3d(0, -39, 0)
        modelBody: 3
        spawnflags: 2
    }

    ScriptedSentence {
        targetname: "c3a2_gluonsent"
        position: Qt.vector3d(-18.24, 2.56, 5.72)
        entity: "c3a2_gluonguy"
        sentence: "!SC_GLUON2A"
        listener: "player"
        duration: 5
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 10.5
        spawnflags: 5
    }

    Scientist {
        targetname: "scientist_c3a2"
        position: Qt.vector3d(-13.9, 1.28, 2.44)
        eulerRotation: Qt.vector3d(0, -41, 0)
        modelBody: 2
        triggerCondition: 2
        triggerTarget: "c3a2_restart"
        spawnflags: 2
    }

    Wall {
        body: map.model_36
        targetname: "retinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "start_retinal"
        target: "control_retinal1mm"
        position: Qt.vector3d(-15.43, 1.28, 3.68)
        entity: "scientist_c3a2"
        moveTo: 1
        radius: 5.12
        angle: 90
    }

    AmbientGeneric {
        targetname: "retinal_blip1"
        position: Qt.vector3d(-15.19, 2.41, 3.69)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 9
        volstart: 5
        spawnflags: 56
    }

    MultiManager {
        targetname: "control_retinal1mm"
        position: Qt.vector3d(-15.34, 2.09, 3.29)
        targets: [{ name: "retinal_scannermm", delay: 0 }, { name: "control_retinal2", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "control_retinal2"
        target: "control_retinal_done"
        position: Qt.vector3d(-15.43, 1.28, 3.68)
        entity: "scientist_c3a2"
        play: "retina"
        moveTo: 1
        radius: 5.12
        angle: 90
    }

    ScriptedSequence {
        targetname: "control_retinal_done"
        position: Qt.vector3d(-15.44, 1.28, 2.8)
        entity: "scientist_c3a2"
        moveTo: 1
        radius: 5.12
        angle: 244
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(-15.6, 2.09, 3.21)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    Button {
        body: map.model_37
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
        mins: Qt.vector3d(-15.6, 1.63, 3.56)
        maxs: Qt.vector3d(-15.59, 1.94, 3.8)
    }

    Door {
        body: map.model_38
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-9.44, 0, 6.88)
        maxs: Qt.vector3d(-6.56, 1.76, 6.96)
    }

    EnvSound {
        position: Qt.vector3d(-8, 1.44, 4.48)
        radius: 2.56
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(-8, 1.92, -10.72)
        radius: 2.56
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(-8, 1.92, -16.4)
        radius: 2.56
        roomtype: 13
    }

    EnvSound {
        position: Qt.vector3d(-5.36, 1.84, -18.08)
        radius: 0.64
        roomtype: 2
    }

    OnceTrigger {
        body: map.model_39
        target: "start_retinal"
    }

    Explosion {
        targetname: "exp_crate06"
        position: Qt.vector3d(-13.68, 1.52, 7.04)
        magnitude: 100
    }

    Breakable {
        body: map.model_40
        target: "exp_crate06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(-14, 1.28, 6.72)
        maxs: Qt.vector3d(-13.36, 2.24, 7.36)
    }

    Explosion {
        targetname: "exp_crate05"
        position: Qt.vector3d(-13.52, 1.52, 6.32)
        magnitude: 100
    }

    Breakable {
        body: map.model_41
        target: "exp_crate05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(-13.84, 1.28, 6)
        maxs: Qt.vector3d(-13.2, 1.76, 6.64)
    }

    Door {
        body: map.model_42
        targetname: "c3a2_piston2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.32
        wait: -1
        dmg: 1000
        movesnd: 5
        stopsnd: 7
        spawnflags: 33
        mins: Qt.vector3d(-15.6, 0.96, 6.12)
        maxs: Qt.vector3d(-14.48, 2.56, 7.32)
    }

    Button {
        body: map.model_43
        target: "c3a2_piston2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(-15.72, 1.72, 5.88)
        maxs: Qt.vector3d(-15.7, 1.8, 5.96)
    }

    Wall {
        body: map.model_44
        targetname: "retinal_scanner2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Door {
        body: map.model_45
        targetname: "c3a2_testfire1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-20.44, 2.88, 4.48)
        maxs: Qt.vector3d(-20.36, 3.68, 5.76)
    }

    Explosion {
        targetname: "exp_crate04"
        position: Qt.vector3d(-19.96, 2.8, 8.48)
        magnitude: 100
    }

    Breakable {
        body: map.model_46
        target: "exp_crate04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(-20.28, 2.56, 8.16)
        maxs: Qt.vector3d(-19.64, 3.04, 8.8)
    }

    Door {
        body: map.model_47
        targetname: "c3a2_testfire2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-20.44, 2.88, 2.56)
        maxs: Qt.vector3d(-20.36, 3.68, 3.84)
    }

    Button {
        body: map.model_48
        target: "c3a2_testfire1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        spawnflags: 1
        mins: Qt.vector3d(-18.63, 2.88, 4.93)
        maxs: Qt.vector3d(-18.55, 3, 5.01)
    }

    Button {
        body: map.model_49
        target: "c3a2_testfire2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        spawnflags: 1
        mins: Qt.vector3d(-18.63, 2.88, 3.01)
        maxs: Qt.vector3d(-18.55, 3, 3.09)
    }

    Headcrab {
        position: Qt.vector3d(-25.49, 3.14, 5.42)
        eulerRotation: Qt.vector3d(0, -88, 0)
    }

    Headcrab {
        position: Qt.vector3d(-25.43, 3.14, 4.9)
        eulerRotation: Qt.vector3d(0, -38, 0)
    }

    Headcrab {
        position: Qt.vector3d(-24.92, 3.14, 5.19)
        eulerRotation: Qt.vector3d(0, -106, 0)
    }

    Headcrab {
        position: Qt.vector3d(-21.36, 3.14, 5.44)
        eulerRotation: Qt.vector3d(0, -99, 0)
    }

    Headcrab {
        position: Qt.vector3d(-21.6, 3.14, 4.8)
        eulerRotation: Qt.vector3d(0, -64, 0)
    }

    Headcrab {
        position: Qt.vector3d(-23.2, 3.14, 5.28)
        eulerRotation: Qt.vector3d(0, -33, 0)
    }

    Bullsquid {
        position: Qt.vector3d(-21.6, 2.96, 3.2)
        eulerRotation: Qt.vector3d(0, -86, 0)
    }

    Explosion {
        targetname: "exp_crate03"
        position: Qt.vector3d(-16.47, 2.8, 2.86)
        magnitude: 100
    }

    Breakable {
        body: map.model_50
        target: "exp_crate03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(-16.8, 2.56, 2.55)
        maxs: Qt.vector3d(-16.16, 3.04, 3.19)
    }

    ScriptedSequence {
        targetname: "open"
        position: Qt.vector3d(-8, 1.44, -8.76)
        entity: "opener"
        play: "bigopen"
        radius: 5.12
        angle: 0
        spawnflags: 96
    }

    AmbientGeneric {
        targetname: "door"
        position: Qt.vector3d(-8.02, 2.17, -7.97)
        message: "doors/doormove8.wav"
        soundLength: 1
        health: 10
    }

    MultiManager {
        targetname: "openmm"
        position: Qt.vector3d(-8.22, 2, -7.96)
        targets: [{ name: "door", delay: 4 }, { name: "open", delay: 0 }]
    }

    MultiManager {
        targetname: "opendoormm"
        position: Qt.vector3d(-13.22, 2.32, 1.7)
        targets: [{ name: "opendoor1", delay: 0.5 }, { name: "slidey", delay: 4 }, { name: "retinal_scanner2", delay: 0 }, { name: "retinal_scanner#8", delay: 5.3 }, { name: "retinal_scanner#7", delay: 5 }, { name: "retinal_scanner#6", delay: 4.7 }, { name: "retinal_scanner#5", delay: 4.4 }, { name: "retinal_scanner#4", delay: 4.1 }, { name: "retinal_scanner#3", delay: 3.8 }, { name: "retinal_scanner#2", delay: 3.5 }, { name: "retinal_blip2", delay: 3.5 }, { name: "retinal_blip1#2", delay: 0.7 }, { name: "retinal_blip1#1", delay: 0.4 }, { name: "retinal_blip1", delay: 0.1 }, { name: "retinal_scanner#1", delay: 2 }]
    }

    ScriptedSequence {
        targetname: "opendoor1"
        position: Qt.vector3d(-13.22, 1.28, 1.86)
        entity: "scientist_c3a2"
        play: "retina"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "speak"
        position: Qt.vector3d(-13.22, 1.28, 1.86)
        entity: "scientist_c3a2"
        play: "idle1"
        moveTo: 1
        radius: 5.12
        angle: 272
        spawnflags: 96
    }

    AlienGrunt {
        targetname: "grunt3"
        position: Qt.vector3d(-11.36, 1.44, -18.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "c3a2_tr03"
        spawnflags: 128
    }

    AlienGrunt {
        targetname: "grunt4"
        position: Qt.vector3d(-4.8, 1.44, 3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "c3a2_tr04"
        spawnflags: 128
    }

    RelayTrigger {
        targetname: "grunt3_mm"
        target: "c3a2_agrunt_ms"
        position: Qt.vector3d(-12.08, 1.92, -6.4)
    }

    RelayTrigger {
        targetname: "grunt4_mm"
        target: "c3a2_agrunt_ms"
        position: Qt.vector3d(-12.08, 1.92, -6.64)
    }

    RelayTrigger {
        targetname: "c3a2_tr03"
        target: "c3a2_agrunt_ms"
        position: Qt.vector3d(-12.08, 1.92, -6.88)
    }

    RelayTrigger {
        targetname: "c3a2_tr04"
        target: "c3a2_agrunt_ms"
        position: Qt.vector3d(-12.08, 1.92, -7.12)
    }

    MultiSource {
        targetname: "c3a2_agrunt_ms"
        position: Qt.vector3d(-11.68, 1.92, -6.4)
    }

    ScriptedSequence {
        targetname: "grunt3_act"
        position: Qt.vector3d(-7.68, 1.28, -18.08)
        entity: "grunt3"
        play: "threat"
        moveTo: 4
        radius: 5.12
        angle: 187
    }

    ScriptedSequence {
        targetname: "grunt4_act"
        position: Qt.vector3d(-8, 0, 4)
        entity: "grunt4"
        play: "threat"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    OnceTrigger {
        body: map.model_51
        target: "c3a2_gluonsent"
    }

    Glow {
        position: Qt.vector3d(-9.92, 2.7, -0.24)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-9.92, 2.7, -2.32)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-6.08, 2.7, -2.32)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-6.08, 2.7, -0.24)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-12.48, 2.7, 1.12)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(-8, 3.6, -12.88)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    OnceTrigger {
        body: map.model_52
        target: "opendoormm"
        master: "c3a2_agrunt_ms"
    }

    Pushable {
        body: map.model_53
        mins: Qt.vector3d(-0.16, -0.18, -0.36)
        maxs: Qt.vector3d(0.16, 0.18, 0.36)
    }

    AmbientGeneric {
        targetname: "grunt3_yell"
        position: Qt.vector3d(-7.68, 1.64, -18.36)
        message: "agrunt/ag_alert1.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "grunt4_yell"
        position: Qt.vector3d(-8.32, 0.32, 4)
        message: "agrunt/ag_alert1.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 4
    }

    MultiManager {
        targetname: "grunt3_mm"
        position: Qt.vector3d(-8.96, 1.68, -10.96)
        targets: [{ name: "grunt3_yell", delay: 2 }, { name: "grunt3_act#1", delay: 0.5 }, { name: "grunt3_act", delay: 0 }]
    }

    MultiManager {
        targetname: "grunt4_mm"
        position: Qt.vector3d(-8.48, 0.72, 3.12)
        targets: [{ name: "grunt4_act#1", delay: 0.5 }, { name: "grunt4_yell", delay: 2 }, { name: "grunt4_act", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_54
        target: "speak"
        master: "c3a2_agrunt_ms"
    }

    LoadSaved {
        targetname: "c3a2_restart"
        position: Qt.vector3d(-15.36, 1.44, 1.92)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 15
        duration: 2
        loadtime: 5
    }

    HealthCharger {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-13.2, 1.6, 5.44)
        maxs: Qt.vector3d(-13.12, 2.08, 5.76)
    }

    ArmorCharger {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-13.2, 1.6, 4.8)
        maxs: Qt.vector3d(-13.12, 2.08, 5.12)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-10.32, 1.76, 3)
        eulerRotation: Qt.vector3d(0, 56, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-10.32, 1.76, 2.6)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    AmbientGeneric {
        targetname: "retinal_blip2"
        position: Qt.vector3d(-15.01, 2.41, 3.69)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 9
        volstart: 5
        spawnflags: 56
    }

    MultiManager {
        targetname: "denied_retinalmmx"
        position: Qt.vector3d(-15.6, 1.79, 3.4)
        targets: [{ name: "retinal_scanner#1", delay: 3 }, { name: "retinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    MultiManager {
        targetname: "retinal_scannermm"
        position: Qt.vector3d(-15.59, 1.79, 3.68)
        targets: [{ name: "retinal_scanner_door", delay: 4 }, { name: "retinal_scanner#11", delay: 2 }, { name: "retinal_scanner#10", delay: 5.8 }, { name: "retinal_scanner#9", delay: 5.5 }, { name: "retinal_scanner#8", delay: 5.3 }, { name: "retinal_scanner#7", delay: 5 }, { name: "retinal_scanner#6", delay: 4.7 }, { name: "retinal_scanner#5", delay: 4.4 }, { name: "retinal_scanner#4", delay: 4.1 }, { name: "retinal_scanner#3", delay: 3.8 }, { name: "retinal_scanner#2", delay: 3.5 }, { name: "retinal_blip2", delay: 3.5 }, { name: "retinal_blip1#18", delay: 3 }, { name: "retinal_blip1#17", delay: 2.9 }, { name: "retinal_blip1#16", delay: 2.8 }, { name: "retinal_blip1#15", delay: 2.7 }, { name: "retinal_blip1#14", delay: 2.6 }, { name: "retinal_blip1#13", delay: 2.5 }, { name: "retinal_blip1#12", delay: 2.4 }, { name: "retinal_blip1#11", delay: 2.3 }, { name: "retinal_blip1#10", delay: 2.2 }, { name: "retinal_blip1#9", delay: 2.1 }, { name: "retinal_blip1#8", delay: 2 }, { name: "retinal_blip1#7", delay: 1.8 }, { name: "retinal_blip1#6", delay: 1.6 }, { name: "retinal_blip1#5", delay: 1.4 }, { name: "retinal_blip1#4", delay: 1.2 }, { name: "retinal_blip1#3", delay: 1 }, { name: "retinal_blip1#2", delay: 0.7 }, { name: "retinal_blip1#1", delay: 0.4 }, { name: "retinal_blip1", delay: 0.1 }, { name: "retinal_scanner#1", delay: 2 }, { name: "retinal_scanner", delay: 0 }]
    }

    Button {
        body: map.model_57
        target: "c3a2_piston2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(-15.96, 3, 7.32)
        maxs: Qt.vector3d(-15.88, 3.08, 7.34)
    }
}
