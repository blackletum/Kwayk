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
        value: Qt.resolvedUrl("../Assets/maps/c1a1f/maps/lightmap.png")
    }

    Assets.C1a1f_map {
        id: map
    }

    Assets.C1a1f_map_hull0 {
        id: hull
    }

    Assets.C1a1f_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a1f/meshes/solid_0_hull0_mesh.mesh")
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.64, -1.12, 8.72)
        message: "ambience/wind1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(6.32, 0.28, 6.88)
        message: "ambience/bigwarning.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.96, -1.6, 6.56)
        message: "ambience/computalk2.wav"
        looped: true
        health: 3
        spawnflags: 4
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
        position: Qt.vector3d(-2.14, -1.85, -1.9)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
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

    AmbientGeneric {
        targetname: "introroomgizmoblip"
        position: Qt.vector3d(-0.54, -1.77, -2.02)
        message: "buttons/blip2.wav"
        soundLength: 0.3
        health: 5
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "red"
        position: Qt.vector3d(-5.35, -0.62, 1.1)
        message: "ambience/warn1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "shoot_zombie1"
        position: Qt.vector3d(10.91, -1.68, 3.16)
        message: "barney/ba_attack2.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "crawl_barney_start"
        position: Qt.vector3d(10.18, -1.89, 2.58)
        message: "barney/ba_die3.wav"
        soundLength: 0.7
        health: 7
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "crab_scream"
        position: Qt.vector3d(1.6, -1.49, 5.77)
        message: "headcrab/hc_alert1.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "crab_chatter1"
        position: Qt.vector3d(1.58, -1.49, 5.56)
        message: "headcrab/hc_idle1.wav"
        soundLength: 0.6
        health: 5
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "shoot_zombie3"
        position: Qt.vector3d(11.37, -1.68, 3.19)
        message: "barney/ba_attack2.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "shoot_zombie2"
        position: Qt.vector3d(11.16, -1.68, 3.16)
        message: "barney/ba_attack2.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "spotlight_mechanism"
        position: Qt.vector3d(-3, -1.6, 6.32)
        message: "ambience/bigwarning.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.66, -1.6, 6.62)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    Beam {
        targetname: "mon_zap2"
        position: Qt.vector3d(-3.08, -1.13, 5.45)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "cpu_mon_zap"
        lightningEnd: "mon2"
        life: 1
        strikeTime: 0
        boltWidth: 25
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#5149e4"
        spawnflags: 34
    }

    Beam {
        targetname: "mon_zap1"
        position: Qt.vector3d(-3.08, -1.13, 5.64)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "cpu_mon_zap"
        lightningEnd: "mon1"
        life: 1
        strikeTime: 0
        boltWidth: 25
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#5149e4"
        spawnflags: 34
    }

    Beam {
        targetname: "mon_zap3"
        position: Qt.vector3d(-3.08, -1.13, 5.1)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "cpu_mon_zap"
        lightningEnd: "mon3"
        life: 1
        strikeTime: 0
        boltWidth: 25
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#5149e4"
        spawnflags: 34
    }

    Beam {
        targetname: "mon_zap6"
        position: Qt.vector3d(-3.06, -1.13, 4.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "cpu_mon_zap"
        lightningEnd: "mon6"
        life: 1
        strikeTime: 0
        boltWidth: 25
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#5149e4"
        spawnflags: 34
    }

    Beam {
        targetname: "mon_zap5"
        position: Qt.vector3d(-3.07, -1.13, 4.54)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "cpu_mon_zap"
        lightningEnd: "mon5"
        life: 1
        strikeTime: 0
        boltWidth: 25
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#5149e4"
        spawnflags: 34
    }

    Beam {
        targetname: "mon_zap4"
        position: Qt.vector3d(-3.08, -1.13, 4.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "cpu_mon_zap"
        lightningEnd: "mon4"
        life: 1
        strikeTime: 0
        boltWidth: 25
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#5149e4"
        spawnflags: 34
    }

    Beam {
        targetname: "cpu_zap_start"
        position: Qt.vector3d(-2.6, -1.53, 5.28)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "cpu_zap_idle_1"
        lightningEnd: "cpu_zap_idle_2"
        life: 0.5
        strikeTime: 1
        boltWidth: 15
        noiseAmplitude: 30
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#3f36e2"
        spawnflags: 53
    }

    Explosion {
        targetname: "mon_boom2"
        position: Qt.vector3d(-0.3, -1.27, 7.22)
        magnitude: 30
        spawnflags: 1
    }

    Explosion {
        targetname: "mon_boom1"
        position: Qt.vector3d(-0.29, -1.27, 7.58)
        magnitude: 30
        spawnflags: 1
    }

    Explosion {
        targetname: "doors"
        position: Qt.vector3d(-2.11, -1.9, -1.96)
        magnitude: 100
        spawnflags: 1
    }

    Explosion {
        targetname: "mon_boom3"
        position: Qt.vector3d(-0.31, -1.26, 6.44)
        magnitude: 30
        spawnflags: 1
    }

    Explosion {
        targetname: "spotlight_mechanism"
        position: Qt.vector3d(-3, -1.26, 6.31)
        magnitude: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "mon_boom5"
        position: Qt.vector3d(-0.32, -1.26, 5.38)
        magnitude: 30
        spawnflags: 1
    }

    Explosion {
        targetname: "mon_boom6"
        position: Qt.vector3d(-0.32, -1.26, 4.98)
        magnitude: 30
        spawnflags: 1
    }

    Explosion {
        targetname: "mon_boom4"
        position: Qt.vector3d(-0.32, -1.26, 6.1)
        magnitude: 30
        spawnflags: 1
    }

    Explosion {
        targetname: "cpu_tip_over"
        position: Qt.vector3d(-4.32, -1.67, 5.74)
        magnitude: 100
        spawnflags: 1
    }

    Render {
        targetname: "spotlight_mechanism_2_on"
        target: "spotlight_mechanism_2"
        position: Qt.vector3d(-3.39, -0.88, 6.3)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Shake {
        targetname: "cpu_tip_over"
        position: Qt.vector3d(-3.96, -1.73, 5.77)
        amplitude: 8
        frequency: 40
        duration: 1
        radius: 5
    }

    EnvSound {
        position: Qt.vector3d(-5.21, -0.32, -2.02)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(-3.12, -0.32, -1.44)
        radius: 2.56
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(-5.22, -0.32, -2.06)
        radius: 1.28
        roomtype: 1
    }

    Spark {
        targetname: "switch_sparks"
        position: Qt.vector3d(8.95, -1.56, 8.56)
        spawnflags: 32
    }

    Spark {
        targetname: "spotlight_mechanism"
        position: Qt.vector3d(-3, -0.87, 6.33)
        spawnflags: 32
    }

    Spark {
        position: Qt.vector3d(-3.2, -2.04, 19.12)
        maxDelay: 6
    }

    Spark {
        targetname: "bkl2"
        position: Qt.vector3d(4.16, -0.72, 3.36)
        maxDelay: 2
        spawnflags: 32
    }

    Spark {
        position: Qt.vector3d(-6.08, -2.44, 19.2)
        maxDelay: 4
    }

    Spark {
        targetname: "monitor_debris"
        position: Qt.vector3d(-3.64, -1.92, 0.58)
        spawnflags: 32
    }

    Spark {
        position: Qt.vector3d(-1.84, -1.84, 6.48)
        maxDelay: 4
    }

    Spark {
        targetname: "doors"
        position: Qt.vector3d(-2.11, -1.9, -1.96)
        spawnflags: 32
    }

    Spark {
        position: Qt.vector3d(-2.36, -1.56, 3.28)
        maxDelay: 8
    }

    Spark {
        position: Qt.vector3d(-5.68, -1.12, 5.92)
        maxDelay: 6
    }

    Spark {
        position: Qt.vector3d(-8.12, -1.04, 6)
        maxDelay: 5
    }

    Sprite {
        targetname: "red"
        position: Qt.vector3d(-5.24, -0.32, -2.15)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff0000"
    }

    Breakable {
        body: map.model_1
        targetname: "freak_zombie_cpu"
        target: "freak_zombie_cpu"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4.16, -1.75, 10.68)
        maxs: Qt.vector3d(4.36, -1.56, 10.88)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(4.22, -1.66, 1.6)
        maxs: Qt.vector3d(4.9, -1.2, 1.62)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(7.16, -1.64, 11.34)
        maxs: Qt.vector3d(7.84, -1.18, 11.36)
    }

    Breakable {
        body: map.model_4
        targetname: "debris_in_hall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-0.02, -0.64, 9.14)
        maxs: Qt.vector3d(1.08, -0.31, 9.94)
    }

    Breakable {
        body: map.model_5
        targetname: "mon_boom2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 7.04)
        maxs: Qt.vector3d(-0.27, -0.94, 7.4)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 3.68)
        maxs: Qt.vector3d(-0.27, -0.94, 4.04)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 4.04)
        maxs: Qt.vector3d(-0.27, -0.94, 4.4)
    }

    Breakable {
        body: map.model_8
        targetname: "mon_boom6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 4.8)
        maxs: Qt.vector3d(-0.27, -0.94, 5.16)
    }

    Breakable {
        body: map.model_9
        targetname: "mon_boom5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 5.16)
        maxs: Qt.vector3d(-0.27, -0.94, 5.52)
    }

    Breakable {
        body: map.model_10
        targetname: "mon_boom4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 5.92)
        maxs: Qt.vector3d(-0.27, -0.94, 6.28)
    }

    Breakable {
        body: map.model_11
        targetname: "mon_boom3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 6.28)
        maxs: Qt.vector3d(-0.27, -0.94, 6.64)
    }

    Breakable {
        body: map.model_12
        targetname: "mon_boom1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-0.28, -1.28, 7.4)
        maxs: Qt.vector3d(-0.27, -0.94, 7.76)
    }

    Breakable {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.8, -1.63, 4.85)
        maxs: Qt.vector3d(-1.63, -1.41, 4.96)
    }

    Breakable {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.8, -2.26, 4.5)
        maxs: Qt.vector3d(-1.63, -2.04, 4.6)
    }

    Breakable {
        body: map.model_15
        target: "spotlight_killer_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 6
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.11, -1, 6.15)
        maxs: Qt.vector3d(-2.87, -0.68, 6.46)
    }

    Breakable {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.71, -2.01, 5.91)
        maxs: Qt.vector3d(-1.52, -2, 6.12)
    }

    Breakable {
        body: map.model_17
        target: "doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 6
        spawnflags: 256
        mins: Qt.vector3d(-2.21, -1.95, -1.98)
        maxs: Qt.vector3d(-2.05, -1.79, -1.92)
    }

    Breakable {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.71, -2.01, 6.23)
        maxs: Qt.vector3d(-1.52, -2, 6.44)
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.71, -2.01, 6.55)
        maxs: Qt.vector3d(-1.52, -2, 6.76)
    }

    Breakable {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-5.85, -2.08, 7.24)
        maxs: Qt.vector3d(-5.84, -1.44, 7.74)
    }

    Breakable {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-5.85, -2.08, 7.74)
        maxs: Qt.vector3d(-5.84, -1.44, 8.24)
    }

    Breakable {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-5.85, -2.08, 5.68)
        maxs: Qt.vector3d(-5.84, -1.44, 6.18)
    }

    Breakable {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-5.85, -2.08, 6.18)
        maxs: Qt.vector3d(-5.84, -1.44, 6.68)
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.8, -1.95, 4.5)
        maxs: Qt.vector3d(-1.63, -1.73, 4.6)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.8, -1.63, 4.5)
        maxs: Qt.vector3d(-1.63, -1.41, 4.6)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-2.24, -2.08, 3.11)
        maxs: Qt.vector3d(-1.88, -1.44, 3.12)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-2.6, -2.08, 3.11)
        maxs: Qt.vector3d(-2.24, -1.44, 3.12)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-3.31, -2.08, 3.11)
        maxs: Qt.vector3d(-2.94, -1.44, 3.12)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-3.68, -2.08, 3.11)
        maxs: Qt.vector3d(-3.31, -1.44, 3.12)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.8, -2.26, 4.85)
        maxs: Qt.vector3d(-1.63, -2.04, 4.96)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(-1.8, -1.95, 4.85)
        maxs: Qt.vector3d(-1.63, -1.73, 4.96)
    }

    Breakable {
        body: map.model_32
        targetname: "crab_break_out"
        target: "crab_breakout_relay"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(1.06, -1.67, 5.22)
        maxs: Qt.vector3d(1.39, -0.99, 5.98)
    }

    Breakable {
        body: map.model_33
        targetname: "cpu_tip_over_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.69, -2.4, 3.9)
        maxs: Qt.vector3d(-4.53, -2.39, 5.1)
    }

    Breakable {
        body: map.model_34
        targetname: "cpu_tip_over_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.67, -2.4, 3.65)
        maxs: Qt.vector3d(-3.47, -2.39, 3.81)
    }

    Breakable {
        body: map.model_35
        targetname: "cpu_tip_over_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.67, -2.4, 3.67)
        maxs: Qt.vector3d(-3.47, -2.39, 3.81)
    }

    Breakable {
        body: map.model_36
        targetname: "cpu_tip_over_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.6, -2.4, 3.91)
        maxs: Qt.vector3d(-3.44, -2.39, 5.11)
    }

    Breakable {
        body: map.model_37
        targetname: "cpu_tip_over_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.6, -2.4, 3.91)
        maxs: Qt.vector3d(-3.46, -2.39, 5.11)
    }

    Breakable {
        body: map.model_38
        targetname: "cpu_tip_over_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.73, -2.4, 3.9)
        maxs: Qt.vector3d(-4.59, -2.39, 5.1)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-5.02, -2.4, 1.87)
        maxs: Qt.vector3d(-4.22, -2.36, 2.61)
    }

    Breakable {
        body: map.model_40
        target: "monitor_debris"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(-3.67, -1.99, 0.51)
        maxs: Qt.vector3d(-3.66, -1.85, 0.65)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 5
        mins: Qt.vector3d(5.72, -1.86, 11.34)
        maxs: Qt.vector3d(6.82, -1, 11.36)
    }

    Button {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        sounds: 9
        spawnflags: 64
        mins: Qt.vector3d(1.82, -0.6, 5.54)
        maxs: Qt.vector3d(1.86, 0.54, 5.58)
    }

    Button {
        body: map.model_43
        target: "buzzerlightsonmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-3.54, -2.12, 0.47)
        maxs: Qt.vector3d(-3.48, -2.08, 0.49)
    }

    Button {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 64
        mins: Qt.vector3d(7.4, -0.39, 6.66)
        maxs: Qt.vector3d(8.32, -0.35, 6.9)
    }

    Door {
        body: map.model_45
        targetname: "introroomgizmoscreen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.2
        lip: 0
        wait: 4
        movesnd: 4
        spawnflags: 32
        mins: Qt.vector3d(-0.47, -2.08, -2.2)
        maxs: Qt.vector3d(-0.36, -1.92, -2.09)
    }

    Door {
        body: map.model_46
        targetname: "doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.2
        lip: 0
        wait: -1
        movesnd: 3
        stopsnd: 7
        mins: Qt.vector3d(-3.96, -2.4, -3.28)
        maxs: Qt.vector3d(-2.36, -1.76, -2.96)
    }

    RotatingDoor {
        body: map.model_47
        targetname: "cpu_tip_over"
        target: "cpu_tip_over_debris"
        position: Qt.vector3d(-4.09, -2.4, 5.13)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 250
        wait: -1
        dmg: 5000
        spawnflags: 144
    }

    RotatingDoor {
        body: map.model_48
        targetname: "introroomgizmokeys"
        position: Qt.vector3d(-0.47, -1.92, -2.09)
        eulerRotation: Qt.vector3d(0, 315, 0)
        distance: 185
        speed: 250
        wait: 4
        spawnflags: 170
    }

    HealthCharger {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-6.08, -1.92, 4.2)
        maxs: Qt.vector3d(-6, -1.44, 4.52)
    }

    HealthCharger {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(9.76, -1.75, 3.2)
        maxs: Qt.vector3d(10.08, -1.27, 3.28)
    }

    Illusionary {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_53
        mins: Qt.vector3d(-0.1, -0.01, -0.12)
        maxs: Qt.vector3d(0.1, 0.01, 0.12)
    }

    Pushable {
        body: map.model_54
        mins: Qt.vector3d(-0.06, -0.01, -0.1)
        maxs: Qt.vector3d(0.06, 0.01, 0.1)
    }

    Pushable {
        body: map.model_55
        mins: Qt.vector3d(-0.06, -0.01, -0.1)
        maxs: Qt.vector3d(0.06, 0.01, 0.1)
    }

    Pushable {
        body: map.model_56
        mins: Qt.vector3d(-0.1, -0.01, -0.12)
        maxs: Qt.vector3d(0.1, 0.01, 0.12)
    }

    Pushable {
        body: map.model_57
        mins: Qt.vector3d(-0.17, -0.27, -0.18)
        maxs: Qt.vector3d(0.17, 0.27, 0.18)
    }

    Pushable {
        body: map.model_58
        mins: Qt.vector3d(-0.1, -0.01, -0.12)
        maxs: Qt.vector3d(0.1, 0.01, 0.12)
    }

    Rotating {
        body: map.model_59
        targetname: "spotlight_mechanism_2"
        position: Qt.vector3d(-2.99, -0.78, 6.3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 1
        spawnflags: 17
        rendermode: 2
        renderamt: 0
    }

    Rotating {
        body: map.model_60
        targetname: "spotlight"
        position: Qt.vector3d(-2.99, -0.93, 6.3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 1
        volume: 10
        spawnflags: 81
        rendermode: 5
        renderamt: 40
        rendercolor: "#3c3c28"
    }

    Rotating {
        body: map.model_61
        targetname: "spotlight"
        position: Qt.vector3d(-2.99, -0.78, 6.3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 1
        spawnflags: 17
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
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
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_75
        targetname: "freak_zombie_screen"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "c1a1atof"
        position: Qt.vector3d(-3.18, -1.96, 13.67)
    }

    Player {
        id: player
        position: Qt.vector3d(-3.52, -1.88, -1.14)
        eulerRotation: Qt.vector3d(0, -177, 0)
    }

    InfoTarget {
        targetname: "cpu_zap_idle_2"
        position: Qt.vector3d(-2.06, -1.49, 4.99)
    }

    InfoTarget {
        targetname: "cpu_zap_idle_2"
        position: Qt.vector3d(-2.25, -1.43, 4.96)
    }

    InfoTarget {
        targetname: "cpu_zap_idle_2"
        position: Qt.vector3d(-2.04, -1.43, 4.93)
    }

    InfoTarget {
        targetname: "mon3"
        position: Qt.vector3d(-0.3, -1.1, 6.44)
    }

    InfoTarget {
        targetname: "mon6"
        position: Qt.vector3d(-0.31, -1.1, 4.98)
    }

    InfoTarget {
        targetname: "mon5"
        position: Qt.vector3d(-0.31, -1.1, 5.38)
    }

    InfoTarget {
        targetname: "mon4"
        position: Qt.vector3d(-0.31, -1.1, 6.1)
    }

    InfoTarget {
        targetname: "mon2"
        position: Qt.vector3d(-0.29, -1.1, 7.22)
    }

    InfoTarget {
        targetname: "cpu_zap_idle_2"
        position: Qt.vector3d(-1.98, -1.59, 4.99)
    }

    InfoTarget {
        targetname: "mon1"
        position: Qt.vector3d(-0.28, -1.1, 7.58)
    }

    InfoTarget {
        targetname: "cpu_mon_zap"
        position: Qt.vector3d(-2.18, -1.53, 5.16)
    }

    InfoTarget {
        targetname: "cpu_zap_idle_2"
        position: Qt.vector3d(-2.11, -1.59, 4.86)
    }

    InfoTarget {
        targetname: "cpu_zap_idle_1"
        position: Qt.vector3d(-2.19, -1.46, 5.16)
    }

    InfoDecal {
        position: Qt.vector3d(-1.09, -1.89, 9.12)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        targetname: "doors"
        position: Qt.vector3d(-2.1, -1.92, -1.98)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.45, -2.05, 5.7)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.8, -1.81, 1.06)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.8, -1.72, 0.65)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.44, -2.16, 0.88)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.85, -2.4, 8.07)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.6, -2.16, 9.64)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        targetname: "splat"
        position: Qt.vector3d(5.54, -2.16, 2.25)
        source: "decals/_yblood1.png"
    }

    InfoDecal {
        targetname: "splat"
        position: Qt.vector3d(5.6, -2.16, 2.01)
        source: "decals/_yblood6.png"
    }

    InfoDecal {
        targetname: "splat"
        position: Qt.vector3d(5.3, -2.16, 2.18)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.73, -2.16, 9.68)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.57, -2.16, 9.84)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.56, -2.4, 4.17)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.27, -2.4, 1.2)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.95, -2.4, 1.03)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.76, -2.4, 1.65)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.03, -2.4, 1.6)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.71, -2.4, 0.95)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.55, -2.4, 1.27)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.89, -2.4, 1.48)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.96, -2.4, 0.95)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.27, -2.4, 1.35)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.77, -2.4, 1.62)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.13, -2.4, 1.67)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.46, -2.4, 1.38)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.92, -2.4, 1.59)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.29, -2.4, 2.23)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.32, -2.4, 2.49)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.51, -2.4, 3)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.5, -2.4, 2.58)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.16, -2, 2.84)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.5, -2.4, 2.09)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.13, -2.4, 1.91)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.79, -1.73, 8.61)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.9, -1.88, 9.16)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.99, -2.09, 9.18)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.71, -2.4, 1.72)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.45, -2.4, 1.62)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.05, -2.4, 1.43)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.6, -2.4, 1.45)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.12, -2.4, 1.43)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.71, -2.4, 1.52)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.84, -2.4, 1.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.47, -2.4, 1.28)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.63, -2.4, 1.11)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.12, -2.4, 1.19)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.63, -2.4, 1.44)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.71, -2.4, 1.2)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.75, -2.4, 3.39)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.03, -2.4, 8.32)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.04, -2.2, 19.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.99, -1.24, 4.52)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.57, -1.78, 4.52)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.64, -1.88, 9.3)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.03, -1.82, 10.08)
        source: "decals/_ding6.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.82, -2.16, 1.21)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.19, -1.88, 8.31)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.2, -1.72, 5.55)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.56, -1.62, 8.56)
        source: "decals/_ding3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.6, -1.76, 12.04)
        source: "decals/_ding8.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.4, -2.16, 9.91)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.37, -1.89, 2.11)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.47, -2.1, 2.12)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.72, -2.16, 9.84)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.4, -2.16, 9.59)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.64, -2.16, 9.52)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.03, -2.4, 8.24)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.98, -1.77, 4.24)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.84, -1.65, 6.56)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.6, -2.33, 6.69)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.48, -2.16, 9.76)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.9, -1.26, 9.92)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.32, -1.28, 5.75)
        source: "decals/_dent4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.43, -2.06, 5.44)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.96, -1.58, 3.04)
        source: "decals/_dent5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.53, -2.4, 3.55)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.69, -2.4, 3.43)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6, -2.15, 4.19)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.08, -1.58, 4.19)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.87, -2.4, 8.17)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.87, -2.4, 8.01)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.92, -2.4, 8.24)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.08, -1.54, 3.69)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.08, -2, 4.23)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.69, -2.4, 3.32)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.91, -0.9, 9.12)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.7, -1.43, 8.75)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.8, -2.16, 9.52)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.7, -1.44, 8.67)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.16, -1.8, 19.09)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.73, -2.16, 9.91)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.68, -1.92, 5.78)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.68, -2.4, 8.38)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.19, -2.4, 8.3)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.84, -1.58, 7.53)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.8, -2.16, 9.83)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.17, -2.4, 8.09)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.61, -2.4, 3.41)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.43, -2.06, 5.81)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.35, -1.58, 3.2)
        source: "decals/_break1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.44, -2.36, 5.09)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.76, -2.4, 8.28)
        source: "decals/_blood5.png"
    }

    Light {
        targetname: "flickering1"
        position: Qt.vector3d(0.93, -1.45, 10.32)
        style: 32
        pattern: "mmmammammamaaam"
    }

    Light {
        targetname: "lighta"
        position: Qt.vector3d(9.72, -1.16, -3.76)
        style: 33
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-5.29, -0.32, -2.04)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "white"
        position: Qt.vector3d(-1.57, -0.94, -0.82)
        style: 35
    }

    Light {
        targetname: "white"
        position: Qt.vector3d(-1.57, -0.94, 1.35)
        style: 35
    }

    Light {
        targetname: "white"
        position: Qt.vector3d(-3.17, -0.94, 1.35)
        style: 35
    }

    Light {
        targetname: "white"
        position: Qt.vector3d(-3.17, -0.94, -0.82)
        style: 35
    }

    Light {
        targetname: "white"
        position: Qt.vector3d(-4.77, -0.94, -0.85)
        style: 35
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-5.23, -0.32, -2.04)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "monitor_debris"
        position: Qt.vector3d(-3.66, -1.92, 0.58)
        style: 36
        pattern: "mmmmmmaaammammam"
        spawnflags: 1
    }

    Light {
        targetname: "bkl0"
        position: Qt.vector3d(4.16, -0.72, 3.36)
        style: 37
    }

    LightSpot {
        targetname: "freak_zombie_light"
        position: Qt.vector3d(4.2, -1.66, 10.76)
        style: 38
        pattern: "az"
    }

    Barney {
        targetname: "crawl_barney"
        position: Qt.vector3d(10.16, -2.15, 2.91)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 22
    }

    FileCabinet {
        targetname: "headcrab_file"
        position: Qt.vector3d(4.07, -2.15, 1.82)
        spawnflags: 128
    }

    Headcrab {
        position: Qt.vector3d(-0.8, -2.32, 4.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Headcrab {
        position: Qt.vector3d(1.08, -1.67, 5.41)
        eulerRotation: Qt.vector3d(0, -141, 0)
    }

    Headcrab {
        targetname: "headcrab_crab2"
        position: Qt.vector3d(3.51, -2.15, 2.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 128
    }

    Headcrab {
        targetname: "headcrab_crab1"
        position: Qt.vector3d(3.71, -2.15, 1.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 128
    }

    Headcrab {
        position: Qt.vector3d(-4.08, -2.32, 4.44)
        eulerRotation: Qt.vector3d(0, -144, 0)
    }

    Scientist {
        targetname: "headcrab_sci"
        position: Qt.vector3d(4.95, -2.15, 2.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 144
    }

    ScientistDead {
        position: Qt.vector3d(6.8, -2.16, 9.76)
        eulerRotation: Qt.vector3d(0, -107, 0)
        modelBody: 1
    }

    ScientistDead {
        position: Qt.vector3d(-5.04, -2.4, 8)
        eulerRotation: Qt.vector3d(0, 179, 0)
    }

    ScientistDead {
        position: Qt.vector3d(-4.94, -2.4, 1.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 1
    }

    ScientistDead {
        position: Qt.vector3d(-5.68, -2.24, 4.24)
        eulerRotation: Qt.vector3d(0, 63, 0)
        pose: 1
        modelBody: -1
    }

    Zombie {
        targetname: "slide_zombie"
        position: Qt.vector3d(12.58, -2.15, 0.87)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Zombie {
        targetname: "freakin_zombie"
        position: Qt.vector3d(4.89, -2.14, 9.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 3
        triggerTarget: "freak_zombie"
    }

    MultiManager {
        targetname: "introroomgizmomm2"
        position: Qt.vector3d(-0.4, -1.31, -2.16)
        targets: [{ name: "gizmoscilean3a", delay: 0 }, { name: "introroomgizmokeys", delay: 1.2 }, { name: "introroomgizmoblip", delay: 1.2 }, { name: "introroomgizmoscreen", delay: 1.2 }]
    }

    MultiManager {
        targetname: "buzzerlightsoffmm"
        position: Qt.vector3d(-3.9, -2.34, 0.68)
        targets: [{ name: "white", delay: 0 }, { name: "red", delay: 0 }]
    }

    MultiManager {
        targetname: "laptop_blinkmm2"
        position: Qt.vector3d(4.21, -1.77, 10.26)
        targets: [{ name: "laptop_blink", delay: 0 }, { name: "laptop_blinkmm", delay: 0 }]
    }

    MultiManager {
        targetname: "laptop_blinkmm"
        position: Qt.vector3d(4.03, -1.77, 10.26)
        targets: [{ name: "laptop_blinkmm2", delay: 0.1 }]
    }

    MultiManager {
        targetname: "spotlight_killer_mm"
        position: Qt.vector3d(-2.97, -0.88, 6.01)
        targets: [{ name: "spotlight_mechanism_2", delay: 0 }, { name: "spotlight_mechanism_2_on", delay: 0 }, { name: "spotlight_killer", delay: 0 }]
    }

    MultiManager {
        targetname: "cpu_tip_over_debris"
        position: Qt.vector3d(-0.62, -0.85, 5.41)
        targets: [{ name: "mon_zap3#1", delay: 1 }, { name: "mon_boom3", delay: 1 }, { name: "mon_zap3", delay: 0 }]
    }

    MultiManager {
        targetname: "monitor_zap_mm"
        position: Qt.vector3d(-0.62, -0.85, 5.7)
        targets: [{ name: "mon_zap2#1", delay: 2 }, { name: "mon_zap2", delay: 3 }, { name: "mon_boom2", delay: 3 }, { name: "mon_zap1#1", delay: 1 }, { name: "mon_boom1", delay: 1 }, { name: "mon_zap1", delay: 0 }]
    }

    MultiManager {
        targetname: "monitor_zap_mm4"
        position: Qt.vector3d(-0.62, -0.85, 5.12)
        targets: [{ name: "mon_zap6#1", delay: 4 }, { name: "mon_boom6", delay: 4 }, { name: "mon_zap6", delay: 3 }, { name: "mon_zap5#1", delay: 1.5 }, { name: "mon_boom5", delay: 1.5 }, { name: "mon_zap5", delay: 0.5 }, { name: "mon_zap4#1", delay: 1 }, { name: "mon_boom4", delay: 1 }, { name: "mon_zap4", delay: 0 }]
    }

    MultiManager {
        targetname: "head1"
        position: Qt.vector3d(1.12, -1.92, 9.6)
        targets: [{ name: "headcrabbed", delay: 0 }, { name: "bkl2", delay: 9.5 }, { name: "bkl0", delay: 9.5 }, { name: "bkl1", delay: 9.5 }]
    }

    MultiManager {
        targetname: "shoot_zombiemm"
        position: Qt.vector3d(11.05, -1.68, 3.5)
        targets: [{ name: "shoot_zombie2", delay: 0.3 }, { name: "shoot_zombie1", delay: 0 }]
    }

    MultiManager {
        targetname: "introroomgizmomm"
        position: Qt.vector3d(-0.4, -1.54, -2.16)
        targets: [{ name: "gizmoscilean1", delay: 3 }, { name: "introroomgizmokeys", delay: 0 }, { name: "introroomgizmoblip", delay: 0 }, { name: "introroomgizmoscreen", delay: 0 }]
    }

    MultiManager {
        targetname: "crab_chattermm"
        position: Qt.vector3d(1.62, -1.66, 5.3)
        targets: [{ name: "crab_chattermm2", delay: 2 }, { name: "crab_chatter1", delay: 0 }]
    }

    MultiManager {
        targetname: "introroomgizmoscimm"
        position: Qt.vector3d(-1.17, -1.42, 1.83)
        targets: [{ name: "gizmoscilean2", delay: 0.5 }, { name: "speak", delay: 0 }]
    }

    MultiManager {
        targetname: "crab_chattermm2"
        position: Qt.vector3d(1.84, -1.66, 5.3)
        targets: [{ name: "crab_chattermm", delay: 0 }]
    }

    MultiManager {
        targetname: "buzzerlightsonmm"
        position: Qt.vector3d(-3.56, -2.18, 0.37)
        targets: [{ name: "buzzerbarneyspeak2", delay: 3 }, { name: "introroomleanersci1", delay: 0 }, { name: "buzzerscispeak", delay: 0 }, { name: "buzzerbarneyspeak", delay: 0.5 }, { name: "white", delay: 0 }, { name: "red", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "headcrabbed"
        position: Qt.vector3d(4.95, -2.15, 2.58)
        entity: "headcrab_sci"
        play: "headcrabbed"
        idle: "idle1"
        moveTo: 4
        angle: 180
        spawnflags: 104
    }

    ScriptedSequence {
        targetname: "headcrabbed"
        position: Qt.vector3d(4.67, -2.15, 2.14)
        entity: "headcrab_file"
        play: "headcrabbed"
        idle: "idle"
        moveTo: 4
        radius: 5.12
        angle: 180
        spawnflags: 104
    }

    ScriptedSequence {
        targetname: "headcrabbed"
        target: "bkl0"
        position: Qt.vector3d(3.51, -2.11, 2.82)
        entity: "headcrab_crab2"
        play: "headcrabbed#2"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 180
        spawnflags: 104
    }

    ScriptedSequence {
        targetname: "slide_zombie_start"
        position: Qt.vector3d(12.58, -2.15, 0.87)
        entity: "slide_zombie"
        play: "slidewall"
        idle: "slideidle"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 8
    }

    ScriptedSequence {
        targetname: "crawl_barney_start"
        position: Qt.vector3d(10.16, -2.15, 2.91)
        entity: "crawl_barney"
        play: "almost"
        idle: "almostidle"
        moveTo: 4
        radius: 5.12
        angle: 180
        spawnflags: 40
    }

    ScriptedSequence {
        targetname: "headcrabbed"
        position: Qt.vector3d(4.67, -1.51, 2.14)
        entity: "headcrab_crab1"
        play: "headcrabbed#1"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 180
        spawnflags: 104
    }

    ScriptedSequence {
        targetname: "freak_zombie"
        position: Qt.vector3d(4.86, -2.15, 10.18)
        entity: "freakin_zombie"
        play: "freakdie"
        idle: "freak"
        moveTo: 4
        radius: 5.12
        angle: 140
        killtarget: "suspense_track_trigger"
        spawnflags: 104
    }

    AutoTrigger {
        target: "crab_chattermm"
        position: Qt.vector3d(1.54, -1.66, 5.12)
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "laptop_blinkmm"
        position: Qt.vector3d(4.1, -1.65, 10.07)
        delay: 1
    }

    AutoTrigger {
        target: "buzzerlightsonmm"
        position: Qt.vector3d(-2.48, -1.06, 0.96)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    Trigger {
        body: map.model_76
    }

    ChangeLevelTrigger {
        body: map.model_77
        nextMap: "c1a1a"
        landmark: "c1a1atof"
    }

    OnceTrigger {
        body: map.model_78
        targetname: "cpu_tip_over_trigger1"
        target: "cpu_tip_over"
        killtarget: "cpu_tip_over_trigger2"
    }

    OnceTrigger {
        body: map.model_79
        target: "crab_break_out"
    }

    OnceTrigger {
        body: map.model_80
        target: "crab_break_out"
    }

    OnceTrigger {
        body: map.model_81
        target: "monitor_zap_mm"
    }

    OnceTrigger {
        body: map.model_82
        target: "monitor_zap_mm4"
    }

    OnceTrigger {
        body: map.model_83
        target: "shoot_zombiemm"
    }

    OnceTrigger {
        body: map.model_84
        target: "slide_zombie_start"
    }

    OnceTrigger {
        body: map.model_85
        target: "debris_in_hall1"
    }

    OnceTrigger {
        body: map.model_86
        target: "crawl_barney_start"
    }

    OnceTrigger {
        body: map.model_87
        target: "headcrabbed"
    }

    RelayTrigger {
        targetname: "crab_breakout_relay"
        target: "crab_scream"
        position: Qt.vector3d(1.62, -1.66, 5.96)
        triggerstate: 1
        killtarget: "crab_chattermm"
    }

    RelayTrigger {
        targetname: "freak_zombie_cpu"
        target: "freak_zombie"
        position: Qt.vector3d(4.35, -1.3, 10.61)
        triggerstate: 2
        killtarget: "freak_zombie_screen"
    }

    RelayTrigger {
        targetname: "freak_zombie_cpu"
        target: "freak_zombie_light"
        position: Qt.vector3d(4.41, -1.3, 10.59)
        triggerstate: 2
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "spotlight_killer"
        target: "spotlight_mechanism"
        position: Qt.vector3d(-3, -1.1, 6.29)
        killtarget: "spotlight"
    }

    TransitionTrigger {
        body: map.model_88
        targetname: "c1a1b/c"
    }

    GlockItem {
        position: Qt.vector3d(9.84, -1.02, 2.56)
    }

    Door {
        body: map.model_89
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 4
        stopsnd: 5
        lockedSound: 10
        mins: Qt.vector3d(4.43, -2.16, 4.52)
        maxs: Qt.vector3d(5.07, -0.88, 4.6)
    }

    Door {
        body: map.model_90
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

    Breakable {
        body: map.model_91
        targetname: "bkl0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.84, -0.68, 3)
        maxs: Qt.vector3d(4.48, -0.64, 3.8)
    }

    Button {
        body: map.model_92
        target: "switch_sparks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.2
        lip: 0
        wait: -1
        sounds: 14
        spawnflags: 33
        mins: Qt.vector3d(8.94, -1.66, 8.5)
        maxs: Qt.vector3d(8.96, -1.56, 8.56)
    }

    Spark {
        targetname: "switch_sparks"
        position: Qt.vector3d(8.95, -1.56, 8.56)
        spawnflags: 32
    }

    Door {
        body: map.model_93
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 4
        movesnd: 4
        stopsnd: 5
        lockedSound: 10
        mins: Qt.vector3d(-3.65, -2.46, 9.32)
        maxs: Qt.vector3d(-2.75, -1.22, 9.4)
    }

    Breakable {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(3.08, -1.76, 4.52)
        maxs: Qt.vector3d(3.84, -0.88, 4.6)
    }

    Breakable {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(2.24, -1.76, 4.52)
        maxs: Qt.vector3d(3, -0.88, 4.6)
    }

    MultiManager {
        targetname: "block1"
        position: Qt.vector3d(10.52, -1.38, -1.46)
        targets: [{ name: "aira", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(11.04, -1.14, -1.46)
        message: "ambience/squeeks2.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    InfoLandmark {
        targetname: "c1a1b"
        position: Qt.vector3d(11.04, -1.1, -0.71)
    }

    Rotating {
        body: map.model_96
        position: Qt.vector3d(11.05, -0.7, -1.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        spawnflags: 17
    }

    ChangeLevelTrigger {
        body: map.model_97
        nextMap: "c1a1b"
        landmark: "c1a1b"
    }

    InfoDecal {
        position: Qt.vector3d(10.67, -1.39, -0.2)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.48, -1.79, -0.07)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.14, -1.6, -0.16)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.98, -1.62, -0.16)
        source: "decals/_blood4.png"
    }

    Breakable {
        body: map.model_98
        globalname: "c1a1f_airlock_glass_a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(11.08, -2, -0.26)
        maxs: Qt.vector3d(11.54, -1.66, -0.2)
    }

    Breakable {
        body: map.model_99
        globalname: "c1a1f_airlock_glass_b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(11.2, -1.96, -0.26)
        maxs: Qt.vector3d(11.54, -1.16, -0.2)
    }

    Breakable {
        body: map.model_100
        globalname: "c1a1f_airlock_glass_c"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(11.08, -1.46, -0.26)
        maxs: Qt.vector3d(11.54, -1.12, -0.2)
    }

    Illusionary {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(10.69, -1.4, -0.28)
        source: "decals/_blood4.png"
    }

    Breakable {
        body: map.model_102
        globalname: "c1a1f_airlock_glass_d"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(10.54, -1.46, -0.26)
        maxs: Qt.vector3d(11, -1.12, -0.2)
    }

    InfoDecal {
        position: Qt.vector3d(10.69, -1.4, -0.2)
        source: "decals/_blood4.png"
    }

    MultiManager {
        targetname: "block1"
        position: Qt.vector3d(10.52, -1.38, -1.46)
        targets: [{ name: "aira", delay: 0 }]
    }

    InfoLandmark {
        targetname: "c1a1b"
        position: Qt.vector3d(11.04, -2.08, -0.76)
    }

    Illusionary {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Explosion {
        targetname: "vent_explosion"
        position: Qt.vector3d(-5.14, -2.22, 2.92)
        magnitude: 100
        spawnflags: 1
    }

    Shake {
        targetname: "vent_explosion"
        position: Qt.vector3d(-5.12, -1.96, 3.26)
        amplitude: 8
        frequency: 40
        duration: 1
        radius: 5
    }

    OnceTrigger {
        body: map.model_104
        target: "vent_explosion"
    }

    Shooter {
        targetname: "vent_explosion"
        position: Qt.vector3d(-5.1, -2.2, 3.06)
        movedir: Qt.vector3d(0, 0, -1)
        count: 10
        speed: 2
        variance: 0.3
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Wall {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Spark {
        targetname: "mon_spark_1"
        position: Qt.vector3d(-0.29, -1.92, -0.72)
        spawnflags: 32
    }

    Spark {
        targetname: "mon_spark_2"
        position: Qt.vector3d(-0.29, -1.62, 0.24)
        spawnflags: 32
    }

    Spark {
        targetname: "env_spark_3"
        position: Qt.vector3d(-0.29, -1.94, 1.16)
        spawnflags: 32
    }

    Spark {
        targetname: "env_spark_4"
        position: Qt.vector3d(-0.29, -1.22, 1.68)
        spawnflags: 32
    }

    Explosion {
        targetname: "mon_explode_2"
        position: Qt.vector3d(-0.3, -1.91, 0.72)
        magnitude: 50
    }

    Explosion {
        targetname: "mon_explode_1"
        position: Qt.vector3d(-0.3, -1.64, -0.28)
        magnitude: 50
    }

    Breakable {
        body: map.model_106
        target: "mon_spark_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -2.08, -0.96)
        maxs: Qt.vector3d(-0.16, -1.76, -0.48)
    }

    Breakable {
        body: map.model_107
        target: "mon_explode_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.76, -0.48)
        maxs: Qt.vector3d(-0.16, -1.44, 0)
    }

    Breakable {
        body: map.model_108
        target: "mon_spark_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.76, 0)
        maxs: Qt.vector3d(-0.16, -1.44, 0.48)
    }

    Breakable {
        body: map.model_109
        target: "mon_explode_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -2.08, 0.48)
        maxs: Qt.vector3d(-0.16, -1.76, 0.96)
    }

    Breakable {
        body: map.model_110
        target: "env_spark_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -2.08, 0.96)
        maxs: Qt.vector3d(-0.16, -1.76, 1.44)
    }

    Breakable {
        body: map.model_111
        target: "mon_spark_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.44, 1.44)
        maxs: Qt.vector3d(-0.16, -1.12, 1.92)
    }

    Breakable {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.44, -0.96)
        maxs: Qt.vector3d(-0.16, -1.12, -0.48)
    }

    Breakable {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.44, -0.48)
        maxs: Qt.vector3d(-0.16, -1.12, 0)
    }

    Breakable {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.44, 0)
        maxs: Qt.vector3d(-0.16, -1.12, 0.48)
    }

    Breakable {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.76, -0.96)
        maxs: Qt.vector3d(-0.16, -1.44, -0.48)
    }

    Breakable {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -2.08, -0.48)
        maxs: Qt.vector3d(-0.16, -1.76, 0)
    }

    Breakable {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -2.08, 0)
        maxs: Qt.vector3d(-0.16, -1.76, 0.48)
    }

    Breakable {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.76, 0.48)
        maxs: Qt.vector3d(-0.16, -1.44, 0.96)
    }

    Breakable {
        body: map.model_119
        target: "mon_explode_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.44, 0.48)
        maxs: Qt.vector3d(-0.16, -1.12, 0.96)
    }

    Breakable {
        body: map.model_120
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.44, 0.96)
        maxs: Qt.vector3d(-0.16, -1.12, 1.44)
    }

    Breakable {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.76, 0.96)
        maxs: Qt.vector3d(-0.16, -1.44, 1.44)
    }

    Breakable {
        body: map.model_122
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -2.08, 1.44)
        maxs: Qt.vector3d(-0.16, -1.76, 1.92)
    }

    Breakable {
        body: map.model_123
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(-0.32, -1.76, 1.44)
        maxs: Qt.vector3d(-0.16, -1.44, 1.92)
    }

    Explosion {
        targetname: "mon_explode_3"
        position: Qt.vector3d(-0.3, -1.26, 0.72)
        magnitude: 50
    }

    Shooter {
        targetname: "mon_explode_3"
        position: Qt.vector3d(-0.3, -1.26, 0.72)
        movedir: Qt.vector3d(-1, 0, 0)
        count: 6
        speed: 2
        variance: 0.35
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Glassgibs {}
            }
            part: Math.floor(Math.random() * 7)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "mon_explode_3"
        position: Qt.vector3d(-0.3, -1.26, 0.72)
        movedir: Qt.vector3d(-1, 0, 0)
        count: 2
        speed: 4.5
        variance: 0.35
        life: 4
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Computergibs {}
            }
            part: Math.floor(Math.random() * 15)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_124
        targetname: "airbust"
        globalname: "c1a1f_airlock_glass"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        spawnflags: 1
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(10.24, -2.05, -2.32)
        maxs: Qt.vector3d(10.86, -1.11, -2.26)
    }

    Door {
        body: map.model_125
        targetname: "no_open"
        globalname: "c1a1b_smoosh_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.75
        lip: 0.03
        wait: 0
        dmg: 10
        movesnd: 4
        spawnflags: 36
        mins: Qt.vector3d(11.04, -2.03, -2.34)
        maxs: Qt.vector3d(11.58, -1.07, -2.24)
    }

    Door {
        body: map.model_126
        targetname: "no_open"
        globalname: "c1a1b_smoosh_door2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.75
        lip: 0.03
        wait: 0
        dmg: 100
        spawnflags: 36
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(11.04, -2.04, -2.32)
        maxs: Qt.vector3d(11.58, -1.07, -2.26)
    }

    Illusionary {
        body: map.model_127
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_128
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_129
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -2.15, 8.64)
        maxs: Qt.vector3d(4.03, -1.84, 8.65)
    }

    Breakable {
        body: map.model_130
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -2.15, 8.95)
        maxs: Qt.vector3d(4.03, -1.84, 8.96)
    }

    Breakable {
        body: map.model_131
        targetname: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(3.72, -2.15, 8.65)
        maxs: Qt.vector3d(4.04, -1.84, 8.95)
    }

    Breakable {
        body: map.model_132
        targetname: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(3.72, -1.53, 8.65)
        maxs: Qt.vector3d(4.04, -1.21, 8.95)
    }

    Breakable {
        body: map.model_133
        targetname: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(3.72, -1.84, 8.65)
        maxs: Qt.vector3d(4.04, -1.53, 8.95)
    }

    Breakable {
        body: map.model_134
        target: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.84, 8.95)
        maxs: Qt.vector3d(4.03, -1.53, 8.96)
    }

    Breakable {
        body: map.model_135
        target: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.84, 8.64)
        maxs: Qt.vector3d(4.03, -1.53, 8.65)
    }

    Breakable {
        body: map.model_136
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.53, 8.64)
        maxs: Qt.vector3d(4.03, -1.21, 8.65)
    }

    Breakable {
        body: map.model_137
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.53, 8.95)
        maxs: Qt.vector3d(4.03, -1.21, 8.96)
    }

    Wall {
        body: map.model_138
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_139
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.72, -1.21, 8.64)
        maxs: Qt.vector3d(4.04, -1.2, 8.96)
    }

    Breakable {
        body: map.model_140
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -2.15, 8.24)
        maxs: Qt.vector3d(4.03, -1.84, 8.25)
    }

    Breakable {
        body: map.model_141
        target: "bottom_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -2.15, 8.55)
        maxs: Qt.vector3d(4.03, -1.84, 8.56)
    }

    Breakable {
        body: map.model_142
        targetname: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(3.72, -2.15, 8.25)
        maxs: Qt.vector3d(4.04, -1.84, 8.55)
    }

    Breakable {
        body: map.model_143
        targetname: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(3.72, -1.53, 8.25)
        maxs: Qt.vector3d(4.04, -1.21, 8.55)
    }

    Breakable {
        body: map.model_144
        targetname: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(3.72, -1.84, 8.25)
        maxs: Qt.vector3d(4.04, -1.53, 8.55)
    }

    Breakable {
        body: map.model_145
        target: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.84, 8.55)
        maxs: Qt.vector3d(4.03, -1.53, 8.56)
    }

    Breakable {
        body: map.model_146
        target: "middle_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.84, 8.24)
        maxs: Qt.vector3d(4.03, -1.53, 8.25)
    }

    Breakable {
        body: map.model_147
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.53, 8.24)
        maxs: Qt.vector3d(4.03, -1.21, 8.25)
    }

    Breakable {
        body: map.model_148
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.73, -1.53, 8.55)
        maxs: Qt.vector3d(4.03, -1.21, 8.56)
    }

    Wall {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_150
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(3.72, -1.21, 8.24)
        maxs: Qt.vector3d(4.04, -1.2, 8.56)
    }

    Breakable {
        body: map.model_151
        targetname: "freak_zombie_cpu"
        target: "freak_zombie_cpu"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(4.17, -1.79, 10.63)
        maxs: Qt.vector3d(4.41, -1.57, 10.87)
    }

    Wall {
        body: map.model_152
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_153
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_154
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_155
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_156
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_157
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_158
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_159
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_160
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_161
        targetname: "doors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.4
        lip: 0
        wait: -1
        movesnd: 3
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(-3.96, -3.03, -8.2)
        maxs: Qt.vector3d(-2.36, -2.39, -7.88)
    }

    Spark {
        position: Qt.vector3d(-0.56, -0.55, -17.92)
    }

    Spark {
        position: Qt.vector3d(-4.8, -0.55, -17.95)
    }

    AmbientGeneric {
        position: Qt.vector3d(0.32, -5.19, -18.88)
        message: "Ambience/burning1.wav"
        looped: true
        health: 7
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.27, -5.19, -18.2)
        message: "Ambience/wind1.wav"
        looped: true
        health: 3
        spawnflags: 1
    }

    Scientist {
        targetname: "sciguy"
        position: Qt.vector3d(-2.98, -2.39, -11.54)
        eulerRotation: Qt.vector3d(0, -173, 0)
        triggerCondition: 2
        triggerTarget: "mmbridge"
    }

    MultiManager {
        targetname: "mmbridge"
        position: Qt.vector3d(-2.2, -4.35, -10.9)
        targets: [{ name: "breaksound", delay: 2 }, { name: "squidcall", delay: 9.5 }, { name: "stepsound", delay: 0 }, { name: "catshake", delay: 2 }, { name: "splat", delay: 7.7 }, { name: "breakstep", delay: 1.8 }, { name: "breakbar", delay: 1.9 }, { name: "bridgebreak", delay: 1.95 }, { name: "leaper", delay: 1.75 }]
    }

    OnceTrigger {
        body: map.model_162
        target: "mmbridge"
    }

    ScriptedSequence {
        targetname: "leaper"
        position: Qt.vector3d(-3.14, -2.43, -11.74)
        entity: "sciguy"
        play: "c1a0_catwalk"
        idle: "c1a0_catwalkidle"
        moveTo: 4
        radius: 5.12
        angle: 180
    }

    Spark {
        position: Qt.vector3d(-3.62, -2.59, -11.74)
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.9, -0.07, -16.86)
        message: "Ambience/squeeks2.wav"
        looped: true
        health: 3
        fadeout: 100
        spawnflags: 8
    }

    Pendulum {
        body: map.model_163
        position: Qt.vector3d(-3.12, 1.22, -11.85)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 5
        speed: 7
        spawnflags: 129
    }

    AmbientGeneric {
        targetname: "stepsound"
        position: Qt.vector3d(-2.24, -2.89, -10.24)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        spawnflags: 33
    }

    WallToggle {
        body: map.model_164
        targetname: "breakbar"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-5.25, -2.48, -11.91)
        maxs: Qt.vector3d(-3.7, 1.28, -11.82)
    }

    RotatingDoor {
        body: map.model_165
        targetname: "bridgebreak"
        position: Qt.vector3d(-3.15, -2.47, -13.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 130
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_166
        targetname: "breakstep"
        position: Qt.vector3d(-3.14, -2.51, -9.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: -25
        speed: 75
        wait: -1
        movesnd: 9
        spawnflags: 130
    }

    Wall {
        body: map.model_167
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_168
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    BarneyDead {
        position: Qt.vector3d(-1.93, -2.4, -9.34)
        eulerRotation: Qt.vector3d(0, 45, 0)
        pose: 1
    }

    GlockclipItem {
        position: Qt.vector3d(-2.05, -2.31, -8.96)
    }

    AmbientGeneric {
        targetname: "splat"
        position: Qt.vector3d(-2.56, -6.4, -11.52)
        message: "Common/bodysplat.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "catshake"
        position: Qt.vector3d(-2.56, -3.2, -9.28)
        amplitude: 8
        frequency: 5
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "squidcall"
        position: Qt.vector3d(-3.27, -8.83, -10.62)
        message: "bullchicken/bc_attackgrowl2.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 40
    }

    AmbientGeneric {
        targetname: "breaksound"
        position: Qt.vector3d(-2.94, -2.89, -10.52)
        message: "debris/bustconcrete2.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 33
    }

    Shake {
        targetname: "stepsound"
        position: Qt.vector3d(-2.53, -3.2, -9.48)
        amplitude: 4
        frequency: 5
        duration: 0.5
        radius: 5
    }

    Breakable {
        body: map.model_169
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 6
        mins: Qt.vector3d(8.27, -1.79, 10.67)
        maxs: Qt.vector3d(8.51, -1.57, 10.92)
    }

    Wall {
        body: map.model_170
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_171
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_172
        targetname: "suspense_track_trigger"
        target: "suspense_track"
    }

    MusicTrigger {
        body: map.model_173
        targetname: "suspense_track"
        health: 7
    }
}
