import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "NIHILANTH"
    skyname: "black"
    chaptertitle: "C4A3TITLE"
    startdark: true

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a3/maps/lightmap.png")
    }

    Assets.C4a3_map {
        id: map
    }

    Assets.C4a3_map_hull0 {
        id: hull
    }

    Assets.C4a3_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a3/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#271b0a"
        fogDensity: 0.125
    }

    Light {
        targetname: "start_lights"
        position: Qt.vector3d(0, -6.2, 0)
        style: 32
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.48, 6.08, 0)
        message: "ambience/alienwind2.wav"
        looped: true
        health: 7
        spawnflags: 8
    }

    Nihilanth {
        targetname: "nihilanth"
        position: Qt.vector3d(0, -0.64, 0)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Water {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#321c19"
        fogDensity: 0.1675
        mins: Qt.vector3d(25.52, -37.76, -21.38)
        maxs: Qt.vector3d(33.84, -37.44, -13.06)
    }

    GravityTrigger {
        body: map.model_2
        gravity: 0.3
        delay: 1
        spawnflags: 256
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "arena1_tele_start"
        position: Qt.vector3d(29.77, -23.61, -17.21)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
        spawnflags: 1
    }

    Light {
        targetname: "psp_1"
        position: Qt.vector3d(29.73, -23.2, -17.19)
        style: 33
    }

    AmbientGeneric {
        targetname: "bigsound_1"
        position: Qt.vector3d(29.73, -23.44, -17.19)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "psp_1"
        position: Qt.vector3d(29.73, -23.04, -17.19)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    Sprite {
        targetname: "arena1_tele_end"
        position: Qt.vector3d(29.73, -22.65, -17.19)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(30.05, -23.92, -16.43)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    Beam {
        targetname: "pbeams_1"
        position: Qt.vector3d(29.89, -23.44, -18.23)
        source: "sprites/laserbeam.png"
        lightningStart: "arena1_tele_start"
        lightningEnd: "arena1_tele_end"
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
        spawnflags: 1
    }

    Beam {
        targetname: "pbeams_1"
        position: Qt.vector3d(30.21, -23.44, -18.23)
        source: "sprites/laserbeam.png"
        lightningStart: "arena1_tele_start"
        lightningEnd: "arena1_tele_end"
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
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(30.21, -23.92, -16.43)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    TeleportDestination {
        targetname: "arena_2_start"
        position: Qt.vector3d(16.96, -22.68, 20.13)
        eulerRotation: Qt.vector3d(0, -167, 0)
    }

    Train {
        body: map.model_4
        target: "drop_105"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        mins: Qt.vector3d(15.84, -38.82, 10)
        maxs: Qt.vector3d(16.32, -38.34, 10.48)
    }

    Train {
        body: map.model_5
        target: "drop_204"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        mins: Qt.vector3d(15.84, -38.82, 10)
        maxs: Qt.vector3d(16.32, -38.34, 10.48)
    }

    Train {
        body: map.model_6
        target: "drop_305"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        mins: Qt.vector3d(15.84, -38.82, 10)
        maxs: Qt.vector3d(16.32, -38.34, 10.48)
    }

    PathCorner {
        targetname: "drop_1"
        target: "drop_101"
        position: Qt.vector3d(13.93, -37.42, 23.51)
        speed: 0.3
        spawnflags: 2
    }

    PathCorner {
        targetname: "drop_101"
        target: "drop_104"
        position: Qt.vector3d(14.72, -39.2, 22.48)
    }

    PathCorner {
        targetname: "drop_104"
        target: "drop_105"
        position: Qt.vector3d(15.2, -39.2, 21.84)
    }

    PathCorner {
        targetname: "drop_105"
        target: "drop_106"
        position: Qt.vector3d(15.44, -37.84, 21.28)
    }

    PathCorner {
        targetname: "drop_106"
        target: "drop_107"
        position: Qt.vector3d(15.74, -36.48, 21.04)
        speed: 1
    }

    PathCorner {
        targetname: "drop_107"
        target: "drop_108"
        position: Qt.vector3d(15.84, -35.12, 20.88)
        speed: 2
    }

    PathCorner {
        targetname: "drop_108"
        target: "drop_1"
        position: Qt.vector3d(15.92, -20.8, 20.72)
    }

    PathCorner {
        targetname: "drop_2"
        target: "drop_201"
        position: Qt.vector3d(14.14, -37.42, 17.35)
        speed: 0.3
        spawnflags: 2
    }

    PathCorner {
        targetname: "drop_201"
        target: "drop_202"
        position: Qt.vector3d(14.22, -39.04, 17.76)
    }

    PathCorner {
        targetname: "drop_202"
        target: "drop_203"
        position: Qt.vector3d(14.48, -39.36, 18.4)
    }

    PathCorner {
        targetname: "drop_203"
        target: "drop_204"
        position: Qt.vector3d(14.72, -39.36, 18.88)
    }

    PathCorner {
        targetname: "drop_204"
        target: "drop_205"
        position: Qt.vector3d(15.04, -38.4, 19.36)
    }

    PathCorner {
        targetname: "drop_205"
        target: "drop_206"
        position: Qt.vector3d(15.52, -37.28, 19.52)
    }

    PathCorner {
        targetname: "drop_206"
        target: "drop_207"
        position: Qt.vector3d(16, -36.32, 19.6)
        speed: 2
    }

    PathCorner {
        targetname: "drop_207"
        target: "drop_208"
        position: Qt.vector3d(16.16, -21.76, 19.68)
    }

    PathCorner {
        targetname: "drop_208"
        target: "drop_2"
        position: Qt.vector3d(16.64, -20.8, 19.28)
    }

    PathCorner {
        targetname: "drop_3"
        target: "drop_301"
        position: Qt.vector3d(20.71, -37.42, 18.91)
        speed: 0.3
        spawnflags: 2
    }

    PathCorner {
        targetname: "drop_301"
        target: "drop_302"
        position: Qt.vector3d(20.4, -38.72, 19.12)
    }

    PathCorner {
        targetname: "drop_302"
        target: "drop_303"
        position: Qt.vector3d(19.76, -39.36, 19.28)
    }

    PathCorner {
        targetname: "drop_303"
        target: "drop_304"
        position: Qt.vector3d(18.88, -39.36, 19.52)
    }

    PathCorner {
        targetname: "drop_304"
        target: "drop_305"
        position: Qt.vector3d(18.4, -38.4, 19.76)
    }

    PathCorner {
        targetname: "drop_305"
        target: "drop_306"
        position: Qt.vector3d(18.16, -37.04, 20.16)
        speed: 1.5
    }

    PathCorner {
        targetname: "drop_306"
        target: "drop_307"
        position: Qt.vector3d(17.76, -35.52, 20.32)
        speed: 2
    }

    PathCorner {
        targetname: "drop_307"
        target: "drop_308"
        position: Qt.vector3d(17.84, -21.84, 20.16)
    }

    PathCorner {
        targetname: "drop_308"
        target: "drop_3"
        position: Qt.vector3d(18.08, -20.8, 20.32)
    }

    Healthkit {
        position: Qt.vector3d(13, -38.56, 14.26)
    }

    Healthkit {
        position: Qt.vector3d(13.28, -38.56, 13.78)
    }

    HevDead {
        position: Qt.vector3d(12.36, -38.56, 14.58)
        eulerRotation: Qt.vector3d(0, 60, 0)
    }

    Sprite {
        targetname: "arena2_tele_start"
        position: Qt.vector3d(16.91, -21.53, 20.23)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(16.87, -21.36, 20.25)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(16.87, -20.96, 20.25)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 3
        spawnflags: 8
    }

    Sprite {
        targetname: "arena2_tele_end"
        position: Qt.vector3d(16.87, -20.57, 20.25)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(17.19, -21.84, 21.01)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    Beam {
        position: Qt.vector3d(17.03, -21.36, 19.21)
        source: "sprites/laserbeam.png"
        lightningStart: "arena2_tele_start"
        lightningEnd: "arena2_tele_end"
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
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(17.35, -21.36, 19.21)
        source: "sprites/laserbeam.png"
        lightningStart: "arena2_tele_start"
        lightningEnd: "arena2_tele_end"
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
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(17.35, -21.84, 21.01)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    GravityTrigger {
        body: map.model_8
        target: "anus_1"
        gravity: 0.3
        delay: 1
        spawnflags: 256
    }

    TeleportDestination {
        targetname: "arena_3_start"
        position: Qt.vector3d(-9.06, -20.15, 5.97)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    GravityTrigger {
        body: map.model_9
        target: "anus_1"
        gravity: 0.3
        delay: 1
        spawnflags: 256
    }

    PushTrigger {
        brush: map.model_10
        movedir: Qt.vector3d(0, 1, 0)
        speed: 35
        mins: Qt.vector3d(-10.79, -35.32, 8.8)
        maxs: Qt.vector3d(-8.87, -33.68, 10.72)
    }

    MultipleTrigger {
        body: map.model_11
        target: "pod_push_mm1"
        wait: 2
    }

    MonsterClip {
        body: map.model_12
    }

    AmbientGeneric {
        targetname: "pod_sound_1"
        position: Qt.vector3d(-9.76, -34.72, 9.72)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_13
        targetname: "pod_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-10.72, -35.12, 8.76)
        maxs: Qt.vector3d(-8.8, -34.79, 10.68)
    }

    MultiManager {
        targetname: "pod_push_mm1"
        position: Qt.vector3d(-11.11, -35.08, 8.56)
        targets: [{ name: "pod_sound_1", delay: 0 }, { name: "pod_pop_1", delay: 0 }]
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "relay_2"
        position: Qt.vector3d(-0.56, -28.08, -5.44)
        targets: [{ name: "heal_2", delay: 0 }]
    }

    MultiManager {
        targetname: "heal_2"
        position: Qt.vector3d(-0.56, -28.08, -4.96)
        targets: [{ name: "hs1_3", delay: 1 }, { name: "hs1_2", delay: 0.5 }, { name: "hs1_1", delay: 0 }, { name: "relay_2", delay: 2 }]
    }

    AutoTrigger {
        target: "heal_2"
        position: Qt.vector3d(-0.24, -27.84, -5.2)
        triggerstate: 1
        spawnflags: 1
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ichthyosaur {
        position: Qt.vector3d(0.96, -37.92, 24.56)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    XenPlantLight {
        target: "plant_light_1"
        position: Qt.vector3d(-11.88, -35.36, 7.14)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    XenPlantLight {
        target: "plant_light_3"
        position: Qt.vector3d(-9.52, -35.36, 13.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    XenPlantLight {
        target: "plant_light_2"
        position: Qt.vector3d(-6.64, -35.36, 9.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    Light {
        targetname: "plant_light_1"
        position: Qt.vector3d(-11.88, -34.96, 7.2)
        style: 34
    }

    Light {
        targetname: "plant_light_2"
        position: Qt.vector3d(-6.52, -34.96, 9.72)
        style: 35
    }

    Light {
        targetname: "plant_light_3"
        position: Qt.vector3d(-9.52, -34.96, 13.04)
        style: 36
    }

    Scientist {
        targetname: "sitting_scientist"
        position: Qt.vector3d(-20.88, -20.44, 7.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 1
    }

    ScriptedSequence {
        targetname: "sitting_scientist_script"
        position: Qt.vector3d(-20.88, -20.52, 7.72)
        entity: "sitting_scientist"
        play: "sitstand"
        idle: "sitidle"
        moveTo: 4
        angle: 270
        spawnflags: 16
    }

    HevDead {
        position: Qt.vector3d(0.56, -28.24, -0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 2
    }

    Battery {
        position: Qt.vector3d(0.52, -27.88, 0.12)
        eulerRotation: Qt.vector3d(0, 166, 0)
    }

    Battery {
        position: Qt.vector3d(0.96, -27.88, 0.12)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    Battery {
        position: Qt.vector3d(0.92, -27.88, -0.32)
        eulerRotation: Qt.vector3d(0, -49, 0)
    }

    HevDead {
        position: Qt.vector3d(-10.24, -38.24, 1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HevDead {
        position: Qt.vector3d(-11.52, -38.24, 15.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 2
    }

    HevDead {
        position: Qt.vector3d(-1.92, -38.24, -8.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 2
    }

    PushTrigger {
        brush: map.model_17
        movedir: Qt.vector3d(0, 1, 0)
        speed: 28
        mins: Qt.vector3d(-18.96, -2.24, -0.96)
        maxs: Qt.vector3d(-17.04, -0.6, 0.96)
    }

    MultipleTrigger {
        body: map.model_18
        target: "pod2_push_mm1"
        wait: 2
    }

    AmbientGeneric {
        targetname: "pod2_sound_1"
        position: Qt.vector3d(-18, -1.64, 0)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_19
        targetname: "pod2_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-18.96, -2.24, -0.96)
        maxs: Qt.vector3d(-17.04, -1.91, 0.96)
    }

    MultiManager {
        targetname: "pod2_push_mm1"
        position: Qt.vector3d(-19.35, -2, -1.16)
        targets: [{ name: "pod2_sound_1", delay: 0 }, { name: "pod2_pop_1", delay: 0 }]
    }

    PushTrigger {
        brush: map.model_20
        movedir: Qt.vector3d(0, 1, 0)
        speed: 25
        mins: Qt.vector3d(-11.84, -13.68, -0.96)
        maxs: Qt.vector3d(-9.92, -12.04, 0.96)
    }

    MultipleTrigger {
        body: map.model_21
        target: "pod4_push_mm1"
        wait: 2
    }

    AmbientGeneric {
        targetname: "pod4_sound_1"
        position: Qt.vector3d(-10.88, -13.08, 0)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_22
        targetname: "pod4_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-11.84, -13.68, -0.96)
        maxs: Qt.vector3d(-9.92, -13.35, 0.96)
    }

    MultiManager {
        targetname: "pod4_push_mm1"
        position: Qt.vector3d(-12.23, -13.44, -1.16)
        targets: [{ name: "pod4_sound_1", delay: 0 }, { name: "pod4_pop_1", delay: 0 }]
    }

    PushTrigger {
        brush: map.model_23
        movedir: Qt.vector3d(0, 1, 0)
        speed: 25
        mins: Qt.vector3d(-0.96, -13.68, 9.52)
        maxs: Qt.vector3d(0.96, -12.04, 11.44)
    }

    MultipleTrigger {
        body: map.model_24
        target: "pod5_push_mm1"
        wait: 2
    }

    AmbientGeneric {
        targetname: "pod5_sound_1"
        position: Qt.vector3d(0, -13.08, 10.48)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_25
        targetname: "pod5_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.96, -13.68, 9.52)
        maxs: Qt.vector3d(0.96, -13.35, 11.44)
    }

    MultiManager {
        targetname: "pod5_push_mm1"
        position: Qt.vector3d(-1.35, -13.44, 9.32)
        targets: [{ name: "pod5_sound_1", delay: 0 }, { name: "pod5_pop_1", delay: 0 }]
    }

    Water {
        body: map.model_26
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
        mins: Qt.vector3d(-0.56, -28.32, -4.64)
        maxs: Qt.vector3d(1.28, -28.24, -3.04)
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(0.08, -27.48, -3.92)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_27
        dmg: -2
    }

    AmbientGeneric {
        position: Qt.vector3d(0.4, -27.12, -3.92)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_1"
        position: Qt.vector3d(0.72, -27.96, -3.44)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    PushTrigger {
        brush: map.model_28
        movedir: Qt.vector3d(0, 1, 0)
        speed: 25
        mins: Qt.vector3d(8.86, 22.6, -14.91)
        maxs: Qt.vector3d(10.78, 24.24, -12.99)
    }

    MultipleTrigger {
        body: map.model_29
        target: "pod13_push_mm1"
        wait: 2
    }

    AmbientGeneric {
        targetname: "pod13_sound_1"
        position: Qt.vector3d(9.82, 23.2, -13.95)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_30
        targetname: "pod13_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(8.86, 22.6, -14.91)
        maxs: Qt.vector3d(10.78, 22.93, -12.99)
    }

    MultiManager {
        targetname: "pod13_push_mm1"
        position: Qt.vector3d(10.76, 22.84, -13.24)
        targets: [{ name: "pod13_sound_1", delay: 0 }, { name: "pod13_pop_1", delay: 0 }]
    }

    GravityTrigger {
        body: map.model_31
        gravity: 0.3
        delay: 1
        spawnflags: 256
    }

    TeleportDestination {
        targetname: "tele_petal_teleport"
        position: Qt.vector3d(-17.92, 37.11, -12.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    OnceTrigger {
        body: map.model_32
        target: "tele_exit_mm"
    }

    MultiManager {
        targetname: "tele_exit_mm"
        position: Qt.vector3d(-17.68, 37.6, -11.92)
        targets: [{ name: "tele_suckout", delay: 0 }, { name: "change_to_c5a1", delay: 4 }, { name: "tele_sound", delay: 0 }, { name: "tele_flash", delay: 0 }]
    }

    Fade {
        targetname: "tele_flash"
        position: Qt.vector3d(-18.08, 37.52, -11.84)
        rendercolor: "#00d200"
        renderamt: 255
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "tele_sound"
        position: Qt.vector3d(-18.16, 37.6, -12.32)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 2
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "tele_sound"
        position: Qt.vector3d(-17.68, 37.6, -12.32)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 2
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "tele_petal"
        position: Qt.vector3d(-0.08, 30.64, 4.96)
        message: "doors/aliendoor2.wav"
        soundLength: 3.2
        health: 10
        spawnflags: 24
    }

    Light {
        targetname: "start_lights"
        position: Qt.vector3d(0, -12.15, 0)
        style: 32
    }

    ChangeLevelTrigger {
        body: map.model_33
        targetname: "change_to_c5a1"
        nextMap: "c5a1"
        landmark: "c4a3toc5a1"
    }

    InfoLandmark {
        targetname: "c4a3toc5a1"
        position: Qt.vector3d(-17.91, 37.24, -12.32)
    }

    InfoTarget {
        targetname: "n_min"
        position: Qt.vector3d(0, -2.36, 0)
    }

    InfoTarget {
        targetname: "n_max"
        position: Qt.vector3d(0, 25.98, 0)
    }

    TeleportTrigger {
        body: map.model_34
        targetname: "n_teleport1"
        target: "arena_1_start"
        killtarget: "n_teleport1"
    }

    TeleportDestination {
        targetname: "arena_1_start"
        position: Qt.vector3d(29.76, -24.58, -17.21)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_35
        targetname: "intro_platform"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(2.64, -0.57, -6.76)
        maxs: Qt.vector3d(6.16, -0.56, -3.24)
    }

    AutoTrigger {
        target: "intro_platform"
        position: Qt.vector3d(5.08, -0.16, -6.24)
        delay: 10
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_36
        target: "intro_platform"
    }

    AmbientGeneric {
        targetname: "nih_wav_1"
        position: Qt.vector3d(3.88, -0.16, -7.2)
        message: "nihilanth/nil_freeman.wav"
        soundLength: 5.6
        health: 10
        spawnflags: 49
    }

    AutoTrigger {
        target: "nih_wav_1"
        position: Qt.vector3d(4.16, -0.16, -7.2)
        triggerstate: 2
        delay: 4
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_37
        nextMap: "c4a1f"
        landmark: "c4a3"
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "c4a3"
        position: Qt.vector3d(16.54, -6.16, -30.46)
    }

    TeleportTrigger {
        body: map.model_38
        target: "spawn_from_c4a1_dest"
        master: "spawn_from_c4a1_tele"
    }

    MultiSource {
        targetname: "spawn_from_c4a1_tele"
        position: Qt.vector3d(15.61, -6.18, -31.71)
    }

    AutoTrigger {
        target: "spawn_from_c4a1_tele"
        position: Qt.vector3d(15.93, -6.25, -31.51)
        delay: 1
        spawnflags: 1
    }

    TeleportDestination {
        targetname: "spawn_from_c4a1_dest"
        position: Qt.vector3d(3.76, -0.26, -4.36)
        eulerRotation: Qt.vector3d(0, 125, 0)
    }

    AutoTrigger {
        target: "start_tele_sound"
        position: Qt.vector3d(16.17, -6.25, -31.52)
        triggerstate: 2
        delay: 0.2
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "start_tele_sound"
        position: Qt.vector3d(17.16, -6.24, -31.01)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 5
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "start_tele_sound"
        position: Qt.vector3d(16.68, -6.24, -31.01)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 5
        spawnflags: 53
    }

    TeleportDestination {
        targetname: "exit_arena_1_dest"
        position: Qt.vector3d(11.2, -13.53, 5.08)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    AmbientGeneric {
        targetname: "tele_sound_arena_1"
        position: Qt.vector3d(11.13, -13.44, 5.53)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 2
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "tele_sound_arena_1"
        position: Qt.vector3d(11.61, -13.44, 5.53)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 2
        spawnflags: 53
    }

    TeleportTrigger {
        body: map.model_39
        targetname: "n_teleport2"
        target: "arena_2_start"
    }

    TeleportTrigger {
        body: map.model_40
        targetname: "n_teleport3"
        target: "arena_3_start"
    }

    TeleportTrigger {
        body: map.model_41
        targetname: "n_teleport4"
        target: "arena_4_start"
    }

    GravityTrigger {
        body: map.model_42
        gravity: 0.3
        delay: 1
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_43
        target: "exit_arena_2_ms"
    }

    TeleportTrigger {
        body: map.model_44
        target: "exit_arena_2_dest"
        master: "exit_arena_2_ms"
    }

    MultiSource {
        targetname: "exit_arena_2_ms"
        position: Qt.vector3d(16.28, -22.17, 19.64)
    }

    MultiManager {
        targetname: "exit_arena_2_ms"
        position: Qt.vector3d(16.1, -22.16, 19.64)
        targets: [{ name: "tele_sound_arena_2", delay: 0 }, { name: "nih_speak_exiting_arena2", delay: 1 }, { name: "tele_flash", delay: 0 }]
    }

    TeleportDestination {
        targetname: "exit_arena_2_dest"
        position: Qt.vector3d(-9.04, -13.53, 7)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    AmbientGeneric {
        targetname: "tele_sound_arena_2"
        position: Qt.vector3d(-9.11, -13.44, 7.45)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 2
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "tele_sound_arena_2"
        position: Qt.vector3d(-8.63, -13.44, 7.45)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 2
        spawnflags: 53
    }

    GravityTrigger {
        body: map.model_45
        gravity: 0.3
        delay: 1
        spawnflags: 256
    }

    OnceTrigger {
        body: map.model_46
        target: "exit_arena_3_ms"
    }

    TeleportTrigger {
        body: map.model_47
        target: "exit_arena_3_dest"
        master: "exit_arena_3_ms"
    }

    MultiSource {
        targetname: "exit_arena_3_ms"
        position: Qt.vector3d(-9.56, -18.42, 6.65)
    }

    MultiManager {
        targetname: "exit_arena_3_ms"
        position: Qt.vector3d(-9.33, -18.41, 6.41)
        targets: [{ name: "spawn_arena3_garg", delay: 2 }, { name: "kill_arena3_monsters", delay: 1 }, { name: "tele_sound_arena_3", delay: 0 }, { name: "nih_speak_exiting_arena3", delay: 1 }, { name: "tele_flash", delay: 0 }]
    }

    TeleportDestination {
        targetname: "exit_arena_3_dest"
        position: Qt.vector3d(-5.68, -13.53, -7.52)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    AmbientGeneric {
        targetname: "tele_sound_arena_3"
        position: Qt.vector3d(-5.75, -13.44, -7.07)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 2
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "tele_sound_arena_3"
        position: Qt.vector3d(-5.27, -13.44, -7.07)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 2
        spawnflags: 53
    }

    GravityTrigger {
        body: map.model_48
        gravity: 0.3
        delay: 1
        spawnflags: 256
    }

    RelayTrigger {
        targetname: "kill_arena3_monsters"
        position: Qt.vector3d(-9.31, -18.44, 6.02)
        killtarget: "arena3_monsters"
    }

    TeleportDestination {
        targetname: "garg_tele_dest"
        position: Qt.vector3d(-5.31, -32.98, 7.57)
        eulerRotation: Qt.vector3d(0, 85, 0)
        spawnflags: 8
    }

    AlienSlave {
        targetname: "arena3_monsters"
        position: Qt.vector3d(-18.4, -35.28, 14.24)
        eulerRotation: Qt.vector3d(0, -41, 0)
        spawnflags: 4
    }

    AlienSlave {
        targetname: "arena3_monsters"
        position: Qt.vector3d(-5.76, -35.28, -5.44)
        eulerRotation: Qt.vector3d(0, -117, 0)
        spawnflags: 4
    }

    AlienSlave {
        targetname: "arena3_monsters"
        position: Qt.vector3d(-8, -35.28, -11.04)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "nih_speak_entering_arena3"
        position: Qt.vector3d(-9.79, -19.3, 7.21)
        message: "nihilanth/nil_deceive.wav"
        soundLength: 7.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "nih_speak_entering_arena1"
        position: Qt.vector3d(29.55, -23.99, -17.39)
        message: "nihilanth/nil_alone.wav"
        soundLength: 7.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "nih_speak_entering_arena2"
        position: Qt.vector3d(16.77, -22.6, 19.94)
        message: "nihilanth/nil_thetruth.wav"
        soundLength: 7.1
        health: 10
        spawnflags: 49
    }

    Player {
        id: player
        position: Qt.vector3d(3.76, 0.32, -4.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-90, 0, 0)
    }

    AutoTrigger {
        target: "nihilanth"
        position: Qt.vector3d(4.38, -0.14, -7.94)
        triggerstate: 1
        delay: 15
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_49
        target: "nih_speak_entering_arena1"
        killtarget: "n_teleport1"
    }

    OnceTrigger {
        body: map.model_50
        target: "nih_speak_entering_arena2"
        killtarget: "n_teleport2"
    }

    OnceTrigger {
        body: map.model_51
        target: "nih_speak_entering_arena3"
        killtarget: "n_teleport3"
    }

    OnceTrigger {
        body: map.model_52
        target: "exit_arena_1_ms"
    }

    TeleportTrigger {
        body: map.model_53
        target: "exit_arena_1_dest"
        master: "exit_arena_1_ms"
    }

    MultiSource {
        targetname: "exit_arena_1_ms"
        position: Qt.vector3d(29.23, -23.14, -17.83)
    }

    MultiManager {
        targetname: "exit_arena_1_ms"
        position: Qt.vector3d(29.46, -23.13, -18.07)
        targets: [{ name: "tele_sound_arena_1", delay: 0 }, { name: "nih_speak_exiting_arena1", delay: 1 }, { name: "tele_flash", delay: 0 }]
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_56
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
        mins: Qt.vector3d(-19.08, -2.24, -3.52)
        maxs: Qt.vector3d(-17.24, -2.16, -1.92)
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(-18.44, -1.4, -2.8)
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
        position: Qt.vector3d(-17.64, -0.8, -2.96)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Light {
        targetname: "start_lights"
        position: Qt.vector3d(-18.04, -2.16, -2.72)
        style: 32
    }

    HurtTrigger {
        body: map.model_57
        dmg: -2
    }

    AmbientGeneric {
        position: Qt.vector3d(-18.12, -1.04, -2.8)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_1"
        position: Qt.vector3d(-17.8, -1.88, -2.32)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportDestination {
        targetname: "arena_4_start"
        position: Qt.vector3d(-9.06, -20.33, 5.96)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    AmbientGeneric {
        targetname: "nih_speak_entering_arena4"
        position: Qt.vector3d(-9.79, -19.3, 6.91)
        message: "nihilanth/nil_now_die.wav"
        soundLength: 7.8
        health: 10
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_60
        target: "nih_speak_entering_arena4"
        killtarget: "n_teleport3"
        master: "nih_speak4_ms"
    }

    MultiSource {
        targetname: "nih_speak4_ms"
        position: Qt.vector3d(-5.93, -13.44, -8.18)
    }

    RelayTrigger {
        targetname: "nih_speak_exiting_arena3"
        target: "nih_speak4_ms"
        position: Qt.vector3d(-5.65, -13.43, -8.19)
        triggerstate: 1
        delay: 1
    }

    MultipleTrigger {
        body: map.model_61
        target: "exit_arena_4_mm"
        wait: 2
        master: "nih_speak4_ms"
    }

    MultiManager {
        targetname: "exit_arena_4_mm"
        position: Qt.vector3d(-9.33, -19.09, 6.43)
        targets: [{ name: "tele_sound_arena_3", delay: 0 }, { name: "tele_flash", delay: 0 }]
    }

    MultiManager {
        targetname: "end_mm"
        position: Qt.vector3d(2.26, -13, -18.08)
        targets: [{ name: "end2_mm", delay: 3 }, { name: "end_xbeam_exp4", delay: 2 }, { name: "end_xbeam_exp2", delay: 2 }, { name: "end_xbeam_exp3", delay: 1 }, { name: "end_xbeam_exp1", delay: 1 }, { name: "end_xbeam_top", delay: 0 }, { name: "end_xbeam_bottom", delay: 0 }, { name: "xbeam_4_beam", delay: 2 }, { name: "xbeam_3_beam", delay: 1 }, { name: "xbeam_2_beam", delay: 2 }, { name: "xbeam_1_beam", delay: 1 }, { name: "first_nih_beam", delay: 0.2 }, { name: "start_lights", delay: 0 }, { name: "end_flash1", delay: 0 }]
    }

    Beam {
        targetname: "first_nih_beam"
        position: Qt.vector3d(2.85, -12.96, -18.11)
        source: "sprites/laserbeam.png"
        lightningStart: "first_nih_beam_start"
        lightningEnd: "first_nih_beam_end"
        life: 1.5
        strikeTime: 9999
        boltWidth: 255
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4060f4"
    }

    InfoTarget {
        targetname: "first_nih_beam_end"
        position: Qt.vector3d(0, -14, 0)
    }

    InfoTarget {
        targetname: "first_nih_beam_start"
        position: Qt.vector3d(0, 37.12, 0)
    }

    InfoTarget {
        targetname: "xbeam_1"
        position: Qt.vector3d(-14.26, 1.28, -14.26)
    }

    InfoTarget {
        targetname: "xbeam_2"
        position: Qt.vector3d(-14.26, 1.28, 14.26)
    }

    InfoTarget {
        targetname: "xbeam_3"
        position: Qt.vector3d(14.26, 1.28, 14.26)
    }

    InfoTarget {
        targetname: "xbeam_4"
        position: Qt.vector3d(14.26, 1.28, -14.26)
    }

    Beam {
        targetname: "xbeam_1_beam"
        position: Qt.vector3d(2.86, -12.96, -18.8)
        source: "sprites/laserbeam.png"
        lightningStart: "xbeam_1"
        lightningEnd: "nihilanth"
        life: 1.5
        strikeTime: 9999
        boltWidth: 255
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4060f4"
    }

    Beam {
        targetname: "xbeam_2_beam"
        position: Qt.vector3d(2.86, -12.96, -19.16)
        source: "sprites/laserbeam.png"
        lightningStart: "xbeam_2"
        lightningEnd: "nihilanth"
        life: 1.5
        strikeTime: 9999
        boltWidth: 255
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4060f4"
    }

    Beam {
        targetname: "xbeam_4_beam"
        position: Qt.vector3d(3.28, -12.96, -19.16)
        source: "sprites/laserbeam.png"
        lightningStart: "xbeam_4"
        lightningEnd: "nihilanth"
        life: 1.5
        strikeTime: 9999
        boltWidth: 255
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4060f4"
    }

    Beam {
        targetname: "xbeam_3_beam"
        position: Qt.vector3d(3.28, -12.96, -18.8)
        source: "sprites/laserbeam.png"
        lightningStart: "xbeam_3"
        lightningEnd: "nihilanth"
        life: 1.5
        strikeTime: 9999
        boltWidth: 255
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4060f4"
    }

    EnvSound {
        position: Qt.vector3d(3.98, -0.16, -4.67)
        radius: 1.28
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(10.98, -13.44, 4.86)
        radius: 1.28
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-8.66, -13.44, 7.02)
        radius: 1.28
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-5.54, -13.44, -7.43)
        radius: 1.28
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(29.76, -25.02, -17.2)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(17, -23.77, 20.13)
        radius: 1.28
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-9.06, -21.36, 5.98)
        radius: 1.28
        roomtype: 25
    }

    Sprite {
        targetname: "end_xbeam_bottom"
        position: Qt.vector3d(0, -13.49, -0.01)
        source: "sprites/xflare3.png"
        frameCount: 20
        spriteScale: 12
        framerate: 10
        renderamt: 0
        rendercolor: "#4060f4"
        spawnflags: 2
    }

    TeleportTrigger {
        body: map.model_62
        targetname: "n_ending"
        target: "tele_petal_teleport"
    }

    MultiManager {
        targetname: "end2_mm"
        position: Qt.vector3d(4, -12.96, -18)
        targets: [{ name: "end_rumble_sound1", delay: 7 }, { name: "end_tele_flashes_mm", delay: 3 }, { name: "end_greenbeams2", delay: 3 }, { name: "end_greenbeams#1", delay: 3 }, { name: "n_end_relay", delay: 8 }, { name: "end_big_sprite_flash1", delay: 3 }, { name: "end_funnel", delay: 7 }, { name: "end_shake#1", delay: 3 }, { name: "end_greenbeams", delay: 0 }, { name: "end_shake", delay: 0 }]
    }

    Shake {
        targetname: "end_shake"
        position: Qt.vector3d(4, -12.96, -17.36)
        amplitude: 8
        frequency: 40
        duration: 25
        radius: 5
        spawnflags: 1
    }

    Beam {
        targetname: "end_greenbeams2"
        position: Qt.vector3d(0, 25.98, 0)
        source: "sprites/laserbeam.png"
        lightningStart: "end_greenbeams"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 255
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 50
        rendercolor: "#189628"
        spawnflags: 2
    }

    Funnel {
        targetname: "end_funnel"
        position: Qt.vector3d(0, 25.92, 0)
        spawnflags: 1
    }

    Sprite {
        targetname: "end_big_sprite_flash1"
        position: Qt.vector3d(0, 25.72, 0)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 25
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_big_sprite_flash1"
        position: Qt.vector3d(0, 25.72, 0)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 25
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "n_leaving1"
        target: "tele_flash"
        position: Qt.vector3d(-15.6, 38.52, 10.56)
        triggerstate: 1
        killtarget: "n_leaving1"
    }

    RelayTrigger {
        targetname: "n_leaving2"
        target: "tele_flash"
        position: Qt.vector3d(-15.28, 38.52, 10.56)
        triggerstate: 1
        killtarget: "n_leaving2"
    }

    RelayTrigger {
        targetname: "n_leaving3"
        target: "tele_flash"
        position: Qt.vector3d(-14.96, 38.52, 10.56)
        triggerstate: 1
        killtarget: "n_leaving3"
    }

    RelayTrigger {
        targetname: "n_leaving4"
        target: "tele_flash"
        position: Qt.vector3d(-14.64, 38.52, 10.56)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "n_end_relay"
        target: "nihilanth"
        position: Qt.vector3d(4.07, -12.95, -18.49)
    }

    RelayTrigger {
        targetname: "n_dead"
        target: "end_mm"
        position: Qt.vector3d(2.27, -12.99, -17.67)
        delay: 10
    }

    Sprite {
        targetname: "end_xbeam_exp1"
        position: Qt.vector3d(-14.17, 1.28, -14.17)
        source: "sprites/xflare3.png"
        frameCount: 20
        spriteScale: 12
        framerate: 10
        renderamt: 0
        rendercolor: "#4060f4"
        spawnflags: 2
    }

    Sprite {
        targetname: "end_xbeam_exp2"
        position: Qt.vector3d(-14.13, 1.28, 14.15)
        source: "sprites/xflare3.png"
        frameCount: 20
        spriteScale: 12
        framerate: 10
        renderamt: 0
        rendercolor: "#4060f4"
        spawnflags: 2
    }

    Sprite {
        targetname: "end_xbeam_exp3"
        position: Qt.vector3d(14.09, 1.28, 14.11)
        source: "sprites/xflare3.png"
        frameCount: 20
        spriteScale: 12
        framerate: 10
        renderamt: 0
        rendercolor: "#4060f4"
        spawnflags: 2
    }

    Sprite {
        targetname: "end_xbeam_exp4"
        position: Qt.vector3d(14.11, 1.28, -14.11)
        source: "sprites/xflare3.png"
        frameCount: 20
        spriteScale: 12
        framerate: 10
        renderamt: 0
        rendercolor: "#4060f4"
        spawnflags: 2
    }

    Sprite {
        targetname: "end_xbeam_top"
        position: Qt.vector3d(0, 36.73, 0.02)
        source: "sprites/xflare3.png"
        frameCount: 20
        spriteScale: 12
        framerate: 10
        renderamt: 0
        rendercolor: "#4060f4"
        spawnflags: 2
    }

    Beam {
        targetname: "end_greenbeams"
        position: Qt.vector3d(0, 26.16, 0)
        source: "sprites/laserbeam.png"
        lightningStart: "end_greenbeams"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 150
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 50
        rendercolor: "#189628"
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_2"
        position: Qt.vector3d(3.28, 25.16, 6.88)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_2"
        position: Qt.vector3d(3.28, 25.16, 6.88)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_3"
        position: Qt.vector3d(0.08, 25.16, 7.06)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_3"
        position: Qt.vector3d(0.08, 25.16, 7.06)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_5"
        position: Qt.vector3d(-7.76, 25.16, -0.1)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_5"
        position: Qt.vector3d(-7.76, 25.16, -0.1)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_7"
        position: Qt.vector3d(0.07, 25.16, -12.07)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_7"
        position: Qt.vector3d(0.07, 25.16, -12.07)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "end_tele_flashes_mm"
        position: Qt.vector3d(4.44, -12.95, -18.01)
        targets: [{ name: "end_tele_flashes_9", delay: 5 }, { name: "end_tele_flashes_8", delay: 3.6 }, { name: "end_tele_flashes_7", delay: 4.7 }, { name: "end_tele_flashes_6", delay: 4 }, { name: "end_tele_flashes_5", delay: 3.5 }, { name: "end_tele_flashes_4", delay: 2.3 }, { name: "end_tele_flashes_3", delay: 1.5 }, { name: "end_tele_flashes_2", delay: 1 }, { name: "end_tele_flashes_1", delay: 0 }]
    }

    Sprite {
        targetname: "end_tele_flashes_9"
        position: Qt.vector3d(6.42, 22.47, -1.68)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_9"
        position: Qt.vector3d(6.42, 22.47, -1.68)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_6"
        position: Qt.vector3d(4.86, 28.58, 4.66)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_6"
        position: Qt.vector3d(4.86, 28.58, 4.66)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_4"
        position: Qt.vector3d(-5.46, 22.24, 1.8)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_4"
        position: Qt.vector3d(-5.46, 22.24, 1.8)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_5"
        position: Qt.vector3d(1.46, 29.94, -8)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "end_tele_flashes_5"
        position: Qt.vector3d(1.46, 29.94, -8)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    Light {
        targetname: "water_plant_light_1"
        position: Qt.vector3d(-9.52, -39.44, 13.6)
        style: 37
    }

    XenPlantLight {
        target: "water_plant_light_1"
        position: Qt.vector3d(-9.52, -39.84, 13.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    Light {
        targetname: "water_plant_light_2"
        position: Qt.vector3d(-4.8, -39.44, 3.04)
        style: 38
    }

    XenPlantLight {
        target: "water_plant_light_2"
        position: Qt.vector3d(-4.8, -39.84, 3.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    Light {
        targetname: "water_plant_light_3"
        position: Qt.vector3d(-16.64, -39.44, 0.32)
        style: 39
    }

    XenPlantLight {
        target: "water_plant_light_3"
        position: Qt.vector3d(-16.64, -39.84, 0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    Light {
        targetname: "water_plant_light_4"
        position: Qt.vector3d(-13.12, -39.44, -12.16)
        style: 40
    }

    XenPlantLight {
        target: "water_plant_light_4"
        position: Qt.vector3d(-13.12, -39.84, -12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    WeaponBox {
        position: Qt.vector3d(-8.48, -39.84, 13.28)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 10, ammo9mm: 10 })
    }

    Light {
        targetname: "water_plant_light_5"
        position: Qt.vector3d(3.04, -39.44, -11.52)
        style: 41
    }

    XenPlantLight {
        target: "water_plant_light_5"
        position: Qt.vector3d(3.04, -39.84, -11.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a24877"
        glowAmount: 200
    }

    Healthkit {
        position: Qt.vector3d(-10.88, -37.92, 1.92)
    }

    SatchelItem {
        position: Qt.vector3d(-10.72, -37.92, 1.44)
    }

    SatchelItem {
        position: Qt.vector3d(-10.56, -37.92, 0.8)
    }

    WeaponBox {
        position: Qt.vector3d(5.6, -39.84, -0.8)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 10, ammo9mm: 10 })
    }

    WeaponBox {
        position: Qt.vector3d(2.4, -39.84, -10.56)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 10, ammo9mm: 10 })
    }

    WeaponBox {
        position: Qt.vector3d(-11.04, -39.84, -13.92)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 10, ammo9mm: 10 })
    }

    WeaponBox {
        position: Qt.vector3d(-7.2, -39.84, 4.32)
        contents: ({ egonAmmo: 30, ammoRockets: 15, ammoBolts: 8, ammoBuckshot: 24, mp5Grenades: 5, ammo357: 15, ammo9mm: 10 })
    }

    WeaponBox {
        position: Qt.vector3d(-19.84, -39.84, 11.36)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 10, ammo9mm: 10 })
    }

    WeaponBox {
        position: Qt.vector3d(-9.28, -35.2, 12.8)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 10, ammo9mm: 10 })
    }

    MusicTrigger {
        body: map.model_63
        targetname: "start_tele_sound"
        health: 24
    }

    WeaponBox {
        position: Qt.vector3d(29.31, -34.27, -15.81)
        contents: ({ egonAmmo: 25, ammoRockets: 2, ammoBolts: 15, ammoBuckshot: 5, mp5Grenades: 2 })
    }

    WeaponBox {
        position: Qt.vector3d(28.96, -28.67, -18.56)
        contents: ({ handGrenadeAmmo: 5, mp5Grenades: 2 })
    }

    Sprite {
        targetname: "arena3_tele_start"
        position: Qt.vector3d(-9.01, -17.72, 7.22)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-9.04, -19.6, 7.23)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-9.04, -19.2, 7.23)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Sprite {
        targetname: "arena3_tele_end"
        position: Qt.vector3d(-9.05, -15.39, 7.23)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 200
        rendercolor: "#59ee68"
        renderfx: 14
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.73, -17.6, 7.99)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    Beam {
        position: Qt.vector3d(-8.89, -17.12, 6.19)
        source: "sprites/laserbeam.png"
        lightningStart: "arena3_tele_start"
        lightningEnd: "arena3_tele_end"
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
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-8.57, -17.12, 6.19)
        source: "sprites/laserbeam.png"
        lightningStart: "arena3_tele_start"
        lightningEnd: "arena3_tele_end"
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
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.57, -17.6, 7.99)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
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

    AlienController {
        position: Qt.vector3d(13.28, -37.44, 20)
        eulerRotation: Qt.vector3d(0, -88, 0)
    }

    AlienController {
        position: Qt.vector3d(15.04, -37.44, 15.2)
        eulerRotation: Qt.vector3d(0, -145, 0)
    }

    AlienController {
        position: Qt.vector3d(22.72, -37.44, 20.48)
        eulerRotation: Qt.vector3d(0, 94, 0)
    }

    AlienController {
        position: Qt.vector3d(19.2, -37.44, 24.64)
        eulerRotation: Qt.vector3d(0, 48, 0)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.64, -37.44, 22.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.88, -37.44, 20.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.88, -37.44, 24.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.24, -37.44, 24.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.32, -37.44, 15.04)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.56, -37.44, 15.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.72, -37.44, 22.08)
    }

    Healthkit {
        position: Qt.vector3d(12.38, -38.56, 14.08)
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    WeaponBox {
        position: Qt.vector3d(12.73, -38.72, 14.63)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 12, ammo9mm: 10 })
    }

    Light {
        targetname: "arena2_plant_light_1"
        position: Qt.vector3d(11.52, -38.64, 13.76)
        style: 42
    }

    XenPlantLight {
        target: "arena2_plant_light_1"
        position: Qt.vector3d(11.52, -39.04, 13.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#019ffe"
        glowAmount: 200
    }

    Light {
        targetname: "arena2_plant_light_1"
        position: Qt.vector3d(12.48, -38.64, 14.4)
        style: 42
    }

    InfoNodeAir {
        position: Qt.vector3d(29.84, -34.08, -16.39)
    }

    InfoNodeAir {
        position: Qt.vector3d(28.32, -34.08, -18.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(28.17, -33.37, -16.19)
    }

    InfoNodeAir {
        position: Qt.vector3d(29.76, -28, -17.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(29.44, -26.88, -19.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(30.08, -26.88, -15.2)
    }

    Wall {
        body: map.model_68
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

    Sprite {
        targetname: "crystal1_draw_beam"
        position: Qt.vector3d(-16.36, 3.75, 0)
        source: "sprites/flare1.png"
        spriteScale: 1
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#ff8000"
    }

    InfoNodeAir {
        position: Qt.vector3d(28.08, -30.36, -16.19)
    }

    InfoNodeAir {
        position: Qt.vector3d(31.44, -30.24, -16.19)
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

    HevDead {
        position: Qt.vector3d(28.6, -34.28, -16.94)
        eulerRotation: Qt.vector3d(0, -176, 0)
        pose: 2
    }

    Healthkit {
        position: Qt.vector3d(28.51, -34.28, -16.51)
    }

    Battery {
        position: Qt.vector3d(28.93, -34.27, -16.28)
    }

    Battery {
        position: Qt.vector3d(28.59, -34.27, -16.12)
        eulerRotation: Qt.vector3d(0, -41, 0)
    }

    Healthkit {
        position: Qt.vector3d(30.03, -31.23, -15.33)
    }

    Battery {
        position: Qt.vector3d(29.97, -31.23, -15.7)
    }

    Healthkit {
        position: Qt.vector3d(29.63, -31.24, -15.35)
    }

    HevDead {
        position: Qt.vector3d(29.24, -31.24, -15.55)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Healthkit {
        position: Qt.vector3d(29.43, -28.66, -18.75)
    }

    Healthkit {
        position: Qt.vector3d(29.83, -28.65, -18.73)
    }

    PushTrigger {
        brush: map.model_74
        movedir: Qt.vector3d(0, 1, 0)
        speed: 65
        mins: Qt.vector3d(-0.9, -13.68, -12.54)
        maxs: Qt.vector3d(1.02, -12.04, -10.62)
    }

    MultipleTrigger {
        body: map.model_75
        target: "podx_push_mm1"
        wait: 2
    }

    AmbientGeneric {
        targetname: "podx_sound_1"
        position: Qt.vector3d(0.06, -13.08, -11.58)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_76
        targetname: "podx_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.9, -13.68, -12.54)
        maxs: Qt.vector3d(1.02, -13.35, -10.62)
    }

    MultiManager {
        targetname: "podx_push_mm1"
        position: Qt.vector3d(-1.29, -13.44, -12.74)
        targets: [{ name: "podx_sound_1", delay: 0 }, { name: "podx_pop_1", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_77
        target: "spawn_controller_1"
    }

    MonsterMaker {
        targetname: "spawn_controller_1"
        position: Qt.vector3d(30.72, -23.2, -16.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "spawn_controller_1b"
        position: Qt.vector3d(28.48, -23.2, -17.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    RelayTrigger {
        targetname: "spawn_controller_1"
        target: "spawn_controller_1b"
        position: Qt.vector3d(30.72, -23.2, -17.28)
        triggerstate: 1
        delay: 2
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_78
        target: "spawn_controller_2"
        master: "spawn_controller_ms"
    }

    MonsterMaker {
        targetname: "spawn_controller_2"
        position: Qt.vector3d(29.6, -23.2, -16.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    OnceTrigger {
        body: map.model_79
        target: "spawn_controller_3"
        master: "spawn_controller_ms"
    }

    InfoNodeAir {
        position: Qt.vector3d(30.08, -23.68, -14.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(29.76, -24.64, -16.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(30.08, -23.68, -19.36)
    }

    OnceTrigger {
        body: map.model_80
        target: "spawn_controller_ms"
    }

    MultiSource {
        targetname: "spawn_controller_ms"
        position: Qt.vector3d(30.72, -36.48, -16.64)
    }

    MonsterMaker {
        targetname: "spawn_controller_3"
        position: Qt.vector3d(30.4, -23.2, -18.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Gargantua {
        position: Qt.vector3d(-21.28, -31.44, -32.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "kill_n_teleport_4"
        spawnflags: 4
    }

    TeleportTrigger {
        body: map.model_82
        target: "garg_tele_dest"
        master: "spawn_arena3_garg"
        spawnflags: 1
    }

    MultiSource {
        targetname: "spawn_arena3_garg"
        position: Qt.vector3d(-21.8, -30.4, -33.28)
    }

    Breakable {
        body: map.model_83
        targetname: "spawn_arena3_garg"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(-22.08, -31.49, -33.6)
        maxs: Qt.vector3d(-20.48, -31.48, -32)
    }

    RelayTrigger {
        targetname: "kill_n_teleport_4"
        position: Qt.vector3d(-21.14, -30.79, -32.21)
        killtarget: "n_leaving4"
    }

    RelayTrigger {
        targetname: "kill_n_teleport_4"
        position: Qt.vector3d(-20.96, -30.79, -32.21)
        killtarget: "n_teleport4"
    }

    Water {
        body: map.model_84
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
        mins: Qt.vector3d(7.82, 22.6, -17.14)
        maxs: Qt.vector3d(9.66, 22.68, -15.54)
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(8.46, 23.44, -16.42)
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
        position: Qt.vector3d(9.26, 24.04, -16.58)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Light {
        targetname: "start_lights"
        position: Qt.vector3d(8.86, 22.68, -16.34)
        style: 32
    }

    HurtTrigger {
        body: map.model_85
        dmg: -2
    }

    AmbientGeneric {
        position: Qt.vector3d(8.78, 23.8, -16.42)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_1"
        position: Qt.vector3d(9.1, 22.96, -15.94)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    WeaponBox {
        position: Qt.vector3d(10.58, 23.12, -15.68)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 10, ammo9mm: 10 })
    }

    InfoTarget {
        targetname: "n_recharger3"
        position: Qt.vector3d(16.26, 25.27, 0)
    }

    Beam {
        targetname: "crystal3_draw_beam"
        position: Qt.vector3d(16.34, 22, -0.81)
        source: "sprites/xbeam3.png"
        lightningStart: "crystal3_magic_beam_0"
        lightningEnd: "nihilanth"
        life: 0
        strikeTime: 1
        boltWidth: 160
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#cc6600"
        spawnflags: 258
    }

    Beam {
        targetname: "crystal3_draw_beam"
        position: Qt.vector3d(16.34, 22, -1.13)
        source: "sprites/xbeam3.png"
        lightningStart: "crystal3_magic_beam_0"
        lightningEnd: "nihilanth"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 160
        radius: 2.56
        rendercolor: "#ffa851"
        spawnflags: 258
    }

    MultiManager {
        targetname: "n_draw3"
        position: Qt.vector3d(16.27, 25.39, 1.29)
        targets: [{ name: "crystal3_draw_beam", delay: 0 }]
    }

    RechargeCrystal {
        id: crystal3
        body: map.model_87
        targetname: "crystal3"
        target: "crystal3_magic_beam_ent1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        mins: Qt.vector3d(16.34, 24.04, -0.8)
        maxs: Qt.vector3d(19.74, 26.5, 0.8)
    }

    Beam {
        targetname: "crystal3_magic_beam_0"
        position: Qt.vector3d(16.34, 25.27, 0)
        source: "sprites/laserbeam.png"
        lightningStart: "crystal3_magic_beam_0"
        lightningEnd: "crystal3_magic_beam_1"
        life: crystal3.strikePause
        strikeTime: 0
        boltWidth: 45
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#ff5a10"
        spawnflags: 3
    }

    Light {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(19.08, 27.41, 0)
        style: 43
    }

    Light {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(19.08, 23.03, 0)
        style: 43
    }

    Sprite {
        targetname: "crystal3_magic_beam_1"
        position: Qt.vector3d(19.74, 25.27, -0.88)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal3_magic_beam_1"
        position: Qt.vector3d(19.74, 25.27, 0.86)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal3_magic_beam_1"
        position: Qt.vector3d(19.74, 26.58, 0)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal3_magic_beam_1"
        position: Qt.vector3d(19.74, 24, 0)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crystal3_magic_beam_ent1"
        target: "crystal3_magic_beam_0"
        position: Qt.vector3d(16.84, 25.27, 2.05)
        killtarget: "n_recharger3"
    }

    RelayTrigger {
        targetname: "crystal3_magic_beam_ent1"
        target: "crystal3_magic_beam_1"
        position: Qt.vector3d(16.82, 25.27, 1.59)
        killtarget: "crystal3"
    }

    Sprite {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(19.29, 25.27, -0.01)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff8000"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(18.04, 25.27, 0)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffbc79"
        renderfx: 14
        spawnflags: 2
    }

    Shooter {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(19.38, 25.21, -0.46)
        movedir: Qt.vector3d(0.682, 0, -0.7314)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(18.85, 25.21, -0.02)
        movedir: Qt.vector3d(-0.0349, 0, -0.9994)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(19.39, 25.21, 0.46)
        movedir: Qt.vector3d(-0.9986, 0, -0.0523)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    AmbientGeneric {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(18.53, 25.21, 0.02)
        message: "debris/bustglass2.wav"
        soundLength: 1
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(18.27, 25.21, 0.02)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 57
    }

    Shake {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(17.2, 25.21, 0)
        amplitude: 8
        frequency: 50
        duration: 3
        radius: 5
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal3_draw_beam"
        position: Qt.vector3d(16.34, 25.27, 0)
        source: "sprites/flare1.png"
        spriteScale: 1
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#ff8000"
    }

    AmbientGeneric {
        targetname: "crystal3_draw_beam_sound"
        position: Qt.vector3d(16.04, 24.83, 0.01)
        message: "ambience/alien_humongo.wav"
        soundLength: 5.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "crystal3_magic_beam_ent1"
        position: Qt.vector3d(17.8, 25.21, 0.02)
        message: "ambience/xtal_down1.wav"
        soundLength: 5.2
        health: 10
        spawnflags: 57
    }

    InfoTarget {
        targetname: "n_recharger2"
        position: Qt.vector3d(0, 18.32, 16.16)
    }

    Beam {
        targetname: "crystal2_draw_beam"
        position: Qt.vector3d(0.81, 15.05, 16.24)
        source: "sprites/xbeam3.png"
        lightningStart: "crystal2_magic_beam_0"
        lightningEnd: "nihilanth"
        life: 0
        strikeTime: 1
        boltWidth: 160
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#cc6600"
        spawnflags: 258
    }

    Beam {
        targetname: "crystal2_draw_beam"
        position: Qt.vector3d(1.13, 15.05, 16.24)
        source: "sprites/xbeam3.png"
        lightningStart: "crystal2_magic_beam_0"
        lightningEnd: "nihilanth"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 160
        radius: 2.56
        rendercolor: "#ffa851"
        spawnflags: 258
    }

    MultiManager {
        targetname: "n_draw2"
        position: Qt.vector3d(-1.29, 18.44, 16.17)
        targets: [{ name: "crystal2_draw_beam", delay: 0 }]
    }

    RechargeCrystal {
        id: crystal2
        body: map.model_88
        targetname: "crystal2"
        target: "crystal2_magic_beam_ent1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        mins: Qt.vector3d(-0.8, 17.09, 16.24)
        maxs: Qt.vector3d(0.8, 19.55, 19.64)
    }

    Beam {
        targetname: "crystal2_magic_beam_0"
        position: Qt.vector3d(0, 18.32, 16.24)
        source: "sprites/laserbeam.png"
        lightningStart: "crystal2_magic_beam_0"
        lightningEnd: "crystal2_magic_beam_1"
        life: crystal2.strikePause
        strikeTime: 0
        boltWidth: 45
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#ff5a10"
        spawnflags: 3
    }

    Light {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(0, 20.46, 18.98)
        style: 44
    }

    Light {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(0, 16.08, 18.98)
        style: 44
    }

    Sprite {
        targetname: "crystal2_magic_beam_1"
        position: Qt.vector3d(0.88, 18.32, 19.64)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal2_magic_beam_1"
        position: Qt.vector3d(-0.86, 18.32, 19.64)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal2_magic_beam_1"
        position: Qt.vector3d(0, 19.63, 19.64)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal2_magic_beam_1"
        position: Qt.vector3d(0, 17.05, 19.64)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crystal2_magic_beam_ent1"
        target: "crystal2_magic_beam_1"
        position: Qt.vector3d(-2.05, 18.32, 16.74)
        killtarget: "n_recharger2"
    }

    RelayTrigger {
        targetname: "crystal2_magic_beam_ent1"
        target: "crystal2_magic_beam_0"
        position: Qt.vector3d(-1.59, 18.32, 16.72)
        killtarget: "crystal2"
    }

    Sprite {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(0.01, 18.32, 19.19)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff8000"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(0, 18.32, 17.94)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffbc79"
        renderfx: 14
        spawnflags: 2
    }

    Shooter {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(0.46, 18.26, 19.28)
        movedir: Qt.vector3d(0.682, 0, -0.7314)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(0.02, 18.26, 18.75)
        movedir: Qt.vector3d(-0.0349, 0, -0.9994)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(-0.46, 18.26, 19.29)
        movedir: Qt.vector3d(-0.9986, 0, -0.0523)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    AmbientGeneric {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(-0.02, 18.26, 18.43)
        message: "debris/bustglass2.wav"
        soundLength: 1
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(-0.02, 18.26, 18.17)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 57
    }

    Shake {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(0, 18.26, 17.1)
        amplitude: 8
        frequency: 50
        duration: 3
        radius: 5
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal2_draw_beam"
        position: Qt.vector3d(0, 18.32, 16.24)
        source: "sprites/flare1.png"
        spriteScale: 1
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#ff8000"
    }

    AmbientGeneric {
        targetname: "crystal2_draw_beam_sound"
        position: Qt.vector3d(-0.01, 17.88, 15.94)
        message: "ambience/alien_humongo.wav"
        soundLength: 5.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "crystal2_magic_beam_ent1"
        position: Qt.vector3d(-0.02, 18.26, 17.7)
        message: "ambience/xtal_down1.wav"
        soundLength: 5.2
        health: 10
        spawnflags: 57
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "n_recharger1"
        position: Qt.vector3d(-16.28, 3.75, 0)
    }

    Beam {
        targetname: "crystal1_draw_beam"
        position: Qt.vector3d(-16.36, 0.48, 0.81)
        source: "sprites/xbeam3.png"
        lightningStart: "crystal1_magic_beam_0"
        lightningEnd: "nihilanth"
        life: 0
        strikeTime: 1
        boltWidth: 160
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#cc6600"
        spawnflags: 258
    }

    Beam {
        targetname: "crystal1_draw_beam"
        position: Qt.vector3d(-16.36, 0.48, 1.13)
        source: "sprites/xbeam3.png"
        lightningStart: "crystal1_magic_beam_0"
        lightningEnd: "nihilanth"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 160
        radius: 2.56
        rendercolor: "#ffa851"
        spawnflags: 258
    }

    MultiManager {
        targetname: "n_draw1"
        position: Qt.vector3d(-16.29, 3.87, -1.29)
        targets: [{ name: "crystal1_draw_beam", delay: 0 }]
    }

    RechargeCrystal {
        id: crystal1
        body: map.model_90
        targetname: "crystal1"
        target: "crystal1_magic_beam_ent1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        mins: Qt.vector3d(-19.76, 2.52, -0.8)
        maxs: Qt.vector3d(-16.36, 4.98, 0.8)
    }

    Beam {
        targetname: "crystal1_magic_beam_0"
        position: Qt.vector3d(-16.36, 3.75, 0)
        source: "sprites/laserbeam.png"
        lightningStart: "crystal1_magic_beam_0"
        lightningEnd: "crystal1_magic_beam_1"
        life: crystal1.strikePause
        strikeTime: 0
        boltWidth: 45
        noiseAmplitude: 40
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#ff5a10"
        spawnflags: 1
    }

    Light {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-19.1, 5.89, 0)
        style: 45
    }

    Light {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-19.1, 1.51, 0)
        style: 45
    }

    Sprite {
        targetname: "crystal1_magic_beam_1"
        position: Qt.vector3d(-19.76, 3.75, 0.88)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal1_magic_beam_1"
        position: Qt.vector3d(-19.76, 3.75, -0.86)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal1_magic_beam_1"
        position: Qt.vector3d(-19.76, 5.06, 0)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal1_magic_beam_1"
        position: Qt.vector3d(-19.76, 2.48, 0)
        source: "sprites/flare1.png"
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#ff8000"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crystal1_magic_beam_ent1"
        target: "crystal1_magic_beam_1"
        position: Qt.vector3d(-16.86, 3.75, -2.05)
        killtarget: "n_recharger1"
    }

    RelayTrigger {
        targetname: "crystal1_magic_beam_ent1"
        target: "crystal1_magic_beam_0"
        position: Qt.vector3d(-16.84, 3.75, -1.59)
        killtarget: "crystal1"
        spawnflags: 1
    }

    Sprite {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-19.31, 3.75, 0.01)
        source: "sprites/fexplo1.png"
        frameCount: 19
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff8000"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-18.06, 3.75, 0)
        source: "sprites/xflare1.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ffbc79"
        renderfx: 14
        spawnflags: 2
    }

    Shooter {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-19.4, 3.69, 0.46)
        movedir: Qt.vector3d(0.6018, 0, 0.7986)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-18.87, 3.69, 0.02)
        movedir: Qt.vector3d(0.9994, 0, -0.0349)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    Shooter {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-19.41, 3.69, -0.46)
        movedir: Qt.vector3d(-0.0698, 0, -0.9976)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.5
        life: 1
        shot: Drip {
            source: "sprites/hotglow.png"
            rendermode: 5
            renderamt: 150
        }
    }

    AmbientGeneric {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-18.55, 3.69, -0.02)
        message: "debris/bustglass2.wav"
        soundLength: 1
        health: 10
        spawnflags: 57
    }

    AmbientGeneric {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-18.29, 3.69, -0.02)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 57
    }

    Shake {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-17.22, 3.69, 0)
        amplitude: 8
        frequency: 50
        duration: 3
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "crystal1_draw_beam_sound"
        position: Qt.vector3d(-16.06, 3.31, -0.01)
        message: "ambience/alien_humongo.wav"
        soundLength: 5.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "crystal1_magic_beam_ent1"
        position: Qt.vector3d(-17.82, 3.69, -0.02)
        message: "ambience/xtal_down1.wav"
        soundLength: 5.2
        health: 10
        spawnflags: 57
    }

    InfoNodeAir {
        position: Qt.vector3d(8.06, -5.16, -7.06)
    }

    InfoNodeAir {
        position: Qt.vector3d(11.44, -5.16, -0.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(8.08, -5.16, 7.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(3.76, -5.16, 2.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(-2.96, -5.16, -4.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(3, -5.16, -5.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.08, -5.16, 13.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(-8.24, -5.16, 7.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(-3.6, -5.16, 3.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(-13.52, -5.16, -0.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(-8.24, -5.16, -7.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.08, -5.16, -14.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.8, -9.28, 12.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(-6.48, -9.28, 11.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(-12.24, -9.28, 4.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(-12.24, -9.28, -4.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(-5.04, -9.28, -12.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(5.52, -9.28, -12.25)
    }

    InfoNodeAir {
        position: Qt.vector3d(11.28, -9.28, -4.41)
    }

    InfoNodeAir {
        position: Qt.vector3d(10.8, -9.28, 4.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(5.52, -9.28, -0.56)
    }

    InfoNodeAir {
        position: Qt.vector3d(-4.56, -9.28, -0.56)
    }

    InfoNodeAir {
        position: Qt.vector3d(0.72, -9.28, 4.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(0.72, -9.28, -5.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.48, 0.52, 13.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(-13.44, 0.04, -0.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(8.12, 25.44, -10)
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    WeaponBox {
        position: Qt.vector3d(-19.04, -1.6, 1.44)
        contents: ({ egonAmmo: 25, ammoRockets: 5, ammoBolts: 15, ammoBuckshot: 45, mp5Grenades: 2, ammo357: 25, ammo9mm: 10 })
    }

    MonsterClip {
        body: map.model_93
    }

    MonsterClip {
        body: map.model_94
    }

    MonsterClip {
        body: map.model_95
    }

    Trigger {
        body: map.model_96
    }

    WeaponBox {
        position: Qt.vector3d(12.84, -38.72, 13.88)
        contents: ({ egonAmmo: 25, ammoRockets: 8, ammoBolts: 5, ammoBuckshot: 15, mp5Grenades: 2, ammo357: 12, ammo9mm: 25 })
    }

    MultiManager {
        targetname: "end_tele_flashes_mm"
        position: Qt.vector3d(4.48, -12.95, -18.4)
        targets: [{ name: "end_sound1#3", delay: 3 }, { name: "end_sound1#2", delay: 2 }, { name: "end_sound1#1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_1"
        position: Qt.vector3d(3.84, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    RelayTrigger {
        targetname: "n_dead"
        target: "end_rumble_sound1"
        position: Qt.vector3d(2.24, -12.99, -16.8)
        triggerstate: 1
    }

    AmbientGeneric {
        targetname: "end_rumble_sound1"
        position: Qt.vector3d(2.56, -12.96, -16.8)
        message: "ambience/alien_minddrill.wav"
        looped: true
        health: 10
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "xbeam_1_beam"
        position: Qt.vector3d(3.2, -12.96, -15.68)
        message: "debris/beamstart9.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "xbeam_2_beam"
        position: Qt.vector3d(3.68, -12.96, -15.68)
        message: "debris/beamstart9.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "xbeam_3_beam"
        position: Qt.vector3d(4, -12.96, -15.68)
        message: "debris/beamstart9.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "xbeam_4_beam"
        position: Qt.vector3d(4.16, -12.96, -15.68)
        message: "debris/beamstart9.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_xbeam_top"
        position: Qt.vector3d(4.48, -12.96, -15.68)
        message: "debris/beamstart9.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_2"
        position: Qt.vector3d(4.16, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_3"
        position: Qt.vector3d(4.48, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_4"
        position: Qt.vector3d(4.8, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_5"
        position: Qt.vector3d(5.12, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_6"
        position: Qt.vector3d(5.28, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_7"
        position: Qt.vector3d(5.44, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_8"
        position: Qt.vector3d(5.6, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_tele_flashes_9"
        position: Qt.vector3d(5.76, -13.04, -16.64)
        message: "x/nih_die2.wav"
        soundLength: 3.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "end_rumble_sound1"
        position: Qt.vector3d(2.56, -12.96, -16.64)
        message: "ambience/rocketrumble1.wav"
        looped: true
        health: 10
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "tele_suckout"
        position: Qt.vector3d(-17.76, 37.28, -11.84)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 49
    }

    TransitionTrigger {
        body: map.model_97
        targetname: "c4a3toc5a1"
    }

    WeaponBox {
        position: Qt.vector3d(-0.32, -28.16, 0.16)
        contents: ({ egonAmmo: 30, ammoRockets: 15, ammoBolts: 8, ammoBuckshot: 24, mp5Grenades: 5, ammo357: 15, ammo9mm: 10 })
    }

    PushTrigger {
        brush: map.model_98
        movedir: Qt.vector3d(0, 1, 0)
        speed: 20
        mins: Qt.vector3d(-8.39, -35.32, -0.96)
        maxs: Qt.vector3d(-6.47, -33.68, 0.96)
    }

    MultipleTrigger {
        body: map.model_99
        target: "pod_push_mm1b"
        wait: 2
    }

    MonsterClip {
        body: map.model_100
    }

    AmbientGeneric {
        targetname: "pod_sound_1b"
        position: Qt.vector3d(-7.36, -34.72, -0.04)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_101
        targetname: "pod_pop_1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(-8.32, -35.12, -1)
        maxs: Qt.vector3d(-6.4, -34.79, 0.92)
    }

    MultiManager {
        targetname: "pod_push_mm1b"
        position: Qt.vector3d(-8.71, -35.08, -1.2)
        targets: [{ name: "pod_sound_1b", delay: 0 }, { name: "pod_pop_1b", delay: 0 }]
    }
}
