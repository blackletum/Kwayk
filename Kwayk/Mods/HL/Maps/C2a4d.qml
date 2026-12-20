import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Questionable Ethics"
    chaptertitle: "C2A4TITLE2"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a4d/maps/lightmap.png")
    }

    Assets.C2a4d_map {
        id: map
    }

    Assets.C2a4d_map_hull0 {
        id: hull
    }

    Assets.C2a4d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4d/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-10.72, 0.48, -24.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    AlienGrunt {
        targetname: "scary"
        position: Qt.vector3d(-0.64, 0.24, -17.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 110
        rendercolor: "#46dcfa"
        mins: Qt.vector3d(-1.24, 1.28, -17.76)
        maxs: Qt.vector3d(-1.04, 1.68, -17.12)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 110
        rendercolor: "#46dcfa"
        mins: Qt.vector3d(-1.24, 1.28, -17.2)
        maxs: Qt.vector3d(-0.88, 1.68, -16.84)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 110
        rendercolor: "#46dcfa"
        mins: Qt.vector3d(-1.24, 1.28, -18.04)
        maxs: Qt.vector3d(-0.88, 1.68, -17.68)
    }

    Breakable {
        body: map.model_4
        targetname: "tank_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 64
        rendercolor: "#46dcfa"
        mins: Qt.vector3d(-0.4, 0.32, -18.04)
        maxs: Qt.vector3d(-0.04, 1.68, -16.84)
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(0.32, 0.8, 0.64)
    }

    ChangeLevelTrigger {
        body: map.model_5
        nextMap: "c2a4e"
        landmark: "lm1"
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_8
        nextMap: "c2a4c"
        landmark: "lm2"
    }

    InfoLandmark {
        targetname: "lm2"
        position: Qt.vector3d(-13.44, -2.08, -20.8)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-11.52, -0.24, -24)
        maxs: Qt.vector3d(-10.56, -0.16, -23.04)
    }

    Ladder {
        brush: map.model_10
        mins: Qt.vector3d(-11.16, -2.4, -23.92)
        maxs: Qt.vector3d(-10.92, -0.16, -23.88)
    }

    EnvSound {
        position: Qt.vector3d(-13.76, -2.08, -20.8)
        radius: 2.56
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-11.04, -2.08, -20.8)
        radius: 2.56
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-11.04, 0.32, -22.8)
        radius: 3.2
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(0.32, 0.96, 0.4)
        radius: 3.2
        roomtype: 11
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.88, 0.64, -16.32)
        message: "ambience/computalk1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.88, 0.64, -18.56)
        message: "ambience/computalk1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(1.6, 0.64, -16.64)
        message: "ambience/computalk2.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-10.88, 0.96, -22.24)
        message: "ambience/squitch.wav"
        looped: true
        health: 7
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(2.72, 0.64, -16.32)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(0.64, 0.64, -14.24)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.28, 0.64, -14.24)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.28, 0.64, -13.28)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HealthCharger {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-4.32, 0.32, -3.52)
        maxs: Qt.vector3d(-4, 0.8, -3.44)
    }

    Sprite {
        targetname: "ster1gun_beams1"
        position: Qt.vector3d(-6.36, 2.12, -8.64)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#071a6d"
    }

    Sprite {
        targetname: "ster1gun_beams1"
        position: Qt.vector3d(-6.36, 1.56, -8.64)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#071a6d"
    }

    Laser {
        targetname: "ster1gun_beams1"
        position: Qt.vector3d(-6.36, 1.88, -8.64)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/tinyspit.png"
        endFrames: 4
        laserTarget: "ster1gun_beams1_targ"
        width: 80
        noiseAmplitude: 150
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#0e3df5"
    }

    InfoTarget {
        targetname: "ster1gun_beams1_targ"
        position: Qt.vector3d(-6.36, 1.44, -8.64)
    }

    Beam {
        targetname: "ster1gun_beams2"
        position: Qt.vector3d(-6.36, 1.44, -8.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "ster1gun_beams2"
        life: 0.25
        strikeTime: -0.25
        boltWidth: 20
        noiseAmplitude: 155
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0e3df5"
        spawnflags: 38
    }

    AmbientGeneric {
        targetname: "ster1gun_beams1_snda"
        position: Qt.vector3d(-6.36, 1.04, -8.64)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        fadeout: 50
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "ster1gun_beams1_snd"
        position: Qt.vector3d(-6.36, 1.28, -8.64)
        message: "debris/beamstart3.wav"
        soundLength: 1.3
        health: 10
        fadeout: 50
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "ster1gun_sounds"
        position: Qt.vector3d(-6.68, 1.12, -8.64)
        message: "debris/zap2.wav"
        soundLength: 3.1
        health: 10
        fadeout: 50
        spawnflags: 56
    }

    MultiManager {
        targetname: "ster1gun_sprites_mm"
        position: Qt.vector3d(-6.36, 0.88, -8)
        targets: [{ name: "ster1gun_sprite6", delay: 2.7 }, { name: "ster1gun_sprite5", delay: 2.2 }, { name: "ster1gun_sprite4", delay: 2.2 }, { name: "ster1gun_sprite2", delay: 1.2 }, { name: "ster1gun_sprite3", delay: 1.8 }, { name: "ster1gun_sprite1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite2"
        position: Qt.vector3d(-7, 0.92, -7.84)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite1"
        position: Qt.vector3d(-5.32, 0.92, -8.08)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite3"
        position: Qt.vector3d(-5.48, 0.92, -9.44)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite4"
        position: Qt.vector3d(-6.04, 0.92, -9.6)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite5"
        position: Qt.vector3d(-7.16, 0.92, -9.28)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "ster1gun_sprite6"
        position: Qt.vector3d(-7.48, 0.8, -8.56)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    InfoTarget {
        targetname: "ster1_deathbeam_bottom"
        position: Qt.vector3d(-6.36, 0.4, -8.64)
    }

    Fade {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-5.88, 0.32, -8.64)
        rendercolor: "#ffffff"
        renderamt: 255
        holdtime: 0
        duration: 1
        spawnflags: 1
    }

    Shake {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-5.72, 0.32, -8.64)
        amplitude: 4
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-5.72, 0.32, -8.48)
        message: "debris/beamstart1.wav"
        soundLength: 2.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "ster1_funnel"
        position: Qt.vector3d(-5.72, 0.32, -8.32)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "ster1_deathsound"
        position: Qt.vector3d(-5.72, 0.32, -8.16)
        message: "ambience/industrial1.wav"
        looped: true
        health: 10
        fadein: 70
        spawnflags: 17
    }

    Sprite {
        targetname: "ster1_highsprite"
        position: Qt.vector3d(-6.36, 1.44, -8.64)
        source: "sprites/xspark4.png"
        frameCount: 11
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 250
        rendercolor: "#ffffff"
        renderfx: 7
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_17
        targetname: "ster1doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        lip: 0.1
        wait: -1
        dmg: 4000
        movesnd: 1
        stopsnd: 6
        spawnflags: 545
        mins: Qt.vector3d(-7.32, 0.16, -6)
        maxs: Qt.vector3d(-7.24, 1.44, -5.2)
    }

    MultiManager {
        targetname: "ster1_mm"
        position: Qt.vector3d(-8, 0.96, -6)
        targets: [{ name: "ster1_hurt#1", delay: 20 }, { name: "ster1_hurt", delay: 16 }, { name: "ster1_deathsound#1", delay: 16 }, { name: "ster1_deathsound", delay: 10 }, { name: "ster1doors#1", delay: 24.5 }, { name: "ster1doors", delay: 0 }, { name: "ster1_light#1", delay: 24.5 }, { name: "ster1_light", delay: 0 }, { name: "ster1alarm#1", delay: 10 }, { name: "ster1alarm", delay: 0 }, { name: "ster1gun", delay: 3 }]
    }

    Door {
        body: map.model_18
        targetname: "ster1doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2
        lip: 0
        wait: -1
        dmg: 4000
        movesnd: 2
        stopsnd: 6
        spawnflags: 545
        mins: Qt.vector3d(-6.44, 0, -12.64)
        maxs: Qt.vector3d(-4.76, 1.36, -12.48)
    }

    AmbientGeneric {
        targetname: "ster1alarm"
        position: Qt.vector3d(-7.68, 1.12, -7.2)
        message: "ambience/siren.wav"
        looped: true
        health: 8
        fadeout: 70
        spawnflags: 24
    }

    Door {
        body: map.model_19
        targetname: "ster1door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        lip: 0.1
        wait: 4
        dmg: 4000
        movesnd: 1
        stopsnd: 6
        spawnflags: 545
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-7.3, 0.88, -6)
        maxs: Qt.vector3d(-7.26, 1.12, -5.2)
    }

    Door {
        body: map.model_20
        targetname: "ster1doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2
        lip: 0
        wait: -1
        dmg: 4000
        movesnd: 2
        stopsnd: 6
        spawnflags: 545
        mins: Qt.vector3d(-6.44, 0, -4.32)
        maxs: Qt.vector3d(-4.76, 1.36, -4.16)
    }

    HealthCharger {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-8.48, 0.48, -5.28)
        maxs: Qt.vector3d(-8.16, 0.96, -5.2)
    }

    AmbientGeneric {
        targetname: "ster1seq_talk1"
        position: Qt.vector3d(-7.44, 1.12, -7.04)
        message: "barney/c2a4_ba_steril.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    Button {
        body: map.model_22
        target: "ster1_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-8.08, 0.4, -6.96)
        maxs: Qt.vector3d(-7.92, 0.56, -6.8)
    }

    Door {
        body: map.model_23
        targetname: "ster1_light"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 9
        lip: 0.16
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 544
        mins: Qt.vector3d(-8.88, 1.82, -6.1)
        maxs: Qt.vector3d(-8.8, 1.9, -6.02)
    }

    Light {
        targetname: "ster1_light"
        position: Qt.vector3d(-8.84, 1.72, -6.06)
        style: 32
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    Illusionary {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Houndeye {
        position: Qt.vector3d(-11.68, 0.16, -22.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Houndeye {
        position: Qt.vector3d(-10.24, 0.16, -21.44)
        eulerRotation: Qt.vector3d(0, -123, 0)
        spawnflags: 32
    }

    Houndeye {
        position: Qt.vector3d(-8.96, 0.16, -22.08)
        eulerRotation: Qt.vector3d(0, -159, 0)
    }

    Houndeye {
        position: Qt.vector3d(-11.84, 0.16, -20.64)
        eulerRotation: Qt.vector3d(0, -156, 0)
    }

    Houndeye {
        position: Qt.vector3d(-9.28, 0.16, -20.16)
        eulerRotation: Qt.vector3d(0, 168, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-9.13, 0.01, -21.96)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.99, 0, -20.5)
        source: "decals/_blood1.png"
    }

    HurtTrigger {
        body: map.model_25
        targetname: "fence_zap"
        dmg: 8
        damagetype: 256
    }

    Spark {
        targetname: "fence_zap"
        position: Qt.vector3d(-8.28, 1, -20.68)
        maxDelay: 4
        spawnflags: 64
    }

    Spark {
        targetname: "fence_zap"
        position: Qt.vector3d(-8.28, 1, -24.04)
        maxDelay: 4
        spawnflags: 64
    }

    MultipleTrigger {
        body: map.model_26
        targetname: "fence_zap"
        target: "fence_zap_sound"
        wait: 2
        master: "fence_zap_ms"
    }

    AmbientGeneric {
        targetname: "fence_zap_sound"
        position: Qt.vector3d(-7.92, 0.88, -22.32)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 6
        spawnflags: 33
    }

    Door {
        body: map.model_27
        targetname: "houndeyeroom_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0
        wait: -1
        movesnd: 7
        stopsnd: 6
        spawnflags: 512
        mins: Qt.vector3d(-8.22, 0, -25.44)
        maxs: Qt.vector3d(-8.16, 1.28, -24.4)
    }

    Button {
        body: map.model_28
        target: "houndeyeroom_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        health: 10
        sounds: 9
        spawnflags: 65
        mins: Qt.vector3d(-8.38, 0.32, -24.88)
        maxs: Qt.vector3d(-6.08, 1.7, -22.32)
    }

    MultiManager {
        targetname: "houndeyeroom_mm"
        position: Qt.vector3d(-6.56, 0.66, -24.66)
        targets: [{ name: "houndeyeroom_expl", delay: 3.7 }, { name: "fence_zap_sound_off", delay: 0 }, { name: "houndeyeroom_laser1", delay: 4 }, { name: "fence_relay", delay: 4 }, { name: "houndeyeroom_shocks#1", delay: 4 }, { name: "houndeyeroom_shocks", delay: 0 }, { name: "houndeyeroom_door", delay: 4 }]
    }

    Laser {
        targetname: "houndeyeroom_laser1"
        position: Qt.vector3d(-6.48, 0.12, -24.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "heroom_laser1_targ"
        damage: 100
        width: 10
        noiseAmplitude: 150
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#030fa3"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "heroom_laser1_targ"
        position: Qt.vector3d(-6.48, 0.12, -25.32)
    }

    Laser {
        targetname: "houndeyeroom_laser1"
        position: Qt.vector3d(-6.48, 0.12, -25.4)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "heroom_laser2_targ"
        damage: 100
        width: 10
        noiseAmplitude: 150
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#030fa3"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "heroom_laser2_targ"
        position: Qt.vector3d(-8.12, 0.12, -25.4)
    }

    InfoTarget {
        targetname: "heroom_shocks1_targb"
        position: Qt.vector3d(-8.32, 0.12, -21.92)
    }

    Beam {
        targetname: "houndeyeroom_shocks"
        position: Qt.vector3d(-7.84, 1.16, -20.8)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "heroom_shocks2_targa"
        lightningEnd: "heroom_shocks2_targb"
        life: 4
        strikeTime: 1
        boltWidth: 20
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#030fa3"
        spawnflags: 50
    }

    InfoTarget {
        targetname: "heroom_shocks2_targb"
        position: Qt.vector3d(-8.32, 0.12, -23.36)
    }

    InfoTarget {
        targetname: "heroom_shocks2_targa"
        position: Qt.vector3d(-8.32, 1.08, -19.84)
    }

    Beam {
        targetname: "houndeyeroom_shocks"
        position: Qt.vector3d(-7.84, 1.16, -23.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "heroom_shocks1_targa"
        lightningEnd: "heroom_shocks1_targb"
        life: 4
        strikeTime: 1
        boltWidth: 20
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#030fa3"
        spawnflags: 50
    }

    InfoTarget {
        targetname: "heroom_shocks1_targa"
        position: Qt.vector3d(-8.32, 1.08, -23.84)
    }

    RelayTrigger {
        targetname: "fence_relay"
        position: Qt.vector3d(-6.8, 0.66, -24.66)
        triggerstate: 1
        killtarget: "fence_zap"
    }

    AmbientGeneric {
        targetname: "fence_zap_sound_off"
        position: Qt.vector3d(-7.92, 0.88, -22.8)
        message: "debris/zap7.wav"
        soundLength: 4
        health: 10
        spawnflags: 49
    }

    HealthCharger {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-6.16, 0.32, -22.96)
        maxs: Qt.vector3d(-6.08, 0.8, -22.64)
    }

    Explosion {
        targetname: "houndeyeroom_expl"
        position: Qt.vector3d(-6.48, 0.8, -24.56)
        magnitude: 100
    }

    Door {
        body: map.model_30
        targetname: "doubledoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 2
        stopsnd: 4
        spawnflags: 512
        mins: Qt.vector3d(1.84, 0, -18.72)
        maxs: Qt.vector3d(2, 1.28, -17.92)
    }

    Door {
        body: map.model_31
        targetname: "doubledoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 2
        stopsnd: 4
        spawnflags: 512
        mins: Qt.vector3d(1.84, 0, -19.52)
        maxs: Qt.vector3d(2, 1.28, -18.72)
    }

    Beam {
        targetname: "fence_zap"
        position: Qt.vector3d(-6.64, 1.16, -23.12)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "heroom_linezap_ta"
        lightningEnd: "heroom_linezap_tb"
        life: 4
        strikeTime: 1
        boltWidth: 20
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#9fa7fd"
        spawnflags: 51
    }

    InfoTarget {
        targetname: "heroom_linezap_ta"
        position: Qt.vector3d(-8.32, 1.56, -22.4)
    }

    InfoTarget {
        targetname: "heroom_linezap_tb"
        position: Qt.vector3d(-6.24, 1.32, -24.4)
    }

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_33
        target: "glassbreak_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        spawnflags: 256
        rendermode: 5
        renderamt: 64
        mins: Qt.vector3d(1.6, 0.4, -16.64)
        maxs: Qt.vector3d(1.76, 0.55, -16.32)
    }

    MultiManager {
        targetname: "glassbreak_mm"
        position: Qt.vector3d(1.08, 0.64, -16.64)
        targets: [{ name: "glassbreak_sound#1", delay: 15 }, { name: "tank_lights", delay: 0 }, { name: "glassbreak_light1", delay: 0 }, { name: "doubledoors", delay: 2 }, { name: "scary_breakout", delay: 1 }, { name: "tank_break", delay: 1 }, { name: "glassbreak_sound", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "glassbreak_sound"
        position: Qt.vector3d(1.12, 0.64, -16.92)
        message: "ambience/siren.wav"
        looped: true
        health: 7
        spawnflags: 20
    }

    Light {
        targetname: "glassbreak_light1"
        position: Qt.vector3d(-0.64, 0.24, -17.44)
        style: 33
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

    Headcrab {
        position: Qt.vector3d(-6.72, 0.16, -9.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(-6.08, 0.16, -9.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(-6.64, 0.16, -8.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(-6.08, 0.16, -8.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(-6.56, 0.16, -8.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "ster1gun"
        position: Qt.vector3d(-5.92, 0.96, -7.84)
        targets: [{ name: "ster1_funnel", delay: 13 }, { name: "ster1gun_beams_thick#1", delay: 15 }, { name: "ster1gun_beams_thick", delay: 8 }, { name: "ster1_highsprite#1", delay: 15 }, { name: "ster1_highsprite", delay: 3.5 }, { name: "ster1gun_beams1_snda", delay: 4 }, { name: "ster1gun_beams1_snd", delay: 3 }, { name: "ster1gun_lance#1", delay: 18 }, { name: "ster1gun_beams2#1", delay: 15 }, { name: "ster1gun_beams1", delay: 3 }, { name: "ster1gun_deathbeams_mm", delay: 7 }, { name: "ster1gun_sprites_mm", delay: 7 }, { name: "ster1gun_sounds", delay: 7 }, { name: "ster1gun_beams1#1", delay: 15 }, { name: "ster1gun_beams2", delay: 5 }, { name: "ster1gun_lance", delay: 0 }]
    }

    RotatingDoor {
        body: map.model_38
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-6.36, 1.96, -8.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 672
    }

    RotatingDoor {
        body: map.model_39
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-6.36, 1.96, -8.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 674
    }

    RotatingDoor {
        body: map.model_40
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-6.52, 1.96, -8.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 610
    }

    RotatingDoor {
        body: map.model_41
        targetname: "ster1gun_lance"
        position: Qt.vector3d(-6.2, 1.96, -8.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 2
        stopsnd: 6
        spawnflags: 608
    }

    Illusionary {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Beam {
        targetname: "ster1gun_beams_thick"
        position: Qt.vector3d(-6.36, 1.44, -8.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "ster1gun_beams2"
        life: 0.25
        strikeTime: -0.25
        boltWidth: 60
        noiseAmplitude: 155
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 155
        radius: 2.56
        rendercolor: "#a2b4fb"
        spawnflags: 38
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.8, 0.56, -7.12)
        maxs: Qt.vector3d(-7.2, 1.04, -6.16)
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.84, 0.64, -14.24)
        message: "ambience/labdrone1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_44
        target: "scary_breakout"
    }

    MultiManager {
        targetname: "ster1_mm"
        position: Qt.vector3d(-8.24, 0.96, -5.76)
        targets: [{ name: "ster1_grunts_relay", delay: 8 }, { name: "ster1_grunts", delay: 5 }]
    }

    Barney {
        targetname: "barney_say"
        position: Qt.vector3d(-0.32, 0.16, -1.44)
        eulerRotation: Qt.vector3d(0, -95, 0)
        triggerCondition: 10
        triggerTarget: "barney_sent"
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "ster1_grunts_relay"
        position: Qt.vector3d(-8.24, 0.96, -6.24)
        triggerstate: 1
        killtarget: "ster1_grunts"
    }

    Trigger {
        body: map.model_45
    }

    HurtTrigger {
        body: map.model_46
        targetname: "ster1_hurt"
        dmg: 100000
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_47
        targetname: "ster1_hurt"
        dmg: 100000
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_48
        targetname: "ster1_hurt"
        dmg: 100000
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "scary_breakout"
        target: "scary_jump"
        position: Qt.vector3d(0.48, 0.8, -16.96)
        triggerstate: 1
        delay: 0.5
    }

    ScriptedSentence {
        targetname: "barney_sent"
        position: Qt.vector3d(-0.32, 0.16, -1.12)
        entity: "barney_say"
        sentence: "!BA_ALIVE"
        listener: "player"
        duration: 16
        refire: 3
        radius: 5.12
        attenuation: 2
        volume: 10
        soundLength: 15.5
        spawnflags: 4
    }

    MusicTrigger {
        body: map.model_49
        health: 27
    }

    PythonAmmoItem {
        position: Qt.vector3d(-11.04, 0.16, -21.44)
        eulerRotation: Qt.vector3d(0, -123, 0)
    }

    Breakable {
        body: map.model_50
        targetname: "tank_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-0.32, 0.16, -18.08)
        maxs: Qt.vector3d(0, 0.32, -16.8)
    }

    Breakable {
        body: map.model_51
        targetname: "tank_break"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-0.32, 1.12, -18.08)
        maxs: Qt.vector3d(0, 1.28, -16.8)
    }

    ScriptedSequence {
        targetname: "scary_breakout"
        position: Qt.vector3d(-0.72, 0.2, -17.44)
        entity: "scary"
        play: "scare"
        idle: "idle1"
        radius: 5.12
        angle: 270
        spawnflags: 96
    }

    MonsterMaker {
        targetname: "ster1_grunts"
        position: Qt.vector3d(-5.6, 0.16, -3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }
}
