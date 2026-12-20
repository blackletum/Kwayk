import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Residue Processing"
    skyname: "morning"
    chaptertitle: "C2A4TITLE1"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a4/maps/lightmap.png")
    }

    Assets.C2a4_map {
        id: map
    }

    Assets.C2a4_map_hull0 {
        id: hull
    }

    Assets.C2a4_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-1.28, 1.92, 20.12)
        eulerRotation: Qt.vector3d(0, 5, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-50, -29, 0)
    }

    Ladder {
        brush: map.model_1
        mins: Qt.vector3d(-3.32, 0.32, -2.36)
        maxs: Qt.vector3d(-3.3, 6.4, -2.12)
    }

    Door {
        body: map.model_2
        targetname: "towerwater"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        lip: 0.08
        wait: 4
        dmg: 300
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-5.76, 0.4, -3.36)
        maxs: Qt.vector3d(-3.52, 6.24, -1.12)
    }

    Door {
        body: map.model_3
        targetname: "towerwater"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        lip: -5.36
        wait: 4
        dmg: 300
        movesnd: 5
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(-5.68, 6.24, -3.28)
        maxs: Qt.vector3d(-3.6, 6.4, -1.2)
    }

    RotatingButton {
        body: map.model_4
        target: "towerwater"
        position: Qt.vector3d(-4.66, 1, -3.75)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 100
        wait: 15
        sounds: 21
        spawnflags: 96
        mins: Qt.vector3d(-0.22, -0.22, -0.01)
        maxs: Qt.vector3d(0.22, 0.22, 0.15)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-50, -29, 0)
    }

    Water {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-4.16, -2.4, 14.4)
        maxs: Qt.vector3d(1.92, -1.12, 20.16)
    }

    PushTrigger {
        brush: map.model_6
        movedir: Qt.vector3d(0, 0, -1)
        speed: 4
        mins: Qt.vector3d(-1.76, 1.6, 19.04)
        maxs: Qt.vector3d(-0.8, 2.24, 27.36)
    }

    EnvSound {
        position: Qt.vector3d(-1.6, 3.52, 17.28)
        radius: 6.4
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-4.48, 4.8, -2.24)
        radius: 1.28
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(6.56, 0.96, 12.96)
        radius: 2.56
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(8, 3.52, 6.56)
        radius: 6.4
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(7.68, 2.08, 8.96)
        radius: 2.56
        roomtype: 21
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.76, -0.96, 18.4)
        message: "ambience/flies.wav"
        looped: true
        health: 10
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 2
        mins: Qt.vector3d(-1.92, -2.08, 17.6)
        maxs: Qt.vector3d(-1.28, -1.16, 19.04)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 2
        mins: Qt.vector3d(-3.52, -2.08, 17.49)
        maxs: Qt.vector3d(-2.24, -1.16, 19.04)
    }

    ChangeLevelTrigger {
        body: map.model_9
        nextMap: "c2a4a"
        landmark: "lm1"
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(-7.36, 1.28, 0.96)
    }

    Water {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#212910"
        fogDensity: 0.1025
        rendermode: 2
        renderamt: 210
        mins: Qt.vector3d(0.64, -1.28, -3.36)
        maxs: Qt.vector3d(6.4, -0.4, 4.48)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bubbles {
        body: map.model_13
        density: 2
        frequency: 2
        mins: Qt.vector3d(4.16, -1.04, 1.44)
        maxs: Qt.vector3d(4.32, -0.4, 1.76)
    }

    Bubbles {
        body: map.model_14
        density: 2
        frequency: 1
        mins: Qt.vector3d(4.16, -1.04, 0.8)
        maxs: Qt.vector3d(4.32, -0.4, 1.12)
    }

    Door {
        body: map.model_15
        targetname: "towerwater"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.02
        lip: 0.04
        spawnflags: 32
        mins: Qt.vector3d(-4.36, 0.74, -3.62)
        maxs: Qt.vector3d(-4.32, 1.1, -3.6)
    }

    ChangeLevelTrigger {
        body: map.model_16
        nextMap: "c2a3e"
        landmark: "c2a3d4"
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.2, 1.28, 3.36)
        message: "ambience/crickets.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ScientistDead {
        position: Qt.vector3d(0.1, 0.16, 0.4)
        eulerRotation: Qt.vector3d(0, 95, 0)
        modelBody: -1
    }

    InfoDecal {
        position: Qt.vector3d(-0.01, 0, 0.4)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.32, 0, 0.88)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.23, 0, -0.39)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.65, 0, 0.23)
        source: "decals/_blood5.png"
    }

    ScriptedSequence {
        targetname: "squid2"
        position: Qt.vector3d(-4.16, 0.56, 1.6)
        entity: "squid1"
        moveTo: 2
        radius: 5.12
        angle: 286
    }

    Speaker {
        position: Qt.vector3d(4.64, 1.68, 0.32)
        health: 8
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Speaker {
        position: Qt.vector3d(5.76, 1.68, 15.52)
        health: 6
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-2.24, 1.68, 17.44)
        health: 4
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-3.36, 1.68, -3.68)
        health: 4
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Sprite {
        targetname: "steam1"
        position: Qt.vector3d(-5.12, 8.48, 7.36)
        source: "sprites/ballsmoke.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "steam1"
        position: Qt.vector3d(-4.8, 8.48, 7.36)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    Sprite {
        targetname: "steam2"
        position: Qt.vector3d(-5.12, 8.48, 5.44)
        source: "sprites/ballsmoke.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "steam2"
        position: Qt.vector3d(-4.8, 8.48, 5.44)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    Sprite {
        targetname: "steam3"
        position: Qt.vector3d(-5.12, 8.48, 3.52)
        source: "sprites/ballsmoke.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "steam3"
        position: Qt.vector3d(-4.8, 8.48, 3.52)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    Sprite {
        targetname: "steam4"
        position: Qt.vector3d(-5.12, 8.48, 2.24)
        source: "sprites/ballsmoke.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "steam4"
        position: Qt.vector3d(-4.8, 8.48, 2.24)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    Sprite {
        targetname: "steam5"
        position: Qt.vector3d(-5.12, 8.48, -6.72)
        source: "sprites/ballsmoke.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "steam5"
        position: Qt.vector3d(-4.8, 8.48, -6.72)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    Sprite {
        targetname: "steam6"
        position: Qt.vector3d(-5.12, 8.48, -8)
        source: "sprites/ballsmoke.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "steam6"
        position: Qt.vector3d(-4.8, 8.48, -8)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AutoTrigger {
        target: "bursts_mm"
        position: Qt.vector3d(-1.44, 8.32, -1.44)
        triggerstate: 1
    }

    MultiManager {
        targetname: "bursts_mm"
        position: Qt.vector3d(-1.44, 8.32, -1.12)
        targets: [{ name: "bursts_mm_retrig", delay: 7 }, { name: "steam3#1", delay: 6 }, { name: "steam1#1", delay: 4.5 }, { name: "steam6", delay: 3.3 }, { name: "steam2", delay: 3 }, { name: "steam4", delay: 1 }, { name: "steam3", delay: 0.5 }, { name: "steam5", delay: 0 }, { name: "steam1", delay: 0 }]
    }

    MultiManager {
        targetname: "bursts_mm_retrig"
        position: Qt.vector3d(-1.12, 8.32, -1.12)
        targets: [{ name: "bursts_mm", delay: 0 }]
    }

    EnvSound {
        position: Qt.vector3d(-2.72, 6.56, -2.24)
        radius: 5.12
        roomtype: 25
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.8, 2.4, 3.52)
        message: "ambience/boomer.wav"
        looped: true
        health: 7
        spawnflags: 8
    }

    Sprite {
        targetname: "tele7_sprite1"
        position: Qt.vector3d(6.72, 8.58, 2.9)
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
        targetname: "tele7_sprite2"
        position: Qt.vector3d(6.72, 8.58, 2.9)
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
        targetname: "teleport7_mm1"
        position: Qt.vector3d(7.35, 8.62, 2.91)
        targets: [{ name: "tele7_sprite2", delay: 0 }, { name: "tele7_sprite1", delay: 0 }, { name: "teleport7_beam_chaos#1", delay: 1 }, { name: "teleport7_sound2", delay: 0.5 }, { name: "teleport7_sound", delay: 0 }, { name: "teleport7_spawner", delay: 0.5 }, { name: "teleport7_beam_chaos", delay: 0 }, { name: "teleport7_beams#1", delay: 1 }, { name: "teleport7_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport7_spawner"
        position: Qt.vector3d(6.72, 8.56, 2.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "teleport7_sound"
        position: Qt.vector3d(6.72, 8.76, 2.9)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 6
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "teleport7_sound2"
        position: Qt.vector3d(6.72, 8.92, 2.9)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 6
        spawnflags: 49
    }

    Beam {
        targetname: "teleport7_beam_chaos"
        position: Qt.vector3d(6.72, 8.56, 2.88)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "teleport_beam_chaos"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1.5
        rendercolor: "#00ff00"
        spawnflags: 34
    }

    Sprite {
        targetname: "tele8_sprite1"
        position: Qt.vector3d(4.48, 10.18, -2.22)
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
        targetname: "tele8_sprite2"
        position: Qt.vector3d(4.48, 10.18, -2.22)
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
        targetname: "teleport8_mm1"
        position: Qt.vector3d(5.11, 10.22, -2.21)
        targets: [{ name: "teleport8_sound2", delay: 0.5 }, { name: "teleport8_sound", delay: 0 }, { name: "teleport8_spawner", delay: 0.5 }, { name: "tele8_sprite2", delay: 0 }, { name: "tele8_sprite1", delay: 0 }, { name: "teleport8_beam_chaos#1", delay: 1 }, { name: "teleport8_beam_chaos", delay: 0 }, { name: "teleport8_beams#1", delay: 1 }, { name: "teleport8_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport8_spawner"
        position: Qt.vector3d(4.48, 10.16, -2.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "teleport8_sound"
        position: Qt.vector3d(4.48, 10.36, -2.22)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 6
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "teleport8_sound2"
        position: Qt.vector3d(4.48, 10.52, -2.22)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 6
        spawnflags: 49
    }

    Beam {
        targetname: "teleport8_beam_chaos"
        position: Qt.vector3d(4.48, 10.16, -2.24)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "teleport_beam_chaos"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1.5
        rendercolor: "#00ff00"
        spawnflags: 34
    }

    OnceTrigger {
        body: map.model_18
        target: "teleport7_mm1"
    }

    InfoLandmark {
        targetname: "c2a3d4"
        position: Qt.vector3d(-1.28, 1.92, 22.52)
    }

    OnceTrigger {
        body: map.model_19
        target: "teleport8_mm1"
    }
}
