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

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a2a/maps/lightmap.png")
    }

    Assets.C4a2a_map {
        id: map
    }

    Assets.C4a2a_map_hull0 {
        id: hull
    }

    Assets.C4a2a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a2a/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(2.8, -0.28, -9.28)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    MonsterClip {
        body: map.model_1
    }

    MonsterClip {
        body: map.model_2
    }

    MonsterClip {
        body: map.model_3
    }

    MonsterClip {
        body: map.model_4
    }

    MonsterClip {
        body: map.model_5
    }

    MonsterClip {
        body: map.model_6
    }

    XenSporeSmall {
        position: Qt.vector3d(5.36, -0.64, 14.88)
        eulerRotation: Qt.vector3d(0, -11, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(4.8, -0.64, 15.44)
        eulerRotation: Qt.vector3d(0, 147, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(4.24, -0.64, 16.08)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(2.56, -0.64, 16.32)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(1.76, -0.64, 16.32)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(0.96, -0.64, 6.24)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(1.36, -0.64, 6.56)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(4.48, -0.64, 7.2)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(2.08, -0.56, 16.88)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeLarge {
        position: Qt.vector3d(-1.12, -0.64, 16.8)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-3.28, 2.56, 17.92)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-3.92, 2.56, 17.36)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(-4, 2.56, 18)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    MonsterClip {
        body: map.model_7
    }

    Light {
        targetname: "c4a2_light05"
        position: Qt.vector3d(-2.08, 0.16, -0.16)
        style: 32
    }

    XenPlantLight {
        target: "c4a2_light05"
        position: Qt.vector3d(-2.08, -0.64, -0.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light30"
        position: Qt.vector3d(4.24, 0.16, -11.28)
        style: 33
    }

    ChangeLevelTrigger {
        body: map.model_8
        nextMap: "c4a2"
        landmark: "c4a2_0a"
    }

    InfoLandmark {
        targetname: "c4a2_0a"
        position: Qt.vector3d(5.52, -0.08, -10.56)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-5, 60, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.44, -2.16, 16.68)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(-2.76, -2.36, 16.68)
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
        position: Qt.vector3d(-2.12, -2.84, 17.16)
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
        position: Qt.vector3d(-1.96, -2.08, 16.52)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_9
        dmg: -2
    }

    Water {
        body: map.model_10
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
        mins: Qt.vector3d(-3.04, -3.2, 16.16)
        maxs: Qt.vector3d(-1.44, -3.14, 17.2)
    }

    AutoTrigger {
        target: "heal_2"
        position: Qt.vector3d(-3.6, -2.52, 15.44)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "relay_2"
        position: Qt.vector3d(-3.92, -2.76, 15.2)
        targets: [{ name: "heal_2", delay: 0 }]
    }

    MultiManager {
        targetname: "heal_2"
        position: Qt.vector3d(-3.92, -2.76, 15.68)
        targets: [{ name: "hs1_3", delay: 1 }, { name: "hs1_2", delay: 0.5 }, { name: "hs1_1", delay: 0 }, { name: "relay_2", delay: 2 }]
    }

    InfoLandmark {
        targetname: "c4a2_ab"
        position: Qt.vector3d(-15.12, -6.4, 11.68)
    }

    ChangeLevelTrigger {
        body: map.model_11
        nextMap: "c4a2b"
        landmark: "c4a2_ab"
        killtarget: "big_momma"
    }

    AmbientGeneric {
        position: Qt.vector3d(7.76, 5.76, 18.48)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 5
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(7.76, 5.76, 18.16)
        message: "ambience/alienwind1.wav"
        looped: true
        health: 2
        spawnflags: 1
    }

    Train {
        body: map.model_12
        targetname: "c4a2_rocks01"
        target: "rock01a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 7
        dmg: 2000
        mins: Qt.vector3d(5.61, -0.64, -12.73)
        maxs: Qt.vector3d(9.03, 2.88, -9.19)
    }

    Train {
        body: map.model_13
        targetname: "c4a2_rocks02"
        target: "rock02a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        dmg: 2000
        mins: Qt.vector3d(3.95, -0.64, -10.08)
        maxs: Qt.vector3d(8.31, 1.76, -6.18)
    }

    Train {
        body: map.model_14
        targetname: "c4a2_rocks03"
        target: "rock03a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        dmg: 2000
        mins: Qt.vector3d(5.12, 0.96, -9.76)
        maxs: Qt.vector3d(7.52, 2.88, -7.3)
    }

    MultiManager {
        targetname: "c4a2_collapse"
        position: Qt.vector3d(0.96, 0.96, -10)
        targets: [{ name: "c4a2_crush", delay: 0.5 }, { name: "c4a2_shake", delay: 0.2 }, { name: "c4a2_rubble02", delay: 0.5 }, { name: "c4a2_rubble01", delay: 0.3 }, { name: "c4a2_rocks03", delay: 2 }, { name: "c4a2_rocks02", delay: 1.5 }, { name: "c4a2_rocks01", delay: 1 }]
    }

    Breakable {
        body: map.model_15
        targetname: "c4a2_rubble01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(3.54, 2.56, -11.79)
        maxs: Qt.vector3d(5.62, 2.88, -8.83)
    }

    Breakable {
        body: map.model_16
        targetname: "c4a2_rubble02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(6.9, 2.56, -11.79)
        maxs: Qt.vector3d(8.02, 2.88, -8.83)
    }

    HurtTrigger {
        body: map.model_17
        targetname: "c4a2_crush"
        dmg: 2000
        damagetype: 1
        spawnflags: 2
    }

    Trigger {
        body: map.model_18
    }

    MommaNode {
        targetname: "goose7"
        target: "goose7b"
        position: Qt.vector3d(-0.64, -0.64, 5.6)
        radius: 0.64
        health: 300
        presequence: "angry2"
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose6"
        target: "goose7"
        position: Qt.vector3d(-1.76, -0.64, 15.04)
        radius: 0.64
        health: 300
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose8b"
        target: "goose9"
        position: Qt.vector3d(-13.6, -0.64, 11.36)
        radius: 0.64
        presequence: "angry3"
        reachsequence: "jump"
        angle: 90
        spawnflags: 1
    }

    MonsterClip {
        body: map.model_19
    }

    MonsterClip {
        body: map.model_20
    }

    MonsterClip {
        body: map.model_21
    }

    MonsterClip {
        body: map.model_22
    }

    MommaNode {
        targetname: "goose8"
        target: "goose8b"
        position: Qt.vector3d(-4.96, -0.56, 11.36)
        radius: 0.64
        reachsequence: "breakwall"
        reachtarget: "web1"
        angle: 90
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose10"
        position: Qt.vector3d(-21.44, -4.64, 11.52)
        reachdelay: 5
        angle: 90
    }

    PushTrigger {
        brush: map.model_23
        target: "pod1_push_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 20
        mins: Qt.vector3d(2.4, -3.2, 4)
        maxs: Qt.vector3d(4.32, -1.56, 5.92)
    }

    MultipleTrigger {
        body: map.model_24
        target: "pod1_push_mm1"
        wait: 2
    }

    AmbientGeneric {
        targetname: "pod1_sound_1"
        position: Qt.vector3d(3.36, -2.6, 4.96)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 5
        spawnflags: 56
    }

    Door {
        body: map.model_25
        targetname: "pod1_pop_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 3
        lip: -0.15
        wait: 1
        spawnflags: 1
        mins: Qt.vector3d(2.4, -3, 4)
        maxs: Qt.vector3d(4.32, -2.67, 5.92)
    }

    MultiManager {
        targetname: "pod1_push_mm1"
        position: Qt.vector3d(2.01, -2.96, 3.8)
        targets: [{ name: "pod1_sound_1", delay: 0 }, { name: "pod1_pop_1", delay: 0 }]
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MommaNode {
        targetname: "goose5b"
        target: "goose5c"
        position: Qt.vector3d(-0.64, -0.64, 3.44)
        spawnflags: 1
    }

    HevDead {
        position: Qt.vector3d(2.92, -3.2, 7.72)
        eulerRotation: Qt.vector3d(0, 71, 0)
        pose: 1
    }

    Battery {
        position: Qt.vector3d(2.88, -3.16, 7.36)
        eulerRotation: Qt.vector3d(0, 134, 0)
    }

    Battery {
        position: Qt.vector3d(2.68, -3.16, 8.12)
        eulerRotation: Qt.vector3d(0, 31, 0)
    }

    PathCorner {
        targetname: "rock02b"
        target: "rock02a"
        position: Qt.vector3d(6.09, 0.56, -8.17)
        spawnflags: 1
    }

    PathCorner {
        targetname: "rock02a"
        target: "rock02b"
        position: Qt.vector3d(6.09, 4.32, -8.17)
        spawnflags: 1
    }

    PathCorner {
        targetname: "rock03b"
        target: "rock03a"
        position: Qt.vector3d(6.31, 1.76, -8.53)
        spawnflags: 1
    }

    PathCorner {
        targetname: "rock03a"
        target: "rock03b"
        position: Qt.vector3d(6.31, 4.32, -8.53)
        spawnflags: 1
    }

    PathCorner {
        targetname: "rock01a"
        target: "rock01b"
        position: Qt.vector3d(7.33, 4.32, -10.97)
        spawnflags: 1
    }

    PathCorner {
        targetname: "rock01b"
        target: "rock01a"
        position: Qt.vector3d(7.33, 1.12, -10.97)
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose9"
        target: "goose10"
        position: Qt.vector3d(-20.72, -6.72, 11.52)
        radius: 0.96
        angle: 90
        spawnflags: 3
    }

    XenTree {
        position: Qt.vector3d(5.6, -0.64, 8.64)
        eulerRotation: Qt.vector3d(0, 68, 0)
    }

    XenTree {
        position: Qt.vector3d(5.76, -0.64, 9.12)
        eulerRotation: Qt.vector3d(0, 161, 0)
    }

    XenTree {
        position: Qt.vector3d(0.8, -0.64, 3.04)
        eulerRotation: Qt.vector3d(0, 123, 0)
    }

    XenTree {
        position: Qt.vector3d(0.8, -0.64, 2.56)
        eulerRotation: Qt.vector3d(0, 30, 0)
    }

    XenTree {
        position: Qt.vector3d(-2.56, -0.64, 0.64)
        eulerRotation: Qt.vector3d(0, -55, 0)
    }

    OnceTrigger {
        body: map.model_28
        target: "deathfall2"
    }

    XenTree {
        position: Qt.vector3d(-4, -0.64, 15.84)
        eulerRotation: Qt.vector3d(0, -16, 0)
    }

    XenTree {
        position: Qt.vector3d(-3.84, -0.64, 16.32)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    MommaNode {
        targetname: "goose7b"
        target: "goose8"
        position: Qt.vector3d(6.08, -0.64, 12.96)
        radius: 0.64
        health: 300
        spawnflags: 1
    }

    MonsterMaker {
        targetname: "c4a2_headcrabs"
        position: Qt.vector3d(-1.28, -2.4, 9.52)
        eulerRotation: Qt.vector3d(0, -119, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: -1
        maxLiveChildren: 1
        delay: 5
    }

    MonsterMaker {
        targetname: "c4a2_headcrabs"
        position: Qt.vector3d(4.24, -3.04, 12.48)
        eulerRotation: Qt.vector3d(0, 73, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: -1
        maxLiveChildren: 1
        delay: 5
    }

    MultipleTrigger {
        body: map.model_29
        target: "c4a2_headcrabs_mm"
        wait: 10
    }

    MultiManager {
        targetname: "c4a2_headcrabs_mm"
        position: Qt.vector3d(1.6, -2.16, 13.28)
        targets: [{ name: "c4a2_headcrabs#1", delay: 0.5 }, { name: "c4a2_headcrabs", delay: 0 }]
    }

    EnvSound {
        position: Qt.vector3d(-0.48, 0.4, 2.96)
        radius: 2.56
        roomtype: 24
    }

    EnvSound {
        position: Qt.vector3d(-0.48, 0.4, 6.88)
        radius: 2.56
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-4.64, 0.4, 11.76)
        radius: 2.56
        roomtype: 22
    }

    MonsterMaker {
        targetname: "c4a2_headcrabs"
        position: Qt.vector3d(2.64, -3.04, 6.8)
        eulerRotation: Qt.vector3d(0, 160, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: -1
        maxLiveChildren: 1
        delay: 5
    }

    WeaponBox {
        position: Qt.vector3d(1.96, -3.16, 7.08)
        eulerRotation: Qt.vector3d(0, -40, 0)
        contents: ({ ammoRockets: 3, mp5Grenades: 4, ammoBolts: 9 })
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_31
    }

    Shake {
        targetname: "c4a2_shake"
        position: Qt.vector3d(1.28, 0.16, -9.28)
        amplitude: 4
        frequency: 128
        duration: 8
        radius: 5
    }

    EnvSound {
        position: Qt.vector3d(-7.36, 0.4, 11.68)
        radius: 2.56
        roomtype: 24
    }

    LoadSaved {
        targetname: "deathfall2"
        position: Qt.vector3d(8.48, 5.6, 16.64)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 0.5
        loadtime: 0.6
    }

    MonsterClip {
        body: map.model_32
    }

    MonsterClip {
        body: map.model_33
    }

    MonsterClip {
        body: map.model_34
    }

    MonsterClip {
        body: map.model_35
    }

    MommaNode {
        targetname: "goose5c"
        target: "goose6"
        position: Qt.vector3d(-0.64, -0.64, 4.64)
        radius: 0.64
        reachtarget: "c4a2_collapse"
        spawnflags: 1
    }

    XenSporeMedium {
        position: Qt.vector3d(14.5, -0.64, -10.64)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(15.2, -0.64, -10.88)
        eulerRotation: Qt.vector3d(0, 108, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(14.74, -0.64, -11.32)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_38
        targetname: "web1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, 1.92, 11.52)
        maxs: Qt.vector3d(-6.36, 2.56, 12.48)
    }

    Breakable {
        body: map.model_39
        targetname: "web1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, 1.92, 9.84)
        maxs: Qt.vector3d(-6.36, 2.56, 10.4)
    }

    RelayTrigger {
        targetname: "web_big"
        position: Qt.vector3d(-5.72, 0.16, 10.4)
        killtarget: "web2"
    }

    Breakable {
        body: map.model_40
        targetname: "web1d"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, 1.28, 12.8)
        maxs: Qt.vector3d(-6.36, 2.08, 13.12)
    }

    Breakable {
        body: map.model_41
        targetname: "web1c"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, 0.8, 11.36)
        maxs: Qt.vector3d(-6.36, 1.28, 11.84)
    }

    Breakable {
        body: map.model_42
        targetname: "web1e"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, -0.32, 12.16)
        maxs: Qt.vector3d(-6.36, 0.48, 12.8)
    }

    Breakable {
        body: map.model_43
        targetname: "web1g"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, 0, 10)
        maxs: Qt.vector3d(-6.36, 0.96, 10.56)
    }

    Breakable {
        body: map.model_44
        targetname: "web1f"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, 1.44, 10.56)
        maxs: Qt.vector3d(-6.36, 1.76, 10.88)
    }

    MultiManager {
        targetname: "web1"
        position: Qt.vector3d(-5.12, -0.32, 10.24)
        targets: [{ name: "web_big", delay: 1 }, { name: "web1g", delay: 0.5 }, { name: "web1f", delay: 0.8 }, { name: "web1e", delay: 0.6 }, { name: "web1d", delay: 0.3 }, { name: "web1c", delay: 0.4 }, { name: "web1b", delay: 0.2 }, { name: "web1a", delay: 0 }]
    }

    Breakable {
        body: map.model_45
        targetname: "web2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-6.4, -0.64, 9.52)
        maxs: Qt.vector3d(-6.36, 2.56, 13.44)
    }

    Door {
        body: map.model_46
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-1.44, -0.72, 9.12)
        maxs: Qt.vector3d(3.24, -0.68, 13.76)
    }

    MonsterClip {
        body: map.model_47
    }

    HurtTrigger {
        body: map.model_48
        dmg: 1000
        damagetype: 32
    }

    MonsterClip {
        body: map.model_49
    }

    MonsterClip {
        body: map.model_50
    }

    MonsterClip {
        body: map.model_51
    }

    MonsterClip {
        body: map.model_52
    }

    XenPlantLight {
        target: "c4a2_light30"
        position: Qt.vector3d(4.24, -0.64, -11.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    MonsterClip {
        body: map.model_53
    }

    MonsterClip {
        body: map.model_54
    }

    Light {
        targetname: "c4a2_light31"
        position: Qt.vector3d(4.32, -2.4, 3.68)
        style: 34
    }

    XenPlantLight {
        target: "c4a2_light31"
        position: Qt.vector3d(4.32, -3.2, 3.68)
        eulerRotation: Qt.vector3d(0, 127, 0)
        glowColor: "#ffffff"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light12"
        position: Qt.vector3d(13.6, 0.16, -9.92)
        style: 35
    }

    Breakable {
        body: map.model_55
        targetname: "c4a2_transrock2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(13.52, 2.84, -14.16)
        maxs: Qt.vector3d(14.88, 2.88, -12.8)
    }

    Breakable {
        body: map.model_56
        targetname: "c4a2_transrock3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(13.64, 3, -21.28)
        maxs: Qt.vector3d(15, 3.38, -19.92)
    }

    Breakable {
        body: map.model_57
        targetname: "c4a2_transrock1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 1
        mins: Qt.vector3d(9.84, 2.84, -11.04)
        maxs: Qt.vector3d(11.2, 2.88, -9.68)
    }

    OnceTrigger {
        body: map.model_58
        target: "c4a2_playerdie"
    }

    MultiManager {
        targetname: "c4a2_playerdie"
        position: Qt.vector3d(12.48, 1.08, -11.84)
        targets: [{ name: "c4a2_shake2", delay: 0 }, { name: "c4a2a_end", delay: 1.1 }, { name: "c4a2_transrock3", delay: 1 }, { name: "c4a2_transrock2", delay: 0.5 }, { name: "c4a2_transrock1", delay: 0.1 }]
    }

    LoadSaved {
        targetname: "c4a2a_end"
        position: Qt.vector3d(11.8, 1.16, -12.2)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 0.5
        loadtime: 0.6
    }

    Shake {
        targetname: "c4a2_shake2"
        position: Qt.vector3d(12.64, 0.16, -12.8)
        amplitude: 4
        frequency: 128
        duration: 8
        radius: 5
        spawnflags: 1
    }

    Light {
        targetname: "c4a2_light11"
        position: Qt.vector3d(13.12, 0.16, -14.96)
        style: 36
    }

    MommaNode {
        targetname: "goose5"
        target: "goose5b"
        position: Qt.vector3d(0.96, -0.64, -8.48)
        radius: 0.96
        angle: 180
        spawnflags: 1
    }

    BigMomma {
        targetname: "big_momma"
        netname: "goose5b"
        position: Qt.vector3d(-0.72, -0.64, -1.04)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 4
    }
}
