import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Xen"
    skyname: "neb7"
    chaptertitle: "C4A1TITLE"
    startdark: true
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a1/maps/lightmap.png")
    }

    Assets.C4a1_map {
        id: map
    }

    Assets.C4a1_map_hull0 {
        id: hull
    }

    Assets.C4a1_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a1/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#321c19"
        fogDensity: 0.1675
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, 135, 0)
    }

    Rotating {
        body: map.model_1
        position: Qt.vector3d(-5.92, 6.96, 9.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 15
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_2
        position: Qt.vector3d(-1.6, 14.96, -3.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 3
    }

    Rotating {
        body: map.model_3
        position: Qt.vector3d(-5.92, 8.16, 9.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 3
    }

    Rotating {
        body: map.model_4
        position: Qt.vector3d(4.64, 10.4, 2.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 15
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_5
        position: Qt.vector3d(-1.6, 12.48, -3.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_6
        position: Qt.vector3d(4.56, 13.28, 2.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Train {
        body: map.model_7
        targetname: "p1_1"
        target: "pulse1_1a"
        position: Qt.vector3d(-14.64, 8.24, 11.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.72, -0.08, -0.8)
        maxs: Qt.vector3d(0.72, 0.08, 0.8)
    }

    Train {
        body: map.model_8
        targetname: "p1_2"
        target: "pulse1_2a"
        position: Qt.vector3d(-14.64, 8.24, 11.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.72, -0.08, -0.8)
        maxs: Qt.vector3d(0.72, 0.08, 0.8)
    }

    MultiManager {
        targetname: "p1_o"
        position: Qt.vector3d(-15.36, 6.72, 12.8)
        targets: [{ name: "p2_2", delay: 1 }, { name: "p2_1", delay: 1 }, { name: "p1_2", delay: 0 }, { name: "p1_1", delay: 0 }, { name: "p3_2", delay: 2.4 }, { name: "p3_1", delay: 2.4 }]
    }

    Train {
        body: map.model_9
        targetname: "p3_1"
        target: "pulse3_1a"
        position: Qt.vector3d(-16.02, 8.24, 11.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.78, -0.08, -0.82)
        maxs: Qt.vector3d(0.78, 0.08, 0.82)
    }

    Train {
        body: map.model_10
        targetname: "p3_2"
        target: "pulse3_2a"
        position: Qt.vector3d(-16.02, 8.24, 11.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.78, -0.08, -0.82)
        maxs: Qt.vector3d(0.78, 0.08, 0.82)
    }

    AutoTrigger {
        target: "p1_o"
        position: Qt.vector3d(-16, 6.72, 12.8)
        triggerstate: 1
        delay: 2
        spawnflags: 1
    }

    PathCorner {
        targetname: "pulse3_1a"
        target: "pulse3_1b"
        position: Qt.vector3d(-5.92, 3.44, 9.74)
        spawnflags: 2
    }

    PathCorner {
        targetname: "pulse3_1b"
        target: "pulse3_1a"
        position: Qt.vector3d(-5.92, 20.4, 9.42)
    }

    PathCorner {
        targetname: "pulse3_2b"
        target: "pulse3_2a"
        position: Qt.vector3d(-5.92, 20.39, 8.66)
        message: "spurt_3"
    }

    PathCorner {
        targetname: "pulse3_2a"
        target: "pulse3_2b"
        position: Qt.vector3d(-5.92, 3.43, 8.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "pulse1_2a"
        target: "pulse1_2b"
        position: Qt.vector3d(4.66, 3.43, 4.04)
        spawnflags: 2
    }

    PathCorner {
        targetname: "pulse1_2b"
        target: "pulse1_2a"
        position: Qt.vector3d(4.66, 20.4, 3.08)
    }

    PathCorner {
        targetname: "pulse1_1b"
        target: "pulse1_1a"
        position: Qt.vector3d(4.66, 20.4, 2.32)
        message: "spurt_2"
    }

    PathCorner {
        targetname: "pulse1_1a"
        target: "pulse1_1b"
        position: Qt.vector3d(4.66, 3.43, 1.36)
        spawnflags: 2
    }

    Player {
        id: player
        position: Qt.vector3d(-19.4, 17.04, -1)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_11
        target: "off"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 8
        spawnflags: 256
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(2.32, -0.8, 2.08)
        maxs: Qt.vector3d(2.36, 0, 2.88)
    }

    Sprite {
        targetname: "spurt_3"
        position: Qt.vector3d(-5.92, 21.04, 9.04)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 128
        rendercolor: "#301ed0"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "spurt_3"
        position: Qt.vector3d(-6.4, 15.52, 1.76)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 6
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "spurt_1"
        position: Qt.vector3d(-1.64, 18.48, -5.12)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 8
        spawnflags: 40
    }

    Sprite {
        targetname: "spurt_1"
        position: Qt.vector3d(-1.64, 21, -3.04)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 3
        framerate: 20
        rendermode: 5
        renderamt: 128
        rendercolor: "#301ed0"
        spawnflags: 2
    }

    Sprite {
        targetname: "spurt_2"
        position: Qt.vector3d(4.64, 21.12, 2.72)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 128
        rendercolor: "#301ed0"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "spurt_2"
        position: Qt.vector3d(2.24, 15.36, -0.48)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 8
        spawnflags: 40
    }

    Shake {
        targetname: "spurt_1"
        position: Qt.vector3d(-1.92, 20.32, -3.04)
        amplitude: 2
        frequency: 10
        duration: 1
        radius: 18
    }

    Shake {
        targetname: "spurt_2"
        position: Qt.vector3d(4.4, 20.32, 2.4)
        amplitude: 2
        frequency: 10
        duration: 1
        radius: 18
    }

    Shake {
        targetname: "spurt_3"
        position: Qt.vector3d(-6.24, 20.32, 8.64)
        amplitude: 2
        frequency: 10
        duration: 1
        radius: 12
    }

    AmbientGeneric {
        targetname: "spurt_3"
        position: Qt.vector3d(-4.72, 10.72, 7.92)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 8
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "spurt_1"
        position: Qt.vector3d(-1.6, 10.64, -0.32)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 6
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "spurt_2"
        position: Qt.vector3d(1.76, 10.56, 4.16)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 6
        spawnflags: 40
    }

    EnvSound {
        position: Qt.vector3d(-19.36, 17.28, -0.64)
        radius: 2.56
        roomtype: 22
    }

    XenPlantLight {
        target: "1"
        position: Qt.vector3d(-9.6, -1.28, -0.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "3"
        position: Qt.vector3d(-7.52, -1.28, 3.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "4"
        position: Qt.vector3d(-7.68, -1.28, 7.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "5"
        position: Qt.vector3d(-4.48, -1.28, 9.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "7"
        position: Qt.vector3d(3.8, -1.28, 9.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "11"
        position: Qt.vector3d(4.4, -1.28, 4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "9"
        position: Qt.vector3d(7.76, -1.28, 3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "14"
        position: Qt.vector3d(0.64, -1.28, -2.48)
        eulerRotation: Qt.vector3d(0, -45, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        target: "16"
        position: Qt.vector3d(-3.68, -1.28, -4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    XenPlantLight {
        position: Qt.vector3d(-4.64, 1.52, -2.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    XenPlantLight {
        position: Qt.vector3d(1.92, 1.52, -4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    LightSpot {
        targetname: "16"
        position: Qt.vector3d(-3.68, -0.56, -4.64)
        style: 32
    }

    LightSpot {
        targetname: "14"
        position: Qt.vector3d(0.64, -0.56, -2.48)
        style: 33
    }

    LightSpot {
        targetname: "1"
        position: Qt.vector3d(-9.6, -0.56, -0.64)
        style: 34
    }

    LightSpot {
        targetname: "3"
        position: Qt.vector3d(-7.52, -0.56, 3.2)
        style: 35
    }

    LightSpot {
        targetname: "4"
        position: Qt.vector3d(-7.68, -0.56, 7.92)
        style: 36
    }

    LightSpot {
        targetname: "5"
        position: Qt.vector3d(-4.48, -0.56, 9.76)
        style: 37
    }

    LightSpot {
        targetname: "7"
        position: Qt.vector3d(3.8, -0.56, 9.72)
        style: 38
    }

    LightSpot {
        targetname: "9"
        position: Qt.vector3d(7.76, -0.56, 3.68)
        style: 39
    }

    LightSpot {
        targetname: "11"
        position: Qt.vector3d(4.4, -0.56, 4.8)
        style: 40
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
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, 135, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, 135, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, 135, 0)
    }

    ChangeLevelTrigger {
        body: map.model_16
        targetname: "change"
        nextMap: "c4a2"
        landmark: "c4a2"
        spawnflags: 2
    }

    XenPlantLight {
        position: Qt.vector3d(3.92, 1.52, 7.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    XenPlantLight {
        position: Qt.vector3d(-1.92, 1.52, 10.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    XenPlantLight {
        position: Qt.vector3d(3.84, 1.52, -1.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    Breakable {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 8
        spawnflags: 256
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-5.99, -1.28, 7.95)
        maxs: Qt.vector3d(-5.07, -0.15, 8.87)
    }

    MonsterMaker {
        targetname: "dogs"
        position: Qt.vector3d(-9.04, -1.12, 2.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_houndeye"
        monsterComponent: Houndeye {}
        mins: Qt.vector3d(-0.16, 0, -0.16)
        maxs: Qt.vector3d(0.16, 0.36, 0.16)
        monstercount: 2
        maxLiveChildren: 5
        delay: 10000
        spawnflags: 8
    }

    MonsterMaker {
        targetname: "dogs"
        position: Qt.vector3d(-0.48, -1.12, 10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_houndeye"
        monsterComponent: Houndeye {}
        mins: Qt.vector3d(-0.16, 0, -0.16)
        maxs: Qt.vector3d(0.16, 0.36, 0.16)
        monstercount: 2
        maxLiveChildren: 5
        delay: 10000
        spawnflags: 8
    }

    MonsterMaker {
        targetname: "dogs"
        position: Qt.vector3d(6.08, -1.12, 4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_houndeye"
        monsterComponent: Houndeye {}
        mins: Qt.vector3d(-0.16, 0, -0.16)
        maxs: Qt.vector3d(0.16, 0.36, 0.16)
        monstercount: 2
        maxLiveChildren: 5
        delay: 10000
        spawnflags: 8
    }

    MonsterMaker {
        targetname: "dogs"
        position: Qt.vector3d(5.12, -1.12, -0.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_houndeye"
        monsterComponent: Houndeye {}
        mins: Qt.vector3d(-0.16, 0, -0.16)
        maxs: Qt.vector3d(0.16, 0.36, 0.16)
        monstercount: 2
        maxLiveChildren: 5
        delay: 10000
        spawnflags: 8
    }

    Beam {
        targetname: "pb2a"
        position: Qt.vector3d(19.6, 0.24, 7.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "pb_1b"
        lightningEnd: "pb_2b"
        life: 0
        strikeTime: 1
        boltWidth: 40
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#1b9c1b"
    }

    MultiSource {
        targetname: "pt"
        target: "portal"
        position: Qt.vector3d(-2.56, 0.24, 3.04)
    }

    MultiSource {
        targetname: "portal"
        position: Qt.vector3d(-2.32, 0.24, 3.04)
    }

    MultiManager {
        targetname: "portal"
        position: Qt.vector3d(-2.08, 0.24, 3.04)
        targets: [{ name: "sprite", delay: 1 }, { name: "pshake", delay: 0.5 }]
    }

    Beam {
        targetname: "portal"
        position: Qt.vector3d(19.36, 0.24, 8.16)
        source: "sprites/laserbeam.png"
        lightningStart: "pa_1"
        lightningEnd: "pa_2"
        life: 0
        strikeTime: 1
        boltWidth: 100
        noiseAmplitude: 5
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#22bd77"
    }

    Beam {
        targetname: "portal"
        position: Qt.vector3d(19.36, 0.24, 7.84)
        source: "sprites/laserbeam.png"
        lightningStart: "pa_2"
        lightningEnd: "pa_1"
        life: 0
        strikeTime: 1
        boltWidth: 10
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#ebdc56"
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MonsterMaker {
        targetname: "heye_2"
        position: Qt.vector3d(-5.52, 15.12, -15.04)
        eulerRotation: Qt.vector3d(0, 114, 0)
        monstertype: "monster_houndeye"
        monsterComponent: Houndeye {}
        mins: Qt.vector3d(-0.16, 0, -0.16)
        maxs: Qt.vector3d(0.16, 0.36, 0.16)
        monstercount: 2
        maxLiveChildren: 5
        delay: 10000
        spawnflags: 8
    }

    XenHair {
        position: Qt.vector3d(-16.08, 15.84, -11.76)
    }

    XenHair {
        position: Qt.vector3d(-16.96, 15.68, -11.36)
    }

    OnceTrigger {
        body: map.model_20
        target: "heye_1"
        delay: 2
    }

    OnceTrigger {
        body: map.model_21
        target: "heye_2"
        delay: 2
    }

    ScriptedSequence {
        targetname: "vort_1"
        target: "vort_2"
        position: Qt.vector3d(-7.2, 15.2, -12.16)
        entity: "monster_alien_slave"
        play: "downup"
        moveTo: 1
        radius: 5.12
        angle: 180
        delay: 1
        spawnflags: 64
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(-7.12, 15.7, -12.8)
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
        targetname: "tele_sprite2"
        position: Qt.vector3d(-7.12, 15.7, -12.8)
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
        targetname: "heye_1"
        position: Qt.vector3d(-6.88, 15.74, -12.8)
        targets: [{ name: "vort_1", delay: 1.5 }, { name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "teleport_spawner", delay: 0.5 }, { name: "tele_sprite2", delay: 0 }, { name: "tele_sprite1", delay: 0 }, { name: "teleport_beam_chaos#1", delay: 1 }, { name: "teleport_beam_chaos", delay: 0 }, { name: "teleport_beams#1", delay: 1 }, { name: "teleport_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport_spawner"
        position: Qt.vector3d(-7.12, 15.68, -12.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 10000
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(-7.12, 15.88, -12.8)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(-7.12, 16.04, -12.8)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "teleport_beam_chaos"
        position: Qt.vector3d(-7.12, 15.68, -12.8)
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

    ScriptedSequence {
        targetname: "vort_1"
        position: Qt.vector3d(-7.2, 14.86, -15.44)
        radius: 5.12
        angle: 0
        spawnflags: 64
    }

    ScriptedSequence {
        targetname: "vort_1"
        target: "vort_1"
        position: Qt.vector3d(-7.2, 15.04, -14)
        entity: "monster_alien_slave"
        play: "grab"
        moveTo: 1
        radius: 5.12
        angle: 90
        delay: 2
        spawnflags: 64
    }

    Sprite {
        targetname: "ele_sprite1"
        position: Qt.vector3d(-7.44, 15.54, -14.4)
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
        targetname: "ele_sprite2"
        position: Qt.vector3d(-7.44, 15.54, -14.4)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "eleport_spawner"
        position: Qt.vector3d(-7.44, 15.52, -14.4)
        eulerRotation: Qt.vector3d(0, 45, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 10000
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "eleport_sound"
        position: Qt.vector3d(-7.44, 15.72, -14.4)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "eleport_sound2"
        position: Qt.vector3d(-7.44, 15.88, -14.4)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "eleport_beam_chaos"
        position: Qt.vector3d(-7.44, 15.52, -14.4)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "eleport_beam_chaos"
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

    MultiManager {
        targetname: "heye_2"
        position: Qt.vector3d(-7.2, 15.58, -14.4)
        targets: [{ name: "eleport_beams#1", delay: 1 }, { name: "eleport_beam_chaos", delay: 0 }, { name: "eleport_beam_chaos#1", delay: 1 }, { name: "ele_sprite1", delay: 0 }, { name: "ele_sprite2", delay: 0 }, { name: "eleport_sound", delay: 0 }, { name: "eleport_sound2", delay: 0.5 }, { name: "eleport_spawner", delay: 0.5 }]
    }

    HevDead {
        position: Qt.vector3d(-16.16, 15.54, -9.15)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 3
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Beam {
        targetname: "pb2a"
        position: Qt.vector3d(19.6, 0.24, 6.96)
        source: "sprites/laserbeam.png"
        lightningStart: "pb_1b"
        lightningEnd: "pb_2b"
        life: 0
        strikeTime: 1
        boltWidth: 8
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#0d842b"
    }

    OnceTrigger {
        body: map.model_23
        target: "dogs"
        delay: 8
    }

    Door {
        body: map.model_24
        targetname: "sp_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.22
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-3.2, -0.16, 2.88)
        maxs: Qt.vector3d(-2.72, 1.6, 3.36)
    }

    Door {
        body: map.model_25
        targetname: "sp_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.1
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-2.24, -0.16, 5.12)
        maxs: Qt.vector3d(-1.76, 1.6, 5.6)
    }

    Door {
        body: map.model_26
        targetname: "sp_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.17
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-0.31, -0.16, 2.41)
        maxs: Qt.vector3d(0.15, 1.6, 2.89)
    }

    Door {
        body: map.model_27
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.15
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-3.2, -1.28, 4.8)
        maxs: Qt.vector3d(-2.72, 0.48, 5.28)
    }

    Door {
        body: map.model_28
        targetname: "sp_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.15
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-2.4, -1.28, 2.24)
        maxs: Qt.vector3d(-1.92, 0.96, 2.72)
    }

    Door {
        body: map.model_29
        targetname: "sp_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.2
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-1.36, -1.28, 4.72)
        maxs: Qt.vector3d(-0.72, 1.12, 5.36)
    }

    MultiManager {
        targetname: "pshake"
        position: Qt.vector3d(-1.68, 0.24, 2.4)
        targets: [{ name: "sp_5", delay: 5 }, { name: "sp_4", delay: 3 }, { name: "sp_3", delay: 1.8 }, { name: "sp_2", delay: 1.1 }, { name: "sp_1", delay: 0.2 }]
    }

    Door {
        body: map.model_30
        targetname: "sp_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.11
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-2.88, -1.28, 6.4)
        maxs: Qt.vector3d(-2.24, 0.48, 7.04)
    }

    Door {
        body: map.model_31
        targetname: "sp_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.14
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(0.64, -1.28, 1.28)
        maxs: Qt.vector3d(1.28, 0.48, 1.92)
    }

    Door {
        body: map.model_32
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.11
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-2.56, -0.16, 0.96)
        maxs: Qt.vector3d(-2.08, 1.6, 1.44)
    }

    Door {
        body: map.model_33
        targetname: "sp_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.12
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(0.79, -1.28, 3.53)
        maxs: Qt.vector3d(1.25, 0.48, 4.06)
    }

    Door {
        body: map.model_34
        targetname: "sp_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.1
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-4.45, -1.28, 3.32)
        maxs: Qt.vector3d(-3.99, 0.96, 3.85)
    }

    Door {
        body: map.model_35
        targetname: "sp_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.16
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-4.64, -1.28, 5.55)
        maxs: Qt.vector3d(-4.18, 1.12, 6.08)
    }

    Door {
        body: map.model_36
        targetname: "sp_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.13
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-3.68, -0.16, 5.76)
        maxs: Qt.vector3d(-3.2, 1.6, 6.24)
    }

    Door {
        body: map.model_37
        targetname: "sp_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.13
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-0.16, -0.16, 3.36)
        maxs: Qt.vector3d(0.32, 1.6, 3.84)
    }

    OnceTrigger {
        body: map.model_38
        target: "dogs"
        delay: 8
    }

    OnceTrigger {
        body: map.model_39
        target: "cam"
    }

    InfoTarget {
        targetname: "bum"
        position: Qt.vector3d(-19.04, 17.3, -1.28)
    }

    AmbientGeneric {
        targetname: "squit"
        position: Qt.vector3d(-17.76, 17.44, -2.56)
        message: "ambience/alien_squit.wav"
        looped: true
        health: 6
        spawnflags: 24
    }

    AmbientGeneric {
        position: Qt.vector3d(-17.28, 17.44, -5.76)
        message: "ambience/alienwind2.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.6, 11.52, 2.72)
        message: "ambience/alienwind2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.52, 17.44, -10.88)
        message: "ambience/alienwind2.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    MultiManager {
        targetname: "cam"
        position: Qt.vector3d(-17.76, 17.46, -2.08)
        targets: [{ name: "cdplay", delay: 0 }, { name: "voice", delay: 1 }, { name: "squit#3", delay: 13 }, { name: "squit#2", delay: 8 }, { name: "squit#1", delay: 5 }, { name: "squit", delay: 1 }]
    }

    Healthkit {
        position: Qt.vector3d(-1.92, -1.28, -1.12)
    }

    Door {
        body: map.model_40
        targetname: "sp_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.13
        lip: 0
        wait: -1
        spawnflags: 1
        mins: Qt.vector3d(-0.24, -0.16, 5.68)
        maxs: Qt.vector3d(0.24, 1.6, 6.16)
    }

    Fade {
        targetname: "fade"
        position: Qt.vector3d(-18.16, 17.24, -1.04)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 3
        spawnflags: 1
    }

    AutoTrigger {
        target: "fade"
        position: Qt.vector3d(-18.16, 17.4, -0.72)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    XenHair {
        position: Qt.vector3d(-6.56, 14.79, -15.6)
    }

    XenHair {
        position: Qt.vector3d(-5.76, 15.02, -13.6)
    }

    XenHair {
        position: Qt.vector3d(-5.56, 14.98, -14.04)
    }

    MultiManager {
        targetname: "go"
        position: Qt.vector3d(19.36, -0.64, 21.92)
        targets: [{ name: "flash_3#1", delay: 1.3 }, { name: "flash_1#1", delay: 1.2 }, { name: "zap_1", delay: 0 }, { name: "blocker", delay: 0 }, { name: "flash_3", delay: 0.8 }, { name: "flash_1", delay: 0.5 }, { name: "flash_2", delay: 1.5 }, { name: "zap_2", delay: 0 }, { name: "change", delay: 4 }]
    }

    Fade {
        targetname: "flash_1"
        position: Qt.vector3d(18.88, -0.72, 20.16)
        rendercolor: "#5cad2c"
        renderamt: 200
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_2"
        position: Qt.vector3d(19.52, -0.72, 20.16)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 8
        duration: 0.5
    }

    Fade {
        targetname: "flash_3"
        position: Qt.vector3d(18.88, -0.72, 19.84)
        rendercolor: "#1fa96b"
        renderamt: 255
        holdtime: 0.1
        duration: 0.5
        spawnflags: 1
    }

    WallToggle {
        body: map.model_41
        targetname: "blocker"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.4, -0.96, 3.12)
        maxs: Qt.vector3d(-1.12, 0.32, 4.56)
    }

    LightSpot {
        targetname: "17"
        position: Qt.vector3d(-4.64, 0.88, -2.56)
        style: 41
    }

    LightSpot {
        targetname: "6"
        position: Qt.vector3d(-1.92, 0.88, 10.88)
        style: 42
    }

    PathCorner {
        targetname: "a"
        target: "b"
        position: Qt.vector3d(-6.56, 0.96, 13.76)
        speed: 2
    }

    PathCorner {
        targetname: "b"
        target: "c"
        position: Qt.vector3d(-9.6, -0.32, 10.4)
    }

    PathCorner {
        targetname: "c"
        target: "d"
        position: Qt.vector3d(-11.36, -3.04, 7.36)
    }

    PathCorner {
        targetname: "d"
        target: "e"
        position: Qt.vector3d(-13.44, -5.76, 3.52)
    }

    PathCorner {
        targetname: "e"
        target: "f"
        position: Qt.vector3d(-12.8, -3.84, -0.32)
    }

    PathCorner {
        targetname: "f"
        target: "g"
        position: Qt.vector3d(-11.36, 0.16, -3.84)
        speed: 1
    }

    PathCorner {
        targetname: "g"
        target: "h"
        position: Qt.vector3d(-8, 0.8, -7.36)
        speed: 1
    }

    PathCorner {
        targetname: "h"
        target: "i"
        position: Qt.vector3d(-3.36, 0.8, -9.28)
        speed: 2
    }

    PathCorner {
        targetname: "i"
        target: "j"
        position: Qt.vector3d(8.32, 0.16, -13.92)
    }

    PathCorner {
        targetname: "j"
        target: "k"
        position: Qt.vector3d(13.28, -0.96, -8.32)
    }

    PathCorner {
        targetname: "k"
        target: "l"
        position: Qt.vector3d(15.04, -2.24, -2.08)
    }

    PathCorner {
        targetname: "l"
        target: "m"
        position: Qt.vector3d(15.68, -5.28, 2.08)
    }

    PathCorner {
        targetname: "m"
        target: "n"
        position: Qt.vector3d(14.08, -5.28, 7.52)
    }

    PathCorner {
        targetname: "n"
        target: "o"
        position: Qt.vector3d(9.92, -2.08, 11.04)
    }

    PathCorner {
        targetname: "o"
        target: "p"
        position: Qt.vector3d(4.16, 0.8, 13.76)
        speed: 1
    }

    PathCorner {
        targetname: "p"
        target: "a"
        position: Qt.vector3d(-3.04, 0.96, 16)
    }

    Train {
        body: map.model_42
        targetname: "sss"
        target: "a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        mins: Qt.vector3d(9.76, 5.92, -5.28)
        maxs: Qt.vector3d(12.32, 6.4, -2.56)
    }

    Train {
        body: map.model_43
        targetname: "sss"
        target: "i"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        mins: Qt.vector3d(13.76, 5.92, -4.48)
        maxs: Qt.vector3d(15.52, 6.4, -2.72)
    }

    AutoTrigger {
        target: "sss"
        position: Qt.vector3d(17.12, 3.68, 22.56)
        triggerstate: 1
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-15.84, 8.16, 10.8)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p3_1"
        lightningEnd: "p3_2"
        life: 0
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        radius: 2.56
        rendercolor: "#1478c8"
        spawnflags: 9
    }

    Beam {
        position: Qt.vector3d(-14.4, 8.16, 10.72)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_1"
        lightningEnd: "p1_2"
        life: 0
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        radius: 2.56
        rendercolor: "#1478c8"
        spawnflags: 9
    }

    MultiManager {
        targetname: "relay_2"
        position: Qt.vector3d(6.48, -0.04, 13.84)
        targets: [{ name: "heal_2", delay: 0 }]
    }

    MultiManager {
        targetname: "heal_2"
        position: Qt.vector3d(6.48, -0.04, 14.32)
        targets: [{ name: "hs1_3", delay: 1 }, { name: "hs1_2", delay: 0.5 }, { name: "hs1_1", delay: 0 }, { name: "relay_2", delay: 2 }]
    }

    AutoTrigger {
        target: "heal_2"
        position: Qt.vector3d(6.8, 0.2, 14.08)
        triggerstate: 1
        spawnflags: 1
    }

    Trigger {
        body: map.model_44
    }

    OnceTrigger {
        body: map.model_45
        target: "dogs"
        delay: 8
    }

    PathTrack {
        targetname: "1bug"
        target: "1bug01"
        position: Qt.vector3d(-1.68, -0.32, 1.12)
        altpath: "1bstop_1a"
        speed: 3
    }

    PathTrack {
        targetname: "1bstop_1a"
        target: "1bstop_1b"
        position: Qt.vector3d(-2.54, 0.08, 1.66)
        speed: 1
    }

    PathTrack {
        targetname: "1bstop_1b"
        target: "1bstop_1c"
        position: Qt.vector3d(-2.74, -0.08, 2.46)
        speed: 1
    }

    PathTrack {
        targetname: "1bstop_1c"
        target: "1bstop_1d"
        position: Qt.vector3d(-3.22, 0.2, 1.94)
        speed: 0.8
    }

    PathTrack {
        targetname: "1bug01"
        target: "1bug02a"
        position: Qt.vector3d(-3.28, -0.32, 3.12)
        netname: "1beam"
        speed: 3
    }

    Sprite {
        targetname: "1blight_1a"
        position: Qt.vector3d(-3.76, -0.66, 2.08)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 20
        rendermode: 5
        renderamt: 190
        rendercolor: "#c89d1c"
        spawnflags: 1
    }

    PathTrack {
        targetname: "1bug02a"
        target: "1bug_02"
        position: Qt.vector3d(-4.08, -0.32, 2.4)
        speed: 3
    }

    PathCorner {
        targetname: "1bt_1"
        target: "1bt_2"
        position: Qt.vector3d(-3.76, -0.72, 2.08)
    }

    PathTrack {
        targetname: "1bstop_1d"
        target: "1bstop_1e"
        position: Qt.vector3d(-3.38, 0.12, 2.7)
        altpath: "1bstop_1a"
        speed: 0.5
    }

    PathTrack {
        targetname: "1bstop_1e"
        target: "1bstop_1f"
        position: Qt.vector3d(-3.74, -0.68, 2.08)
    }

    MultiManager {
        targetname: "1b_1a"
        position: Qt.vector3d(-4, 0.88, 1.84)
        targets: [{ name: "1bclaw_1", delay: 0 }, { name: "1bug", delay: 0 }]
    }

    PathTrack {
        targetname: "1bstop_1f"
        position: Qt.vector3d(-3.79, -0.68, 2.08)
        netname: "1b_1b"
    }

    RotatingDoor {
        body: map.model_46
        targetname: "1bclaw_1"
        position: Qt.vector3d(-3.76, -0.71, 2.06)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        killtarget: "drip_3"
        spawnflags: 184
    }

    RotatingDoor {
        body: map.model_47
        targetname: "1bclaw_1"
        position: Qt.vector3d(-3.76, -0.71, 2.1)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 186
    }

    RotatingDoor {
        body: map.model_48
        targetname: "1bclaw_1"
        position: Qt.vector3d(-3.73, -0.71, 2.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 120
    }

    RotatingDoor {
        body: map.model_49
        targetname: "1bclaw_1"
        position: Qt.vector3d(-3.79, -0.71, 2.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 122
    }

    Button {
        body: map.model_50
        targetname: "1bkill_1"
        target: "1b_1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        killtarget: "1bkill_1"
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.92, -0.72, 1.92)
        maxs: Qt.vector3d(-3.6, -0.48, 2.24)
    }

    MultiManager {
        targetname: "1b_1b"
        position: Qt.vector3d(-4.16, 0.88, 1.68)
        targets: [{ name: "allgo", delay: 3 }, { name: "1blight_1a", delay: 1 }, { name: "pshake_1", delay: 1 }, { name: "1bsound_1", delay: 1 }, { name: "1bsprite_1", delay: 2 }, { name: "1btrain_1", delay: 1 }, { name: "1beam_1", delay: 1 }, { name: "1bclaw_1", delay: 0 }]
    }

    LightSpot {
        targetname: "1blight_1a"
        position: Qt.vector3d(-3.76, -0.4, 2.08)
        style: 43
        spawnflags: 1
    }

    PathTrack {
        targetname: "1bug_02"
        target: "1bug03"
        position: Qt.vector3d(-4.56, -0.32, 4.16)
        speed: 3
    }

    PathTrack {
        targetname: "1bug03"
        target: "1bug04"
        position: Qt.vector3d(-3.44, 0.32, 7.28)
        speed: 3
    }

    PathTrack {
        targetname: "1bug04"
        target: "1bug05"
        position: Qt.vector3d(-1.68, -0.32, 7.04)
        speed: 3
    }

    PathTrack {
        targetname: "1bug05"
        target: "1bug06"
        position: Qt.vector3d(0.4, 0.96, 6.24)
        speed: 3
    }

    PathTrack {
        targetname: "1bug06"
        target: "1bug07"
        position: Qt.vector3d(0.76, 0.44, 3.88)
        speed: 3
    }

    PathTrack {
        targetname: "1bug07"
        target: "1bug"
        position: Qt.vector3d(0.24, -0.44, 1.92)
        speed: 3
    }

    PathTrack {
        targetname: "bug03"
        target: "bug04"
        position: Qt.vector3d(0.8, -0.8, 2.16)
        speed: 3
    }

    PathTrack {
        targetname: "bug04"
        target: "bug05"
        position: Qt.vector3d(-1.76, -0.32, 1.04)
        speed: 3
    }

    PathTrack {
        targetname: "bug05"
        target: "bug06"
        position: Qt.vector3d(-3.84, -0.32, 1.84)
        speed: 3
    }

    PathTrack {
        targetname: "bug06"
        target: "bug07"
        position: Qt.vector3d(-4.64, -0.32, 4.08)
        speed: 3
    }

    PathTrack {
        targetname: "bug07"
        target: "bug"
        position: Qt.vector3d(-3.36, 0.32, 7.36)
        speed: 3
    }

    PathTrack {
        targetname: "bug"
        target: "bug01"
        position: Qt.vector3d(-1.76, -0.32, 6.96)
        altpath: "bstop_1a"
        speed: 3
    }

    PathTrack {
        targetname: "bstop_1a"
        target: "bstop_1b"
        position: Qt.vector3d(-0.84, -0.32, 6.88)
        altpath: "bstop_1a"
        speed: 1
    }

    PathTrack {
        targetname: "bstop_1b"
        target: "bstop_1c"
        position: Qt.vector3d(-0.64, 0.8, 6.08)
        altpath: "bstop_1a"
        speed: 1
    }

    PathTrack {
        targetname: "bstop_1c"
        target: "bstop_1d"
        position: Qt.vector3d(-0.16, 1.08, 6.6)
        altpath: "bstop_1a"
        speed: 0.8
    }

    PathTrack {
        targetname: "bug01"
        target: "bug02a"
        position: Qt.vector3d(-0.16, 0.08, 4.96)
        netname: "beam"
        speed: 3
    }

    PathTrack {
        targetname: "bug02a"
        target: "bug_02"
        position: Qt.vector3d(0.64, 0.96, 5.68)
        speed: 3
    }

    PathTrack {
        targetname: "bstop_1d"
        target: "bstop_1e"
        position: Qt.vector3d(0, 1.08, 5.84)
        altpath: "bstop_1a"
        speed: 0.5
    }

    MultiManager {
        targetname: "b_1a"
        position: Qt.vector3d(0.56, 0.88, 6.24)
        targets: [{ name: "bclaw_1", delay: 0 }, { name: "bug", delay: 0 }]
    }

    PathTrack {
        targetname: "bug_02"
        target: "bug03"
        position: Qt.vector3d(1.4, -0.56, 3.72)
        speed: 3
    }

    PathTrack {
        targetname: "2bug"
        target: "2bug01"
        position: Qt.vector3d(-1.84, -0.32, 7.04)
        altpath: "2bstop_1a"
        speed: 3
    }

    PathTrack {
        targetname: "2bstop_1a"
        target: "2bstop_1b"
        position: Qt.vector3d(-2.48, 0.48, 7.04)
        speed: 1
    }

    PathTrack {
        targetname: "2bstop_1b"
        target: "2bstop_1c"
        position: Qt.vector3d(-2.96, 0.32, 6.48)
        speed: 1
    }

    PathTrack {
        targetname: "2bstop_1c"
        target: "2bstop_1d"
        position: Qt.vector3d(-2.96, 0.68, 6.96)
        speed: 0.6
    }

    PathTrack {
        targetname: "2bug01"
        target: "2bug02a"
        position: Qt.vector3d(-3.44, 0.08, 5.04)
        netname: "2beam"
        speed: 3
    }

    Sprite {
        targetname: "2blight_1a"
        position: Qt.vector3d(-3.6, -0.02, 7.28)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 20
        rendermode: 5
        renderamt: 190
        rendercolor: "#c89d1c"
        spawnflags: 1
    }

    PathTrack {
        targetname: "2bug02a"
        target: "2bug_02"
        position: Qt.vector3d(-4.24, 0.24, 5.76)
        speed: 3
    }

    PathTrack {
        targetname: "2bstop_1d"
        target: "2bstop_1e"
        position: Qt.vector3d(-3.52, 0.68, 6.64)
        altpath: "2bstop_1a"
        speed: 1
    }

    PathTrack {
        targetname: "2bstop_1e"
        target: "2bstop_1f"
        position: Qt.vector3d(-3.57, -0.04, 7.28)
    }

    MultiManager {
        targetname: "2b_1a"
        position: Qt.vector3d(-3.92, -0.08, 7.6)
        targets: [{ name: "2bclaw_1", delay: 0 }, { name: "2bug", delay: 0 }]
    }

    PathTrack {
        targetname: "2bstop_1f"
        position: Qt.vector3d(-3.63, -0.04, 7.28)
        netname: "2b_1b"
    }

    RotatingDoor {
        body: map.model_51
        targetname: "2bclaw_1"
        position: Qt.vector3d(-3.6, -0.07, 7.3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 186
    }

    RotatingDoor {
        body: map.model_52
        targetname: "2bclaw_1"
        position: Qt.vector3d(-3.6, -0.07, 7.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        killtarget: "drip_1"
        spawnflags: 184
    }

    RotatingDoor {
        body: map.model_53
        targetname: "2bclaw_1"
        position: Qt.vector3d(-3.57, -0.07, 7.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 120
    }

    RotatingDoor {
        body: map.model_54
        targetname: "2bclaw_1"
        position: Qt.vector3d(-3.63, -0.07, 7.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 122
    }

    Button {
        body: map.model_55
        targetname: "2bkill_1"
        target: "2b_1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        killtarget: "2bkill_1"
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.76, -0.08, 7.12)
        maxs: Qt.vector3d(-3.44, 0.16, 7.44)
    }

    MultiManager {
        targetname: "2b_1b"
        position: Qt.vector3d(-4.08, -0.08, 7.76)
        targets: [{ name: "allgo", delay: 3 }, { name: "2btrain_1", delay: 1 }, { name: "2bsprite_1", delay: 2 }, { name: "2bsound_1", delay: 1 }, { name: "pshake_1", delay: 1 }, { name: "2blight_1a", delay: 1 }, { name: "2beam_1", delay: 1 }, { name: "2bclaw_1", delay: 0 }]
    }

    PathTrack {
        targetname: "2bug_02"
        target: "2bug03"
        position: Qt.vector3d(-4.72, -0.32, 4)
        speed: 3
    }

    PathTrack {
        targetname: "2bug06"
        target: "2bug07"
        position: Qt.vector3d(1.08, -0.48, 4.16)
        speed: 3
    }

    PathTrack {
        targetname: "2bug07"
        target: "2bug"
        position: Qt.vector3d(-0.36, -0.56, 5.2)
        speed: 3
    }

    PathTrack {
        targetname: "2bug03"
        target: "2bug04"
        position: Qt.vector3d(-3.92, -0.32, 2.08)
        speed: 3
    }

    PathTrack {
        targetname: "2bug04"
        target: "2bug05"
        position: Qt.vector3d(-1.84, -0.32, 1.12)
        speed: 3
    }

    PathTrack {
        targetname: "2bug05"
        target: "2bug06"
        position: Qt.vector3d(0.24, -0.32, 1.92)
        speed: 3
    }

    TrackTrain {
        body: map.model_56
        target: "btrap_1"
        position: Qt.vector3d(21.78, 3.89, 8.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        startspeed: 5
        height: 0.04
        wheels: 1.28
        bank: 180
        volume: 10
        spawnflags: 10
    }

    TrackTrain {
        body: map.model_57
        target: "1btrap_1"
        position: Qt.vector3d(21.78, 3.89, 8.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        startspeed: 5
        height: 0.04
        wheels: 1.28
        bank: 180
        volume: 10
        spawnflags: 10
    }

    TrackTrain {
        body: map.model_58
        target: "2btrap_1"
        position: Qt.vector3d(21.78, 3.89, 8.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        startspeed: 5
        height: 0.04
        wheels: 1.28
        bank: 180
        volume: 10
        spawnflags: 10
    }

    InfoLandmark {
        targetname: "c4a2"
        position: Qt.vector3d(-1.84, 0, 3.92)
    }

    TransitionTrigger {
        body: map.model_59
        targetname: "c4a2"
    }

    Light {
        targetname: "psp_1"
        position: Qt.vector3d(-1.76, -0.32, 3.88)
        style: 44
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_60
        target: "go"
        master: "chg_1"
    }

    AmbientGeneric {
        targetname: "bigsound_1"
        position: Qt.vector3d(-1.76, -0.08, 3.88)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "psp_1"
        position: Qt.vector3d(-1.76, -0.48, 3.88)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    Sprite {
        targetname: "psp_1"
        position: Qt.vector3d(-1.72, -0.48, 3.88)
        source: "sprites/portal1.png"
        frameCount: 30
        spriteScale: 0.7
        framerate: 10
        rendermode: 5
        renderamt: 210
        rendercolor: "#000000"
        renderfx: 4
    }

    Sprite {
        targetname: "psp_0"
        position: Qt.vector3d(-1.76, 0.08, 3.88)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
    }

    Sprite {
        targetname: "psp_1"
        position: Qt.vector3d(-1.76, -0.87, 3.88)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
    }

    InfoTarget {
        targetname: "pa_2"
        position: Qt.vector3d(-1.76, 0.07, 3.88)
    }

    Sprite {
        targetname: "blight_1a"
        position: Qt.vector3d(0.48, 0.38, 6)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 20
        rendermode: 5
        renderamt: 190
        rendercolor: "#c89d1c"
        spawnflags: 1
    }

    PathCorner {
        targetname: "bt_1"
        target: "bt_2"
        position: Qt.vector3d(0.48, 0.32, 6)
    }

    PathTrack {
        targetname: "bstop_1e"
        target: "bstop_1f"
        position: Qt.vector3d(0.46, 0.36, 6)
    }

    PathTrack {
        targetname: "bstop_1f"
        position: Qt.vector3d(0.51, 0.36, 6)
        netname: "b_1b"
    }

    RotatingDoor {
        body: map.model_61
        targetname: "bclaw_1"
        position: Qt.vector3d(0.48, 0.33, 6.02)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 186
    }

    RotatingDoor {
        body: map.model_62
        targetname: "bclaw_1"
        position: Qt.vector3d(0.48, 0.33, 5.98)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        killtarget: "drip_2"
        spawnflags: 184
    }

    RotatingDoor {
        body: map.model_63
        targetname: "bclaw_1"
        position: Qt.vector3d(0.45, 0.33, 6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 122
    }

    RotatingDoor {
        body: map.model_64
        targetname: "bclaw_1"
        position: Qt.vector3d(0.51, 0.33, 6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        wait: -1
        spawnflags: 120
    }

    Button {
        body: map.model_65
        targetname: "bkill_1"
        target: "b_1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        killtarget: "bkill_1"
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.32, 0.32, 5.84)
        maxs: Qt.vector3d(0.64, 0.56, 6.16)
    }

    InfoTarget {
        targetname: "pb_1a"
        position: Qt.vector3d(-4.66, 0.24, 4.08)
    }

    Sprite {
        targetname: "pb1a"
        position: Qt.vector3d(-4.64, 0.24, 4.08)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 180
        rendercolor: "#bdc745"
        renderfx: 14
    }

    AmbientGeneric {
        targetname: "pb1a"
        position: Qt.vector3d(-4.08, 0.16, 4.08)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(-1.44, 0.4, 4.64)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(-1.28, 0.4, 4.64)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "1bsound_1"
        position: Qt.vector3d(-3.76, -0.48, 2.1)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 10
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "1bsound_1"
        position: Qt.vector3d(-3.76, -0.48, 1.62)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 52
    }

    XenHair {
        position: Qt.vector3d(-2.56, -1.15, 6.32)
    }

    AmbientGeneric {
        targetname: "dogs"
        position: Qt.vector3d(-1.12, -1.04, 3.28)
        message: "ambience/aliencave1.wav"
        looped: true
        health: 6
        spawnflags: 24
    }

    Train {
        body: map.model_66
        targetname: "1btrain_1"
        target: "1bt_1"
        position: Qt.vector3d(-3.56, -0.6, 1.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 4.5
        movesnd: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.04, -0.04, -0.04)
        maxs: Qt.vector3d(0.04, 0.04, 0.04)
    }

    PathCorner {
        targetname: "1bt_2"
        target: "1bt_3"
        position: Qt.vector3d(-3.76, 1.14, 2.08)
        message: "1bspark_1"
        spawnflags: 5
    }

    Sprite {
        targetname: "1bspark_1"
        position: Qt.vector3d(-3.76, 1.12, 2.08)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 20
        rendermode: 5
        renderamt: 255
        rendercolor: "#14f8a8"
    }

    PathCorner {
        targetname: "1bt_3"
        position: Qt.vector3d(-2.08, 0.24, 3.42)
        message: "bang_down"
        spawnflags: 1
    }

    Beam {
        targetname: "1beam_1"
        position: Qt.vector3d(-5.6, 0.24, 1.88)
        source: "sprites/laserbeam.png"
        lightningStart: "1blight_1a"
        lightningEnd: "1btrain_1"
        life: 0
        strikeTime: 1
        boltWidth: 8
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#108175"
    }

    Beam {
        targetname: "1beam_1"
        position: Qt.vector3d(-5.28, 0.24, 1.88)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "1blight_1a"
        lightningEnd: "1btrain_1"
        life: 0
        strikeTime: 1
        boltWidth: 40
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#1b9c1b"
    }

    Sprite {
        targetname: "1bsprite_1"
        position: Qt.vector3d(-3.76, -0.52, 2.08)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        spriteScale: 1
        framerate: 10
        rendermode: 5
        renderamt: 180
        rendercolor: "#2bc61e"
        spawnflags: 2
    }

    Shake {
        targetname: "pshake_1"
        position: Qt.vector3d(-4.16, -0.4, 1.36)
        amplitude: 5
        frequency: 100
        duration: 4
        radius: 5
        spawnflags: 1
    }

    Sprite {
        targetname: "1blight_1a"
        position: Qt.vector3d(-3.76, -0.68, 2.08)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 20
        rendermode: 5
        renderamt: 255
        rendercolor: "#14f8a8"
    }

    Train {
        body: map.model_67
        targetname: "2btrain_1"
        target: "2bt_1"
        position: Qt.vector3d(-3.16, 0.46, 7.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 4.5
        movesnd: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.04, -0.04, -0.04)
        maxs: Qt.vector3d(0.04, 0.04, 0.04)
    }

    Beam {
        targetname: "2beam_1"
        position: Qt.vector3d(-4.32, 0.24, 7.12)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2blight_1a"
        lightningEnd: "2btrain_1"
        life: 0
        strikeTime: 1
        boltWidth: 40
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#1b9c1b"
    }

    Beam {
        targetname: "2beam_1"
        position: Qt.vector3d(-4.64, 0.24, 7.12)
        source: "sprites/laserbeam.png"
        lightningStart: "2blight_1a"
        lightningEnd: "2btrain_1"
        life: 0
        strikeTime: 1
        boltWidth: 8
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#108175"
    }

    AmbientGeneric {
        targetname: "2bsound_1"
        position: Qt.vector3d(-3.6, 0.16, 7.28)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 10
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "2bsound_1"
        position: Qt.vector3d(-3.6, 0.16, 7.6)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 52
    }

    Sprite {
        targetname: "2bspark_1"
        position: Qt.vector3d(-3.6, 1.12, 7.28)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 20
        rendermode: 5
        renderamt: 255
        rendercolor: "#14f8a8"
    }

    PathCorner {
        targetname: "2bt_2"
        target: "2bt_3"
        position: Qt.vector3d(-3.6, 1.14, 7.28)
        message: "2bspark_1"
        spawnflags: 5
    }

    Sprite {
        targetname: "2blight_1a"
        position: Qt.vector3d(-3.6, -0.04, 7.28)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 20
        rendermode: 5
        renderamt: 255
        rendercolor: "#14f8a8"
    }

    Sprite {
        targetname: "2bsprite_1"
        position: Qt.vector3d(-3.6, 0.12, 7.28)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        spriteScale: 1
        framerate: 10
        rendermode: 5
        renderamt: 180
        rendercolor: "#2bc61e"
        spawnflags: 2
    }

    PathCorner {
        targetname: "2bt_3"
        position: Qt.vector3d(-2.04, 0.24, 4.28)
        spawnflags: 1
    }

    LightSpot {
        targetname: "2blight_1a"
        position: Qt.vector3d(-3.6, 0.28, 7.28)
        style: 45
        spawnflags: 1
    }

    PathCorner {
        targetname: "2bt_1"
        target: "2bt_2"
        position: Qt.vector3d(-3.6, -0.08, 7.28)
    }

    Sprite {
        targetname: "bspark_1"
        position: Qt.vector3d(0.48, 1.12, 6)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 20
        rendermode: 5
        renderamt: 255
        rendercolor: "#14f8a8"
    }

    PathCorner {
        targetname: "bt_2"
        target: "bt_3"
        position: Qt.vector3d(0.48, 1.14, 6)
        message: "bspark_1"
        spawnflags: 5
    }

    Train {
        body: map.model_68
        targetname: "btrain_1"
        target: "bt_1"
        position: Qt.vector3d(0.12, 0.38, 6.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 4.5
        movesnd: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.04, -0.04, -0.04)
        maxs: Qt.vector3d(0.04, 0.04, 0.04)
    }

    Beam {
        targetname: "beam_1"
        position: Qt.vector3d(1.76, 0.24, 5.2)
        source: "sprites/laserbeam.png"
        lightningStart: "blight_1a"
        lightningEnd: "btrain_1"
        life: 0
        strikeTime: 1
        boltWidth: 8
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#108175"
    }

    Beam {
        targetname: "beam_1"
        position: Qt.vector3d(2.08, 0.24, 5.2)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "blight_1a"
        lightningEnd: "btrain_1"
        life: 0
        strikeTime: 1
        boltWidth: 40
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#1b9c1b"
    }

    AmbientGeneric {
        targetname: "bsound_1"
        position: Qt.vector3d(0.48, 0.56, 6.4)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 52
    }

    LightSpot {
        targetname: "blight_1a"
        position: Qt.vector3d(0.48, 0.68, 6.08)
        style: 46
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "bsound_1"
        position: Qt.vector3d(0.48, 0.56, 6)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 10
        spawnflags: 18
    }

    PathCorner {
        targetname: "bt_3"
        position: Qt.vector3d(-1.44, 0.24, 4.16)
        spawnflags: 1
    }

    Sprite {
        targetname: "blight_1a"
        position: Qt.vector3d(0.48, 0.36, 6)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 20
        rendermode: 5
        renderamt: 255
        rendercolor: "#14f8a8"
    }

    MultiManager {
        targetname: "b_1b"
        position: Qt.vector3d(0.72, 0.88, 6.4)
        targets: [{ name: "allgo", delay: 3 }, { name: "beam_1", delay: 1 }, { name: "bsprite_1", delay: 2 }, { name: "btrain_1", delay: 1 }, { name: "bsound_1", delay: 1 }, { name: "blight_1a", delay: 1 }, { name: "bclaw_1", delay: 0 }, { name: "pshake_1", delay: 1 }]
    }

    Sprite {
        targetname: "bsprite_1"
        position: Qt.vector3d(0.48, 0.52, 6)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        spriteScale: 1
        framerate: 10
        rendermode: 5
        renderamt: 180
        rendercolor: "#2bc61e"
        spawnflags: 2
    }

    Breakable {
        body: map.model_69
        target: "escape"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 8
        spawnflags: 256
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(0.64, -1.12, -0.82)
        maxs: Qt.vector3d(2.04, 0.16, 0.46)
    }

    PathTrack {
        targetname: "1btrap_1"
        target: "1btrap_2"
        position: Qt.vector3d(1.24, -0.2, 0)
        altpath: "1bug02a"
        speed: 1.9
    }

    PathTrack {
        targetname: "1btrap_2"
        target: "1btrap_3"
        position: Qt.vector3d(1.52, -0.76, 0.04)
        speed: 1
    }

    PathTrack {
        targetname: "1btrap_3"
        target: "1btrap_1"
        position: Qt.vector3d(1.4, -0.48, -0.16)
        speed: 0.8
    }

    MultiManager {
        targetname: "escape"
        position: Qt.vector3d(0.48, -0.64, -0.24)
        targets: [{ name: "2btrap_1", delay: 1 }, { name: "1btrap_1", delay: 0 }, { name: "btrap_1", delay: 0 }]
    }

    PathTrack {
        targetname: "2btrap_3"
        target: "2btrap_1"
        position: Qt.vector3d(1.08, -0.48, -0.04)
        speed: 0.8
    }

    PathTrack {
        targetname: "2btrap_1"
        target: "2btrap_2"
        position: Qt.vector3d(1.64, -0.32, -0.28)
        altpath: "2bug02a"
        speed: 1.9
    }

    PathTrack {
        targetname: "2btrap_2"
        target: "2btrap_3"
        position: Qt.vector3d(1.33, -0.8, -0.32)
        speed: 1.2
    }

    PathTrack {
        targetname: "btrap_3"
        target: "btrap_1"
        position: Qt.vector3d(1.16, -0.64, -0.16)
        speed: 1.2
    }

    PathTrack {
        targetname: "btrap_1"
        target: "btrap_2"
        position: Qt.vector3d(1.56, -0.48, -0.2)
        altpath: "bug02a"
        speed: 1.9
    }

    PathTrack {
        targetname: "btrap_2"
        target: "btrap_3"
        position: Qt.vector3d(1.4, -0.16, 0.04)
        speed: 1.2
    }

    MultiSource {
        targetname: "allgo"
        target: "portal_1"
        position: Qt.vector3d(-5.68, 0.32, 5.76)
    }

    Shooter {
        targetname: "drip_1"
        position: Qt.vector3d(-3.6, 1.12, 7.28)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 0.5
        spawnflags: 1
        count: 2
        speed: 0.8
        variance: 0.8
        life: 0.1
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 180
            rendercolor: "#c89d1c"
        }
    }

    Shooter {
        targetname: "drip_2"
        position: Qt.vector3d(0.48, 1.12, 6)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 0.8
        spawnflags: 1
        count: 2
        speed: 0.8
        variance: 0.15
        life: 0.1
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 180
            rendercolor: "#c89d1c"
        }
    }

    Shooter {
        targetname: "drip_3"
        position: Qt.vector3d(-3.76, 1.12, 2.08)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 0.5
        spawnflags: 1
        count: 2
        speed: 0.8
        variance: 0.15
        life: 0.1
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 180
            rendercolor: "#c89d1c"
        }
    }

    MultiManager {
        targetname: "portal_1"
        position: Qt.vector3d(-5.44, 0.32, 5.76)
        targets: [{ name: "bigsound_x", delay: 1 }, { name: "bigsound_1", delay: 1.5 }, { name: "bigsound_0", delay: 0 }, { name: "device_1", delay: 0 }, { name: "2beam_1a", delay: 1 }, { name: "1beam_1a", delay: 1 }, { name: "beam_1a", delay: 1 }, { name: "1btrain_1a", delay: 1 }, { name: "2btrain_1a", delay: 1 }, { name: "btrain_1a", delay: 1 }]
    }

    Train {
        body: map.model_70
        targetname: "btrain_1a"
        target: "bt_2"
        position: Qt.vector3d(0.12, 0.38, 6.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 9
        movesnd: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.04, -0.04, -0.04)
        maxs: Qt.vector3d(0.04, 0.04, 0.04)
    }

    Train {
        body: map.model_71
        targetname: "2btrain_1a"
        target: "2bt_2"
        position: Qt.vector3d(-3.16, 0.46, 7.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 9
        movesnd: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.04, -0.04, -0.04)
        maxs: Qt.vector3d(0.04, 0.04, 0.04)
    }

    Train {
        body: map.model_72
        targetname: "1btrain_1a"
        target: "1bt_2"
        position: Qt.vector3d(-3.56, -0.6, 1.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 9
        movesnd: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.04, -0.04, -0.04)
        maxs: Qt.vector3d(0.04, 0.04, 0.04)
    }

    Laser {
        targetname: "2beam_1a"
        position: Qt.vector3d(-3.6, 1.12, 7.28)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/flare3.png"
        endFrames: 1
        laserTarget: "2btrain_1a"
        width: 8
        noiseAmplitude: 30
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#108175"
    }

    Laser {
        targetname: "2beam_1a"
        position: Qt.vector3d(-3.6, 1.12, 7.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "2btrain_1a"
        width: 40
        noiseAmplitude: 10
        textureScroll: 35
        framestart: 0
        renderamt: 120
        rendercolor: "#1b9c1b"
    }

    Laser {
        targetname: "1beam_1a"
        position: Qt.vector3d(-3.76, 1.12, 2.08)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/flare3.png"
        endFrames: 1
        laserTarget: "1btrain_1a"
        width: 40
        noiseAmplitude: 10
        textureScroll: 35
        framestart: 0
        renderamt: 120
        rendercolor: "#1b9c1b"
    }

    Laser {
        targetname: "1beam_1a"
        position: Qt.vector3d(-3.76, 1.12, 2.08)
        source: "sprites/laserbeam.png"
        frameCount: 1
        laserTarget: "1btrain_1a"
        width: 8
        noiseAmplitude: 30
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#108175"
    }

    Laser {
        targetname: "beam_1a"
        position: Qt.vector3d(0.48, 1.12, 6)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/flare3.png"
        endFrames: 1
        laserTarget: "btrain_1a"
        width: 40
        noiseAmplitude: 10
        textureScroll: 35
        framestart: 0
        renderamt: 120
        rendercolor: "#1b9c1b"
    }

    Laser {
        targetname: "beam_1a"
        position: Qt.vector3d(0.48, 1.12, 6)
        source: "sprites/laserbeam.png"
        frameCount: 1
        laserTarget: "btrain_1a"
        width: 8
        noiseAmplitude: 30
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#108175"
    }

    MultiManager {
        targetname: "drip_1a"
        position: Qt.vector3d(2.24, -0.32, 0.88)
        targets: [{ name: "drip_1b", delay: 15 }, { name: "drip_3#1", delay: 10 }, { name: "drip_2#1", delay: 8 }, { name: "drip_1#1", delay: 6 }, { name: "drip_3", delay: 4 }, { name: "drip_2", delay: 2 }, { name: "drip_1", delay: 0 }]
    }

    MusicTrigger {
        body: map.model_73
        health: 21
    }

    MultiManager {
        targetname: "device_1"
        position: Qt.vector3d(-5.44, 0.32, 5.48)
        targets: [{ name: "chg_1", delay: 3 }, { name: "bigsound_3", delay: 2 }, { name: "2bsound_1", delay: 1 }, { name: "bsound_1", delay: 1 }, { name: "1bsound_1", delay: 1 }, { name: "bflash_1", delay: 1 }, { name: "bigshake_1", delay: 0 }]
    }

    MultiSource {
        targetname: "chg_1"
        position: Qt.vector3d(-5.2, 0.32, 5.52)
    }

    Train {
        body: map.model_74
        targetname: "bang_1"
        target: "bang_1a"
        position: Qt.vector3d(-1.64, 0.46, 2.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6.5
        movesnd: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.04, -0.04, -0.04)
        maxs: Qt.vector3d(0.04, 0.04, 0.04)
    }

    PathCorner {
        targetname: "bang_1a"
        target: "bang_1b"
        position: Qt.vector3d(-1.76, 0.07, 3.88)
        spawnflags: 1
    }

    PathCorner {
        targetname: "bang_1b"
        target: "bang_1a"
        position: Qt.vector3d(-1.76, -0.87, 3.88)
        message: "psp_1"
        spawnflags: 1
    }

    Shake {
        targetname: "bigshake_1"
        position: Qt.vector3d(-1.96, -0.4, 2.92)
        amplitude: 8
        frequency: 100
        duration: 25
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "bigsound_0"
        position: Qt.vector3d(-2.16, -0.48, 2.92)
        message: "ambience/rocketrumble1.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    Beam {
        targetname: "pbeams_1"
        position: Qt.vector3d(-1.28, -0.08, 3)
        source: "sprites/laserbeam.png"
        lightningStart: "pa_2"
        lightningEnd: "bang_1"
        life: 0
        strikeTime: 1
        boltWidth: 100
        noiseAmplitude: 5
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#22bd77"
    }

    Beam {
        targetname: "pbeams_1"
        position: Qt.vector3d(-1.28, -0.08, 2.68)
        source: "sprites/laserbeam.png"
        lightningStart: "pa_2"
        lightningEnd: "bang_1"
        life: 0
        strikeTime: 1
        boltWidth: 10
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#ebdc56"
    }

    MultiManager {
        targetname: "bang_down"
        position: Qt.vector3d(-1.68, 0.44, 2.72)
        targets: [{ name: "pshake", delay: 1.5 }, { name: "bflash_2", delay: 0.6 }, { name: "pbeams_1", delay: 0.5 }, { name: "psp_0", delay: 0.5 }, { name: "bang_1", delay: 0.5 }]
    }

    Fade {
        targetname: "bflash_1"
        position: Qt.vector3d(-2.4, 0.52, 3.24)
        rendercolor: "#1fa96b"
        renderamt: 80
        holdtime: 0.2
        duration: 0.8
        spawnflags: 1
    }

    Fade {
        targetname: "bflash_2"
        position: Qt.vector3d(-2.4, 0.52, 3.04)
        rendercolor: "#9fb315"
        renderamt: 200
        holdtime: 4
        duration: 1.2
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "bigsound_x"
        position: Qt.vector3d(-1.76, 0.64, 3.88)
        message: "weapons/rocketfire1.wav"
        soundLength: 0.5
        health: 10
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "bigsound_3"
        position: Qt.vector3d(-1.52, -0.08, 3.88)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "bclaw_1"
        position: Qt.vector3d(0.48, 0.4, 6)
        message: "weapons/357_reload1.wav"
        soundLength: 0.6
        health: 7
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "2bclaw_1"
        position: Qt.vector3d(-3.6, 0, 7.28)
        message: "weapons/357_reload1.wav"
        soundLength: 0.6
        health: 7
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "1bclaw_1"
        position: Qt.vector3d(-3.76, -0.64, 2.08)
        message: "weapons/357_reload1.wav"
        soundLength: 0.6
        health: 7
        spawnflags: 50
    }

    MultiManager {
        targetname: "drip_1b"
        position: Qt.vector3d(2.24, -0.32, 0.6)
        targets: [{ name: "drip_1a", delay: 0 }]
    }

    Shooter {
        targetname: "drip_1"
        position: Qt.vector3d(-0.36, 1.11, 3.94)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 1
        spawnflags: 1
        count: 3
        speed: 0.8
        variance: 0.15
        life: 0.1
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.2
            rendermode: 5
            renderamt: 180
            rendercolor: "#c89d1c"
        }
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    EnvSound {
        position: Qt.vector3d(1.52, 0.08, 2.4)
        radius: 2.56
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(3.04, 0.08, 2.4)
        radius: 2.56
        roomtype: 22
    }

    MonsterClip {
        body: map.model_76
    }

    XenHair {
        position: Qt.vector3d(-1.12, -1.15, 5.6)
    }

    XenHair {
        position: Qt.vector3d(-3.2, -1.15, 2)
    }

    XenHair {
        position: Qt.vector3d(-4.92, -0.88, 1.44)
    }

    XenHair {
        position: Qt.vector3d(-3.44, -0.98, 1.84)
    }

    LightSpot {
        targetname: "ass"
        position: Qt.vector3d(1.68, -1.19, 0.64)
        style: 47
    }

    XenHair {
        position: Qt.vector3d(-2.56, -1.14, 6.32)
    }

    XenPlantLight {
        position: Qt.vector3d(-7.68, 1.52, -0.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    LightSpot {
        targetname: "2"
        position: Qt.vector3d(-7.68, 0.88, -0.48)
        style: 48
    }

    LightSpot {
        targetname: "kill_f2"
        position: Qt.vector3d(0.1, 0.4, -5.86)
        style: 49
    }

    Laser {
        targetname: "flower_2"
        position: Qt.vector3d(0.1, 0.4, -5.86)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "player"
        damage: 10
        width: 10
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        renderamt: 200
        rendercolor: "#891ea4"
    }

    LightSpot {
        targetname: "kill_f2"
        position: Qt.vector3d(0.1, -0.16, -5.86)
        style: 49
    }

    AmbientGeneric {
        targetname: "tsound_2"
        position: Qt.vector3d(0.1, 0, -5.86)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 52
    }

    LightSpot {
        targetname: "f1_kill"
        position: Qt.vector3d(-7.12, -0.2, -2.64)
        style: 50
    }

    Laser {
        targetname: "flower_1"
        position: Qt.vector3d(-7.12, -0.2, -2.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "player"
        damage: 5
        width: 10
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        renderamt: 200
        rendercolor: "#891ea4"
    }

    LightSpot {
        targetname: "f1_kill"
        position: Qt.vector3d(-7.12, -0.6, -2.64)
        style: 50
    }

    AmbientGeneric {
        targetname: "tsound_1"
        position: Qt.vector3d(-7.12, -0.46, -2.64)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 7
        spawnflags: 52
    }

    LightSpot {
        targetname: "f3_kill"
        position: Qt.vector3d(7.04, -0.04, 1.44)
        style: 51
    }

    Laser {
        targetname: "flower_3"
        position: Qt.vector3d(7.04, -0.04, 1.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/laserbeam.png"
        endFrames: 1
        laserTarget: "player"
        damage: 5
        width: 10
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        renderamt: 200
        rendercolor: "#891ea4"
    }

    LightSpot {
        targetname: "f3_kill"
        position: Qt.vector3d(7.04, -0.44, 1.44)
        style: 51
    }

    AmbientGeneric {
        targetname: "tsound_3"
        position: Qt.vector3d(7.04, -0.28, 1.44)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 6
        spawnflags: 52
    }

    TankLaser {
        body: map.model_77
        targetname: "f4_kill"
        target: "tsound_4"
        position: Qt.vector3d(1.72, 0.07, 10.54)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 100
        yawrange: 360
        pitchrate: 100
        pitchrange: 30
        firerate: 1
        spritescale: 0.8
        persistence: 4
        yawtolerance: 15
        pitchtolerance: 5
        firespread: 0
        barrel: 0.08
        barrely: 0
        barrelz: 0
        minRange: 0.64
        maxRange: 5.12
        laserentity: "flower_4"
        spriteflash: "sprites/xflare1.png"
        flashFrames: 20
        spawnflags: 3
        rendermode: 2
        renderamt: 0
        rendercolor: "#7b31d7"
        mins: Qt.vector3d(-0.03, -0.03, -0.03)
        maxs: Qt.vector3d(0.03, 0.03, 0.03)
    }

    XenSporeMedium {
        position: Qt.vector3d(-4.56, -1.15, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MonsterMaker {
        targetname: "crabs"
        position: Qt.vector3d(-2.08, -0.96, 5.44)
        eulerRotation: Qt.vector3d(0, 131, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 2
        maxLiveChildren: 1
        delay: 20000
        spawnflags: 2
    }

    XenSporeSmall {
        position: Qt.vector3d(-2.48, -1.27, 1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenHair {
        position: Qt.vector3d(-2.32, -1.23, 2.64)
    }

    XenSporeMedium {
        position: Qt.vector3d(-0.48, -1.28, 2.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightSpot {
        targetname: "ass_3"
        position: Qt.vector3d(-0.8, -0.56, 4.8)
        style: 52
    }

    LightSpot {
        targetname: "ass_3"
        position: Qt.vector3d(-0.8, -1.16, 4.8)
        style: 52
    }

    XenPlantLight {
        target: "ass_3"
        position: Qt.vector3d(-0.8, -1.28, 4.8)
        eulerRotation: Qt.vector3d(0, -135, 0)
        glowColor: "#d6a40e"
        glowAmount: 210
    }

    TankLaser {
        body: map.model_78
        targetname: "f3_kill"
        target: "tsound_3"
        position: Qt.vector3d(7.04, -0.25, 1.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 100
        yawrange: 360
        pitchrate: 100
        pitchrange: 15
        firerate: 1
        spritescale: 0.8
        persistence: 4
        yawtolerance: 15
        pitchtolerance: 5
        firespread: 0
        barrel: 0.08
        barrely: 0
        barrelz: 0
        minRange: 0.64
        maxRange: 4.2
        laserentity: "flower_3"
        spriteflash: "sprites/xflare1.png"
        flashFrames: 20
        spawnflags: 3
        rendermode: 2
        renderamt: 0
        rendercolor: "#7b31d7"
        mins: Qt.vector3d(-0.03, -0.03, -0.03)
        maxs: Qt.vector3d(0.03, 0.03, 0.03)
    }

    TankLaser {
        body: map.model_79
        targetname: "kill_f2"
        target: "tsound_2"
        position: Qt.vector3d(0.1, 0.03, -5.86)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 100
        yawrange: 360
        pitchrate: 100
        pitchrange: 15
        firerate: 1
        spritescale: 0.8
        bullet_damage: 0
        persistence: 4
        yawtolerance: 15
        pitchtolerance: 5
        firespread: 0
        barrel: 0.08
        barrely: 0
        barrelz: 0
        minRange: 0.64
        maxRange: 5.12
        laserentity: "flower_2"
        spriteflash: "sprites/xflare1.png"
        flashFrames: 20
        spawnflags: 3
        rendermode: 2
        renderamt: 0
        rendercolor: "#7b31d7"
        mins: Qt.vector3d(-0.03, -0.03, -0.03)
        maxs: Qt.vector3d(0.03, 0.03, 0.03)
    }

    TankLaser {
        body: map.model_80
        targetname: "f1_kill"
        target: "tsound_1"
        position: Qt.vector3d(-7.12, -0.41, -2.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 100
        yawrange: 360
        pitchrate: 100
        pitchrange: 15
        firerate: 1
        spritescale: 0.8
        persistence: 4
        yawtolerance: 15
        pitchtolerance: 5
        firespread: 0
        barrel: 0.08
        barrely: 0
        barrelz: 0
        minRange: 0.64
        maxRange: 4.2
        laserentity: "flower_1"
        spriteflash: "sprites/xflare1.png"
        flashFrames: 20
        spawnflags: 3
        rendermode: 2
        renderamt: 0
        rendercolor: "#7b31d7"
        mins: Qt.vector3d(-0.03, -0.03, -0.03)
        maxs: Qt.vector3d(0.03, 0.03, 0.03)
    }

    Breakable {
        body: map.model_81
        target: "f4_kill"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 160
        material: 3
        mins: Qt.vector3d(1.54, 0.04, 10.36)
        maxs: Qt.vector3d(1.9, 0.68, 10.72)
    }

    Breakable {
        body: map.model_82
        target: "f3_kill"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 140
        material: 3
        mins: Qt.vector3d(6.9, -0.28, 1.3)
        maxs: Qt.vector3d(7.18, 0.12, 1.58)
    }

    LightSpot {
        targetname: "f4_kill"
        position: Qt.vector3d(1.74, 0.44, 10.54)
        style: 53
    }

    Laser {
        targetname: "flower_4"
        position: Qt.vector3d(1.74, 0.44, 10.54)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "player"
        damage: 10
        width: 10
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        renderamt: 200
        rendercolor: "#891ea4"
    }

    LightSpot {
        targetname: "f4_kill"
        position: Qt.vector3d(1.74, -0.12, 10.54)
        style: 53
    }

    AmbientGeneric {
        targetname: "tsound_4"
        position: Qt.vector3d(1.74, 0.04, 10.54)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_83
        target: "kill_f2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 170
        material: 3
        mins: Qt.vector3d(-0.08, 0, -6.04)
        maxs: Qt.vector3d(0.28, 0.64, -5.68)
    }

    Breakable {
        body: map.model_84
        target: "f1_kill"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 120
        material: 3
        mins: Qt.vector3d(-7.26, -0.44, -2.78)
        maxs: Qt.vector3d(-6.98, -0.04, -2.5)
    }

    HevDead {
        position: Qt.vector3d(7.28, -1.28, 5.96)
        eulerRotation: Qt.vector3d(0, -45, 0)
        pose: 2
    }

    ChangeLevelTrigger {
        body: map.model_85
        nextMap: "c3a2d"
        landmark: "c3a2_c4a1"
    }

    InfoLandmark {
        targetname: "c3a2_c4a1"
        position: Qt.vector3d(-24.96, 17.28, 0)
    }

    OnceTrigger {
        body: map.model_86
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_87
        target: "deathfall2"
    }

    OnceTrigger {
        body: map.model_88
        target: "deathfall2"
    }

    OnceTrigger {
        body: map.model_89
        target: "deathfall2"
    }

    AmbientGeneric {
        targetname: "voice"
        position: Qt.vector3d(-21.2, 3.84, 5.52)
        message: "nihilanth/nil_comes.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 49
    }

    MultiManager {
        targetname: "off"
        position: Qt.vector3d(1.52, -0.32, 3.03)
        targets: [{ name: "drip_1a", delay: 0 }, { name: "p1_o", delay: 0 }]
    }

    Trigger {
        body: map.model_90
    }

    Train {
        body: map.model_91
        targetname: "p2_1"
        target: "pulse2_1a"
        position: Qt.vector3d(-11.28, 8.24, 11.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.72, -0.08, -0.8)
        maxs: Qt.vector3d(0.72, 0.08, 0.8)
    }

    Train {
        body: map.model_92
        targetname: "p2_2"
        target: "pulse2_2a"
        position: Qt.vector3d(-12.88, 8.24, 11.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 6
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.72, -0.08, -0.8)
        maxs: Qt.vector3d(0.72, 0.08, 0.8)
    }

    Beam {
        position: Qt.vector3d(-12.8, 8.16, 9.92)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p2_1"
        lightningEnd: "p2_2"
        life: 0
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        radius: 2.56
        rendercolor: "#1478c8"
        spawnflags: 9
    }

    PathCorner {
        targetname: "pulse2_1a"
        target: "pulse2_1b"
        position: Qt.vector3d(-0.19, 3.43, -3.05)
        spawnflags: 2
    }

    PathCorner {
        targetname: "pulse2_1b"
        target: "pulse2_1a"
        position: Qt.vector3d(-1.23, 20.4, -3.05)
    }

    PathCorner {
        targetname: "pulse2_2b"
        target: "pulse2_2a"
        position: Qt.vector3d(-2.07, 20.4, -3.05)
        message: "spurt_1"
    }

    PathCorner {
        targetname: "pulse2_2a"
        target: "pulse2_2b"
        position: Qt.vector3d(-3.11, 3.43, -3.05)
        spawnflags: 2
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, 135, 0)
    }

    LoadSaved {
        targetname: "deathfall"
        position: Qt.vector3d(-21.76, 21.44, -22.4)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 1.2
        loadtime: 1.3
    }

    XenPlantLight {
        position: Qt.vector3d(-0.8, 1.52, 7.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    Water {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#97c3c2"
        fogDensity: 0.3375
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(4.56, -1.28, 5.52)
        maxs: Qt.vector3d(6.4, -1.22, 7.12)
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(5.2, -0.43, 6.24)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_3"
        position: Qt.vector3d(6, 0.17, 6.08)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_94
        dmg: -2
    }

    AmbientGeneric {
        position: Qt.vector3d(5.52, -0.07, 6.24)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_1"
        position: Qt.vector3d(5.84, -0.91, 6.72)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "f3_kill"
        position: Qt.vector3d(7.04, -0.08, 1.44)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 0.5
        framerate: 20
        rendermode: 5
        renderamt: 128
        rendercolor: "#a0278e"
        spawnflags: 2
    }

    Sprite {
        targetname: "kill_f2"
        position: Qt.vector3d(0.1, 0.32, -5.86)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 0.8
        framerate: 20
        rendermode: 5
        renderamt: 128
        rendercolor: "#a0278e"
        spawnflags: 2
    }

    Sprite {
        targetname: "f1_kill"
        position: Qt.vector3d(-7.12, -0.28, -2.64)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 0.5
        framerate: 20
        rendermode: 5
        renderamt: 128
        rendercolor: "#a0278e"
        spawnflags: 2
    }

    Sprite {
        targetname: "f4_kill"
        position: Qt.vector3d(1.72, 0.3, 10.54)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 0.8
        framerate: 20
        rendermode: 5
        renderamt: 128
        rendercolor: "#a0278e"
        spawnflags: 2
    }

    XenPlantLight {
        position: Qt.vector3d(1.6, 1.52, 0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    XenPlantLight {
        position: Qt.vector3d(-4.96, 1.52, 3.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e8bd15"
        glowAmount: 210
    }

    LoadSaved {
        targetname: "deathfall2"
        position: Qt.vector3d(-21.76, 21.44, -21.76)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 1.2
        loadtime: 1.5
    }

    MusicTarget {
        targetname: "cdplay"
        position: Qt.vector3d(-19.36, 17.92, -0.96)
        health: 26
        radius: 2.56
    }

    Trigger {
        body: map.model_95
    }

    TeleportTrigger {
        body: map.model_96
        target: "tele"
    }

    InfoLandmark {
        targetname: "tele"
        position: Qt.vector3d(-19.36, 16.8, -0.96)
    }

    GravityTrigger {
        body: map.model_97
        target: "cam"
        gravity: 0.6
    }

    InfoDecal {
        position: Qt.vector3d(-16.52, 15.82, -9.38)
        source: "decals/_blood1.png"
    }

    Battery {
        position: Qt.vector3d(-16.64, 16.16, -9.6)
    }

    Healthkit {
        position: Qt.vector3d(-16.32, 16.16, -9.76)
    }
}
