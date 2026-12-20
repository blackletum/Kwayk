import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Gonarch's Lair"
    skyname: "neb6"
    chaptertitle: "C4A2TITLE"
    startdark: true

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a2/maps/lightmap.png")
    }

    Assets.C4a2_map {
        id: map
    }

    Assets.C4a2_map_hull0 {
        id: hull
    }

    Assets.C4a2_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a2/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-1.76, 0.64, -28.32)
        eulerRotation: Qt.vector3d(0, -175, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-5, 120, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(14.56, 4.48, -17.68)
        message: "ambience/alienwind1.wav"
        looped: true
        health: 2
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(14.56, 4.48, -17.36)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 5
        spawnflags: 1
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenPlantLight {
        target: "c4a2_light01"
        position: Qt.vector3d(9.56, 0, -22.36)
        eulerRotation: Qt.vector3d(0, -149, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light01"
        position: Qt.vector3d(9.56, 0.8, -22.36)
        style: 32
    }

    XenPlantLight {
        target: "c4a2_light03"
        position: Qt.vector3d(7.84, 0, -12.4)
        eulerRotation: Qt.vector3d(0, -73, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light03"
        position: Qt.vector3d(7.84, 0.8, -12.4)
        style: 33
    }

    XenTree {
        position: Qt.vector3d(-2.88, 0, -29.04)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    XenTree {
        position: Qt.vector3d(-3.36, 0, -29.28)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

    XenTree {
        position: Qt.vector3d(-2.88, 0, -29.52)
        eulerRotation: Qt.vector3d(0, -36, 0)
    }

    Light {
        targetname: "c4a2_light05"
        position: Qt.vector3d(-0.24, -0.16, -0.96)
        style: 34
    }

    XenPlantLight {
        target: "c4a2_light05"
        position: Qt.vector3d(-0.24, -0.96, -0.96)
        eulerRotation: Qt.vector3d(0, -90, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    XenPlantLight {
        target: "c4a2_light06"
        position: Qt.vector3d(2.72, -0.96, 2)
        eulerRotation: Qt.vector3d(0, 83, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light06"
        position: Qt.vector3d(2.72, -0.16, 2)
        style: 35
    }

    Light {
        targetname: "c4a2_light08"
        position: Qt.vector3d(2.8, 0.8, -5.92)
        style: 36
    }

    XenPlantLight {
        target: "c4a2_light08"
        position: Qt.vector3d(2.8, 0, -5.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    XenPlantLight {
        target: "c4a2_light10"
        position: Qt.vector3d(-3.2, 0, -10.6)
        eulerRotation: Qt.vector3d(0, -3, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light10"
        position: Qt.vector3d(-3.2, 0.8, -10.6)
        style: 37
    }

    Light {
        targetname: "c4a2_light11"
        position: Qt.vector3d(-0.24, -1.12, 10.56)
        style: 38
    }

    XenPlantLight {
        target: "c4a2_light11"
        position: Qt.vector3d(-0.24, -1.92, 10.56)
        eulerRotation: Qt.vector3d(0, -103, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    XenPlantLight {
        target: "c4a2_light12"
        position: Qt.vector3d(0.24, -1.92, 15.6)
        eulerRotation: Qt.vector3d(0, 50, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light12"
        position: Qt.vector3d(0.24, -1.12, 15.6)
        style: 39
    }

    Light {
        targetname: "c4a2_light13"
        position: Qt.vector3d(-9.12, -1.12, 14.24)
        style: 40
    }

    XenPlantLight {
        target: "c4a2_light13"
        position: Qt.vector3d(-9.12, -1.92, 14.24)
        eulerRotation: Qt.vector3d(0, -161, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    ChangeLevelTrigger {
        body: map.model_3
        nextMap: "c4a2a"
        landmark: "c4a2_0a"
        killtarget: "big_momma"
    }

    InfoLandmark {
        targetname: "c4a2_0a"
        position: Qt.vector3d(-7.84, -1.36, 14.96)
    }

    XenSporeMedium {
        position: Qt.vector3d(5.44, 0, -10.24)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenTree {
        position: Qt.vector3d(9.84, 0, -29.04)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    XenTree {
        position: Qt.vector3d(9.84, 0, -29.52)
        eulerRotation: Qt.vector3d(0, -36, 0)
    }

    XenTree {
        position: Qt.vector3d(9.36, 0, -29.28)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AutoTrigger {
        target: "heal_2"
        position: Qt.vector3d(16.68, -0.6, -12.12)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "heal_2"
        position: Qt.vector3d(16.36, -0.84, -11.88)
        targets: [{ name: "hs1_3", delay: 1 }, { name: "hs1_2", delay: 0.5 }, { name: "hs1_1", delay: 0 }, { name: "relay_2", delay: 2 }]
    }

    MonsterClip {
        body: map.model_6
    }

    MonsterClip {
        body: map.model_7
    }

    XenSporeSmall {
        position: Qt.vector3d(-7.68, 0, -13.28)
        eulerRotation: Qt.vector3d(0, 147, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(-6.24, 0, -14.08)
        eulerRotation: Qt.vector3d(0, -58, 0)
    }

    Trigger {
        body: map.model_8
    }

    GravityTrigger {
        body: map.model_9
        gravity: 0.6
    }

    MommaNode {
        targetname: "goose6"
        position: Qt.vector3d(-14.08, 1.28, 26.24)
    }

    MommaNode {
        targetname: "goose3"
        target: "goose4"
        position: Qt.vector3d(-7.04, 0, -22.08)
        radius: 0.96
        health: 200
        reachdelay: 5
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose1"
        target: "goose1b"
        position: Qt.vector3d(1.12, 0, -6.4)
        radius: 0.64
        reachdelay: 8
    }

    MommaNode {
        targetname: "goose2"
        target: "goose3"
        position: Qt.vector3d(5.92, 0, -16)
        radius: 0.96
        health: 200
        presequence: "angry1"
        spawnflags: 1
    }

    MonsterClip {
        body: map.model_10
    }

    MonsterClip {
        body: map.model_11
    }

    MonsterClip {
        body: map.model_12
    }

    MonsterClip {
        body: map.model_13
    }

    MonsterClip {
        body: map.model_14
    }

    MonsterClip {
        body: map.model_15
    }

    BigMomma {
        targetname: "big_momma"
        netname: "goose1"
        position: Qt.vector3d(0.8, -0.48, -3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    InfoLandmark {
        targetname: "c4a2"
        position: Qt.vector3d(-0.4, 1.28, -28.08)
    }

    ChangeLevelTrigger {
        body: map.model_16
        nextMap: "c4a1"
        landmark: "c4a2"
    }

    Light {
        targetname: "c4a2_light05"
        position: Qt.vector3d(-15.68, -1.12, 24.48)
        style: 34
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MommaNode {
        targetname: "goose4"
        target: "goose5"
        position: Qt.vector3d(1.04, -0.96, -0.08)
        radius: 0.96
        reachsequence: "breakwall"
        reachtarget: "web1"
        angle: 180
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose5"
        target: "goose5b"
        position: Qt.vector3d(1.04, -0.96, 1.76)
        radius: 0.64
        angle: 180
        spawnflags: 1
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MommaNode {
        targetname: "goose5b"
        target: "goose6"
        position: Qt.vector3d(-14.08, -1.92, 24.48)
        spawnflags: 3
    }

    MonsterClip {
        body: map.model_19
    }

    MusicTrigger {
        body: map.model_20
        health: 23
    }

    XenSporeLarge {
        position: Qt.vector3d(7.5, 0, -10.94)
        eulerRotation: Qt.vector3d(0, 4, 0)
    }

    XenSporeLarge {
        position: Qt.vector3d(-6.4, 0, -12.64)
        eulerRotation: Qt.vector3d(0, -144, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-5.12, 0.16, -14.08)
        eulerRotation: Qt.vector3d(0, -74, 0)
    }

    XenTree {
        position: Qt.vector3d(10.14, 0, -21.36)
        eulerRotation: Qt.vector3d(0, 49, 0)
    }

    XenTree {
        position: Qt.vector3d(10.34, 0, -20.78)
        eulerRotation: Qt.vector3d(0, 159, 0)
    }

    Light {
        targetname: "c4a2_light22"
        position: Qt.vector3d(-8, 1.12, -25.12)
        style: 41
    }

    XenPlantLight {
        target: "c4a2_light22"
        position: Qt.vector3d(-8, 0.32, -25.12)
        eulerRotation: Qt.vector3d(0, 154, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    XenSporeSmall {
        position: Qt.vector3d(1.84, -1.92, 14.64)
        eulerRotation: Qt.vector3d(0, 108, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(1.14, -1.92, 14.88)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(1.38, -1.92, 14.2)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    OnceTrigger {
        body: map.model_21
        target: "deathfall2"
    }

    AmbientGeneric {
        targetname: "c4a2_startaudio"
        position: Qt.vector3d(14.56, 7.2, -18.4)
        message: "nihilanth/nil_win.wav"
        soundLength: 4.8
        health: 10
        spawnflags: 1
    }

    Headcrab {
        position: Qt.vector3d(6.24, 1.12, -20)
        eulerRotation: Qt.vector3d(0, 31, 0)
    }

    Headcrab {
        position: Qt.vector3d(5.44, 1.12, -19.52)
        eulerRotation: Qt.vector3d(0, 35, 0)
    }

    HevDead {
        position: Qt.vector3d(-0.56, -1.92, 15.6)
        eulerRotation: Qt.vector3d(0, -34, 0)
        pose: 2
    }

    Battery {
        position: Qt.vector3d(-0.48, -1.52, 16.32)
    }

    EnvSound {
        position: Qt.vector3d(1.36, 1.36, -5.92)
        radius: 2.56
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(1.36, 1.36, -9.84)
        radius: 2.56
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(-1.28, 1.36, -29.28)
        radius: 2.56
        roomtype: 22
    }

    XenSporeSmall {
        position: Qt.vector3d(6.4, 0, -10.08)
        eulerRotation: Qt.vector3d(0, -71, 0)
    }

    Battery {
        position: Qt.vector3d(-2.72, 0.32, -26.56)
        eulerRotation: Qt.vector3d(0, -58, 0)
    }

    Battery {
        position: Qt.vector3d(-2.4, 0.32, -26.56)
        eulerRotation: Qt.vector3d(0, -111, 0)
    }

    Battery {
        position: Qt.vector3d(-2.56, 0.32, -26.88)
        eulerRotation: Qt.vector3d(0, 157, 0)
    }

    HevDead {
        position: Qt.vector3d(-1.92, 0, -26.24)
        eulerRotation: Qt.vector3d(0, -135, 0)
        pose: 2
    }

    InfoDecal {
        position: Qt.vector3d(-1.94, 0, -25.98)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.73, 0, -26.7)
        source: "decals/_bigblood1.png"
    }

    AmbientGeneric {
        targetname: "bm_yell"
        position: Qt.vector3d(0.32, 0.64, -8.64)
        message: "gonarch/gon_alert1.wav"
        soundLength: 2
        health: 10
        spawnflags: 49
    }

    MommaNode {
        targetname: "goose1b"
        target: "goose1c"
        position: Qt.vector3d(1.12, 0, -8)
        radius: 0.64
        reachdelay: 2
        reachsequence: "claw"
        reachtarget: "bm_yell"
    }

    MommaNode {
        targetname: "goose1c"
        target: "goose2"
        position: Qt.vector3d(0.16, 0, -23.2)
        radius: 0.64
        health: 200
        reachtarget: "bm_yell"
    }

    InfoDecal {
        position: Qt.vector3d(-0.35, -1.92, 15.58)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.95, -1.92, 15.29)
        source: "decals/_bigblood1.png"
    }

    WeaponBox {
        position: Qt.vector3d(-2.4, 0.32, -25.92)
        contents: ({ tripmineAmmo: 2, satchelAmmo: 3, egonAmmo: 37, ammoRockets: 3, ammoBolts: 11, mp5Grenades: 4, ammo357: 30 })
    }

    WeaponBox {
        position: Qt.vector3d(-1.16, -1.92, 16.16)
        contents: ({ ammoRockets: 3, mp5Grenades: 4 })
    }

    LoadSaved {
        targetname: "deathfall2"
        position: Qt.vector3d(20.56, 16.16, -6.4)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 0.5
        loadtime: 0.6
    }

    AutoTrigger {
        target: "c4a2_startaudio"
        position: Qt.vector3d(14.24, 7.2, -18.4)
        spawnflags: 1
    }

    HurtTrigger {
        body: map.model_22
        dmg: 1000
        damagetype: 32
    }

    MonsterClip {
        body: map.model_23
    }

    MonsterClip {
        body: map.model_24
    }

    MonsterClip {
        body: map.model_25
    }

    Breakable {
        body: map.model_26
        targetname: "web1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(1.12, 1.6, 1.08)
        maxs: Qt.vector3d(2.08, 2.56, 1.12)
    }

    Breakable {
        body: map.model_27
        targetname: "web1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-0.96, 1.6, 1.08)
        maxs: Qt.vector3d(0, 2.56, 1.12)
    }

    RelayTrigger {
        targetname: "web_big"
        position: Qt.vector3d(0, -0.16, 0.44)
        killtarget: "web2"
    }

    Breakable {
        body: map.model_28
        targetname: "web1d"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(2.4, 0.96, 1.08)
        maxs: Qt.vector3d(3.36, 1.76, 1.12)
    }

    Breakable {
        body: map.model_29
        targetname: "web1c"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(0.96, 0.48, 1.08)
        maxs: Qt.vector3d(1.44, 0.96, 1.12)
    }

    Breakable {
        body: map.model_30
        targetname: "web1e"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(2.24, -0.64, 1.08)
        maxs: Qt.vector3d(3.04, 0.16, 1.12)
    }

    Breakable {
        body: map.model_31
        targetname: "web1g"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-0.8, -0.32, 1.08)
        maxs: Qt.vector3d(0.16, 0.64, 1.12)
    }

    Breakable {
        body: map.model_32
        targetname: "web1f"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(0.16, 1.12, 1.08)
        maxs: Qt.vector3d(0.48, 1.44, 1.12)
    }

    MultiManager {
        targetname: "web1"
        position: Qt.vector3d(-0.16, -0.64, -0.16)
        targets: [{ name: "web_big", delay: 1 }, { name: "web1g", delay: 0.5 }, { name: "web1f", delay: 0.8 }, { name: "web1e", delay: 0.6 }, { name: "web1d", delay: 0.3 }, { name: "web1c", delay: 0.4 }, { name: "web1b", delay: 0.2 }, { name: "web1a", delay: 0 }]
    }

    Breakable {
        body: map.model_33
        targetname: "web2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-1.28, -0.96, 1.08)
        maxs: Qt.vector3d(3.68, 2.56, 1.12)
    }

    XenPlantLight {
        target: "c4a2_light07"
        position: Qt.vector3d(19.12, 0, -23.52)
        eulerRotation: Qt.vector3d(0, 150, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light07"
        position: Qt.vector3d(19.12, 0.8, -23.52)
        style: 42
    }

    AmbientGeneric {
        position: Qt.vector3d(18.68, 1.2, -21.88)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(18.36, 0.84, -21.88)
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
        position: Qt.vector3d(19, 0.36, -21.4)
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
        position: Qt.vector3d(19.16, 1.44, -22.04)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_34
        dmg: -2
    }

    Water {
        body: map.model_35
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
        mins: Qt.vector3d(17.72, 0, -22.6)
        maxs: Qt.vector3d(19.56, 0.06, -21)
    }

    MultiManager {
        targetname: "relay_2"
        position: Qt.vector3d(18.76, -0.84, -20.4)
        targets: [{ name: "heal_2", delay: 0 }]
    }

    XenSporeLarge {
        position: Qt.vector3d(-8.5, 0, -18.96)
        eulerRotation: Qt.vector3d(0, 4, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-7.2, 0, -19.1)
        eulerRotation: Qt.vector3d(0, -58, 0)
    }

    XenPlantLight {
        target: "c4a2_light20"
        position: Qt.vector3d(-4.76, 0, -19.68)
        eulerRotation: Qt.vector3d(0, 11, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light20"
        position: Qt.vector3d(-4.76, 0.8, -19.68)
        style: 43
    }

    XenSporeSmall {
        position: Qt.vector3d(-1.58, 0, -18.06)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(-0.74, 0, -18.18)
        eulerRotation: Qt.vector3d(0, -56, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-0.02, 0, -17.74)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    XenPlantLight {
        target: "c4a2_light11"
        position: Qt.vector3d(-9.28, 0, -15.82)
        eulerRotation: Qt.vector3d(0, 129, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light11"
        position: Qt.vector3d(-9.28, 0.8, -15.82)
        style: 38
    }

    XenSporeMedium {
        position: Qt.vector3d(-10.56, 0, -18.4)
        eulerRotation: Qt.vector3d(0, -58, 0)
    }

    MonsterClip {
        body: map.model_36
    }

    MonsterClip {
        body: map.model_37
    }

    MonsterClip {
        body: map.model_38
    }

    MonsterClip {
        body: map.model_39
    }

    MonsterClip {
        body: map.model_40
    }

    MonsterClip {
        body: map.model_41
    }

    MonsterClip {
        body: map.model_42
    }

    MonsterClip {
        body: map.model_43
    }

    MonsterClip {
        body: map.model_44
    }
}
