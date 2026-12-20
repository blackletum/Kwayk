import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Surface Tension"
    skyname: "desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a5e/maps/lightmap.png")
    }

    Assets.C2a5e_map {
        id: map
    }

    Assets.C2a5e_map_hull0 {
        id: hull
    }

    Assets.C2a5e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5e/meshes/solid_0_hull0_mesh.mesh")
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 45, 0)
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

    Breakable {
        body: map.model_4
        target: "agrunt_final_relays"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 400
        material: 2
        mins: Qt.vector3d(18.08, -16.96, 0)
        maxs: Qt.vector3d(18.24, -14.72, 3.52)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 45, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 45, 0)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(4.82, -22.4, 7.2)
        maxs: Qt.vector3d(6.52, -21.44, 8.9)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(5.28, -22.4, 12.32)
        maxs: Qt.vector3d(6.56, -21.76, 13.6)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(1.76, -22.4, 12.64)
        maxs: Qt.vector3d(2.72, -21.12, 13.6)
    }

    ChangeLevelTrigger {
        body: map.model_10
        nextMap: "c2a5d"
        landmark: "c2a5e"
    }

    Beam {
        position: Qt.vector3d(9.6, -3.68, 10.24)
        source: "sprites/laserbeam.png"
        lightningStart: "a_1"
        lightningEnd: "a_2"
        life: 1
        strikeTime: 200
        boltWidth: 40
        noiseAmplitude: 300
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        rendercolor: "#fa50b4"
        spawnflags: 1
    }

    EnvSound {
        position: Qt.vector3d(4, -20.64, 15.36)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-9.2, -18.8, 10.96)
        radius: 2.56
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-7.52, -20.4, 10.96)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-3.2, -13.76, -4.24)
        radius: 10.24
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-3.28, -13.76, 1.04)
        radius: 10.24
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-3.2, -13.76, 7.2)
        radius: 10.24
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(4.16, -13.76, 6.8)
        radius: 10.24
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-7.12, -13.76, 8.4)
        radius: 10.24
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(0.56, -13.76, 9.52)
        radius: 10.24
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-7.04, -17.52, 6.4)
        radius: 1.28
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-3.2, -17.52, 9.28)
        radius: 2.56
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(0.48, -17.52, 10.96)
        radius: 2.56
        roomtype: 18
    }

    InfoLandmark {
        targetname: "c2a5e/f"
        position: Qt.vector3d(24.32, -16.88, 7.84)
    }

    ChangeLevelTrigger {
        body: map.model_11
        nextMap: "c2a5f"
        landmark: "c2a5e/f"
    }

    Player {
        id: player
        position: Qt.vector3d(-11.84, -19.44, 12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "gotohere"
        position: Qt.vector3d(-14.6, -19.68, 9.08)
    }

    InfoLandmark {
        targetname: "c2a5e"
        position: Qt.vector3d(7.92, -22.32, 23.92)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ExplosiveBarrel {
        body: map.model_14
        globalname: "c2a5debar1"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_15
        globalname: "c2a5debar2"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_16
        globalname: "c2a5debar3"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_17
        globalname: "c2a5debar4"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    HurtTrigger {
        body: map.model_18
        dmg: 10
        damagetype: 2097152
    }

    Sprite {
        position: Qt.vector3d(16.6, -21.66, 24.04)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(16.68, -21.61, 24.04)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(16.76, -21.56, 24.04)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(16.72, -21.5, 23.92)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(8.92, -20.72, 24.64)
        message: "ambience/drips.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "chase_barney_wav"
        position: Qt.vector3d(14.08, -21.5, 24.96)
        message: "barney/c1a4_ba_octo3.wav"
        soundLength: 3
        health: 10
        spawnflags: 56
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 45, 0)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_32
        targetname: "building1_door_upper"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        spawnflags: 544
        mins: Qt.vector3d(-7, -16.96, 7.04)
        maxs: Qt.vector3d(-6.92, -16.08, 7.68)
    }

    Barney {
        position: Qt.vector3d(-6.56, -16.96, 4.48)
        eulerRotation: Qt.vector3d(0, -52, 0)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 11
        spawnflags: 256
        mins: Qt.vector3d(-9.44, -16.96, -4.16)
        maxs: Qt.vector3d(-8.8, -15.84, -3.52)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-8.8, -16.96, -4.16)
        maxs: Qt.vector3d(-8.16, -16.48, -2.88)
    }

    RpgclipItem {
        position: Qt.vector3d(-9.04, -16.56, -1.6)
    }

    RpgclipItem {
        position: Qt.vector3d(-9.04, -16.56, -1.44)
    }

    RpgclipItem {
        position: Qt.vector3d(-9.04, -16.56, -1.28)
    }

    RpgclipItem {
        position: Qt.vector3d(-9.04, -16.56, -1.12)
    }

    RpgclipItem {
        position: Qt.vector3d(-9.04, -16.56, -0.96)
    }

    PythonAmmoItem {
        position: Qt.vector3d(-9.04, -16.56, -0.48)
    }

    PythonAmmoItem {
        position: Qt.vector3d(-9.04, -16.56, -0.32)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.04, -16.56, 0.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.04, -16.56, 0.32)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.04, -16.56, 0.16)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.04, -16.56, 0.96)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.04, -16.56, 1.12)
    }

    GlockclipItem {
        position: Qt.vector3d(-9.04, -16.56, 1.44)
    }

    GlockclipItem {
        position: Qt.vector3d(-9.04, -16.56, 2.08)
    }

    GlockclipItem {
        position: Qt.vector3d(-9.04, -16.56, 2.24)
    }

    GlockclipItem {
        position: Qt.vector3d(-9.04, -16.56, 2.4)
    }

    BuckshotItem {
        position: Qt.vector3d(-9.04, -16.56, 3.8)
    }

    BuckshotItem {
        position: Qt.vector3d(-9.04, -16.56, 3.96)
    }

    BuckshotItem {
        position: Qt.vector3d(-9.04, -16.56, 4.12)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-9.04, -16.56, 5.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-9.04, -16.56, 4.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-9.04, -16.56, 5.28)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(-9.04, -16.56, 3.48)
    }

    GaussclipItem {
        position: Qt.vector3d(-9.04, -16.56, 2.72)
    }

    TripmineItem {
        position: Qt.vector3d(-7.44, -16.36, 0)
    }

    TripmineItem {
        position: Qt.vector3d(-7.44, -16.36, -0.16)
    }

    TripmineItem {
        position: Qt.vector3d(-7.44, -16.35, -0.32)
    }

    TripmineItem {
        position: Qt.vector3d(-7.44, -16.35, -0.48)
    }

    TripmineItem {
        position: Qt.vector3d(-7.44, -16.36, -0.96)
    }

    RpgItem {
        position: Qt.vector3d(-7.44, -16.4, -1.44)
    }

    SatchelItem {
        position: Qt.vector3d(-7.44, -16.56, 0.32)
    }

    SatchelItem {
        position: Qt.vector3d(-7.44, -16.56, 0.48)
    }

    SatchelItem {
        position: Qt.vector3d(-7.44, -16.56, 0.96)
    }

    SatchelItem {
        position: Qt.vector3d(-7.44, -16.56, 1.12)
    }

    SatchelItem {
        position: Qt.vector3d(-7.44, -16.56, 1.28)
    }

    ShotgunItem {
        position: Qt.vector3d(-7.44, -16.56, 1.68)
        eulerRotation: Qt.vector3d(0, -74, 0)
    }

    GlockItem {
        position: Qt.vector3d(-7.44, -16.56, 2.4)
        eulerRotation: Qt.vector3d(0, -74, 0)
    }

    GlockItem {
        position: Qt.vector3d(-7.44, -16.56, 2.56)
        eulerRotation: Qt.vector3d(0, -74, 0)
    }

    Mp5Item {
        position: Qt.vector3d(-7.44, -16.56, 2.88)
        eulerRotation: Qt.vector3d(0, 64, 0)
    }

    Mp5Item {
        position: Qt.vector3d(-7.44, -16.56, 4.64)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    Mp5Item {
        position: Qt.vector3d(-7.44, -16.56, 3.52)
        eulerRotation: Qt.vector3d(0, 52, 0)
    }

    Mp5Item {
        position: Qt.vector3d(-7.44, -16.56, 3.84)
        eulerRotation: Qt.vector3d(0, 64, 0)
    }

    Mp5Item {
        position: Qt.vector3d(-7.44, -16.56, 4.16)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-8.96, -16.72, 5.12)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-8.96, -16.72, 3.84)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-8.96, -16.72, 2.56)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-8.96, -16.72, 1.28)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-8.96, -16.72, 0)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-8.96, -16.72, -1.28)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-7.52, -16.72, -1.28)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-7.52, -16.72, 5.12)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-7.52, -16.72, 3.84)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-7.52, -16.72, 2.56)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-7.52, -16.72, 1.28)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "building1_weaponslights"
        position: Qt.vector3d(-7.52, -16.72, 0)
        style: 32
        spawnflags: 1
    }

    Button {
        body: map.model_37
        target: "building1_weaponslights"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 1
        sounds: 14
        spawnflags: 33
        mins: Qt.vector3d(-8.02, -16.56, 6.84)
        maxs: Qt.vector3d(-8, -16.4, 6.92)
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 11
        spawnflags: 256
        mins: Qt.vector3d(-7.68, -16.96, -4.16)
        maxs: Qt.vector3d(-7.04, -15.84, -3.52)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-7.68, -16.96, -3.52)
        maxs: Qt.vector3d(-7.04, -16.48, -2.24)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 10
        spawnflags: 256
        mins: Qt.vector3d(-9.44, -16.96, -3.36)
        maxs: Qt.vector3d(-8.8, -15.84, -2.08)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.44, -16.56, 4.88)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.44, -16.56, 5.04)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.44, -16.56, 5.2)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.44, -16.56, 5.36)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-7.44, -16.56, 5.52)
        eulerRotation: Qt.vector3d(0, 74, 0)
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    GlockclipItem {
        position: Qt.vector3d(-9.04, -16.56, 1.6)
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_47
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-1.96, -18.56, 2.76)
        maxs: Qt.vector3d(-1.92, -16.64, 3.08)
    }

    Ladder {
        brush: map.model_48
        mins: Qt.vector3d(-1.98, -15.52, 2.12)
        maxs: Qt.vector3d(-1.96, -14.72, 2.36)
    }

    Ladder {
        brush: map.model_49
        mins: Qt.vector3d(-2.28, -16.8, 4.12)
        maxs: Qt.vector3d(-1.96, -15.36, 4.2)
    }

    Rotating {
        body: map.model_50
        position: Qt.vector3d(10.88, -8.42, 10.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 60
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_51
        position: Qt.vector3d(10.88, -8.08, 10.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 60
        fanfriction: 20
        volume: 10
        spawnflags: 1
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_54
        targetname: "agrunt_breakout_kill"
        target: "agrunt_breakout_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(13.44, -16.96, 8.88)
        maxs: Qt.vector3d(17.28, -14.72, 9.04)
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MultiManager {
        targetname: "sniper_die1"
        position: Qt.vector3d(-2.88, -16.6, -7.8)
        targets: [{ name: "sniper1_die_wav", delay: 0 }, { name: "sniper1", delay: 0 }]
    }

    RelayTrigger {
        targetname: "sniper_die1"
        position: Qt.vector3d(-3.16, -16.6, -7.8)
        triggerstate: 1
        killtarget: "sniper1"
    }

    AmbientGeneric {
        targetname: "sniper1_die_wav"
        position: Qt.vector3d(-2.88, -16.6, -7.52)
        message: "hgrunt/gr_die2.wav"
        soundLength: 2.3
        health: 10
        spawnflags: 56
    }

    InfoDecal {
        targetname: "sniper1_die_wav"
        position: Qt.vector3d(-2.36, -16.67, -7.04)
        source: "decals/_bigblood2.png"
    }

    AmbientGeneric {
        targetname: "sniper1_shotwav"
        position: Qt.vector3d(-2.16, -16.72, -7.6)
        message: "ambience/rifle1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Tank {
        body: map.model_58
        targetname: "sniper1"
        target: "sniper1_shotwav"
        position: Qt.vector3d(-2.38, -16.58, -7.1)
        eulerRotation: Qt.vector3d(0, 180, 0)
        yawrate: 200
        yawrange: 65
        pitchrate: 150
        pitchrange: 30
        firerate: 2
        spritescale: 0.25
        persistence: 3
        yawtolerance: 0
        pitchtolerance: 0
        bullet: 3
        firespread: 0
        barrel: 0.28
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 19
        mins: Qt.vector3d(-0.02, -0.01, -0.3)
        maxs: Qt.vector3d(0.02, 0.08, 0.1)
    }

    Breakable {
        body: map.model_59
        target: "sniper_die1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 3
        mins: Qt.vector3d(-2.5, -16.8, -7.56)
        maxs: Qt.vector3d(-2.26, -16.28, -7.48)
    }

    Illusionary {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_61
        target: "shake_early_mm"
    }

    MultiManager {
        targetname: "shake_early_mm"
        position: Qt.vector3d(3.84, -21.6, 14.88)
        targets: [{ name: "shake_early_break6", delay: 5 }, { name: "shake_early_break5", delay: 4.7 }, { name: "shake_early_break4", delay: 4.2 }, { name: "shake_early_break3", delay: 4 }, { name: "shake_early_break2", delay: 3.5 }, { name: "shake_early_break1", delay: 3 }, { name: "shake_early_wav3", delay: 2.8 }, { name: "shake_early_mortarwav2", delay: 2.5 }, { name: "shake_early_mortarwav1", delay: 0 }]
    }

    Breakable {
        body: map.model_62
        targetname: "shake_early_break1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-0.48, -22.4, 9.12)
        maxs: Qt.vector3d(0.8, -21.72, 9.28)
    }

    Breakable {
        body: map.model_63
        targetname: "shake_early_break2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-1.6, -22.4, 9.12)
        maxs: Qt.vector3d(-0.48, -21.72, 9.28)
    }

    Breakable {
        body: map.model_64
        targetname: "shake_early_break4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-3.84, -22.4, 9.12)
        maxs: Qt.vector3d(-2.56, -21.72, 9.28)
    }

    Breakable {
        body: map.model_65
        targetname: "shake_early_break5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-5.12, -22.4, 9.12)
        maxs: Qt.vector3d(-3.84, -21.4, 9.28)
    }

    Breakable {
        body: map.model_66
        targetname: "shake_early_break6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-6.4, -22.08, 9.12)
        maxs: Qt.vector3d(-5.12, -21.08, 9.28)
    }

    Breakable {
        body: map.model_67
        targetname: "shake_early_break3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-2.56, -22.4, 9.12)
        maxs: Qt.vector3d(-1.6, -21.12, 9.44)
    }

    Explosion {
        targetname: "shake_early_break1"
        position: Qt.vector3d(0.16, -22.08, 9.44)
        magnitude: 150
    }

    Explosion {
        targetname: "shake_early_break2"
        position: Qt.vector3d(-0.96, -22.08, 9.44)
        magnitude: 150
    }

    Explosion {
        targetname: "shake_early_break3"
        position: Qt.vector3d(-2.08, -21.6, 9.76)
        magnitude: 150
    }

    Explosion {
        targetname: "shake_early_break4"
        position: Qt.vector3d(-3.2, -22.08, 9.44)
        magnitude: 150
    }

    Explosion {
        targetname: "shake_early_break5"
        position: Qt.vector3d(-4.48, -21.92, 9.44)
        magnitude: 150
    }

    Explosion {
        targetname: "shake_early_break6"
        position: Qt.vector3d(-5.76, -21.6, 9.44)
        magnitude: 150
    }

    Sprite {
        targetname: "shake_early_break1"
        position: Qt.vector3d(0.16, -21.76, 9.44)
        source: "sprites/gexplo.png"
        frameCount: 23
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "shake_early_break2"
        position: Qt.vector3d(-0.96, -21.76, 9.44)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "shake_early_break3"
        position: Qt.vector3d(-2.08, -21.28, 9.76)
        source: "sprites/eexplo.png"
        frameCount: 25
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "shake_early_break4"
        position: Qt.vector3d(-3.2, -21.76, 9.44)
        source: "sprites/dexplo.png"
        frameCount: 26
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "shake_early_break5"
        position: Qt.vector3d(-4.48, -21.6, 9.44)
        source: "sprites/cexplo.png"
        frameCount: 25
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "shake_early_break6"
        position: Qt.vector3d(-5.76, -21.28, 9.44)
        source: "sprites/gexplo.png"
        frameCount: 23
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Shake {
        targetname: "shake_early_mortarwav2"
        position: Qt.vector3d(3.84, -21.6, 14.56)
        amplitude: 16
        frequency: 255
        duration: 3
        radius: 5
    }

    AmbientGeneric {
        targetname: "shake_early_mortarwav1"
        position: Qt.vector3d(4.16, -21.6, 14.56)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "shake_early_mortarwav2"
        position: Qt.vector3d(4.48, -21.6, 14.56)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "shake_early_mortarwav2"
        position: Qt.vector3d(4.48, -21.6, 14.24)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 49
    }

    InfoDecal {
        targetname: "shake_early_break1"
        position: Qt.vector3d(0.54, -21.97, 9.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "shake_early_break1"
        position: Qt.vector3d(-0.13, -21.9, 9.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "shake_early_break2"
        position: Qt.vector3d(-0.9, -21.78, 9.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "shake_early_break3"
        position: Qt.vector3d(-1.7, -21.86, 9.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "shake_early_break3"
        position: Qt.vector3d(-2.5, -21.86, 9.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "shake_early_break4"
        position: Qt.vector3d(-3.2, -21.8, 9.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "shake_early_break5"
        position: Qt.vector3d(-4.15, -21.66, 9.12)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "shake_early_break6"
        position: Qt.vector3d(-5.42, -21.69, 9.12)
        source: "decals/_scorch2.png"
    }

    Breakable {
        body: map.model_68
        targetname: "shake_early_mortarwav2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.08, -20.48, 8.48)
        maxs: Qt.vector3d(3.04, -20.32, 9.44)
    }

    Breakable {
        body: map.model_69
        targetname: "shake_early_mortarwav2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4.64, -20.48, 10.4)
        maxs: Qt.vector3d(5.6, -20.32, 11.36)
    }

    Breakable {
        body: map.model_70
        targetname: "shake_early_mortarwav2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.72, -20.48, 11.68)
        maxs: Qt.vector3d(3.68, -20.32, 12.64)
    }

    Tank {
        body: map.model_71
        targetname: "brad_turret"
        position: Qt.vector3d(-16, -18.72, -5.83)
        eulerRotation: Qt.vector3d(0, 180, 0)
        yawrate: 40
        yawrange: 360
        pitchrate: 0
        pitchrange: 0
        firerate: 1
        spritescale: 2
        persistence: 1
        yawtolerance: 5
        pitchtolerance: 2
        bullet: 0
        firespread: 2
        barrel: 1.12
        barrely: 0
        barrelz: 0
        minRange: 1.92
        rotatesound: "ambience/turretrot1.wav"
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.46, -0.16, -0.49)
        maxs: Qt.vector3d(0.47, 0.9, 0.52)
    }

    TankMortar {
        body: map.model_72
        targetname: "brad_cannon"
        target: "brad_cannon_targ"
        position: Qt.vector3d(-16, -18.72, -5.83)
        eulerRotation: Qt.vector3d(0, 180, 0)
        yawrate: 40
        yawrange: 360
        pitchrate: 5
        pitchrange: 10
        firerate: 1
        spritescale: 2
        persistence: 1
        yawtolerance: 5
        pitchtolerance: 2
        firespread: 2
        magnitude: 100
        barrel: 1.12
        barrely: 0
        barrelz: 0
        minRange: 1.92
        spriteflash: "sprites/muzzleflash1.png"
        flashFrames: 2
        spritesmoke: "sprites/steam1.png"
        smokeFrames: 16
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.05, -0.07, -1.14)
        maxs: Qt.vector3d(0.07, 0.05, -0.43)
    }

    AmbientGeneric {
        targetname: "brad_cannon_targ"
        position: Qt.vector3d(-15.72, -18.64, -6.91)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    TrackTrain {
        body: map.model_73
        targetname: "alienship"
        target: "alienship1"
        position: Qt.vector3d(-37.27, -13.12, 39.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        height: 0.04
        wheels: 7
        bank: 25
        volume: 10
        spawnflags: 10
    }

    OnceTrigger {
        body: map.model_74
        target: "alienship"
        delay: 2
    }

    PathTrack {
        targetname: "alienship1"
        target: "alienship2"
        position: Qt.vector3d(-37.6, -12.8, 2.72)
        speed: 30
    }

    PathTrack {
        targetname: "alienship2"
        target: "alienship3"
        position: Qt.vector3d(-20.96, -14.08, -2.56)
        message: "alien_wav1"
        speed: 8
    }

    PathTrack {
        targetname: "alienship3"
        target: "alienship4"
        position: Qt.vector3d(-18.88, -14.08, -4.64)
        speed: 6
    }

    PathTrack {
        targetname: "alienship4"
        target: "alienship5"
        position: Qt.vector3d(-16.96, -15.36, -5.92)
        speed: 4
    }

    PathTrack {
        targetname: "alienship5"
        target: "alienship6"
        position: Qt.vector3d(-15.04, -16.64, -4.16)
        speed: 3
    }

    PathTrack {
        targetname: "alienship6"
        target: "alienship6a"
        position: Qt.vector3d(-15.04, -16.64, -1.92)
        message: "alienship_drop1"
        speed: 3
    }

    PathTrack {
        targetname: "alienship6a"
        target: "alienship7"
        position: Qt.vector3d(-16.32, -16.64, 0.96)
        message: "alienship_drop2"
        speed: 3
    }

    PathTrack {
        targetname: "alienship7"
        target: "alienship8"
        position: Qt.vector3d(-15.04, -17.6, 4.32)
        message: "alienship_drop3"
        speed: 6
    }

    PathTrack {
        targetname: "alienship8"
        target: "alienship9"
        position: Qt.vector3d(-10.4, -14.08, 9.12)
        speed: 8
    }

    PathTrack {
        targetname: "alienship9"
        target: "alienship10"
        position: Qt.vector3d(-4.96, -13.12, 9.6)
        speed: 10
    }

    PathTrack {
        targetname: "alienship10"
        target: "alienship11"
        position: Qt.vector3d(35.04, -13.12, 23.68)
        speed: 0.3
    }

    PathTrack {
        targetname: "alienship11"
        position: Qt.vector3d(38.4, -13.12, 25.6)
        netname: "alienship_render"
        speed: 30
    }

    Render {
        targetname: "alienship_render"
        target: "alienship"
        position: Qt.vector3d(37.12, -13.12, 26.24)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "alien_wav1"
        position: Qt.vector3d(-9.6, -19.84, 10.88)
        message: "ambience/alienflyby1.wav"
        soundLength: 7.5
        health: 10
        spawnflags: 49
    }

    MonsterMaker {
        targetname: "alienship_drop1"
        position: Qt.vector3d(-15.04, -17.12, -1.92)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "alienship_drop2"
        position: Qt.vector3d(-16.32, -17.12, 0.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "alienship_drop3"
        position: Qt.vector3d(-15.04, -18.08, 4.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "alienship_drop2"
        position: Qt.vector3d(-9.6, -19.84, 10.56)
        message: "ambience/alienflyby1.wav"
        soundLength: 7.5
        health: 10
        spawnflags: 49
    }

    TrackTrain {
        body: map.model_75
        targetname: "plane1"
        target: "plane1a"
        position: Qt.vector3d(-34, -11.76, 39.35)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 18
        height: 0.04
        wheels: 0.5
        bank: 10
        volume: 10
        spawnflags: 8
    }

    PathTrack {
        targetname: "plane1a"
        target: "plane1b"
        position: Qt.vector3d(-16, -12.16, -33.6)
        message: "plane1_wav"
        speed: 18
    }

    PathTrack {
        targetname: "plane1b"
        target: "plane1c"
        position: Qt.vector3d(-16.08, -12.16, 33.68)
        speed: 3
    }

    PathTrack {
        targetname: "plane1c"
        position: Qt.vector3d(-12.88, -12.16, 39.44)
        netname: "plane1_render"
        speed: 3
    }

    Render {
        targetname: "plane1_render"
        target: "plane1"
        position: Qt.vector3d(-13.68, -13.12, 38.8)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    OnceTrigger {
        body: map.model_76
        target: "plane1_mm"
        delay: 10
    }

    AmbientGeneric {
        targetname: "plane1"
        position: Qt.vector3d(-9.6, -19.84, 11.52)
        message: "ambience/jetflyby1.wav"
        soundLength: 7.7
        health: 10
        spawnflags: 49
    }

    MultiManager {
        targetname: "plane1_mm"
        position: Qt.vector3d(-9.6, -19.84, 11.68)
        targets: [{ name: "plane1_expl10", delay: 3.8 }, { name: "plane1_expl9", delay: 3.6 }, { name: "plane1_expl8", delay: 3.4 }, { name: "plane1_expl7", delay: 3.2 }, { name: "plane1_expl6", delay: 3 }, { name: "plane1_expl5", delay: 2.8 }, { name: "plane1_expl4", delay: 2.6 }, { name: "plane1_expl3", delay: 2.4 }, { name: "plane1_expl2", delay: 2.2 }, { name: "plane1_expl1", delay: 2 }, { name: "plane1", delay: 0 }]
        spawnflags: 49
    }

    Explosion {
        targetname: "plane1_expl1"
        position: Qt.vector3d(-16.96, -19.2, -4.16)
        magnitude: 300
        spawnflags: 61
    }

    Shake {
        targetname: "plane1_expl1"
        position: Qt.vector3d(-16.96, -19.68, -4.16)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "plane1_expl2"
        position: Qt.vector3d(-15.04, -19.68, -2.24)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl2"
        position: Qt.vector3d(-15.04, -19.2, -2.24)
        magnitude: 200
        spawnflags: 60
    }

    Shake {
        targetname: "plane1_expl3"
        position: Qt.vector3d(-16.96, -19.68, -0.32)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl3"
        position: Qt.vector3d(-16.96, -19.2, -0.32)
        magnitude: 300
        spawnflags: 60
    }

    Shake {
        targetname: "plane1_expl4"
        position: Qt.vector3d(-15.04, -19.68, 1.6)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl4"
        position: Qt.vector3d(-15.04, -19.2, 1.6)
        magnitude: 200
        spawnflags: 60
    }

    Shake {
        targetname: "plane1_expl5"
        position: Qt.vector3d(-16.96, -19.68, 3.52)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl5"
        position: Qt.vector3d(-16.96, -19.2, 3.52)
        magnitude: 300
        spawnflags: 60
    }

    Shake {
        targetname: "plane1_expl6"
        position: Qt.vector3d(-15.04, -19.68, 5.44)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl6"
        position: Qt.vector3d(-15.04, -19.2, 5.44)
        magnitude: 200
        spawnflags: 60
    }

    Shake {
        targetname: "plane1_expl7"
        position: Qt.vector3d(-16.96, -19.68, 7.36)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl7"
        position: Qt.vector3d(-16.96, -19.2, 7.36)
        magnitude: 300
        spawnflags: 60
    }

    Shake {
        targetname: "plane1_expl8"
        position: Qt.vector3d(-15.04, -19.68, 9.28)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl8"
        position: Qt.vector3d(-15.04, -19.2, 9.28)
        magnitude: 200
        spawnflags: 60
    }

    Sprite {
        targetname: "plane1_expl1"
        position: Qt.vector3d(-16.96, -18.88, -4.16)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "plane1_expl2"
        position: Qt.vector3d(-15.04, -18.88, -2.24)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "plane1_expl3"
        position: Qt.vector3d(-16.96, -18.88, -0.32)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "plane1_expl4"
        position: Qt.vector3d(-15.04, -18.88, 1.6)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "plane1_expl5"
        position: Qt.vector3d(-16.96, -18.88, 3.52)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "plane1_expl6"
        position: Qt.vector3d(-15.04, -18.88, 5.44)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "plane1_expl7"
        position: Qt.vector3d(-16.96, -18.88, 7.36)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "plane1_expl8"
        position: Qt.vector3d(-15.04, -18.88, 9.28)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Shake {
        targetname: "plane1_expl9"
        position: Qt.vector3d(-16.96, -19.68, 11.2)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl9"
        position: Qt.vector3d(-16.96, -19.2, 11.2)
        magnitude: 200
        spawnflags: 60
    }

    Sprite {
        targetname: "plane1_expl9"
        position: Qt.vector3d(-16.96, -18.88, 11.2)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Shake {
        targetname: "plane1_expl10"
        position: Qt.vector3d(-15.04, -19.68, 12.64)
        amplitude: 13
        frequency: 255
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "plane1_expl10"
        position: Qt.vector3d(-15.04, -19.2, 12.64)
        magnitude: 200
        spawnflags: 60
    }

    Sprite {
        targetname: "plane1_expl10"
        position: Qt.vector3d(-15.04, -18.88, 12.64)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    InfoDecal {
        targetname: "plane1_expl1"
        position: Qt.vector3d(-16.91, -19.84, -4.12)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl2"
        position: Qt.vector3d(-15.04, -19.84, -2.25)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl3"
        position: Qt.vector3d(-16.95, -19.84, -0.33)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl4"
        position: Qt.vector3d(-15.04, -19.84, 1.59)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl5"
        position: Qt.vector3d(-16.95, -19.84, 3.51)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl6"
        position: Qt.vector3d(-15.04, -19.84, 5.43)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl7"
        position: Qt.vector3d(-16.95, -19.84, 7.35)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl8"
        position: Qt.vector3d(-15.04, -19.84, 9.27)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl9"
        position: Qt.vector3d(-16.95, -19.84, 11.19)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "plane1_expl10"
        position: Qt.vector3d(-15.04, -19.84, 12.63)
        source: "decals/_scorch1.png"
    }

    OnceTrigger {
        body: map.model_77
        target: "exit_turrets"
    }

    RotatingDoor {
        body: map.model_78
        targetname: "sniperally_rotdoors"
        position: Qt.vector3d(-3.84, -17.92, 7.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 135
        speed: 200
        wait: -1
        movesnd: 9
        lockedSound: 12
        spawnflags: 528
    }

    RotatingDoor {
        body: map.model_79
        targetname: "sniperally_rotdoors"
        position: Qt.vector3d(-2.56, -17.92, 7.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 135
        speed: 200
        wait: -1
        movesnd: 9
        lockedSound: 12
        spawnflags: 530
    }

    OnceTrigger {
        body: map.model_80
        target: "sniperally_rotdoors"
    }

    RotatingDoor {
        body: map.model_81
        targetname: "sniperally_rotdoor"
        position: Qt.vector3d(-1.92, -17.92, -2.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 165
        speed: 300
        wait: -1
        movesnd: 9
        lockedSound: 12
        spawnflags: 562
    }

    OnceTrigger {
        body: map.model_82
        target: "sniperally_rotdoor"
    }

    OnceTrigger {
        body: map.model_83
        target: "fescape_mm"
    }

    Shake {
        targetname: "fescape_shake"
        position: Qt.vector3d(-2.8, -17.76, -0.4)
        amplitude: 16
        frequency: 255
        duration: 3
        radius: 5
        spawnflags: 1
    }

    MultiManager {
        targetname: "fescape_mm"
        position: Qt.vector3d(-3.2, -17.28, -0.32)
        targets: [{ name: "fescape_second_wav2#1", delay: 16 }, { name: "fescape_second_wav2", delay: 8 }, { name: "fescape_second_shake", delay: 6 }, { name: "fescape_second_sprite", delay: 6 }, { name: "fescape_second_wav", delay: 6 }, { name: "fescape_breaks4", delay: 14 }, { name: "fescape_breaks3", delay: 10 }, { name: "fescape_breaks2", delay: 7.5 }, { name: "fescape_sprite1", delay: 2.5 }, { name: "fescape_breaks", delay: 3 }, { name: "fescape_shake", delay: 2.5 }, { name: "fescape_mortarwav2", delay: 2.5 }, { name: "fescape_mortarwav1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "fescape_mortarwav2"
        position: Qt.vector3d(-2.16, -17.76, -0.4)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "fescape_mortarwav1"
        position: Qt.vector3d(-2.48, -17.76, -0.4)
        message: "weapons/mortar.wav"
        soundLength: 2.4
        health: 10
        spawnflags: 49
    }

    Sprite {
        targetname: "fescape_sprite1"
        position: Qt.vector3d(-1.12, -10.24, -1.28)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Breakable {
        body: map.model_84
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.28, -15.04, -5.12)
        maxs: Qt.vector3d(-0.64, -14.88, -3.84)
    }

    Breakable {
        body: map.model_85
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.6, -15.04, -1.28)
        maxs: Qt.vector3d(2.24, -14.88, 0)
    }

    Breakable {
        body: map.model_86
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.6, -15.04, -7.04)
        maxs: Qt.vector3d(2.24, -14.88, -5.76)
    }

    Breakable {
        body: map.model_87
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.48, -15.04, -6.24)
        maxs: Qt.vector3d(0.16, -14.88, -4.96)
    }

    Breakable {
        body: map.model_88
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.16, -15.04, -3.36)
        maxs: Qt.vector3d(0.48, -14.88, -2.08)
    }

    Breakable {
        body: map.model_89
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-2.56, -17, 1.92)
        maxs: Qt.vector3d(-1.93, -16.64, 5.08)
    }

    RotatingDoor {
        body: map.model_90
        targetname: "fescape_breaks"
        position: Qt.vector3d(-2.32, -15.6, 2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        speed: 20
        wait: -1
        stopsnd: 6
        spawnflags: 162
    }

    RotatingDoor {
        body: map.model_91
        targetname: "fescape_breaks"
        position: Qt.vector3d(-2.24, -16.88, 5.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 65
        speed: 100
        wait: -1
        stopsnd: 6
        spawnflags: 160
    }

    Breakable {
        body: map.model_92
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.56, -15.84, 1.92)
        maxs: Qt.vector3d(-1.92, -15.68, 5.12)
    }

    Breakable {
        body: map.model_93
        targetname: "fescape_breaks2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.6, -14.4, -1.28)
        maxs: Qt.vector3d(2.24, -14.24, 0)
    }

    Breakable {
        body: map.model_94
        targetname: "fescape_breaks2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.16, -14.4, -3.36)
        maxs: Qt.vector3d(0.48, -14.24, -2.08)
    }

    Breakable {
        body: map.model_95
        targetname: "fescape_breaks3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.28, -15.04, -4.32)
        maxs: Qt.vector3d(1.92, -14.88, -3.04)
    }

    Breakable {
        body: map.model_96
        targetname: "fescape_breaks4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.4, -15.04, -1.28)
        maxs: Qt.vector3d(3.04, -14.88, 0)
    }

    AmbientGeneric {
        targetname: "fescape_second_wav"
        position: Qt.vector3d(-2.16, -17.76, -0.08)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 49
    }

    Sprite {
        targetname: "fescape_second_sprite"
        position: Qt.vector3d(-3.2, -10.24, 8.64)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Shake {
        targetname: "fescape_second_shake"
        position: Qt.vector3d(-2.48, -17.76, -0.08)
        amplitude: 16
        frequency: 255
        duration: 5
        radius: 5
        spawnflags: 1
    }

    Fade {
        targetname: "fescape_shake"
        position: Qt.vector3d(-2.48, -17.76, 0.24)
        rendercolor: "#ffffff"
        renderamt: 255
        holdtime: 0
        duration: 0.3
        spawnflags: 1
    }

    Speaker {
        position: Qt.vector3d(-12.16, -18.56, 11.2)
        health: 10
        phrases: [
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.6 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.6 },
            { record: "ambience/alienflyby1.wav", length: 7.5, volume: 0.6 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.6 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.6 },
            { record: "agrunt/ag_fire1.wav", length: 0.5, volume: 0.4 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.6 }
        ]
    }

    Breakable {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-8.52, -18.56, 3.2)
        maxs: Qt.vector3d(-7.48, -18.15, 3.84)
    }

    Breakable {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-7.52, -18.55, 1.64)
        maxs: Qt.vector3d(-6.88, -18.14, 2.84)
    }

    Breakable {
        body: map.model_99
        target: "radiosound1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 6
        mins: Qt.vector3d(-5.88, -18.24, 0.6)
        maxs: Qt.vector3d(-5.64, -17.3, 0.92)
    }

    AmbientGeneric {
        targetname: "radiosound1"
        position: Qt.vector3d(-6.08, -18.08, 0.76)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Breakable {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 55
        material: 1
        spawnobject: 1
        spawnflags: 128
        mins: Qt.vector3d(-9.44, -18.56, 0)
        maxs: Qt.vector3d(-8.8, -17.92, 0.64)
    }

    Pushable {
        body: map.model_101
        mins: Qt.vector3d(-0.32, -0.48, -0.24)
        maxs: Qt.vector3d(0.32, 0.48, 0.24)
    }

    Pushable {
        body: map.model_102
        mins: Qt.vector3d(-0.32, -0.48, -0.48)
        maxs: Qt.vector3d(0.32, 0.48, 0.48)
    }

    ScriptedSequence {
        target: "building1_door_upper"
        position: Qt.vector3d(-6.72, -16.96, 7.48)
        entity: "monster_barney"
        play: "intropush"
        moveTo: 1
        radius: 1.92
        angle: 90
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "building1_door_upper"
        position: Qt.vector3d(-9.12, -16.96, 7.36)
        entity: "monster_barney"
        moveTo: 2
        radius: 5.12
        angle: 337
    }

    HumanGrunt {
        netname: "squad_maproom"
        position: Qt.vector3d(-7.2, -18.56, 4.64)
        eulerRotation: Qt.vector3d(0, -52, 0)
        weapons: 10
        spawnflags: 35
    }

    HumanGrunt {
        netname: "squad_maproom"
        position: Qt.vector3d(-8.96, -18.56, 1.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
        weapons: 10
        spawnflags: 3
    }

    Speaker {
        position: Qt.vector3d(-3.2, -16.48, -1.28)
        health: 10
        phrases: [
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.6 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.6 },
            { record: "ambience/alienflyby1.wav", length: 7.5, volume: 0.6 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.6 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.6 },
            { record: "agrunt/ag_fire1.wav", length: 0.5, volume: 0.4 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.6 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-10.72, -16.48, -3.36)
        health: 10
        phrases: [
            { record: "ambience/mgun_burst3.wav", length: 0.8, volume: 0.6 },
            { record: "ambience/rifle1.wav", length: 1.1, volume: 0.6 },
            { record: "ambience/alienflyby1.wav", length: 7.5, volume: 0.6 },
            { record: "ambience/biggun3.wav", length: 2.6, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/jetflyby1.wav", length: 7.7, volume: 0.6 },
            { record: "ambience/mgun_burst4.wav", length: 2.8, volume: 0.6 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/biggun2.wav", length: 2, volume: 0.6 },
            { record: "ambience/mgun_burst1.wav", length: 3.5, volume: 0.6 },
            { record: "agrunt/ag_fire1.wav", length: 0.5, volume: 0.4 },
            { record: "ambience/distantmortar1.wav", length: 2.1 },
            { record: "ambience/mgun_burst2.wav", length: 1.8, volume: 0.6 }
        ]
    }

    HumanGrunt {
        netname: "squad_brknbldngfloor"
        position: Qt.vector3d(0.64, -18.56, -5.12)
        eulerRotation: Qt.vector3d(0, -172, 0)
        weapons: 5
        spawnflags: 35
    }

    HumanGrunt {
        netname: "squad_brknbldngfloor"
        position: Qt.vector3d(2.4, -18.56, -0.48)
        eulerRotation: Qt.vector3d(0, 43, 0)
        spawnflags: 3
    }

    AlienGrunt {
        targetname: "agrunt1"
        position: Qt.vector3d(14.56, -16.48, 10.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 512
    }

    AlienGrunt {
        targetname: "agrunt3"
        position: Qt.vector3d(16.16, -16.48, 10.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 512
    }

    Door {
        body: map.model_103
        targetname: "brad_mover"
        netname: "brad_mover_relay"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2
        lip: -2.56
        wait: -1
        dmg: 10000
        movesnd: 1
        spawnflags: 553
        mins: Qt.vector3d(-16.67, -19.84, -7.28)
        maxs: Qt.vector3d(-15.36, -17.82, -4.64)
    }

    RelayTrigger {
        targetname: "brad_mover_relay"
        target: "brad_fadein"
        position: Qt.vector3d(-14.72, -19.36, -6.4)
        triggerstate: 1
        killtarget: "brad_mover"
    }

    Render {
        targetname: "brad_fadein"
        target: "brad_cannon"
        position: Qt.vector3d(-14.4, -19.36, -5.92)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "brad_fadein"
        target: "brad_rocket"
        position: Qt.vector3d(-14.4, -19.36, -6.24)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "brad_fadein"
        target: "brad_turret"
        position: Qt.vector3d(-14.4, -19.36, -6.56)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Breakable {
        body: map.model_104
        targetname: "brad_mover"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-17.12, -19.84, -8.72)
        maxs: Qt.vector3d(-14.72, -18.24, -8.64)
    }

    RelayTrigger {
        targetname: "plane1_expl6"
        target: "brad_mover"
        position: Qt.vector3d(-14.88, -19.36, -8.32)
        triggerstate: 1
    }

    Render {
        targetname: "brad_fadein"
        target: "brad_body"
        position: Qt.vector3d(-14.4, -19.36, -5.6)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    RelayTrigger {
        targetname: "brad_fadein"
        target: "brad_cannon"
        position: Qt.vector3d(-13.92, -19.36, -5.92)
        triggerstate: 1
        delay: 0.5
    }

    RelayTrigger {
        targetname: "brad_fadein"
        target: "brad_turret"
        position: Qt.vector3d(-13.92, -19.36, -6.56)
        triggerstate: 1
        delay: 0.5
    }

    HumanGrunt {
        targetname: "brad_grunt1"
        netname: "squad_brad"
        position: Qt.vector3d(-16.88, -19.64, -13.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        targetname: "brad_grunt2"
        netname: "squad_brad"
        position: Qt.vector3d(-15.04, -19.64, -13.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "brad_grunt_idles"
        target: "brad_grunt_acts"
        position: Qt.vector3d(-15.04, -19.84, -13.44)
        entity: "brad_grunt2"
        idle: "combatidle"
        moveTo: 4
        radius: 5.12
        angle: 0
        spawnflags: 32
    }

    ScriptedSequence {
        targetname: "brad_grunt_idles"
        target: "brad_grunt_acts"
        position: Qt.vector3d(-16.88, -19.84, -13.44)
        entity: "brad_grunt1"
        idle: "combatidle"
        moveTo: 4
        radius: 5.12
        angle: 180
        spawnflags: 32
    }

    RelayTrigger {
        targetname: "brad_mover_relay"
        target: "brad_grunt_idles"
        position: Qt.vector3d(-13.92, -19.36, -6.88)
        triggerstate: 1
    }

    ScriptedSequence {
        targetname: "brad_grunt_acts"
        position: Qt.vector3d(-15.12, -19.84, -8.08)
        entity: "brad_grunt2"
        moveTo: 2
        radius: 5.12
        angle: 194
        spawnflags: 64
    }

    ScriptedSequence {
        targetname: "brad_grunt_acts"
        position: Qt.vector3d(-16.8, -19.84, -8)
        entity: "brad_grunt1"
        moveTo: 2
        radius: 5.12
        angle: 180
        spawnflags: 64
    }

    WallToggle {
        body: map.model_105
        targetname: "plane1_expl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-16.96, -19.84, -8.48)
        maxs: Qt.vector3d(-14.32, -19.12, -4)
    }

    Illusionary {
        body: map.model_106
        targetname: "illusboxes"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RelayTrigger {
        targetname: "plane1_expl1"
        position: Qt.vector3d(-16.96, -19.36, -6.24)
        triggerstate: 1
        killtarget: "illusboxes"
    }

    AmbientGeneric {
        targetname: "brad_rocket_targ"
        position: Qt.vector3d(-16.24, -18.64, -6.88)
        message: "weapons/mortarhit.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 49
    }

    Breakable {
        body: map.model_107
        target: "brad_break_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 500
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-16.56, -18.96, -6.4)
        maxs: Qt.vector3d(-15.44, -18.56, -5.28)
    }

    MultiManager {
        targetname: "brad_break_mm"
        position: Qt.vector3d(-13.68, -18.64, -4.72)
        targets: [{ name: "brad_break_wreck", delay: 0 }, { name: "brad_break_explo", delay: 0 }, { name: "brad_cannon", delay: 0 }, { name: "brad_turret", delay: 0 }, { name: "brad_break_sprite", delay: 0 }, { name: "brad_break_shake", delay: 0 }, { name: "brad_break_relays", delay: 0.2 }]
    }

    RelayTrigger {
        targetname: "brad_break_relays"
        target: "brad_grunt_idles"
        position: Qt.vector3d(-13.36, -18.64, -5.2)
        triggerstate: 1
        killtarget: "brad_cannon"
    }

    RelayTrigger {
        targetname: "brad_break_relays"
        target: "brad_turret"
        position: Qt.vector3d(-13.36, -18.64, -4.88)
        triggerstate: 1
        killtarget: "brad_turret"
        delay: 0.5
    }

    Shake {
        targetname: "brad_break_shake"
        position: Qt.vector3d(-13.04, -18.64, -4.24)
        amplitude: 8
        frequency: 2.5
        duration: 2
        radius: 10.24
    }

    Sprite {
        targetname: "brad_break_sprite"
        position: Qt.vector3d(-16, -18.4, -4.96)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "brad_break_sprite"
        position: Qt.vector3d(-16, -18.4, -6.72)
        source: "sprites/cexplo.png"
        frameCount: 25
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "brad_break_shake"
        position: Qt.vector3d(-16, -18.4, -5.68)
        message: "ambience/explode.wav"
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "brad_mover"
        position: Qt.vector3d(-15.44, -18.64, -7.76)
        amplitude: 8
        frequency: 2.5
        duration: 2
        radius: 10.24
    }

    Explosion {
        targetname: "brad_mover"
        position: Qt.vector3d(-15.92, -18.96, -8.24)
        magnitude: 150
    }

    Breakable {
        body: map.model_108
        targetname: "plane1_expl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-15.28, -19.84, -7.04)
        maxs: Qt.vector3d(-14.32, -18.88, -6.08)
    }

    Breakable {
        body: map.model_109
        targetname: "plane1_expl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-16, -19.84, -4.56)
        maxs: Qt.vector3d(-15.28, -19.12, -3.84)
    }

    Breakable {
        body: map.model_110
        targetname: "plane1_expl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-17.76, -19.84, -5.44)
        maxs: Qt.vector3d(-16.8, -18.88, -4.48)
    }

    Breakable {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-6.4, -18.56, 11.52)
        maxs: Qt.vector3d(-5.76, -17.44, 12.8)
    }

    Breakable {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-6.4, -18.56, 10.88)
        maxs: Qt.vector3d(-5.76, -18.08, 11.52)
    }

    Breakable {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-8.16, -18.56, 12.16)
        maxs: Qt.vector3d(-6.88, -18.08, 12.8)
    }

    Breakable {
        body: map.model_114
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-7.36, -18.56, 10.4)
        maxs: Qt.vector3d(-6.72, -18.08, 11.04)
    }

    Breakable {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-6.72, -18.56, 9.6)
        maxs: Qt.vector3d(-6.08, -17.44, 10.24)
    }

    AmbientGeneric {
        targetname: "fescape_second_wav2"
        position: Qt.vector3d(-2.16, -17.76, -0.72)
        message: "ambience/rocketrumble1.wav"
        looped: true
        health: 10
        fadeout: 50
        spawnflags: 17
    }

    MultiManager {
        targetname: "agrunt_breakout_mm"
        position: Qt.vector3d(15.36, -15.84, 9.6)
        targets: [{ name: "agrunt_breakout_door", delay: 0 }, { name: "agrunt_breakout_idles", delay: 0.2 }, { name: "agrunt_breakout_shots", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_116
        target: "agrunt_breakout_relay"
        delay: 1
    }

    ScriptedSequence {
        targetname: "agrunt_breakout_idles"
        target: "agrunt_breakout_act1"
        position: Qt.vector3d(14.56, -16.96, 10.08)
        entity: "agrunt1"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "agrunt_breakout_idles"
        target: "agrunt_breakout_act3"
        position: Qt.vector3d(16.16, -16.96, 10.08)
        entity: "agrunt3"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "agrunt_final_act1"
        position: Qt.vector3d(12.8, -16.96, 5.76)
        entity: "agrunt5"
        moveTo: 2
        radius: 5.12
        angle: 42
        spawnflags: 96
    }

    AmbientGeneric {
        targetname: "brad_mover"
        position: Qt.vector3d(-16.32, -18.88, -7.52)
        message: "ambience/tankdrivein2.wav"
        soundLength: 9.2
        health: 10
        spawnflags: 56
    }

    AlienGrunt {
        targetname: "agrunt4"
        position: Qt.vector3d(-3.2, -18.56, 8.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 640
    }

    ScriptedSequence {
        targetname: "agrunt_lower_idle"
        target: "agrunt_lower_act"
        position: Qt.vector3d(-3.2, -18.56, 8.64)
        entity: "agrunt4"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 180
    }

    ScriptedSequence {
        targetname: "agrunt_lower_act"
        position: Qt.vector3d(1.12, -18.56, 10.88)
        entity: "agrunt4"
        moveTo: 2
        radius: 5.12
        angle: 266
    }

    OnceTrigger {
        body: map.model_117
        target: "agrunt_lower_idle"
    }

    Sprite {
        targetname: "agrunt_final_relays"
        position: Qt.vector3d(17.28, -14.72, 1.76)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 10
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "agrunt_final_relays"
        position: Qt.vector3d(17.28, -15.84, 2.08)
        message: "weapons/explode4.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "agrunt_final_relays"
        position: Qt.vector3d(17.28, -15.84, 2.24)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 49
    }

    Wall {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ExplosiveBarrel {
        body: map.model_120
        globalname: "c2a5debar1"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_121
        globalname: "c2a5debar2"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_122
        globalname: "c2a5debar1"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_123
        globalname: "c2a5debar2"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_124
        globalname: "c2a5debar1"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_125
        globalname: "c2a5debar2"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_126
        globalname: "c2a5debar1"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_127
        globalname: "c2a5debar2"
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    HumanGrunt {
        position: Qt.vector3d(22.4, -27.68, -32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(21.28, -27.68, -32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        weapons: 3
    }

    OnceTrigger {
        body: map.model_128
        target: "osprey_mm"
        delay: 2
    }

    MultiManager {
        targetname: "osprey_mm"
        position: Qt.vector3d(3.84, -16.48, -8.32)
        targets: [{ name: "osprey1", delay: 0 }, { name: "ospreymen_hurt", delay: 2 }]
    }

    ArmorCharger {
        body: map.model_129
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(1.04, -18.24, 15.36)
        maxs: Qt.vector3d(1.36, -17.76, 15.44)
    }

    HealthCharger {
        body: map.model_130
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(0.56, -18.24, 15.36)
        maxs: Qt.vector3d(0.88, -17.76, 15.44)
    }

    Breakable {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-0.96, -18.56, 16.64)
        maxs: Qt.vector3d(-0.32, -18.08, 17.28)
    }

    Breakable {
        body: map.model_132
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 7
        spawnflags: 256
        mins: Qt.vector3d(-0.88, -18.56, 16)
        maxs: Qt.vector3d(-0.24, -18.08, 16.64)
    }

    Breakable {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 18
        spawnflags: 256
        mins: Qt.vector3d(-0.96, -18.56, 15.36)
        maxs: Qt.vector3d(-0.32, -17.6, 16)
    }

    Door {
        body: map.model_134
        targetname: "secret_door_lower"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        spawnflags: 32
        mins: Qt.vector3d(1.92, -18.56, 12.84)
        maxs: Qt.vector3d(2.56, -17.52, 12.92)
    }

    ScriptedSequence {
        target: "secret_door_lower"
        position: Qt.vector3d(2.36, -18.56, 12.61)
        entity: "monster_barney"
        play: "intropush"
        moveTo: 1
        radius: 1.92
        angle: 180
        spawnflags: 64
    }

    Door {
        body: map.model_135
        targetname: "secret_door_upper"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        spawnflags: 32
        mins: Qt.vector3d(-0.64, -16.96, 12.84)
        maxs: Qt.vector3d(0, -15.92, 12.92)
    }

    OnceTrigger {
        body: map.model_136
        target: "secret_door_upper"
    }

    ScriptedSequence {
        targetname: "agrunt_final_idles"
        target: "agrunt_final_act1"
        position: Qt.vector3d(20.64, -16.96, 2.48)
        entity: "agrunt5"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "agrunt_final_idles"
        target: "agrunt_final_act2"
        position: Qt.vector3d(20.64, -16.96, 0.92)
        entity: "agrunt6"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 90
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "agrunt_breakout_act1"
        position: Qt.vector3d(13.76, -16.96, 6.08)
        entity: "agrunt1"
        moveTo: 2
        radius: 5.12
        angle: 127
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "agrunt_final_act2"
        position: Qt.vector3d(11.36, -16.96, 3.36)
        entity: "agrunt6"
        moveTo: 2
        radius: 5.12
        angle: 113
        spawnflags: 96
    }

    RelayTrigger {
        targetname: "agrunt_final_relays"
        target: "agrunt_final_idles"
        position: Qt.vector3d(18.72, -16.64, 3.12)
        triggerstate: 1
        delay: 1
    }

    Breakable {
        body: map.model_137
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 55
        rendermode: 5
        renderamt: 32
        mins: Qt.vector3d(-8.64, -16.64, -5.88)
        maxs: Qt.vector3d(-7.04, -15.84, -5.8)
    }

    Breakable {
        body: map.model_138
        targetname: "fescape_breaks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 55
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.64, -16.64, -6.08)
        maxs: Qt.vector3d(-7.04, -15.84, -5.92)
    }

    Breakable {
        body: map.model_139
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 16
        spawnflags: 256
        mins: Qt.vector3d(3.2, -21.88, 17.36)
        maxs: Qt.vector3d(3.84, -21.4, 18)
    }

    Sentry {
        position: Qt.vector3d(3.52, -21.88, 17.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 545
    }

    Breakable {
        body: map.model_140
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        mins: Qt.vector3d(-9.44, -16.96, -5.6)
        maxs: Qt.vector3d(-9.1, -15.92, -4.6)
    }

    WallToggle {
        body: map.model_141
        targetname: "brad_body"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-16.67, -19.84, -7.28)
        maxs: Qt.vector3d(-15.36, -18.87, -4.64)
    }

    WallToggle {
        body: map.model_142
        targetname: "brad_break_wreck"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-16.48, -18.88, -6.32)
        maxs: Qt.vector3d(-15.52, -18.64, -5.36)
    }

    Shake {
        targetname: "brad_break_explo"
        position: Qt.vector3d(-13.36, -19.28, -4.24)
        amplitude: 10
        frequency: 255
        duration: 2
        radius: 5
    }

    Sprite {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-15.84, -18.79, -5.6)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 13
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-16.32, -18.79, -5.92)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 12
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-15.8, -18.79, -6.08)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    ScriptedSequence {
        targetname: "agrunt_breakout_act3"
        position: Qt.vector3d(16.48, -16.96, 4.32)
        entity: "agrunt3"
        moveTo: 2
        radius: 5.12
        angle: 18
        spawnflags: 96
    }

    AmbientGeneric {
        targetname: "howie_yowie"
        position: Qt.vector3d(-1.05, -16.57, 11.94)
        message: "ambience/biggun3.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 56
    }

    TankMortar {
        body: map.model_143
        targetname: "howie"
        target: "howie_yowie"
        position: Qt.vector3d(-1.42, -16.57, 10.72)
        eulerRotation: Qt.vector3d(0, -87, 0)
        yawrate: 20
        yawrange: 40
        pitchrate: 0
        pitchrange: 0
        firerate: 1
        spritescale: 0.75
        bullet_damage: 12
        persistence: 3
        yawtolerance: 5
        pitchtolerance: 5
        firespread: 0
        magnitude: 200
        barrel: 1.44
        barrely: 1.4
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 32
        mins: Qt.vector3d(-0.38, -0.14, -1.44)
        maxs: Qt.vector3d(0.37, 0.24, 0.46)
    }

    TankControls {
        brush: map.model_144
        target: "howie"
        mins: Qt.vector3d(-2.08, -16.96, 10.36)
        maxs: Qt.vector3d(-1.84, -16.32, 11.03)
    }

    Shake {
        targetname: "howie_yowie"
        position: Qt.vector3d(-1.23, -16.54, 11.27)
        amplitude: 8
        frequency: 40
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Trigger {
        body: map.model_145
    }

    Trigger {
        body: map.model_146
    }

    Trigger {
        body: map.model_147
    }

    Trigger {
        body: map.model_148
    }

    Trigger {
        body: map.model_149
    }

    AmbientGeneric {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-16, -18.88, -5.92)
        message: "ambience/burning1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    HumanGrunt {
        netname: "squad_brknbldngfloor"
        position: Qt.vector3d(1.44, -18.56, 2.4)
        eulerRotation: Qt.vector3d(0, 43, 0)
        spawnflags: 3
    }

    Door {
        body: map.model_150
        targetname: "ospreymen_hurt"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 10
        lip: 0
        wait: -1
        dmg: 10000
        spawnflags: 1
        mins: Qt.vector3d(20.64, -28, -33.12)
        maxs: Qt.vector3d(21.76, -25.6, -30.88)
    }

    Door {
        body: map.model_151
        targetname: "ospreymen_hurt"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 10
        lip: 0
        wait: -1
        dmg: 10000
        spawnflags: 1
        mins: Qt.vector3d(21.76, -28, -33.12)
        maxs: Qt.vector3d(22.88, -25.6, -30.88)
    }

    ScriptedSequence {
        targetname: "secret_door_lower"
        position: Qt.vector3d(0.32, -18.56, 16.32)
        entity: "monster_barney"
        play: "intropush"
        moveTo: 2
        radius: 5.12
        angle: 304
        spawnflags: 96
    }

    RelayTrigger {
        targetname: "agrunt_breakout_relay"
        target: "agrunt_breakout_mm"
        position: Qt.vector3d(9.28, -15.68, -5.12)
        killtarget: "agrunt_breakout_kill"
    }

    Sprite {
        targetname: "agrunt_breakout_door"
        position: Qt.vector3d(15.36, -14.72, 8.48)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 10
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "agrunt_breakout_door"
        position: Qt.vector3d(15.12, -15.84, 8.4)
        message: "weapons/explode4.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "agrunt_breakout_door"
        position: Qt.vector3d(15.12, -15.84, 8.56)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "agrunt_breakout_door"
        position: Qt.vector3d(14.96, -15.84, 8.56)
        amplitude: 12
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 49
    }

    Healthkit {
        position: Qt.vector3d(1.6, -18.4, 4.4)
    }

    Healthkit {
        position: Qt.vector3d(-1.44, -18.4, 3.2)
    }

    Healthkit {
        position: Qt.vector3d(-1.12, -18.4, 3.2)
    }

    AlienGrunt {
        targetname: "agrunt6"
        position: Qt.vector3d(21.44, -16, 0.96)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    RelayTrigger {
        targetname: "agrunt_final_idles"
        target: "final_makers"
        position: Qt.vector3d(18.72, -16.64, 2.48)
        triggerstate: 1
        delay: 0.5
    }

    AlienGrunt {
        targetname: "agrunt5"
        position: Qt.vector3d(21.44, -16, 2.56)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    AmbientGeneric {
        targetname: "brad_break_explo"
        position: Qt.vector3d(-13.68, -19.28, -4.24)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    PathCorner {
        targetname: "os5"
        target: "os6"
        position: Qt.vector3d(25.53, -4.56, 24.39)
        eulerRotation: Qt.vector3d(0, -45, 20)
        speed: 5
    }

    PathCorner {
        targetname: "os3c"
        target: "os3d"
        position: Qt.vector3d(6.65, -7.12, 3.27)
        eulerRotation: Qt.vector3d(-10, 170, -20)
        speed: 2
    }

    PathCorner {
        targetname: "os3a"
        target: "os3b"
        position: Qt.vector3d(10.17, -7.12, -4.41)
        eulerRotation: Qt.vector3d(20, 180, 0)
        speed: 2
    }

    PathCorner {
        targetname: "os7"
        target: "os2"
        position: Qt.vector3d(25.6, -4.56, -23.68)
        eulerRotation: Qt.vector3d(0, 60, 20)
        speed: 5
    }

    PathCorner {
        targetname: "os3d"
        target: "os4"
        position: Qt.vector3d(0.96, -5.12, 18.24)
        eulerRotation: Qt.vector3d(-10, -165, 0)
        speed: 3.5
    }

    PathCorner {
        targetname: "os6"
        target: "os7"
        position: Qt.vector3d(29.76, -4.8, 0.64)
        eulerRotation: Qt.vector3d(0, 0, 10)
        speed: 5
    }

    PathCorner {
        targetname: "os1"
        target: "os2"
        position: Qt.vector3d(11.01, -4.56, -32.18)
        eulerRotation: Qt.vector3d(0, 160, 0)
        speed: 5
    }

    PathCorner {
        targetname: "os4"
        target: "os5"
        position: Qt.vector3d(6.69, -4.88, 25.03)
        eulerRotation: Qt.vector3d(0, -125, 30)
        speed: 5
    }

    PathCorner {
        targetname: "os2"
        target: "os3a"
        position: Qt.vector3d(9.25, -4.56, -15.93)
        eulerRotation: Qt.vector3d(0, 160, 0)
        speed: 5
    }

    PathCorner {
        targetname: "os3b"
        target: "os3c"
        position: Qt.vector3d(9.25, -10.08, -1.3)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Osprey {
        targetname: "osprey1"
        target: "os1"
        position: Qt.vector3d(9.6, -20, -34.56)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 64
    }
}
