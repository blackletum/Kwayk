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
        value: Qt.resolvedUrl("../Assets/maps/c3a2d/maps/lightmap.png")
    }

    Assets.C3a2d_map {
        id: map
    }

    Assets.C3a2d_map_hull0 {
        id: hull
    }

    Assets.C3a2d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a2d/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(8.32, -7.2, 0.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c3a2c"
        landmark: "c3a2_cd"
    }

    InfoLandmark {
        targetname: "c3a2_cd"
        position: Qt.vector3d(6.8, -7.6, -0.48)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_3
        mins: Qt.vector3d(1.99, -2.56, 9.16)
        maxs: Qt.vector3d(2.31, 0.96, 9.26)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(-5.72, -5.12, 2.58)
        maxs: Qt.vector3d(-5.56, -2.56, 2.89)
    }

    Light {
        targetname: "c3a2d_light03"
        position: Qt.vector3d(0, -1.8, 0)
        style: 32
        spawnflags: 1
    }

    InfoTarget {
        targetname: "bigtele_zap01b"
        position: Qt.vector3d(0, -2.56, 0)
    }

    InfoTarget {
        targetname: "bigtele_zap01a"
        position: Qt.vector3d(0, 3.6, 0)
    }

    Beam {
        targetname: "c3a2d_topbeam01"
        position: Qt.vector3d(4.8, 0.32, -4)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "bigtele_zap01a"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 255
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 200
        rendercolor: "#149feb"
    }

    Beam {
        targetname: "c3a2d_topbeam01"
        position: Qt.vector3d(5.2, 0.32, -4)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "bigtele_zap01b"
        lightningEnd: "bigtele_zap01a"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 64
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
    }

    EnvSound {
        position: Qt.vector3d(0, -1.92, -9.12)
        radius: 1.28
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(10, -7.2, 0)
        radius: 1.28
        roomtype: 18
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_7
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.41
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0.51, -4, -0.96)
        maxs: Qt.vector3d(1.26, -0.32, -0.28)
    }

    Door {
        body: map.model_8
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.46
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0, -4, -1.36)
        maxs: Qt.vector3d(0.52, -0.32, -0.67)
    }

    Door {
        body: map.model_9
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.47
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0.67, -4, 0)
        maxs: Qt.vector3d(1.36, -0.32, 0.52)
    }

    Door {
        body: map.model_10
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.42
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-0.96, -4, -1.26)
        maxs: Qt.vector3d(-0.28, -0.32, -0.51)
    }

    Door {
        body: map.model_11
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.44
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0.28, -4, 0.51)
        maxs: Qt.vector3d(0.96, -0.32, 1.26)
    }

    Door {
        body: map.model_12
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.48
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-1.36, -4, -0.52)
        maxs: Qt.vector3d(-0.67, -0.32, 0)
    }

    Door {
        body: map.model_13
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-1.26, -4, 0.28)
        maxs: Qt.vector3d(-0.51, -0.32, 0.96)
    }

    Door {
        body: map.model_14
        targetname: "c3a2d_wall02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.45
        lip: 0.64
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-0.52, -4, 0.67)
        maxs: Qt.vector3d(0, -0.32, 1.36)
    }

    RotatingDoor {
        body: map.model_15
        targetname: "c3a2d_petals"
        position: Qt.vector3d(2.24, -2.64, -2.32)
        eulerRotation: Qt.vector3d(0, 135, 0)
        distance: -40
        speed: 2
        wait: -1
        dmg: 100
        movesnd: 6
        spawnflags: 688
    }

    RotatingDoor {
        body: map.model_16
        targetname: "c3a2d_petals"
        position: Qt.vector3d(2.24, -2.64, 2.32)
        eulerRotation: Qt.vector3d(0, 225, 0)
        distance: 40
        speed: 2
        wait: -1
        dmg: 100
        movesnd: 6
        spawnflags: 688
    }

    RotatingDoor {
        body: map.model_17
        targetname: "c3a2d_petals"
        position: Qt.vector3d(-2.32, -2.64, 2.24)
        eulerRotation: Qt.vector3d(0, 45, 0)
        distance: -40
        speed: 2
        wait: -1
        dmg: 100
        movesnd: 6
        spawnflags: 624
    }

    RotatingDoor {
        body: map.model_18
        targetname: "c3a2d_petals"
        position: Qt.vector3d(-2.32, -2.64, -2.24)
        eulerRotation: Qt.vector3d(0, 135, 0)
        distance: 40
        speed: 2
        wait: -1
        dmg: 100
        movesnd: 6
        spawnflags: 624
    }

    InfoDecal {
        position: Qt.vector3d(10.64, -7.68, -6.62)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.01, -6.73, -5.23)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.66, -6.48, -6.02)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.06, -7.68, -5.55)
        source: "decals/_scorch1.png"
    }

    ScientistDead {
        position: Qt.vector3d(10.56, -7.68, -5.6)
        eulerRotation: Qt.vector3d(0, -177, 0)
        pose: 1
        modelBody: 1
    }

    HurtTrigger {
        body: map.model_19
        dmg: 50
        damagetype: 256
    }

    Door {
        body: map.model_20
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.2
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-0.79, -4, 0.57)
        maxs: Qt.vector3d(-0.31, -0.64, 1.03)
    }

    Door {
        body: map.model_21
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.25
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0, -4, 0.74)
        maxs: Qt.vector3d(0.43, -0.64, 1.12)
    }

    Door {
        body: map.model_22
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.21
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-1.12, -4, 0)
        maxs: Qt.vector3d(-0.74, -0.64, 0.43)
    }

    Door {
        body: map.model_23
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.23
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-1.03, -4, -0.79)
        maxs: Qt.vector3d(-0.57, -0.64, -0.31)
    }

    Door {
        body: map.model_24
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.26
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(-0.43, -4, -1.12)
        maxs: Qt.vector3d(0, -0.64, -0.74)
    }

    Door {
        body: map.model_25
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.22
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0.31, -4, -1.03)
        maxs: Qt.vector3d(0.79, -0.64, -0.57)
    }

    Door {
        body: map.model_26
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.2
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0.74, -4, -0.43)
        maxs: Qt.vector3d(1.12, -0.64, 0)
    }

    Door {
        body: map.model_27
        targetname: "c3a2d_wall01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.23
        lip: 0.48
        wait: 4
        movesnd: 5
        spawnflags: 32
        mins: Qt.vector3d(0.57, -4, 0.31)
        maxs: Qt.vector3d(1.03, -0.64, 0.79)
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(4.8, 0.32, -4.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat01"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 16
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        radius: 2.56
        rendercolor: "#01fec5"
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(4.8, 0.32, -5.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat02"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 16
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#01fec5"
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(4.8, 0.32, -5.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat03"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 16
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#01fec5"
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(4.8, 0.32, -5.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat04"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 16
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#01fec5"
    }

    InfoTarget {
        targetname: "c3a2_sat01"
        position: Qt.vector3d(-2.64, 0, 2.64)
    }

    InfoTarget {
        targetname: "c3a2_sat02"
        position: Qt.vector3d(-2.64, 0, -2.64)
    }

    InfoTarget {
        targetname: "c3a2_sat03"
        position: Qt.vector3d(2.64, 0, -2.64)
    }

    InfoTarget {
        targetname: "c3a2_sat04"
        position: Qt.vector3d(2.64, 0, 2.64)
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(5.2, 0.32, -4.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat01"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(5.2, 0.32, -5.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat02"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(5.2, 0.32, -5.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat03"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
    }

    Beam {
        targetname: "c3a2d_sidebeam01"
        position: Qt.vector3d(5.2, 0.32, -5.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat04"
        lightningEnd: "bigtele_zap01b"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
    }

    Sprite {
        targetname: "c3a2d_sprite01"
        position: Qt.vector3d(0, 3.42, 0)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "c3a2d_sprite01"
        position: Qt.vector3d(0, -2.56, 0)
        source: "sprites/glow01.png"
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Door {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(8.76, -7.68, -0.48)
        maxs: Qt.vector3d(8.84, -6.72, 0.48)
    }

    Door {
        body: map.model_29
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 10
        mins: Qt.vector3d(10.08, -7.68, 3)
        maxs: Qt.vector3d(11.04, -6.72, 3.08)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_31
        mins: Qt.vector3d(11.52, -7.68, -2.96)
        maxs: Qt.vector3d(11.84, -1.6, -2.92)
    }

    InfoDecal {
        position: Qt.vector3d(10.91, -1.85, 0)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.36, -1.91, -0.98)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.76, -2.07, -1.34)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.76, -2.05, -2.28)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.67, -2.56, -1.07)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.76, -1.5, -1.98)
        source: "decals/_scorch1.png"
    }

    Door {
        body: map.model_32
        targetname: "c3a2d_door01"
        target: "xentalkmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.8
        lip: 0.44
        wait: -1
        movesnd: 5
        stopsnd: 5
        lockedSound: 2
        spawnflags: 32
        mins: Qt.vector3d(7.78, -2.56, -11.8)
        maxs: Qt.vector3d(7.9, -1.2, -10.64)
    }

    Door {
        body: map.model_33
        targetname: "c3a2d_door01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.8
        lip: 0.4
        wait: -1
        movesnd: 5
        stopsnd: 5
        lockedSound: 2
        spawnflags: 32
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(7.8, -2.52, -11.76)
        maxs: Qt.vector3d(7.88, -1.32, -10.64)
    }

    Door {
        body: map.model_34
        targetname: "c3a2d_door01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.8
        lip: 0.4
        wait: -1
        movesnd: 5
        stopsnd: 5
        lockedSound: 2
        spawnflags: 32
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(7.8, -2.52, -12.56)
        maxs: Qt.vector3d(7.88, -1.32, -11.44)
    }

    Door {
        body: map.model_35
        targetname: "c3a2d_door01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.8
        lip: 0.44
        wait: -1
        movesnd: 5
        stopsnd: 5
        lockedSound: 2
        spawnflags: 32
        mins: Qt.vector3d(7.76, -2.56, -12.56)
        maxs: Qt.vector3d(7.92, -1.2, -11.4)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MultiManager {
        targetname: "c3a2d_dr_mm"
        position: Qt.vector3d(2.56, -1.92, -16.96)
        targets: [{ name: "airlock_sound#1", delay: 2 }, { name: "airlock_light04#1", delay: 2.5 }, { name: "airlock_light03#1", delay: 2 }, { name: "airlock_light02#1", delay: 1.5 }, { name: "airlock_light01#1", delay: 1 }, { name: "airlock_sound", delay: 0 }, { name: "airlock_light04", delay: 1.5 }, { name: "airlock_light03", delay: 1 }, { name: "airlock_light02", delay: 0.5 }, { name: "airlock_light01", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "airlock_sound"
        position: Qt.vector3d(2, -1.36, -16.32)
        message: "ambience/zipmachine.wav"
        looped: true
        health: 10
        volstart: 10
        fadein: 1
        spawnflags: 20
    }

    Light {
        targetname: "airlock_light03"
        position: Qt.vector3d(2, -0.72, -16.32)
        style: 33
    }

    Scientist {
        targetname: "thesci"
        position: Qt.vector3d(5.92, -2.56, -12)
        eulerRotation: Qt.vector3d(0, -33, 0)
        triggerCondition: 2
        triggerTarget: "c3a2d_restart"
        spawnflags: 2
    }

    Barney {
        targetname: "theb"
        position: Qt.vector3d(3.94, -2.24, -13.54)
        eulerRotation: Qt.vector3d(0, 176, 0)
        triggerCondition: 2
        triggerTarget: "killxentalk"
        spawnflags: 2
    }

    Light {
        targetname: "airlock_light04"
        position: Qt.vector3d(2, -1.04, -16.32)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Light {
        targetname: "airlock_light02"
        position: Qt.vector3d(2, -1.76, -16.32)
        style: 35
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(10.3, -6.81, 1.84)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.19, -6.55, 1.81)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.62, -6.4, 1.55)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.79, -7.68, 2.69)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.06, -7.47, 2.56)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.76, -6.74, 1.66)
        source: "decals/_scorch3.png"
    }

    SuitItem {
        position: Qt.vector3d(1.76, -2.24, -10.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    SuitItem {
        position: Qt.vector3d(1.76, -2.24, -11.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    SuitItem {
        position: Qt.vector3d(1.76, -2.24, -13.12)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    GenericScigun {
        targetname: "thegun"
        position: Qt.vector3d(5.92, -2.2, -11.2)
        eulerRotation: Qt.vector3d(0, -33, 0)
        modelBody: -1
    }

    ScriptedSequence {
        targetname: "heythere"
        target: "xentalkrelay"
        position: Qt.vector3d(6.44, -2.56, -11.13)
        entity: "thegun"
        play: "seeya"
        idle: "onguard"
        moveTo: 4
        radius: 5.12
        angle: 255
    }

    ScriptedSequence {
        targetname: "heythere"
        position: Qt.vector3d(6.44, -2.56, -11.13)
        entity: "thesci"
        play: "seeya"
        idle: "onguard"
        moveTo: 4
        radius: 5.12
        angle: 255
        spawnflags: 16
    }

    OnceTrigger {
        body: map.model_37
        target: "heymaster"
    }

    ScriptedSequence {
        targetname: "putdown"
        target: "c3a2d_door01"
        position: Qt.vector3d(7.28, -2.56, -10.96)
        entity: "thesci"
        play: "push_button"
        moveTo: 1
        radius: 5.12
        angle: 154
    }

    MultiManager {
        targetname: "heymaster"
        position: Qt.vector3d(6.94, -2.16, -12.36)
        targets: [{ name: "barneyboy", delay: 0 }, { name: "gocenter", delay: 10 }, { name: "heythere", delay: 1 }]
    }

    RelayTrigger {
        targetname: "putdown"
        position: Qt.vector3d(6.72, -2.16, -12.37)
        triggerstate: 1
        killtarget: "thegun"
    }

    ScriptedSequence {
        targetname: "gocenter"
        position: Qt.vector3d(3.98, -2.56, -11.3)
        entity: "thesci"
        play: "gluonshow"
        moveTo: 1
        radius: 5.12
        angle: 275
        spawnflags: 96
    }

    MonsterClip {
        body: map.model_38
        targetname: "thesci"
    }

    ShotgunItem {
        position: Qt.vector3d(6.49, -2.56, -10.94)
        eulerRotation: Qt.vector3d(0, -102, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(6.83, -2.24, -11.44)
        eulerRotation: Qt.vector3d(0, -117, 0)
    }

    ScriptedSequence {
        targetname: "barneyboy"
        position: Qt.vector3d(5.04, -2.56, -12.08)
        entity: "theb"
        play: "c3a2_draw"
        moveTo: 2
        radius: 5.12
        angle: 260
    }

    MultiManager {
        targetname: "xentalkmm"
        position: Qt.vector3d(2.4, -1.92, -12)
        targets: [{ name: "4xentalk", delay: 30.6 }, { name: "5xentalk", delay: 33.9 }, { name: "6xentalk", delay: 40.6 }, { name: "8xentalk", delay: 54.4 }, { name: "7xentalk", delay: 44.9 }, { name: "2xentalk", delay: 2.5 }, { name: "3xentalk", delay: 5.6 }, { name: "1xentalk", delay: 0 }]
    }

    ScriptedSentence {
        targetname: "1xentalk"
        position: Qt.vector3d(2.88, -2.56, -10.64)
        entity: "thesci"
        sentence: "!SC_SURVEY1A"
        listener: "player"
        duration: 2.3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 2.4
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "2xentalk"
        position: Qt.vector3d(3.28, -2.56, -10.64)
        entity: "theb"
        sentence: "!BA_SURVEY2A"
        listener: "player"
        duration: 2.9
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 2.9
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "3xentalk"
        position: Qt.vector3d(2.88, -2.56, -11.04)
        entity: "thesci"
        sentence: "!SC_SURVEY3A"
        listener: "player"
        duration: 26.3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 26.4
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "7xentalk"
        position: Qt.vector3d(2.88, -2.56, -11.84)
        entity: "thesci"
        sentence: "!SC_SURVEY7A"
        listener: "player"
        duration: 9.3
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 9.4
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "5xentalk"
        position: Qt.vector3d(2.88, -2.56, -11.44)
        entity: "thesci"
        sentence: "!SC_SURVEY5A"
        listener: "player"
        duration: 6.5
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 6.6
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "4xentalk"
        position: Qt.vector3d(3.28, -2.56, -11.04)
        entity: "theb"
        sentence: "!BA_SURVEY4A"
        listener: "player"
        duration: 1.7
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 1.7
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "6xentalk"
        position: Qt.vector3d(3.28, -2.56, -11.44)
        entity: "theb"
        sentence: "!BA_SURVEY6A"
        listener: "player"
        duration: 4.1
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 4.1
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "8xentalk"
        target: "jumpbuttonmm"
        position: Qt.vector3d(3.28, -2.56, -11.84)
        entity: "theb"
        sentence: "!BA_SURVEY8A"
        listener: "player"
        duration: 3.7
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 3.7
        spawnflags: 5
    }

    RelayTrigger {
        targetname: "xentalkrelay"
        target: "xentalkmm"
        position: Qt.vector3d(3.84, -1.92, -10.48)
        triggerstate: 1
        delay: 5
    }

    RelayTrigger {
        targetname: "killxentalk"
        position: Qt.vector3d(3.92, -1.84, -12.48)
        killtarget: "xentalkmm"
    }

    Trigger {
        body: map.model_39
    }

    Healthkit {
        position: Qt.vector3d(6.48, -2.56, -14.32)
    }

    GaussItem {
        position: Qt.vector3d(7.44, -2.08, -16.08)
    }

    Battery {
        position: Qt.vector3d(6, -2.56, -16.88)
        eulerRotation: Qt.vector3d(0, -72, 0)
    }

    Battery {
        position: Qt.vector3d(7.44, -2.56, -16.88)
        eulerRotation: Qt.vector3d(0, 142, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(6.4, -2.56, -16.88)
        eulerRotation: Qt.vector3d(0, -162, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(6.8, -2.56, -16.88)
        eulerRotation: Qt.vector3d(0, -60, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(7.44, -2.56, -14.32)
        eulerRotation: Qt.vector3d(0, -60, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(6, -1.64, -16.88)
        eulerRotation: Qt.vector3d(0, -63, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(7.4, -1.64, -14.32)
        eulerRotation: Qt.vector3d(0, -173, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(7.44, -1.64, -14.96)
        eulerRotation: Qt.vector3d(0, -100, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(6.2, -1.64, -15.28)
        eulerRotation: Qt.vector3d(0, -125, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(6.56, -1.64, -15.28)
        eulerRotation: Qt.vector3d(0, 177, 0)
    }

    PythonAmmoItem {
        position: Qt.vector3d(3.2, -2.08, -12.68)
        eulerRotation: Qt.vector3d(0, 117, 0)
    }

    PythonAmmoItem {
        position: Qt.vector3d(3.2, -2.08, -13.04)
        eulerRotation: Qt.vector3d(0, 24, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(7.44, -2.48, -16.52)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    WeaponBox {
        position: Qt.vector3d(6.96, -2.48, -15.84)
        eulerRotation: Qt.vector3d(0, 135, 0)
        contents: ({ egonAmmo: 60, tripmineAmmo: 7, satchelAmmo: 5 })
    }

    WeaponBox {
        position: Qt.vector3d(6.4, -2.48, -15.84)
        eulerRotation: Qt.vector3d(0, -76, 0)
        contents: ({ mp5Grenades: 8, ammo357: 30, ammoRockets: 8 })
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(6.4, -2.08, -16.88)
        eulerRotation: Qt.vector3d(0, -56, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(7.04, -2.08, -16.88)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(7.44, -2.08, -16.88)
        eulerRotation: Qt.vector3d(0, -131, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(7.2, -1.64, -16.88)
        eulerRotation: Qt.vector3d(0, -83, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(6.8, -1.64, -16.88)
        eulerRotation: Qt.vector3d(0, -83, 0)
    }

    TripmineItem {
        position: Qt.vector3d(6, -2.48, -15.28)
    }

    TripmineItem {
        position: Qt.vector3d(6.4, -2.48, -15.28)
        eulerRotation: Qt.vector3d(0, 101, 0)
    }

    SatchelItem {
        position: Qt.vector3d(7.44, -2.56, -15.28)
        eulerRotation: Qt.vector3d(0, -61, 0)
    }

    SatchelItem {
        position: Qt.vector3d(7.44, -2.56, -14.88)
        eulerRotation: Qt.vector3d(0, 139, 0)
    }

    TripmineItem {
        position: Qt.vector3d(7.16, -1.6, -15.28)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Healthkit {
        position: Qt.vector3d(6.56, -2.12, -15.28)
    }

    Healthkit {
        position: Qt.vector3d(6.96, -2.12, -15.28)
    }

    PythonAmmoItem {
        position: Qt.vector3d(6.4, -1.64, -16.88)
        eulerRotation: Qt.vector3d(0, -118, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(6.96, -2.56, -14.32)
        eulerRotation: Qt.vector3d(0, -118, 0)
    }

    Door {
        body: map.model_40
        targetname: "c3a2d_door3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        dmg: 1000
        movesnd: 6
        stopsnd: 6
        lockedSound: 2
        spawnflags: 33
        mins: Qt.vector3d(-0.8, -1.92, -9.92)
        maxs: Qt.vector3d(0.8, -1.28, -9.76)
    }

    Door {
        body: map.model_41
        targetname: "c3a2d_door3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        dmg: 1000
        movesnd: 6
        stopsnd: 6
        lockedSound: 2
        spawnflags: 33
        mins: Qt.vector3d(-0.8, -2.56, -9.92)
        maxs: Qt.vector3d(0.8, -1.92, -9.76)
    }

    Door {
        body: map.model_42
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-10.4, -2.56, -0.8)
        maxs: Qt.vector3d(-10.32, -1.28, 0.8)
    }

    Door {
        body: map.model_43
        targetname: "c3a2d_door2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        dmg: 1000
        movesnd: 6
        stopsnd: 6
        lockedSound: 2
        mins: Qt.vector3d(2.88, -1.92, -17.12)
        maxs: Qt.vector3d(3.04, -1.28, -15.52)
    }

    Door {
        body: map.model_44
        targetname: "c3a2d_door2"
        target: "c3a2d_killend"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.04
        wait: -1
        dmg: 1000
        movesnd: 6
        stopsnd: 6
        lockedSound: 2
        mins: Qt.vector3d(2.88, -2.56, -17.12)
        maxs: Qt.vector3d(3.04, -1.92, -15.52)
    }

    Light {
        targetname: "longjump_light"
        position: Qt.vector3d(4.48, -1.96, -18.08)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light02"
        position: Qt.vector3d(1.76, -3.46, 0)
        style: 37
        spawnflags: 1
    }

    Sprite {
        targetname: "c3a2d_sprite02"
        position: Qt.vector3d(0, -1.8, 0)
        source: "sprites/b-tele1.png"
        frameCount: 25
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
    }

    Funnel {
        targetname: "c3a2d_particles"
        position: Qt.vector3d(0, -1.92, 0)
    }

    Beam {
        targetname: "c3a2d_topbeam02"
        position: Qt.vector3d(5.84, 0.32, -4)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "bigtele_zap01a"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 255
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 200
        rendercolor: "#ff8040"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_topbeam02"
        position: Qt.vector3d(6.24, 0.32, -4)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "bigtele_zap01a"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 256
    }

    AmbientGeneric {
        targetname: "c3a2d_sound01"
        position: Qt.vector3d(6.96, 1.52, 3.2)
        message: "ambience/bigwarning.wav"
        looped: true
        health: 4
        volstart: 4
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "c3a2d_sound02"
        position: Qt.vector3d(7.2, 1.52, 3.2)
        message: "ambience/zapmachine.wav"
        looped: true
        health: 6
        volstart: 1
        fadein: 100
        fadeout: 50
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "c3a2d_sound03"
        position: Qt.vector3d(7.44, 1.52, 3.2)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 10
        volstart: 5
        fadein: 50
        fadeout: 25
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "c3a2d_sound04"
        position: Qt.vector3d(6.72, 1.52, 2.88)
        message: "debris/beamstart1.wav"
        soundLength: 2.7
        health: 3
        volstart: 3
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "c3a2d_sound05"
        position: Qt.vector3d(6.96, 1.52, 2.88)
        message: "ambience/particle_suck2.wav"
        soundLength: 4.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "c3a2d_sound06"
        position: Qt.vector3d(7.2, 1.52, 2.88)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "c3a2d_sound07"
        position: Qt.vector3d(7.44, 1.52, 2.88)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 10
        volstart: 10
        fadein: 2
        fadeout: 10
        spawnflags: 17
    }

    AmbientGeneric {
        position: Qt.vector3d(6.72, 1.52, 3.2)
        message: "ambience/alien_builder.wav"
        looped: true
        health: 2
        volstart: 2
        spawnflags: 1
    }

    Shake {
        targetname: "c3a2d_shake01"
        position: Qt.vector3d(6.72, 1.52, 2.24)
        amplitude: 4
        frequency: 2.5
        duration: 30
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "c3a2d_shake02"
        position: Qt.vector3d(6.96, 1.52, 2.24)
        amplitude: 8
        frequency: 5
        duration: 30
        radius: 5
        spawnflags: 1
    }

    InfoTarget {
        targetname: "bigtele_zap01c"
        position: Qt.vector3d(0, -1.8, 0)
    }

    Light {
        targetname: "c3a2d_light02"
        position: Qt.vector3d(-1.92, -3.46, 0)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light02"
        position: Qt.vector3d(0, -3.46, 2)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light02"
        position: Qt.vector3d(0, -3.46, -1.94)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light03"
        position: Qt.vector3d(0, 0.44, 0)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light03"
        position: Qt.vector3d(0, 2.34, 0)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light03"
        position: Qt.vector3d(0, -1.28, -3.32)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light03"
        position: Qt.vector3d(-3.3, -1.28, 0)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light03"
        position: Qt.vector3d(0.04, -1.28, 3.32)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light02"
        position: Qt.vector3d(0, 3.14, 0)
        style: 37
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "c3a2d_sound08"
        position: Qt.vector3d(7.68, 1.52, 2.88)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 8
        volstart: 1
        fadein: 100
        fadeout: 50
        spawnflags: 17
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(5.84, 0.32, -4.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat01"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        radius: 2.56
        rendercolor: "#f7c709"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(6.24, 0.32, -4.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat01"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(6.24, 0.32, -5.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat02"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(5.84, 0.32, -5.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat02"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#f7c709"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(5.84, 0.32, -5.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat03"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#f7c709"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(6.24, 0.32, -5.44)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat03"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(6.24, 0.32, -5.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat04"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 16
        noiseAmplitude: 32
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 256
    }

    Beam {
        targetname: "c3a2d_sidebeam02"
        position: Qt.vector3d(5.84, 0.32, -5.84)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2_sat04"
        lightningEnd: "bigtele_zap01c"
        life: 0
        strikeTime: 3
        boltWidth: 128
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        rendercolor: "#f7c709"
        spawnflags: 256
    }

    Beam {
        targetname: "wildbeam01"
        position: Qt.vector3d(0, -3.08, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "wildbeam01"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 16
        noiseAmplitude: 64
        textureScroll: 32
        framestart: 0
        framerate: 1
        renderamt: 150
        radius: 3.5
        rendercolor: "#ffffff"
        spawnflags: 37
    }

    EnvSound {
        position: Qt.vector3d(0, -1.92, -11.2)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(10.56, -1.92, -7.84)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(10.56, -1.92, -10.24)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(3.36, -1.92, -14.72)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(3.36, -1.92, -16)
        radius: 1.28
        roomtype: 18
    }

    MultipleTrigger {
        body: map.model_45
        target: "c3a2d_dr_mm"
        wait: 4
    }

    ScriptedSentence {
        targetname: "c3a2_portaudio01"
        position: Qt.vector3d(4.8, 0.16, -1.36)
        entity: "c3a2_portsci"
        sentence: "!SC_UPHERE"
        listener: "player"
        duration: 4.8
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 4.9
        spawnflags: 4
    }

    Scientist {
        targetname: "c3a2_portsci"
        position: Qt.vector3d(7.98, 0.64, -0.02)
        eulerRotation: Qt.vector3d(0, -172, 0)
        modelBody: 1
        triggerCondition: 4
        triggerTarget: "c3a2_destroy01"
        spawnflags: 2
    }

    ScriptedSentence {
        targetname: "c3a2_portaudio02"
        position: Qt.vector3d(5.2, 0.16, -1.36)
        entity: "c3a2_portsci"
        sentence: "!SC_PORTAL"
        listener: "player"
        duration: 13.1
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 13.2
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "c3a2_portaudio04"
        position: Qt.vector3d(6, 0.16, -1.36)
        entity: "c3a2_portsci"
        sentence: "!SC_PORTOPEN"
        listener: "player"
        duration: 2.1
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 2.2
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "c3a2_portaudio03"
        position: Qt.vector3d(5.6, 0.16, -1.36)
        entity: "c3a2_portsci"
        sentence: "!SC_POSITION"
        listener: "player"
        duration: 2.7
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 2.8
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "c3a2_portaudio05"
        position: Qt.vector3d(6.4, 0.16, -1.36)
        entity: "c3a2_portsci"
        sentence: "!SC_FOREVER"
        listener: "player"
        duration: 2.4
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 2.4
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "c3a2_portaudio07"
        position: Qt.vector3d(7.2, 0.16, -1.36)
        entity: "c3a2_portsci"
        sentence: "!SC_FOOL"
        listener: "player"
        duration: 1.3
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 1.4
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "c3a2_portaudio06"
        position: Qt.vector3d(6.8, 0.16, -1.36)
        entity: "c3a2_portsci"
        sentence: "!SC_NOTYET"
        listener: "player"
        duration: 1.1
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 1.2
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_46
        target: "portalbegin_mm"
    }

    OnceTrigger {
        body: map.model_47
        targetname: "notyettrigger"
        target: "c3a2_portaudio06"
        delay: 3
        master: "portaudio_ms"
    }

    RelayTrigger {
        targetname: "c3a2_killtarget01"
        position: Qt.vector3d(-5.54, -2.04, 0.76)
        killtarget: "notyettrigger"
    }

    HurtTrigger {
        body: map.model_48
        targetname: "badportal"
        dmg: 10000
        damagetype: 1024
    }

    OnceTrigger {
        body: map.model_49
        targetname: "badportal"
        target: "c3a2_portaudio07"
    }

    RelayTrigger {
        targetname: "c3a2_killtarget02"
        position: Qt.vector3d(-5.52, -2.04, 0.48)
        killtarget: "badportal"
    }

    MultiManager {
        targetname: "portaudio_mm"
        position: Qt.vector3d(-1.28, 1.52, -8.8)
        targets: [{ name: "save_ms", delay: 9 }, { name: "portalguy", delay: 20 }, { name: "stage1_mm", delay: 24 }, { name: "portaudio_ms", delay: 11 }, { name: "c3a2_portaudio02", delay: 10 }]
    }

    MultiSource {
        targetname: "portaudio_ms"
        position: Qt.vector3d(-5.84, -2, 0.8)
    }

    GaussclipItem {
        position: Qt.vector3d(3.12, -2.08, -12.32)
        eulerRotation: Qt.vector3d(0, -130, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(2.64, -2.08, -12.32)
        eulerRotation: Qt.vector3d(0, 69, 0)
    }

    MusicTrigger {
        body: map.model_50
        health: 19
    }

    Door {
        body: map.model_51
        targetname: "longjump_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.2
        lip: -0.04
        wait: -1
        movesnd: 4
        spawnflags: 32
        mins: Qt.vector3d(3.92, -2.56, -17.88)
        maxs: Qt.vector3d(4.48, -1.28, -17.8)
    }

    Door {
        body: map.model_52
        targetname: "longjump_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.2
        lip: -0.04
        wait: -1
        movesnd: 4
        spawnflags: 32
        mins: Qt.vector3d(4.48, -2.56, -17.88)
        maxs: Qt.vector3d(5.04, -1.28, -17.8)
    }

    MultiManager {
        targetname: "longjump_mm"
        position: Qt.vector3d(4.92, -2.28, -17.28)
        targets: [{ name: "jumpspeak", delay: 0 }, { name: "longjump_light", delay: 2 }, { name: "longjump_door", delay: 0 }]
    }

    Light {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(6.4, 2.38, 4.96)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(6.32, 2.38, -4.96)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(3.12, 2.38, -7.6)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-3.12, 2.38, 7.6)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-2.08, 2.38, -7.84)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-5.36, 2.38, -4.16)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-6.8, 2.38, 3.92)
        style: 38
        spawnflags: 1
    }

    EnvSound {
        position: Qt.vector3d(6.08, -1.92, -11.6)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(8.66, -1.92, -11.6)
        radius: 1.28
        roomtype: 19
    }

    LongjumpItem {
        position: Qt.vector3d(4.48, -2.09, -18.06)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    InfoLandmark {
        targetname: "c3a2_c4a1"
        position: Qt.vector3d(-2.68, -2.48, -11.44)
    }

    TeleportDestination {
        targetname: "d00a"
        position: Qt.vector3d(-2.68, -2.56, -11.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_53
        target: "d00a"
        dmg: 5000
        damagetype: 1024
    }

    TeleportTrigger {
        body: map.model_54
        target: "d00a"
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(4.48, 1.88, 6.36)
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
        position: Qt.vector3d(4.48, 1.88, 6.36)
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
        targetname: "c3a2_spawn03"
        target: "c3a2_03mm"
        position: Qt.vector3d(4.48, 1.4, 6.36)
        eulerRotation: Qt.vector3d(0, -9, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 10
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(4.48, 1.88, 6.36)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 3
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(4.48, 1.88, 6.36)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 3
        spawnflags: 49
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(4.48, 1.88, 6.36)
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
        radius: 5
        rendercolor: "#c5f3a9"
        spawnflags: 6
    }

    MultiManager {
        targetname: "c3a2_03mm"
        position: Qt.vector3d(4.48, 1.88, 6.36)
        targets: [{ name: "smtele_beams03", delay: 0 }, { name: "smtele_beams03#1", delay: 1 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sound03a", delay: 0 }]
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(0.12, 1.96, -5.64)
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
        targetname: "smtele_sprite02b"
        position: Qt.vector3d(0.12, 1.96, -5.64)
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
        targetname: "c3a2_spawn02"
        target: "c3a2_02mm"
        position: Qt.vector3d(0.12, 1.48, -5.64)
        eulerRotation: Qt.vector3d(0, -9, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 10
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(0.12, 1.96, -5.64)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 3
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(0.12, 1.96, -5.64)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 3
        spawnflags: 49
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(0.12, 1.96, -5.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams02"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 5
        rendercolor: "#c5f3a9"
        spawnflags: 6
    }

    MultiManager {
        targetname: "c3a2_02mm"
        position: Qt.vector3d(0.12, 1.96, -5.64)
        targets: [{ name: "smtele_beams02", delay: 0 }, { name: "smtele_beams02#1", delay: 1 }, { name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sprite02b", delay: 0 }, { name: "smtele_sound02a", delay: 0 }]
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(-2.6, 1.12, -0.16)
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
        targetname: "smtele_sprite01b"
        position: Qt.vector3d(-2.6, 1.12, -0.16)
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
        targetname: "c3a2_spawn01"
        target: "c3a2_01mm"
        position: Qt.vector3d(-2.6, 0.64, -0.16)
        eulerRotation: Qt.vector3d(0, -9, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 10
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(-2.6, 1.12, -0.16)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 3
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(-2.6, 1.12, -0.16)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 3
        spawnflags: 49
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(-2.6, 1.12, -0.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams01"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 5
        rendercolor: "#c5f3a9"
        spawnflags: 6
    }

    MultiManager {
        targetname: "c3a2_01mm"
        position: Qt.vector3d(-2.6, 1.12, -0.16)
        targets: [{ name: "smtele_beams01", delay: 0 }, { name: "smtele_beams01#1", delay: 1 }, { name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_sound01a", delay: 0 }]
    }

    MultiManager {
        targetname: "c3a2monsters01"
        position: Qt.vector3d(3.92, -1.52, 3.2)
        targets: [{ name: "c3a2d_killend2", delay: 0 }, { name: "c3a2monsters02", delay: 12 }, { name: "c3a2_spawn03#1", delay: 6.5 }, { name: "c3a2_spawn03", delay: 6 }, { name: "c3a2_spawn02#1", delay: 3.5 }, { name: "c3a2_spawn02", delay: 3 }, { name: "c3a2_spawn01#1", delay: 0.5 }, { name: "c3a2_spawn01", delay: 0 }]
    }

    MultiManager {
        targetname: "c3a2monsters02"
        position: Qt.vector3d(4.16, -1.52, 3.2)
        targets: [{ name: "c3a2monsters01", delay: 9 }, { name: "c3a2_spawn03#1", delay: 6.5 }, { name: "c3a2_spawn03", delay: 6 }, { name: "c3a2_spawn02#1", delay: 3.5 }, { name: "c3a2_spawn02", delay: 3 }, { name: "c3a2_spawn01#1", delay: 0.5 }, { name: "c3a2_spawn01", delay: 0 }]
    }

    Beam {
        targetname: "c3a2d_topbeam03"
        position: Qt.vector3d(0, 3.44, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2d_topbeam03"
        life: 0.25
        strikeTime: -0.25
        boltWidth: 255
        noiseAmplitude: 64
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 200
        radius: 10.24
        rendercolor: "#ff0000"
        spawnflags: 324
    }

    Beam {
        targetname: "c3a2d_topbeam03"
        position: Qt.vector3d(0, 3.44, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "c3a2d_topbeam03"
        life: 0.25
        strikeTime: -0.25
        boltWidth: 20
        noiseAmplitude: 128
        textureScroll: 35
        framestart: 1
        framerate: 0
        renderamt: 128
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 292
    }

    Shake {
        targetname: "c3a2d_shake03"
        position: Qt.vector3d(7.2, 1.52, 2.24)
        amplitude: 8
        frequency: 128
        duration: 60
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "c3a2d_exp01"
        position: Qt.vector3d(0, 2.88, 0)
        magnitude: 300
    }

    Explosion {
        targetname: "c3a2d_exp02"
        position: Qt.vector3d(0, 3.2, 0)
        magnitude: 100
    }

    Fade {
        targetname: "c3a2d_fade"
        position: Qt.vector3d(3.92, 1.46, 1.84)
        rendercolor: "#ff0000"
        renderamt: 255
        holdtime: 100
        duration: 0.1
    }

    HurtTrigger {
        body: map.model_55
        targetname: "c3a2d_alldead"
        dmg: 10000
        damagetype: 1024
        spawnflags: 2
    }

    Explosion {
        targetname: "c3a2d_exp03"
        position: Qt.vector3d(-3.12, -1.74, 7.94)
        magnitude: 100
    }

    Explosion {
        targetname: "c3a2d_exp04"
        position: Qt.vector3d(-5.5, -1.74, -4.47)
        magnitude: 300
    }

    Explosion {
        targetname: "c3a2d_exp05"
        position: Qt.vector3d(3.38, 0.37, -7.76)
        magnitude: 300
    }

    AmbientGeneric {
        targetname: "c3a2d_sound09"
        position: Qt.vector3d(7.91, 1.52, 2.88)
        message: "ambience/siren.wav"
        looped: true
        health: 8
        volstart: 1
        fadein: 100
        fadeout: 50
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "c3a2d_sound10"
        position: Qt.vector3d(8.13, 1.52, 2.88)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 8
        volstart: 8
        fadein: 100
        fadeout: 50
        spawnflags: 17
    }

    LoadSaved {
        targetname: "c3a2d_load"
        position: Qt.vector3d(3.9, 1.13, 1.56)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 2
        loadtime: 0
    }

    ScriptedSequence {
        targetname: "jumpbutton"
        target: "longjump_mm"
        position: Qt.vector3d(5.04, -2.56, -17.04)
        entity: "thesci"
        play: "push_button"
        moveTo: 1
        radius: 5.12
        angle: 270
        spawnflags: 96
    }

    ScriptedSentence {
        targetname: "jumpspeak"
        position: Qt.vector3d(5.04, -2.56, -16.7)
        entity: "thesci"
        sentence: "!SC_LJUMP"
        listener: "player"
        duration: 10
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 14.8
        spawnflags: 4
    }

    EnvSound {
        position: Qt.vector3d(3.36, -1.92, -14.72)
        radius: 1.28
        roomtype: 19
    }

    MultiManager {
        targetname: "jumpbuttonmm"
        position: Qt.vector3d(5.04, -1.64, -16.32)
        targets: [{ name: "jumpbutton", delay: 0 }]
    }

    Wall {
        body: map.model_56
        targetname: "retinal_scanner"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "retinalscan"
        target: "control_retinal1mm"
        position: Qt.vector3d(3.45, -2.56, -15.21)
        entity: "thesci"
        moveTo: 1
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    AmbientGeneric {
        targetname: "retinal_blip1"
        position: Qt.vector3d(3.69, -1.43, -15.19)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "control_retinal1mm"
        position: Qt.vector3d(3.54, -1.75, -15.59)
        targets: [{ name: "retinal_scannermm", delay: 0 }, { name: "control_retinal2", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "retinal_blip2"
        position: Qt.vector3d(3.87, -1.43, -15.19)
        message: "buttons/button7.wav"
        soundLength: 0.6
        health: 7
        volstart: 5
        spawnflags: 50
    }

    ScriptedSequence {
        targetname: "control_retinal2"
        target: "control_retinal_done"
        position: Qt.vector3d(3.45, -2.56, -15.21)
        entity: "thesci"
        play: "retina"
        moveTo: 1
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    MultiManager {
        targetname: "retinal_scannermm"
        position: Qt.vector3d(3.29, -1.76, -15.21)
        targets: [{ name: "c3a2d_door2", delay: 4 }, { name: "retinal_scanner#11", delay: 2 }, { name: "retinal_scanner#10", delay: 5.8 }, { name: "retinal_scanner#9", delay: 5.5 }, { name: "retinal_scanner#8", delay: 5.3 }, { name: "retinal_scanner#7", delay: 5 }, { name: "retinal_scanner#6", delay: 4.7 }, { name: "retinal_scanner#5", delay: 4.4 }, { name: "retinal_scanner#4", delay: 4.1 }, { name: "retinal_scanner#3", delay: 3.8 }, { name: "retinal_scanner#2", delay: 3.5 }, { name: "retinal_blip2", delay: 3.5 }, { name: "retinal_blip1#18", delay: 3 }, { name: "retinal_blip1#17", delay: 2.9 }, { name: "retinal_blip1#16", delay: 2.8 }, { name: "retinal_blip1#15", delay: 2.7 }, { name: "retinal_blip1#14", delay: 2.6 }, { name: "retinal_blip1#13", delay: 2.5 }, { name: "retinal_blip1#12", delay: 2.4 }, { name: "retinal_blip1#11", delay: 2.3 }, { name: "retinal_blip1#10", delay: 2.2 }, { name: "retinal_blip1#9", delay: 2.1 }, { name: "retinal_blip1#8", delay: 2 }, { name: "retinal_blip1#7", delay: 1.8 }, { name: "retinal_blip1#6", delay: 1.6 }, { name: "retinal_blip1#5", delay: 1.4 }, { name: "retinal_blip1#4", delay: 1.2 }, { name: "retinal_blip1#3", delay: 1 }, { name: "retinal_blip1#2", delay: 0.7 }, { name: "retinal_blip1#1", delay: 0.4 }, { name: "retinal_blip1", delay: 0.1 }, { name: "retinal_scanner#1", delay: 2 }, { name: "retinal_scanner", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "control_retinal_done"
        position: Qt.vector3d(4.12, -2.56, -14.48)
        entity: "thesci"
        play: "idle1"
        moveTo: 1
        radius: 5.12
        angle: 315
    }

    AmbientGeneric {
        targetname: "retinal_blip1_denied"
        position: Qt.vector3d(3.28, -1.75, -15.67)
        message: "!na0"
        health: 5
        volstart: 5
        spawnflags: 50
    }

    MultiManager {
        targetname: "denied_retinalmmx"
        position: Qt.vector3d(3.28, -1.76, -15.46)
        targets: [{ name: "retinal_scanner#1", delay: 3 }, { name: "retinal_scanner", delay: 0 }, { name: "retinal_blip1_denied", delay: 2 }]
    }

    Button {
        body: map.model_57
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
        mins: Qt.vector3d(3.28, -2.21, -15.33)
        maxs: Qt.vector3d(3.29, -1.9, -15.09)
    }

    EnvSound {
        position: Qt.vector3d(3.36, -1.92, -14.72)
        radius: 1.28
        roomtype: 19
    }

    OnceTrigger {
        body: map.model_58
        target: "retinalscan"
    }

    ScriptedSequence {
        targetname: "portalguy"
        target: "portalguy"
        position: Qt.vector3d(3.64, 0.64, 0)
        entity: "c3a2_portsci"
        idle: "portal"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 68
    }

    Door {
        body: map.model_59
        targetname: "dontopen"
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
        mins: Qt.vector3d(4.16, 0.64, -0.32)
        maxs: Qt.vector3d(9.48, 0.96, -0.3)
    }

    Door {
        body: map.model_60
        targetname: "dontopen"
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
        mins: Qt.vector3d(4.16, 0.64, 0.3)
        maxs: Qt.vector3d(9.48, 0.96, 0.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.32, 1.6, -1.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.2, 1.6, -3.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(6.08, 1.6, -5.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(2.72, 1.6, -6.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.48, 1.6, -7.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(-4.48, 1.6, -6.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(-3.32, 1.6, -5)
    }

    InfoNodeAir {
        position: Qt.vector3d(-4.88, 1.6, -3.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(-8.36, 1.6, -1.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(-5.96, 1.6, -0.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(-3.36, 1.6, 0.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(-6.2, 1.6, 1.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(-7.44, 1.6, 4.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(-4.72, 1.6, 4.56)
    }

    InfoNodeAir {
        position: Qt.vector3d(-5.08, 1.6, 6.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(-2.44, 1.6, 6.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.24, 1.6, 8.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.04, 1.6, 4.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(2.96, 1.6, 7.44)
    }

    InfoNodeAir {
        position: Qt.vector3d(5.16, 1.6, 6.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(3.72, 1.6, 3.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(7.96, 1.6, 3.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.88, 1.6, 1.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(1.84, 1.6, -0.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.16, 1.6, 2.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(-1.92, 1.6, -0.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(0.16, 1.6, -1.88)
    }

    Fade {
        targetname: "c3a2d_fade2"
        position: Qt.vector3d(4.12, 1.46, 1.84)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 100
        duration: 0.5
    }

    LightSpot {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-3.12, 1.12, 7.6)
        style: 38
        spawnflags: 1
    }

    LightSpot {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-6.8, 1.12, 3.92)
        style: 38
        spawnflags: 1
    }

    LightSpot {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-5.36, 1.12, -4.16)
        style: 38
        spawnflags: 1
    }

    LightSpot {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(-2.08, 1.12, -7.84)
        style: 38
        spawnflags: 1
    }

    LightSpot {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(3.12, 1.12, -7.6)
        style: 38
        spawnflags: 1
    }

    LightSpot {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(6.32, 1.12, -4.96)
        style: 38
        spawnflags: 1
    }

    LightSpot {
        targetname: "c3a2d_light01"
        position: Qt.vector3d(6.4, 1.12, 4.96)
        style: 38
        spawnflags: 1
    }

    MultiManager {
        targetname: "portalbegin_mm"
        position: Qt.vector3d(-1.28, -1.92, -9.12)
        targets: [{ name: "c3a2d_door3", delay: 0 }, { name: "portaudio_mm", delay: 25 }, { name: "c3a2_portaudio01", delay: 0 }]
    }

    InfoNodeAir {
        position: Qt.vector3d(8.16, 1.6, 1.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(6.4, 1.6, -0.16)
    }

    InfoNodeAir {
        position: Qt.vector3d(8, 1.6, -1.28)
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(3.2, 1.04, -0.48)
        maxs: Qt.vector3d(3.72, 1.56, -0.44)
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(3.16, 1.04, -0.48)
        maxs: Qt.vector3d(3.2, 1.56, 0.32)
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(3.2, 0.64, 0.28)
        maxs: Qt.vector3d(3.72, 1.56, 0.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.84, -0.88, 0.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.44, -0.88, -0.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(3.44, -0.88, -5.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(-1.36, -0.88, -5.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(-3.96, -0.88, -4.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(-6.2, -0.88, -2.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(-6.92, -0.88, -0.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(-6.6, -0.88, 2.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(-4.28, -0.88, 5.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(-1.08, -0.88, 6.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(0.8, -0.88, 6.68)
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_65
        targetname: "c3a2d_break06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-0.2, 3.68, -0.12)
        maxs: Qt.vector3d(0.16, 3.72, 1)
    }

    Breakable {
        body: map.model_66
        targetname: "c3a2d_break05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-0.08, 3.68, -0.32)
        maxs: Qt.vector3d(1.08, 3.72, 1)
    }

    Breakable {
        body: map.model_67
        targetname: "c3a2d_break02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-0.8, 3.68, -0.32)
        maxs: Qt.vector3d(-0.08, 3.72, 1)
    }

    Breakable {
        body: map.model_68
        targetname: "c3a2d_break04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-0.84, 3.68, -1.04)
        maxs: Qt.vector3d(0.48, 3.72, -0.12)
    }

    Breakable {
        body: map.model_69
        targetname: "c3a2d_break03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-0.2, 3.68, -1.04)
        maxs: Qt.vector3d(1.08, 3.72, 0.24)
    }

    AmbientGeneric {
        targetname: "c3a2_sciscream"
        position: Qt.vector3d(3.76, 1.4, 0.52)
        message: "scientist/scream2.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    LoadSaved {
        targetname: "c3a2d_restart"
        position: Qt.vector3d(5.2, -1.2, -10.64)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 15
        duration: 2
        loadtime: 10
    }

    Fade {
        targetname: "flash_2"
        position: Qt.vector3d(7.44, 1.84, -2.64)
        rendercolor: "#ffffff"
        renderamt: 128
        holdtime: 0
        duration: 0.3
    }

    Fade {
        targetname: "flash_1"
        position: Qt.vector3d(7.28, 1.84, -2.64)
        rendercolor: "#1bb6be"
        renderamt: 200
        holdtime: 0
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_4"
        position: Qt.vector3d(7.44, 1.84, -2.96)
        rendercolor: "#000000"
        renderamt: 128
        holdtime: 0.1
        duration: 0.3
    }

    Fade {
        targetname: "flash_3"
        position: Qt.vector3d(7.28, 1.84, -2.96)
        rendercolor: "#ff0000"
        renderamt: 200
        holdtime: 0
        duration: 0.5
        spawnflags: 1
    }

    MultiManager {
        targetname: "c3a2d_flash2"
        position: Qt.vector3d(6.96, 1.92, -2.96)
        targets: [{ name: "flash_4", delay: 0.5 }, { name: "flash_3", delay: 0 }]
    }

    MultiManager {
        targetname: "c3a2d_flash"
        position: Qt.vector3d(6.96, 1.92, -2.64)
        targets: [{ name: "flash_1", delay: 0 }, { name: "flash_2", delay: 0.5 }]
    }

    MultiManager {
        targetname: "stage4a_mm"
        position: Qt.vector3d(5.92, 1.52, 2.24)
        targets: [{ name: "c3a2d_flash", delay: 0 }, { name: "c3a2d_sidebeam02", delay: 0.5 }, { name: "c3a2d_sidebeam01", delay: 0.3 }, { name: "c3a2d_sound04", delay: 0 }, { name: "c3a2d_topbeam02", delay: 0.4 }, { name: "c3a2d_topbeam01", delay: 0.2 }, { name: "c3a2d_sound07", delay: 0.7 }, { name: "c3a2d_sound06", delay: 0.4 }, { name: "c3a2d_light03", delay: 0.1 }, { name: "c3a2d_light02", delay: 0 }, { name: "c3a2d_sprite02", delay: 0.2 }]
    }

    MultiManager {
        targetname: "stage4_mm"
        position: Qt.vector3d(5.68, 1.52, 2.24)
        targets: [{ name: "c3a2d_sprite03", delay: 10.3 }, { name: "c3a2d_sprite02", delay: 10.2 }, { name: "stage4a_mm", delay: 1 }, { name: "c3a2_destroy01", delay: 40 }, { name: "c3a2_killtarget02", delay: 9.9 }, { name: "c3a2_killtarget01", delay: 10.1 }, { name: "c3a2_portaudio05", delay: 25 }, { name: "c3a2_portaudio04", delay: 10 }]
    }

    MultiManager {
        targetname: "stage3_mm"
        position: Qt.vector3d(5.68, 1.52, 2.56)
        targets: [{ name: "c3a2d_flash", delay: 5 }, { name: "c3a2d_sound05", delay: 15.2 }, { name: "c3a2d_sound03", delay: 15.1 }, { name: "c3a2d_particles", delay: 15 }, { name: "c3a2_portaudio03", delay: 10 }, { name: "c3a2d_wildbeam01", delay: 5.3 }, { name: "c3a2d_sound08", delay: 5.2 }, { name: "c3a2d_wall02", delay: 1 }, { name: "c3a2d_wall01", delay: 0 }, { name: "stage4_mm", delay: 17 }, { name: "c3a2d_sidebeam01", delay: 5.1 }, { name: "c3a2d_sound04", delay: 5 }, { name: "c3a2d_shake02", delay: 5.2 }]
    }

    MultiManager {
        targetname: "stage2_mm"
        position: Qt.vector3d(5.68, 1.52, 2.88)
        targets: [{ name: "c3a2_sciyelp2", delay: 14 }, { name: "c3a2_sciyelp1", delay: 3.8 }, { name: "c3a2d_flash", delay: 3 }, { name: "c3a2monsters01", delay: 3.6 }, { name: "c3a2d_sound01", delay: 15 }, { name: "c3a2d_sprite01", delay: 3.1 }, { name: "stage3_mm", delay: 30 }, { name: "c3a2d_light02", delay: 3.5 }, { name: "c3a2d_topbeam01", delay: 3.1 }, { name: "c3a2d_sound04", delay: 3 }, { name: "c3a2d_shake01", delay: 1.1 }, { name: "c3a2d_petals", delay: 1 }, { name: "c3a2d_sound03", delay: 3.4 }, { name: "c3a2d_sound02", delay: 3.3 }]
    }

    MultiManager {
        targetname: "stage1_mm"
        position: Qt.vector3d(5.68, 1.52, 3.2)
        targets: [{ name: "stage2_mm", delay: 10 }, { name: "c3a2d_sound02", delay: 3 }, { name: "c3a2d_sound00", delay: 2 }, { name: "c3a2d_light01", delay: 1 }, { name: "c3a2d_sound01", delay: 1 }]
    }

    MultiManager {
        targetname: "c3a2d_break_mm"
        position: Qt.vector3d(4.44, 1.44, 2.8)
        targets: [{ name: "c3a2d_flash2", delay: 0 }, { name: "c3a2d_break06", delay: 9.2 }, { name: "c3a2d_break05", delay: 9 }, { name: "c3a2d_break04", delay: 6 }, { name: "c3a2d_break03", delay: 2.5 }, { name: "c3a2d_break02", delay: 2 }, { name: "c3a2d_break01", delay: 0 }]
    }

    MultiManager {
        targetname: "c3a2_destroy02"
        position: Qt.vector3d(4.16, -1.52, 2.8)
        targets: [{ name: "c3a2d_break_mm", delay: 1 }, { name: "c3a2d_fade2", delay: 6.2 }, { name: "c3a2d_load", delay: 9 }, { name: "c3a2d_sound10", delay: 0.1 }, { name: "c3a2d_exp05", delay: 7 }, { name: "c3a2d_exp04", delay: 5 }, { name: "c3a2d_exp03", delay: 3.1 }, { name: "c3a2d_alldead", delay: 6.1 }, { name: "c3a2d_fade", delay: 6 }, { name: "c3a2d_sprite01", delay: 1.4 }, { name: "c3a2d_topbeam03", delay: 1.5 }, { name: "c3a2d_exp01", delay: 1.1 }, { name: "c3a2d_sprite02", delay: 0 }]
    }

    MultiManager {
        targetname: "c3a2_destroy01"
        position: Qt.vector3d(3.92, -1.52, 2.8)
        targets: [{ name: "c3a2d_killbeams", delay: 2 }, { name: "c3a2d_restart2", delay: 0 }, { name: "c3a2d_flash2", delay: 2 }, { name: "c3a2_sciscream", delay: 0 }, { name: "c3a2d_sound08", delay: 2.1 }, { name: "c3a2d_sound09", delay: 2.2 }, { name: "c3a2_exp02", delay: 2.3 }, { name: "c3a2d_shake03", delay: 2.2 }, { name: "c3a2_destroy02", delay: 3 }, { name: "c3a2d_topbeam03", delay: 2.1 }, { name: "c3a2d_light01", delay: 0.3 }, { name: "c3a2d_light03", delay: 0 }]
    }

    RelayTrigger {
        targetname: "c3a2d_killend"
        position: Qt.vector3d(3.84, -1.92, -17.12)
        killtarget: "c3a2d_restart"
    }

    Sprite {
        targetname: "c3a2d_sprite03"
        position: Qt.vector3d(0, -1.8, 0)
        source: "sprites/e-tele1.png"
        frameCount: 25
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
    }

    LoadSaved {
        targetname: "c3a2d_restart2"
        position: Qt.vector3d(8.56, 1.44, -2.72)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 30
        duration: 1
        loadtime: 10
    }

    RelayTrigger {
        targetname: "c3a2d_killend2"
        position: Qt.vector3d(8.16, 1.44, -2.64)
        killtarget: "c3a2d_restart2"
    }

    MultiManager {
        targetname: "go"
        position: Qt.vector3d(-2.84, -1.48, -11.44)
        targets: [{ name: "finalfade", delay: 1.5 }, { name: "zap_1", delay: 0 }, { name: "zap_2", delay: 0 }, { name: "change", delay: 4 }]
    }

    ChangeLevelTrigger {
        body: map.model_70
        targetname: "change"
        nextMap: "c4a1"
        landmark: "c3a2_c4a1"
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_71
        targetname: "c4a1b"
        target: "go"
    }

    TransitionTrigger {
        body: map.model_72
        targetname: "c3a2_c4a1"
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(-2.68, -2, -11.6)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(-2.68, -2, -11.28)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    Fade {
        targetname: "finalfade"
        position: Qt.vector3d(4.32, 1.46, 1.84)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 100
        duration: 1.2
    }

    RelayTrigger {
        targetname: "c3a2d_restart2"
        position: Qt.vector3d(8.48, 1.44, -3.04)
        killtarget: "flash_1"
    }

    RelayTrigger {
        targetname: "c3a2d_restart2"
        position: Qt.vector3d(8.48, 1.44, -3.28)
        killtarget: "flash_2"
    }

    RelayTrigger {
        targetname: "c3a2d_restart2"
        position: Qt.vector3d(8.72, 1.44, -3.04)
        killtarget: "flash_3"
    }

    RelayTrigger {
        targetname: "c3a2d_restart2"
        position: Qt.vector3d(8.72, 1.44, -3.28)
        killtarget: "flash_4"
    }

    HurtTrigger {
        body: map.model_73
        targetname: "c3a2_steam02"
        dmg: 60
        damagetype: 8
        spawnflags: 2
    }

    Sprite {
        position: Qt.vector3d(10.72, -6.62, -4.93)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    RotatingButton {
        body: map.model_74
        target: "c3a2_steam02"
        position: Qt.vector3d(10.72, -6.59, -4.93)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 40
        wait: 10
        sounds: 21
        mins: Qt.vector3d(-0.11, -0.04, -0.11)
        maxs: Qt.vector3d(0.11, 0.03, 0.11)
    }

    Sprite {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(10.72, -6.78, -4.93)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(10.72, -6.52, -4.93)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 18
    }

    Sprite {
        targetname: "c3a2_steam02"
        position: Qt.vector3d(10.72, -7, -4.93)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    RotatingButton {
        body: map.model_75
        target: "c3a2_steam02"
        position: Qt.vector3d(10.72, -6.59, -0.69)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 40
        wait: 10
        sounds: 21
        spawnflags: 32
        mins: Qt.vector3d(-0.11, -0.04, -0.11)
        maxs: Qt.vector3d(0.11, 0.03, 0.11)
    }

    AmbientGeneric {
        targetname: "c3a2_rumbles"
        position: Qt.vector3d(10.19, -1.96, -2.33)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        volstart: 10
        spawnflags: 49
    }

    Shake {
        targetname: "c3a2_rumbles"
        position: Qt.vector3d(10.19, -1.92, -2.57)
        amplitude: 2
        frequency: 2.5
        duration: 5
        radius: 5
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_76
        target: "c3a2_rumbles"
        delay: 2
    }

    Battery {
        position: Qt.vector3d(11.04, -7.68, -7.52)
        eulerRotation: Qt.vector3d(0, -130, 0)
    }

    ArmorCharger {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-1.28, -2.24, -16.52)
        maxs: Qt.vector3d(-1.2, -1.76, -16.2)
    }

    HealthCharger {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-1.28, -2.24, -17.16)
        maxs: Qt.vector3d(-1.2, -1.76, -16.84)
    }

    AmbientGeneric {
        targetname: "c3a2_sciyelp1"
        position: Qt.vector3d(7.68, 1.52, 2.48)
        message: "scientist/sci_fear7.wav"
        soundLength: 0.8
        health: 10
        volstart: 10
        fadeout: 50
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "c3a2_sciyelp2"
        position: Qt.vector3d(7.92, 1.52, 2.48)
        message: "scientist/sci_fear4.wav"
        soundLength: 0.6
        health: 10
        volstart: 10
        fadeout: 50
        spawnflags: 17
    }

    Breakable {
        body: map.model_79
        targetname: "c3a2d_break01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-0.4, 3.43, -0.38)
        maxs: Qt.vector3d(0.4, 3.67, 0.38)
    }

    Rotating {
        body: map.model_80
        position: Qt.vector3d(0, -2.8, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 12
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Illusionary {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "c3a2d_killbeams"
        position: Qt.vector3d(3.92, 0.08, 2.54)
        targets: [{ name: "tr_kill07", delay: 0 }, { name: "tr_kill06", delay: 0.5 }, { name: "tr_kill05", delay: 0 }, { name: "tr_kill04", delay: 0.5 }, { name: "tr_kill03", delay: 0 }, { name: "tr_kill02", delay: 0 }, { name: "tr_kill01", delay: 0 }]
    }

    RelayTrigger {
        targetname: "tr_kill01"
        position: Qt.vector3d(3.92, -0.32, 2.34)
        killtarget: "c3a2d_topbeam01"
    }

    RelayTrigger {
        targetname: "tr_kill02"
        position: Qt.vector3d(4.1, -0.32, 2.34)
        killtarget: "c3a2d_topbeam02"
    }

    RelayTrigger {
        targetname: "tr_kill03"
        position: Qt.vector3d(4.28, -0.32, 2.34)
        killtarget: "c3a2d_sidebeam01"
    }

    RelayTrigger {
        targetname: "tr_kill04"
        position: Qt.vector3d(4.46, -0.32, 2.34)
        killtarget: "c3a2d_sidebeam02"
    }

    RelayTrigger {
        targetname: "tr_kill05"
        position: Qt.vector3d(4.64, -0.32, 2.34)
        killtarget: "wildbeam01"
    }

    RelayTrigger {
        targetname: "tr_kill06"
        position: Qt.vector3d(4.82, -0.32, 2.34)
        killtarget: "c3a2d_sprite01"
    }

    RelayTrigger {
        targetname: "tr_kill06"
        position: Qt.vector3d(5, -0.32, 2.34)
        killtarget: "c3a2d_sprite01"
    }

    Battery {
        position: Qt.vector3d(11.04, -7.68, -7.12)
        eulerRotation: Qt.vector3d(0, 133, 0)
    }

    Headcrab {
        position: Qt.vector3d(10.96, -7.12, -6.48)
        eulerRotation: Qt.vector3d(0, 163, 0)
    }

    Headcrab {
        position: Qt.vector3d(10.88, -7.12, -6.96)
        eulerRotation: Qt.vector3d(0, -176, 0)
    }

    Headcrab {
        position: Qt.vector3d(10.48, -7.12, -7.04)
        eulerRotation: Qt.vector3d(0, -172, 0)
    }

    MultiSource {
        targetname: "save_ms"
        position: Qt.vector3d(-1.76, -2.08, -8.96)
    }

    Trigger {
        body: map.model_82
    }

    EgonItem {
        position: Qt.vector3d(6.08, -2.56, -14.32)
        eulerRotation: Qt.vector3d(0, 7, 0)
    }

    RpgItem {
        position: Qt.vector3d(3.68, -2.08, -10)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    HornetgunItem {
        position: Qt.vector3d(7.44, -2.08, -14.8)
    }
}
