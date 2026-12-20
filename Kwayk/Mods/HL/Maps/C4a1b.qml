import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Interloper"
    skyname: "alien1"
    chaptertitle: "c4a1btitle"
    startdark: true

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a1b/maps/lightmap.png")
    }

    Assets.C4a1b_map {
        id: map
    }

    Assets.C4a1b_map_hull0 {
        id: hull
    }

    Assets.C4a1b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a1b/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#321c19"
        fogDensity: 0.1675
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenTree {
        position: Qt.vector3d(19.04, 0.64, -18.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenTree {
        position: Qt.vector3d(19.2, 0.96, -23.84)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    XenTree {
        position: Qt.vector3d(19.2, 0.96, -23.52)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    XenTree {
        position: Qt.vector3d(19.52, 0.96, -23.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    XenTree {
        position: Qt.vector3d(15.2, 0.64, -19.2)
        eulerRotation: Qt.vector3d(0, -125, 0)
    }

    Breakable {
        body: map.model_5
        targetname: "rock_5"
        target: "ms_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(13.06, 0.64, 2.41)
        maxs: Qt.vector3d(14.24, 1.92, 3.85)
    }

    Gargantua {
        targetname: "garg"
        position: Qt.vector3d(1.12, 0.64, 3.12)
        eulerRotation: Qt.vector3d(0, 175, 0)
        triggerCondition: 10
        triggerTarget: "noise"
        spawnflags: 4
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HevDead {
        position: Qt.vector3d(12.6, 4.16, 2.44)
        eulerRotation: Qt.vector3d(0, 158, 0)
        pose: 1
    }

    Healthkit {
        position: Qt.vector3d(12.48, 4.16, 3.04)
    }

    Battery {
        position: Qt.vector3d(12.28, 4.16, 2.96)
    }

    RpgclipItem {
        position: Qt.vector3d(12.17, 4.16, 3.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(12.2, 4.16, 3.36)
    }

    GaussclipItem {
        position: Qt.vector3d(12.2, 4.16, 3.52)
    }

    Healthkit {
        position: Qt.vector3d(12.48, 4.2, 3.32)
    }

    Breakable {
        body: map.model_8
        targetname: "rock_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(12.16, 1.92, 3.2)
        maxs: Qt.vector3d(13.12, 3.68, 4.56)
    }

    Breakable {
        body: map.model_9
        targetname: "rock_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 8
        spawnflags: 256
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(12.72, 1.28, 4.48)
        maxs: Qt.vector3d(13.12, 2.88, 5.84)
    }

    Breakable {
        body: map.model_10
        targetname: "rock_1"
        target: "rock"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 120
        material: 8
        delay: 0.4
        spawnflags: 1
        mins: Qt.vector3d(6.17, 0.64, 4.32)
        maxs: Qt.vector3d(8, 1.76, 5.92)
    }

    Breakable {
        body: map.model_11
        targetname: "rock"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        delay: 0.5
        spawnflags: 1
        mins: Qt.vector3d(8.56, 0.64, 4.8)
        maxs: Qt.vector3d(9.84, 1.12, 6.08)
    }

    Breakable {
        body: map.model_12
        targetname: "rock_5"
        target: "rock_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(12.37, 0.64, 4.39)
        maxs: Qt.vector3d(14.72, 2.32, 6.8)
    }

    Breakable {
        body: map.model_13
        targetname: "rock_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 8
        delay: 0.5
        spawnflags: 1
        mins: Qt.vector3d(10.24, 0.64, 2.88)
        maxs: Qt.vector3d(11.84, 2.4, 4.48)
    }

    Player {
        id: player
        position: Qt.vector3d(17, 1.16, -12.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    GravityTrigger {
        body: map.model_14
        gravity: 1
        killtarget: "tent"
    }

    GravityTrigger {
        body: map.model_15
        gravity: 0.6
    }

    Breakable {
        body: map.model_16
        targetname: "rock_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 120
        material: 8
        delay: 0.2
        spawnflags: 1
        mins: Qt.vector3d(5.76, 0.64, 2.56)
        maxs: Qt.vector3d(6.89, 2.4, 4.33)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    Tentacle {
        position: Qt.vector3d(0.32, -2.24, 20)
        eulerRotation: Qt.vector3d(0, -45, 0)
        sweeparc: 130
        sound: 1
    }

    Tentacle {
        position: Qt.vector3d(-0.64, -2.24, 20)
        eulerRotation: Qt.vector3d(0, 90, 0)
        sound: 1
    }

    Tentacle {
        position: Qt.vector3d(-7.2, -1.6, 23.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        sound: 1
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(0.8, 3.36, 16.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(-11.01, 0.96, 8.79)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    Beam {
        position: Qt.vector3d(-7.52, 2.52, 10.48)
        source: "sprites/laserbeam.png"
        lightningStart: "111"
        lightningEnd: "222"
        life: 0
        strikeTime: 1
        boltWidth: 100
        noiseAmplitude: 2
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 80
        radius: 2.56
        rendercolor: "#7d8afb"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-7.52, 2.52, 10.08)
        source: "sprites/laserbeam.png"
        lightningStart: "111"
        lightningEnd: "222"
        life: 0
        strikeTime: 1
        boltWidth: 10
        noiseAmplitude: 12
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 1
    }

    Light {
        targetname: "plight_2"
        position: Qt.vector3d(21.28, 1.28, -10.32)
        style: 32
    }

    XenPlantLight {
        target: "plight_2"
        position: Qt.vector3d(21.28, 0.64, -10.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "plight_1"
        position: Qt.vector3d(20.16, 1.28, -14.88)
        style: 33
    }

    XenPlantLight {
        target: "plight_1"
        position: Qt.vector3d(20.16, 0.64, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "plight_3"
        position: Qt.vector3d(23.6, 1.28, -14.24)
        style: 34
    }

    XenPlantLight {
        target: "plight_3"
        position: Qt.vector3d(23.6, 0.64, -14.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    XenTree {
        position: Qt.vector3d(14.08, 0.64, -4.32)
        eulerRotation: Qt.vector3d(0, -113, 0)
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Spark {
        position: Qt.vector3d(17.1, 1.79, -12.88)
        maxDelay: 2
        spawnflags: 64
    }

    Beam {
        targetname: "s_a1"
        position: Qt.vector3d(17.04, 1.92, -12.88)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s_a1"
        lightningEnd: "s_a"
        life: 0.5
        strikeTime: -0.1
        boltWidth: 10
        noiseAmplitude: 80
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 180
        radius: 2.56
        rendercolor: "#0c83a5"
        spawnflags: 33
    }

    Tentacle {
        targetname: "tent"
        position: Qt.vector3d(26.64, -1.92, -8.64)
        eulerRotation: Qt.vector3d(0, -20, 0)
        sweeparc: 50
        sound: 1
    }

    HurtTrigger {
        body: map.model_21
        dmg: 25
        damagetype: 1048576
    }

    Light {
        targetname: "plight_7"
        position: Qt.vector3d(12.64, 1.28, -21.12)
        style: 35
    }

    XenPlantLight {
        target: "plight_7"
        position: Qt.vector3d(12.64, 0.64, -21.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "plight_6"
        position: Qt.vector3d(8.48, 1.28, -23.2)
        style: 36
    }

    XenPlantLight {
        target: "plight_6"
        position: Qt.vector3d(8.48, 0.64, -23.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "plight_5"
        position: Qt.vector3d(4.8, 1.28, -20.8)
        style: 37
    }

    XenPlantLight {
        target: "plight_5"
        position: Qt.vector3d(4.8, 0.64, -20.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "plight_4"
        position: Qt.vector3d(9.92, 1.28, -19.36)
        style: 38
    }

    XenPlantLight {
        target: "plight_4"
        position: Qt.vector3d(9.92, 0.64, -19.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Rotating {
        body: map.model_22
        position: Qt.vector3d(7.68, 0.48, -29.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 22
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Breakable {
        body: map.model_23
        targetname: "rock_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 8000
        material: 8
        delay: 1
        spawnflags: 1
        mins: Qt.vector3d(14.4, 0.64, -0.32)
        maxs: Qt.vector3d(16, 2.4, 1.28)
    }

    Breakable {
        body: map.model_24
        targetname: "rock_7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 8000
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(16, 0.64, -2.4)
        maxs: Qt.vector3d(17.6, 2.4, -0.8)
    }

    OnceTrigger {
        body: map.model_25
        target: "script_3"
        master: "ms_1"
    }

    Breakable {
        body: map.model_26
        targetname: "rock_1"
        target: "ms_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 8
        spawnflags: 256
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.24, 1.92, 3.84)
        maxs: Qt.vector3d(6.32, 3.52, 5.76)
    }

    InfoTarget {
        targetname: "s_a"
        position: Qt.vector3d(17.92, 0.64, -14.72)
    }

    InfoTarget {
        targetname: "s_a"
        position: Qt.vector3d(16.64, 0.64, -11.52)
    }

    InfoTarget {
        targetname: "s_a"
        position: Qt.vector3d(18.88, 0.64, -12.16)
    }

    InfoTarget {
        targetname: "s_a"
        position: Qt.vector3d(16, 0.64, -14.4)
    }

    InfoTarget {
        targetname: "s_a"
        position: Qt.vector3d(18.24, 0.64, -13.76)
    }

    InfoTarget {
        targetname: "s_a"
        position: Qt.vector3d(17.12, 0.64, -12.88)
    }

    MonsterClip {
        body: map.model_27
    }

    AutoTrigger {
        target: "gr_1"
        position: Qt.vector3d(32.48, 1.12, -15.04)
        triggerstate: 1
        delay: 10
        spawnflags: 1
    }

    MultiManager {
        targetname: "gr_1"
        position: Qt.vector3d(32.48, 1.12, -15.36)
        targets: [{ name: "gravel_2", delay: 5 }, { name: "gravel_1", delay: 0 }, { name: "gr_2", delay: 0 }]
    }

    MultiManager {
        targetname: "gr_2"
        position: Qt.vector3d(32.48, 1.12, -15.68)
        targets: [{ name: "gr_1", delay: 20 }]
    }

    Shooter {
        targetname: "gravel_1"
        position: Qt.vector3d(-0.32, 3.2, 15.2)
        movedir: Qt.vector3d(0, -1, 0)
        spawnflags: 1
        count: 6
        speed: 2
        variance: 0.2
        life: 4
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Rockgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Water {
        body: map.model_28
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
        mins: Qt.vector3d(22.24, 0.96, -0.48)
        maxs: Qt.vector3d(27.04, 1.2, 4.8)
    }

    HurtTrigger {
        body: map.model_29
        dmg: -2
    }

    AmbientGeneric {
        position: Qt.vector3d(24.8, 2.64, 3.36)
        message: "ambience/waterfall2.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    Sprite {
        targetname: "hs_1"
        position: Qt.vector3d(25.76, 1.48, 2.04)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "heal"
        position: Qt.vector3d(22.28, 2.36, 1.88)
        targets: [{ name: "hs_3", delay: 2 }, { name: "relay_1", delay: 4 }, { name: "hs_2", delay: 1 }, { name: "hs_1", delay: 0 }]
    }

    MultiManager {
        targetname: "relay_1"
        position: Qt.vector3d(22.28, 2.36, 1.52)
        targets: [{ name: "heal", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_30
        target: "heal"
        wait: 10
    }

    Sprite {
        targetname: "hs_3"
        position: Qt.vector3d(24.6, 1.48, 3.16)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "hs_2"
        position: Qt.vector3d(23.8, 1.48, 1.32)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(25.12, 2.8, 2.88)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    Barnacle {
        position: Qt.vector3d(23.76, 6.08, 3.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
    }

    Barnacle {
        position: Qt.vector3d(25.92, 6.08, 1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
    }

    OnceTrigger {
        body: map.model_31
        target: "puke_1a"
    }

    GibShooter {
        targetname: "puke_1"
        position: Qt.vector3d(26.16, 2.32, -4.88)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 8
        speed: 2
        variance: 0.15
    }

    MultiManager {
        targetname: "puke_1a"
        position: Qt.vector3d(28.8, 3.76, -11.44)
        targets: [{ name: "pbeam_1", delay: 0 }, { name: "q_x1", delay: 3.4 }, { name: "p_x1", delay: 0 }, { name: "puke_1#2", delay: 10 }, { name: "puke_1#1", delay: 5 }, { name: "puke_1", delay: 1 }]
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

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Train {
        body: map.model_41
        targetname: "q_x1"
        target: "q_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        mins: Qt.vector3d(4.64, 11.12, -15.12)
        maxs: Qt.vector3d(5.04, 13.04, -14.72)
    }

    PathCorner {
        targetname: "q_1"
        target: "q_2"
        position: Qt.vector3d(4.84, 2.22, -14.92)
        speed: 4.5
    }

    PathCorner {
        targetname: "q_2"
        target: "q_1"
        position: Qt.vector3d(4.84, 0.72, -14.92)
        speed: 1
        message: "pb2"
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathCorner {
        targetname: "p_2"
        target: "p_1"
        position: Qt.vector3d(5.76, 0.38, -10.48)
        speed: 1
        message: "pb1"
    }

    Train {
        body: map.model_43
        targetname: "p_x1"
        target: "p_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        mins: Qt.vector3d(6.8, 10.8, -7.36)
        maxs: Qt.vector3d(7.12, 12.72, -7.04)
    }

    PathCorner {
        targetname: "p_1"
        target: "p_2"
        position: Qt.vector3d(5.76, 1.88, -10.48)
        speed: 4.5
    }

    AlienSlave {
        targetname: "slave_2"
        position: Qt.vector3d(16.32, 1.28, -7.68)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 706
    }

    AlienSlave {
        targetname: "slave_1"
        position: Qt.vector3d(16.64, 1.28, -6.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 738
    }

    Water {
        body: map.model_44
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
        mins: Qt.vector3d(0.96, 0.96, -29.84)
        maxs: Qt.vector3d(2.8, 1.04, -28.24)
    }

    MultiManager {
        targetname: "relay_2"
        position: Qt.vector3d(3.04, 2.36, -32.24)
        targets: [{ name: "heal_2", delay: 0 }]
    }

    MultiManager {
        targetname: "heal_2"
        position: Qt.vector3d(3.04, 2.36, -31.76)
        targets: [{ name: "hs1_3", delay: 1 }, { name: "hs1_2", delay: 0.5 }, { name: "hs1_1", delay: 0 }, { name: "relay_2", delay: 2 }]
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(1.6, 1.8, -29.12)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_1"
        position: Qt.vector3d(2.24, 1.32, -28.64)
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
        position: Qt.vector3d(2.4, 2.4, -29.28)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    AutoTrigger {
        target: "heal_2"
        position: Qt.vector3d(3.36, 2.6, -32)
        triggerstate: 1
        spawnflags: 1
    }

    Wall {
        body: map.model_45
        targetname: "tent"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_46
        targetname: "tent"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_47
        targetname: "tent"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(21.84, 4.08, -21.36)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(17.12, 8.48, -18.08)
        message: "ambience/alienwind1.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    HurtTrigger {
        body: map.model_48
        dmg: -2
    }

    Train {
        body: map.model_49
        targetname: "pb_1"
        target: "pb_1a"
        position: Qt.vector3d(5.76, 2.16, -10.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3.5
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_50
        targetname: "pb_2"
        target: "pb_2a"
        position: Qt.vector3d(5.76, 2.16, -10.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3.5
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    PathCorner {
        targetname: "pb_1a"
        target: "pb_1b"
        position: Qt.vector3d(5.76, 1, -10.4)
        speed: 8
        spawnflags: 3
    }

    PathCorner {
        targetname: "pb_2a"
        target: "pb_2b"
        position: Qt.vector3d(5.76, 1, -10.56)
        speed: 8
        spawnflags: 3
    }

    PathCorner {
        targetname: "pb_2c"
        target: "pb_2a"
        position: Qt.vector3d(5.76, 5.96, -10.64)
    }

    PathCorner {
        targetname: "pb_1c"
        target: "pb_1a"
        position: Qt.vector3d(5.76, 5.96, -10.32)
    }

    MultiManager {
        targetname: "pb1"
        position: Qt.vector3d(5.6, 1.88, -11.6)
        targets: [{ name: "pbl_1#1", delay: 0.1 }, { name: "pbl_1", delay: 0 }, { name: "pb_2", delay: 0 }, { name: "pb_1", delay: 0 }]
    }

    Beam {
        position: Qt.vector3d(5.12, 2, -11.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "pb_1"
        lightningEnd: "pb_2"
        life: 0
        strikeTime: 1
        boltWidth: 40
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#146809"
        spawnflags: 9
    }

    LightSpot {
        targetname: "pbl_1"
        position: Qt.vector3d(7.28, 12.8, -7.52)
        style: 39
        spawnflags: 1
    }

    PathCorner {
        targetname: "pb_2b"
        target: "pb_2c"
        position: Qt.vector3d(5.76, 1, -10.72)
        speed: 3
    }

    PathCorner {
        targetname: "pb_1b"
        target: "pb_1c"
        position: Qt.vector3d(5.76, 1, -10.24)
        speed: 3
    }

    Beam {
        position: Qt.vector3d(4.48, 2, -16.8)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "pb_3"
        lightningEnd: "pb_4"
        life: 0
        strikeTime: 0
        boltWidth: 40
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#146809"
        spawnflags: 9
    }

    Train {
        body: map.model_51
        targetname: "pb_4"
        target: "pb_4a"
        position: Qt.vector3d(5.2, 2.16, -16.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_52
        targetname: "pb_3"
        target: "pb_3a"
        position: Qt.vector3d(5.2, 2.16, -16.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    LightSpot {
        targetname: "pbl_1"
        position: Qt.vector3d(7.28, 12.8, -6.88)
        style: 39
        spawnflags: 1
    }

    LightSpot {
        targetname: "pbl_1"
        position: Qt.vector3d(6.64, 12.8, -6.88)
        style: 39
        spawnflags: 1
    }

    LightSpot {
        targetname: "pbl_1"
        position: Qt.vector3d(6.64, 12.8, -7.52)
        style: 39
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(1.92, 2.16, -29.12)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    PathCorner {
        targetname: "pb_4b"
        target: "pb_4c"
        position: Qt.vector3d(4.84, 1.28, -15.17)
        speed: 3
    }

    PathCorner {
        targetname: "pb_4a"
        target: "pb_4b"
        position: Qt.vector3d(4.84, 1.28, -15.01)
        speed: 8
        spawnflags: 3
    }

    PathCorner {
        targetname: "pb_3a"
        target: "pb_3b"
        position: Qt.vector3d(4.84, 1.28, -14.85)
        speed: 8
        spawnflags: 3
    }

    PathCorner {
        targetname: "pb_3b"
        target: "pb_3c"
        position: Qt.vector3d(4.84, 1.28, -14.69)
        speed: 3
    }

    PathCorner {
        targetname: "pb_4c"
        target: "pb_4a"
        position: Qt.vector3d(4.84, 6.24, -15.09)
    }

    PathCorner {
        targetname: "pb_3c"
        target: "pb_3a"
        position: Qt.vector3d(4.84, 6.24, -14.77)
    }

    LightSpot {
        targetname: "pbl_2"
        position: Qt.vector3d(5.12, 13.04, -15.2)
        style: 40
        spawnflags: 1
    }

    LightSpot {
        targetname: "pbl_2"
        position: Qt.vector3d(5.12, 13.04, -14.56)
        style: 40
        spawnflags: 1
    }

    LightSpot {
        targetname: "pbl_2"
        position: Qt.vector3d(4.48, 13.04, -14.56)
        style: 40
        spawnflags: 1
    }

    LightSpot {
        targetname: "pbl_2"
        position: Qt.vector3d(4.48, 13.04, -15.2)
        style: 40
        spawnflags: 1
    }

    MultiManager {
        targetname: "pb2"
        position: Qt.vector3d(4.68, 1.88, -16.28)
        targets: [{ name: "pbl_2#1", delay: 0.1 }, { name: "pb_4", delay: 0 }, { name: "pbl_2", delay: 0 }, { name: "pb_3", delay: 0 }]
    }

    TrackTrain {
        body: map.model_53
        targetname: "gonad"
        target: "0"
        position: Qt.vector3d(32.95, 2.08, 8.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 7
        height: 0.04
        wheels: 7
        bank: 60
        volume: 10
        spawnflags: 10
    }

    PathTrack {
        targetname: "1"
        target: "2"
        position: Qt.vector3d(30.4, -6.24, -10.24)
    }

    PathTrack {
        targetname: "2"
        target: "3"
        position: Qt.vector3d(31.04, 15.36, -18.88)
    }

    PathTrack {
        targetname: "3"
        target: "4"
        position: Qt.vector3d(25.92, 17.92, -27.84)
    }

    PathTrack {
        targetname: "4"
        target: "5"
        position: Qt.vector3d(22.08, 15.12, -31.68)
        message: "flyby"
        speed: 15
    }

    PathTrack {
        targetname: "5"
        target: "6"
        position: Qt.vector3d(17.92, 5.44, -19.52)
        message: "spawn_1"
        speed: 8
        spawnflags: 2
    }

    PathTrack {
        targetname: "6"
        target: "7"
        position: Qt.vector3d(9.28, 5.44, -12.48)
    }

    PathTrack {
        targetname: "7"
        target: "8"
        position: Qt.vector3d(4.48, 11.2, -4.8)
    }

    PathTrack {
        targetname: "8"
        target: "9"
        position: Qt.vector3d(10.4, 8.8, -2.72)
    }

    PathTrack {
        targetname: "9"
        target: "10"
        position: Qt.vector3d(16.32, 7.2, -6.08)
    }

    PathTrack {
        targetname: "10"
        target: "11"
        position: Qt.vector3d(19.84, 7.2, -20.48)
    }

    PathTrack {
        targetname: "11"
        target: "12"
        position: Qt.vector3d(23.2, 7.2, -20.48)
    }

    PathTrack {
        targetname: "12"
        target: "13"
        position: Qt.vector3d(24.32, 7.2, -17.6)
    }

    PathTrack {
        targetname: "13"
        target: "14"
        position: Qt.vector3d(24, 9.92, -12.32)
    }

    PathTrack {
        targetname: "14"
        target: "15"
        position: Qt.vector3d(20.48, 9.92, -10.24)
    }

    PathTrack {
        targetname: "15"
        target: "16"
        position: Qt.vector3d(8.32, 6.4, -14.4)
        message: "spawn_2"
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_54
        target: "deathfall2"
    }

    LoadSaved {
        targetname: "deathfall2"
        position: Qt.vector3d(-0.96, 2.24, 28.8)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 1
        loadtime: 1.2
    }

    HurtTrigger {
        body: map.model_55
        dmg: 10000
    }

    Fade {
        targetname: "fade"
        position: Qt.vector3d(-16, 2.32, 31.04)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 4
    }

    OnceTrigger {
        body: map.model_56
        target: "deathfall1"
    }

    OnceTrigger {
        body: map.model_57
        target: "deathfall1"
    }

    OnceTrigger {
        body: map.model_58
        target: "deathfall1"
    }

    OnceTrigger {
        body: map.model_59
        target: "deathfall1"
    }

    InfoLandmark {
        targetname: "c4a1b"
        position: Qt.vector3d(29.36, 1.43, 6.32)
    }

    ChangeLevelTrigger {
        body: map.model_60
        nextMap: "c4a1a"
        landmark: "c4a1b"
    }

    MonsterMaker {
        targetname: "spawn_2"
        position: Qt.vector3d(8.8, 5.76, -14.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 500
        spawnflags: 4
    }

    Conveyor {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2
        spawnflags: 3
        rendermode: 2
        renderamt: 64
    }

    OnceTrigger {
        body: map.model_62
        target: "33a"
        killtarget: "tent"
        delay: 2
    }

    PathTrack {
        targetname: "0"
        target: "1"
        position: Qt.vector3d(32.96, 2.24, 7.52)
    }

    PathTrack {
        targetname: "17"
        target: "18"
        position: Qt.vector3d(12.16, 12.24, -30.08)
    }

    PathTrack {
        targetname: "16"
        target: "17"
        position: Qt.vector3d(5.76, 6.48, -23.04)
    }

    PathTrack {
        targetname: "18"
        target: "19"
        position: Qt.vector3d(21.76, 12.24, -26.88)
    }

    PathTrack {
        targetname: "19"
        target: "20"
        position: Qt.vector3d(16.64, 10.32, -14.08)
        speed: 20
    }

    PathTrack {
        targetname: "20"
        target: "21"
        position: Qt.vector3d(16, 2.56, -4.48)
    }

    PathTrack {
        targetname: "21"
        target: "22"
        position: Qt.vector3d(16, 2.56, 4.48)
    }

    PathTrack {
        targetname: "22"
        target: "23"
        position: Qt.vector3d(0, 2.56, 4.32)
    }

    PathTrack {
        targetname: "23"
        target: "24"
        position: Qt.vector3d(-0.32, 2.24, 29.28)
    }

    Sprite {
        targetname: "spawn_2"
        position: Qt.vector3d(8.8, 5.76, -14.08)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    PathTrack {
        targetname: "24"
        target: "25"
        position: Qt.vector3d(5.12, 2.56, 24)
        speed: 8
    }

    PathTrack {
        targetname: "25"
        target: "26"
        position: Qt.vector3d(-3.04, 2.56, 24.8)
        speed: 8
    }

    PathTrack {
        targetname: "26"
        target: "27"
        position: Qt.vector3d(-11.52, 2.56, 29.28)
        speed: 8
    }

    PathTrack {
        targetname: "27"
        target: "28"
        position: Qt.vector3d(-15.84, 2.56, 28.32)
        speed: 8
    }

    PathTrack {
        targetname: "28"
        target: "29"
        position: Qt.vector3d(-17.28, 2.56, 22.4)
    }

    PathTrack {
        targetname: "29"
        target: "30"
        position: Qt.vector3d(-15.68, 6.64, 8.64)
    }

    PathTrack {
        targetname: "30"
        target: "31"
        position: Qt.vector3d(-10.72, 6.64, 7.36)
    }

    PathTrack {
        targetname: "31"
        target: "32"
        position: Qt.vector3d(-7.68, 6.64, 11.52)
    }

    PathTrack {
        targetname: "32"
        target: "33"
        position: Qt.vector3d(-12.64, 6.64, 23.84)
    }

    PathTrack {
        targetname: "33"
        target: "33a"
        position: Qt.vector3d(-11.52, 6.64, 28.32)
    }

    PathTrack {
        targetname: "34"
        target: "24"
        position: Qt.vector3d(4.48, 5.68, 29.44)
    }

    XenHair {
        position: Qt.vector3d(20.32, 0.96, -22.56)
        eulerRotation: Qt.vector3d(0, -125, 0)
    }

    XenHair {
        position: Qt.vector3d(19.04, 0.64, -19.68)
        eulerRotation: Qt.vector3d(0, 144, 0)
    }

    XenHair {
        position: Qt.vector3d(15.84, 0.64, -19.68)
        eulerRotation: Qt.vector3d(0, -125, 0)
    }

    PathTrack {
        targetname: "1aax"
        target: "1bbx"
        position: Qt.vector3d(3.84, 2.24, 21.12)
    }

    PathTrack {
        targetname: "1bbb"
        target: "1ccc"
        position: Qt.vector3d(16.16, 2.24, 4.16)
    }

    PathTrack {
        targetname: "1ccc"
        target: "1ddd"
        position: Qt.vector3d(16.48, 2.24, -5.28)
        speed: 8
    }

    PathTrack {
        targetname: "1ddd"
        target: "3"
        position: Qt.vector3d(16.48, 5.28, -10.56)
    }

    PathTrack {
        targetname: "33a"
        target: "34"
        position: Qt.vector3d(-0.32, 5.76, 29.68)
        altpath: "1aax"
    }

    PathTrack {
        targetname: "1bbx"
        target: "1aaa"
        position: Qt.vector3d(-0.16, 2.24, 16.8)
        speed: 15
    }

    PathTrack {
        targetname: "1aaa"
        target: "1bbb"
        position: Qt.vector3d(-0.16, 2.24, 4.32)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    Illusionary {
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

    XenPlantLight {
        target: "plan_1"
        position: Qt.vector3d(-0.96, 0.32, -0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#51fbf2"
        glowAmount: 210
    }

    LightSpot {
        targetname: "plan_1"
        position: Qt.vector3d(-0.96, 1.76, -0.8)
        style: 41
    }

    XenPlantLight {
        target: "plan_3"
        position: Qt.vector3d(-4, 0.48, 4.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
        glowColor: "#51fbf2"
        glowAmount: 210
    }

    LightSpot {
        targetname: "plan_3"
        position: Qt.vector3d(-4, 1.6, 4.48)
        style: 42
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    XenPlantLight {
        target: "plan_5"
        position: Qt.vector3d(3.2, 0.64, 5.68)
        eulerRotation: Qt.vector3d(0, -45, 0)
        glowColor: "#51fbf2"
        glowAmount: 210
    }

    LightSpot {
        targetname: "plan_5"
        position: Qt.vector3d(3.2, 1.76, 5.68)
        style: 43
    }

    XenPlantLight {
        target: "plan_2"
        position: Qt.vector3d(2.24, 0.32, 0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#51fbf2"
        glowAmount: 210
    }

    LightSpot {
        targetname: "plan_2"
        position: Qt.vector3d(2.24, 2.24, 0.32)
        style: 44
    }

    Healthkit {
        position: Qt.vector3d(-0.02, 0.49, -4.35)
    }

    MonsterClip {
        body: map.model_66
    }

    Battery {
        position: Qt.vector3d(-0.75, 0.49, -4.19)
    }

    AiScriptedSequence {
        targetname: "script_1"
        position: Qt.vector3d(9.6, 0.64, 4.48)
        entity: "garg"
        play: "smash"
        moveTo: 2
        radius: 2.56
        angle: 270
    }

    OnceTrigger {
        body: map.model_67
        target: "rock_1"
        spawnflags: 3
    }

    AmbientGeneric {
        targetname: "noise"
        position: Qt.vector3d(2.88, 1.6, 4.48)
        message: "garg/gar_alert2.wav"
        soundLength: 2.5
        health: 10
        fadein: 1
        spawnflags: 56
    }

    AiScriptedSequence {
        targetname: "script_2"
        position: Qt.vector3d(12.4, 0.64, 4.16)
        entity: "garg"
        play: "attack"
        moveTo: 2
        radius: 5.12
        angle: 270
    }

    ScriptedSequence {
        targetname: "noise"
        position: Qt.vector3d(5.44, 0.64, 4.48)
        entity: "garg"
        moveTo: 2
        radius: 2.56
        angle: 270
        spawnflags: 64
    }

    MultiSource {
        targetname: "ms_1"
        position: Qt.vector3d(8.96, 1.6, 3.84)
    }

    MultipleTrigger {
        body: map.model_68
        target: "script_1"
        wait: 0
        spawnflags: 3
    }

    MultipleTrigger {
        body: map.model_69
        target: "hiding_1"
        wait: 20
    }

    ScriptedSequence {
        targetname: "hiding_3"
        position: Qt.vector3d(10.24, 0.64, 4.48)
        entity: "garg"
        moveTo: 2
        radius: 2.56
        angle: 90
        spawnflags: 68
    }

    OnceTrigger {
        body: map.model_70
        target: "pass"
        master: "ms_1"
    }

    ScriptedSequence {
        targetname: "pass"
        position: Qt.vector3d(3.52, 0.64, 4.48)
        entity: "garg"
        moveTo: 2
        radius: 2.56
        angle: 90
        spawnflags: 64
    }

    ScriptedSequence {
        targetname: "hiding_1"
        target: "hiding_2"
        position: Qt.vector3d(0, 0.32, 1.44)
        entity: "garg"
        moveTo: 1
        radius: 2.56
        angle: 0
        spawnflags: 68
    }

    ScriptedSequence {
        targetname: "hiding_2"
        target: "hiding_3"
        position: Qt.vector3d(-1.76, 0.32, 4.64)
        entity: "garg"
        moveTo: 1
        radius: 2.56
        angle: 325
        delay: 3
        spawnflags: 68
    }

    MultipleTrigger {
        body: map.model_71
        target: "hiding_2"
        wait: 10
        delay: 2
        master: "ms_1"
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_72
        target: "script_1"
        master: "ms_1"
    }

    MultiManager {
        targetname: "script_1a"
        position: Qt.vector3d(9.76, 1.76, 3.68)
        targets: [{ name: "rock_5", delay: 4.1 }, { name: "rock_4", delay: 2.8 }, { name: "script_2", delay: 2 }, { name: "script_1b", delay: 0 }, { name: "rock_3", delay: 1 }]
    }

    OnceTrigger {
        body: map.model_73
        target: "script_1a"
        spawnflags: 3
    }

    ScriptedSequence {
        targetname: "script_3"
        position: Qt.vector3d(15.68, 0.64, 1.76)
        entity: "garg"
        play: "kickcar"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 64
    }

    MultipleTrigger {
        body: map.model_74
        target: "script_3a"
        wait: 5
        master: "ms_1"
        spawnflags: 3
    }

    MultiManager {
        targetname: "script_3a"
        position: Qt.vector3d(15.2, 1.76, 1.76)
        targets: [{ name: "ms_3", delay: 0 }, { name: "script_6", delay: 2 }, { name: "rock_7", delay: 3.6 }, { name: "rock_6", delay: 1 }]
    }

    ScriptedSequence {
        targetname: "script_6"
        target: "script_5"
        position: Qt.vector3d(16.08, 0.64, -0.16)
        entity: "garg"
        play: "kickcar"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 64
    }

    XenPlantLight {
        target: "plan_6"
        position: Qt.vector3d(18.4, 0.64, 3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#51fbf2"
        glowAmount: 210
    }

    LightSpot {
        targetname: "plan_6"
        position: Qt.vector3d(18.4, 2.08, 3.84)
        style: 45
    }

    Illusionary {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(3.76, -2.24, 22.8)
    }

    HandgrenadeItem {
        position: Qt.vector3d(4.08, -2.24, 23.04)
        eulerRotation: Qt.vector3d(0, -145, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(4.24, -2.24, 22.48)
        eulerRotation: Qt.vector3d(0, -74, 0)
    }

    MultipleTrigger {
        body: map.model_77
        target: "ms_5"
        wait: 20
        master: "ms_4"
    }

    ScriptedSequence {
        targetname: "script_4"
        position: Qt.vector3d(16, 0.64, 4.32)
        entity: "garg"
        moveTo: 1
        radius: 5.12
        angle: 270
        spawnflags: 68
    }

    OnceTrigger {
        body: map.model_78
        target: "script_3"
        master: "ms_1"
        spawnflags: 3
    }

    MultipleTrigger {
        body: map.model_79
        target: "script_3"
        wait: 2
        delay: 2
        master: "ms_4"
        spawnflags: 3
    }

    ScriptedSequence {
        targetname: "script_5"
        position: Qt.vector3d(16, 0.64, -3.2)
        entity: "garg"
        moveTo: 1
        radius: 5.12
        angle: 29
        spawnflags: 68
    }

    HevDead {
        position: Qt.vector3d(9.4, 0.64, -20)
        eulerRotation: Qt.vector3d(0, -90, 0)
        pose: 1
    }

    HevDead {
        position: Qt.vector3d(10.4, 0.64, -19.84)
        eulerRotation: Qt.vector3d(0, 53, 0)
        pose: 2
    }

    Healthkit {
        position: Qt.vector3d(10.72, 0.64, -18.56)
    }

    Healthkit {
        position: Qt.vector3d(11.2, 0.64, -18.72)
    }

    Battery {
        position: Qt.vector3d(9.6, 0.64, -18.88)
    }

    Battery {
        position: Qt.vector3d(10.4, 0.64, -19.36)
    }

    Sprite {
        position: Qt.vector3d(8.4, 2.16, -20.8)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl8_a"
        position: Qt.vector3d(8.4, 2.16, -20.8)
    }

    InfoTarget {
        targetname: "bl8_c"
        position: Qt.vector3d(8.4, 1.4, -20.8)
    }

    InfoTarget {
        targetname: "bl8_b"
        position: Qt.vector3d(8.4, 1.96, -20.8)
    }

    Beam {
        position: Qt.vector3d(8.8, 2.32, -19.84)
        source: "sprites/xbeam3.png"
        lightningStart: "bl8_c"
        lightningEnd: "bl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(8.8, 2.32, -19.52)
        source: "sprites/xbeam3.png"
        lightningStart: "bl8_b"
        lightningEnd: "bl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#4ee7b5"
        spawnflags: 129
    }

    OnceTrigger {
        body: map.model_80
        targetname: "killt"
        target: "slaves"
        killtarget: "killt"
    }

    ScriptedSequence {
        targetname: "slscript_1"
        target: "slscript_1a"
        position: Qt.vector3d(7.36, 0.64, -11.52)
        entity: "slave_1"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 135
        delay: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "slscript_1a"
        target: "slscript_1"
        position: Qt.vector3d(6.72, 0.64, -9.28)
        entity: "slave_1"
        play: "downup"
        moveTo: 2
        radius: 5.12
        angle: 45
        delay: 3
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "slscript_2"
        target: "slscript_2a"
        position: Qt.vector3d(5.6, 0.96, -13.92)
        entity: "slave_2"
        play: "updown"
        moveTo: 2
        radius: 5.12
        angle: 45
        delay: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "slscript_2a"
        position: Qt.vector3d(7.04, 0.64, -20.8)
        entity: "slave_2"
        play: "downup"
        moveTo: 2
        radius: 5.12
        angle: 180
        spawnflags: 6
    }

    MultiManager {
        targetname: "slaves"
        position: Qt.vector3d(28.96, -0.32, -21.6)
        targets: [{ name: "slscript_2", delay: 1 }, { name: "slscript_1", delay: 0 }]
    }

    AlienSlave {
        position: Qt.vector3d(6.96, 0.96, -23.44)
        eulerRotation: Qt.vector3d(0, 135, 0)
        spawnflags: 514
    }

    AlienSlave {
        position: Qt.vector3d(9.76, 0.96, -23.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
        triggerCondition: 4
        triggerTarget: "backup"
        spawnflags: 512
    }

    AlienSlave {
        position: Qt.vector3d(8.32, 0.96, -19.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 512
    }

    AmbientGeneric {
        targetname: "siren_1so"
        position: Qt.vector3d(13.44, 3.68, -15.84)
        message: "ambience/alien_frantic.wav"
        looped: true
        health: 10
        spawnflags: 17
    }

    MultiManager {
        targetname: "alarm"
        position: Qt.vector3d(12.32, 1.68, -17.28)
        targets: [{ name: "gonad", delay: 0 }, { name: "siren_1so#1", delay: 8 }, { name: "siren_3", delay: 0 }, { name: "siren_1so", delay: 0 }]
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "siren_1s"
        position: Qt.vector3d(13.96, 3.56, -20.84)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 5
        renderamt: 210
        rendercolor: "#d91a04"
    }

    Sprite {
        targetname: "siren_1s"
        position: Qt.vector3d(16.28, 4.84, -15.96)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 5
        renderamt: 210
        rendercolor: "#d91a04"
    }

    MultipleTrigger {
        body: map.model_83
        target: "script_7"
        wait: 25
        master: "ms_3"
    }

    MultiSource {
        targetname: "ms_3"
        position: Qt.vector3d(11.52, 1.6, -16)
    }

    ScriptedSequence {
        targetname: "script_7"
        position: Qt.vector3d(8, 0.64, -14.72)
        entity: "garg"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 68
    }

    MultipleTrigger {
        body: map.model_84
        target: "script_8"
        wait: 10
        delay: 3
        master: "ms_3"
        spawnflags: 3
    }

    ScriptedSequence {
        targetname: "script_8"
        position: Qt.vector3d(14.4, 0.64, -16.8)
        entity: "garg"
        moveTo: 1
        radius: 5.12
        angle: 161
        spawnflags: 68
    }

    MultiManager {
        targetname: "siren_3"
        position: Qt.vector3d(12.56, 2, -17.28)
        targets: [{ name: "siren_1s#10", delay: 5 }, { name: "siren_1s#9", delay: 4.5 }, { name: "siren_1s#8", delay: 4 }, { name: "siren_1s#7", delay: 3.5 }, { name: "siren_1s#6", delay: 3 }, { name: "siren_1s#5", delay: 2.5 }, { name: "siren_1s#4", delay: 2 }, { name: "siren_1s#3", delay: 1.5 }, { name: "siren_1s#2", delay: 1 }, { name: "siren_1s#1", delay: 0.5 }, { name: "siren_1s", delay: 0 }]
    }

    MultiSource {
        targetname: "ms_4"
        position: Qt.vector3d(14.72, 1.6, 3.36)
    }

    AlienGrunt {
        position: Qt.vector3d(-9.44, 0.97, 5.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    MultiManager {
        targetname: "alarm1"
        position: Qt.vector3d(12.32, 1.68, -16.96)
        targets: [{ name: "alarm", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "flyby"
        position: Qt.vector3d(13.12, 1.44, -15.2)
        message: "ambience/alienflyby1.wav"
        soundLength: 7.5
        health: 10
        spawnflags: 17
    }

    InfoLandmark {
        targetname: "c4a1c"
        position: Qt.vector3d(-14.95, 2.4, 7.69)
    }

    ChangeLevelTrigger {
        body: map.model_85
        targetname: "change"
        nextMap: "c4a1c"
        landmark: "c4a1c"
        spawnflags: 2
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "111"
        position: Qt.vector3d(-15.06, 1.44, 7.61)
        source: "sprites/flare3.png"
        spriteScale: 0.7
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#f7f7f7"
        renderfx: 14
        spawnflags: 1
    }

    Sprite {
        targetname: "222"
        position: Qt.vector3d(-15.06, 2.48, 7.61)
        source: "sprites/flare3.png"
        spriteScale: 0.7
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#f7f7f7"
        renderfx: 14
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-15.1, 1.92, 7.57)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 8
        fadein: 1
        fadeout: 3
        spawnflags: 2
    }

    TransitionTrigger {
        body: map.model_87
        targetname: "c4a1c"
    }

    OnceTrigger {
        body: map.model_88
        targetname: "c4a1c"
        target: "go"
    }

    MultiManager {
        targetname: "go"
        position: Qt.vector3d(-16.8, 3.04, 13.28)
        targets: [{ name: "flash_3#1", delay: 1.3 }, { name: "flash_1#1", delay: 1.2 }, { name: "zap_1", delay: 0 }, { name: "blocker", delay: 0 }, { name: "flash_3", delay: 0.8 }, { name: "flash_1", delay: 0.5 }, { name: "flash_2", delay: 1.5 }, { name: "zap_2", delay: 0 }, { name: "change", delay: 4 }]
    }

    Fade {
        targetname: "flash_2"
        position: Qt.vector3d(-16.4, 2.96, 12.88)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 8
        duration: 0.5
    }

    Fade {
        targetname: "flash_1"
        position: Qt.vector3d(-16.4, 2.96, 13.6)
        rendercolor: "#5cad2c"
        renderamt: 200
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_3"
        position: Qt.vector3d(-16.4, 2.96, 13.28)
        rendercolor: "#1fa96b"
        renderamt: 255
        holdtime: 0.1
        duration: 0.5
        spawnflags: 1
    }

    WallToggle {
        body: map.model_89
        targetname: "blocker"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-15.76, 1.44, 6.88)
        maxs: Qt.vector3d(-14.48, 2.72, 8.32)
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(-15.12, 2.32, 7.2)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(-15.12, 2.32, 8)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    MultipleTrigger {
        body: map.model_90
        target: "script_4"
        wait: 20
        master: "ms_5"
    }

    MultiSource {
        targetname: "ms_5"
        position: Qt.vector3d(15.04, 1.6, 3.36)
    }

    Battery {
        position: Qt.vector3d(9.6, 0.64, -18.4)
    }

    WeaponBox {
        position: Qt.vector3d(10.44, 0.64, -18.92)
        contents: ({ ammoRockets: 4, ammo9mm: 50, ammoBolts: 10, mp5Grenades: 2 })
    }

    WeaponBox {
        position: Qt.vector3d(8.28, 0.64, -22.64)
        contents: ({ ammo357: 10, ammoBolts: 10, egonAmmo: 25, handGrenadeAmmo: 4 })
    }

    WeaponBox {
        position: Qt.vector3d(9.48, 0.64, -19.48)
        eulerRotation: Qt.vector3d(0, -55, 0)
        contents: ({ tripmineAmmo: 2, satchelAmmo: 2, ammoBuckshot: 10, ammo357: 12 })
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Battery {
        position: Qt.vector3d(-13.44, 1.12, 9.84)
    }

    Healthkit {
        position: Qt.vector3d(12.8, 0.64, -21.6)
    }

    Healthkit {
        position: Qt.vector3d(12.48, 0.64, -21.92)
    }

    Light {
        targetname: "1plight_4"
        position: Qt.vector3d(-9.92, 1.6, 9.92)
        style: 46
    }

    XenPlantLight {
        target: "1plight_4"
        position: Qt.vector3d(-9.92, 0.96, 9.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "1plight_4"
        position: Qt.vector3d(-11.84, 1.6, 4.96)
        style: 46
    }

    XenPlantLight {
        target: "1plight_4"
        position: Qt.vector3d(-11.84, 0.96, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "2plight_4"
        position: Qt.vector3d(-5.92, 1.6, 10.88)
        style: 47
    }

    XenPlantLight {
        target: "2plight_4"
        position: Qt.vector3d(-5.92, 0.96, 10.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    XenPlantLight {
        target: "2plight_4"
        position: Qt.vector3d(-10.88, 0.96, 19.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#e1980f"
        glowAmount: 220
    }

    Light {
        targetname: "2plight_4"
        position: Qt.vector3d(-10.88, 1.6, 19.04)
        style: 47
    }

    XenTree {
        position: Qt.vector3d(-11.04, 0.96, 21.12)
        eulerRotation: Qt.vector3d(0, -69, 0)
    }

    AmbientGeneric {
        targetname: "die"
        position: Qt.vector3d(30.08, 2.56, -13.44)
        message: "nihilanth/nil_die.wav"
        soundLength: 6.8
        health: 10
        preset: 4
        spawnflags: 49
    }

    AutoTrigger {
        target: "die"
        position: Qt.vector3d(30.72, 1.12, -13.44)
        triggerstate: 1
        spawnflags: 1
    }

    LoadSaved {
        targetname: "deathfall1"
        position: Qt.vector3d(32.64, -1.28, -32)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 1
        loadtime: 1.2
    }

    Trigger {
        body: map.model_95
    }

    TeleportTrigger {
        body: map.model_96
        target: "tele_1"
    }

    TeleportDestination {
        targetname: "tele_1"
        position: Qt.vector3d(17.07, 0.79, -12.86)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Fade {
        targetname: "fade"
        position: Qt.vector3d(13.92, 2.56, -13.04)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 5
        spawnflags: 1
    }

    AutoTrigger {
        target: "fade"
        position: Qt.vector3d(13.92, 2.72, -12.72)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    SnarkItem {
        position: Qt.vector3d(-0.36, 0.33, -4.24)
    }

    HurtTrigger {
        body: map.model_97
        dmg: 10000
    }

    Friction {
        body: map.model_98
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(9.28, 0.08, -25.88)
        maxs: Qt.vector3d(11.04, 0.72, -25.24)
    }

    Friction {
        body: map.model_99
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(6.24, 0.08, -25.88)
        maxs: Qt.vector3d(7.68, 0.72, -25.24)
    }

    Friction {
        body: map.model_100
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(7.68, 0.08, -25.88)
        maxs: Qt.vector3d(8, 0.72, -25.8)
    }

    AmbientGeneric {
        targetname: "pb2"
        position: Qt.vector3d(5.04, 1.84, -14.92)
        message: "ambience/alienvalve2.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "pb1"
        position: Qt.vector3d(6, 1.4, -10.48)
        message: "ambience/alienvalve2.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 50
    }

    MonsterMaker {
        targetname: "backup"
        position: Qt.vector3d(17.44, 7.04, -27.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 500
        spawnflags: 4
    }

    InfoNodeAir {
        position: Qt.vector3d(28.8, 6.24, -10.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(13.44, 5.12, -14.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(8, 5.12, -10.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(13.6, 5.12, -5.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(13.92, 5.52, -16.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.96, 5.52, -29.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.64, 5.52, -10.16)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.68, 5.52, -26.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(6.8, 5.52, -15.12)
    }

    InfoDecal {
        position: Qt.vector3d(10.6, 0.64, -20.84)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.23, 0.64, -20.27)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.52, 0.64, -20.23)
        source: "decals/_bigblood1.png"
    }

    InfoNodeAir {
        position: Qt.vector3d(24.48, 8.8, -7.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(7.84, 5.52, -26.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.2, 5.52, -27.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(15.2, 5.52, -27.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(15.36, 5.52, -21.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.52, 5.52, -21.92)
    }

    MonsterMaker {
        targetname: "backup"
        position: Qt.vector3d(23.04, 7.04, -10.08)
        eulerRotation: Qt.vector3d(0, -33, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 500
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "backup"
        position: Qt.vector3d(17.6, 7.04, -3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 500
        spawnflags: 4
    }

    Sprite {
        targetname: "spawn_1"
        position: Qt.vector3d(18.56, 4.8, -20)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "spawn_1"
        position: Qt.vector3d(18.56, 4.8, -20)
        eulerRotation: Qt.vector3d(0, 135, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 600
        spawnflags: 4
    }

    AlienGrunt {
        position: Qt.vector3d(17.12, 3.04, -13)
        eulerRotation: Qt.vector3d(0, 135, 0)
        spawnflags: 514
    }

    AlienGrunt {
        position: Qt.vector3d(11.84, 3.04, -21.6)
        eulerRotation: Qt.vector3d(0, 135, 0)
        triggerCondition: 10
        triggerTarget: "alarm"
        spawnflags: 514
    }

    MonsterMaker {
        targetname: "backup"
        position: Qt.vector3d(3.68, 7.04, -18.88)
        eulerRotation: Qt.vector3d(0, -137, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 500
        spawnflags: 4
    }

    HevDead {
        position: Qt.vector3d(19.76, 0.64, -14.88)
        eulerRotation: Qt.vector3d(0, 45, 0)
        pose: 2
    }

    Battery {
        position: Qt.vector3d(19.84, 0.64, -15.2)
    }

    InfoDecal {
        position: Qt.vector3d(19.53, 0.64, -14.88)
        source: "decals/_bigblood1.png"
    }

    HevDead {
        position: Qt.vector3d(-14.16, 1.28, 7.4)
        eulerRotation: Qt.vector3d(0, -135, 0)
        pose: 2
    }

    InfoDecal {
        position: Qt.vector3d(-14.15, 1.28, 7.39)
        source: "decals/_bigblood2.png"
    }

    WeaponBox {
        position: Qt.vector3d(-14.44, 1.29, 6.68)
        contents: ({ egonAmmo: 15, ammo357: 12, tripmineAmmo: 2 })
    }

    Healthkit {
        position: Qt.vector3d(-8.8, 1.12, 6.32)
    }

    Battery {
        position: Qt.vector3d(3.92, -2.24, 22.4)
    }

    InfoDecal {
        position: Qt.vector3d(0.01, 0.32, 23.82)
        source: "decals/_bigblood2.png"
    }

    Battery {
        position: Qt.vector3d(-0.24, 0.32, 23.6)
    }

    Healthkit {
        position: Qt.vector3d(0.88, -2.24, 16.56)
    }

    InfoDecal {
        position: Qt.vector3d(0.68, -2.24, 16.58)
        source: "decals/_blood1.png"
    }

    MonsterClip {
        body: map.model_101
    }

    Battery {
        position: Qt.vector3d(15.84, 0.64, -12.48)
    }

    Battery {
        position: Qt.vector3d(15.84, 0.64, -12.48)
    }

    MonsterClip {
        body: map.model_102
    }
}
