import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "End Game"
    skyname: "xen10"
    startdark: true

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c5a1/maps/lightmap.png")
    }

    Assets.C5a1_map {
        id: map
    }

    Assets.C5a1_map_hull0 {
        id: hull
    }

    Assets.C5a1_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c5a1/meshes/solid_0_hull0_mesh.mesh")
    }

    TeleportDestination {
        targetname: "start_dest_1"
        position: Qt.vector3d(-34.08, -35.2, 33.83)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "hoop_start_1"
        target: "hoop_start_2"
        position: Qt.vector3d(-33.94, -39.28, 33.7)
        spawnflags: 2
    }

    AutoTrigger {
        target: "hoop_1"
        position: Qt.vector3d(-29.5, 15.52, 31.84)
        delay: 1
        spawnflags: 1
    }

    PathCorner {
        targetname: "hoop_start_2"
        target: "hoop_start_3"
        position: Qt.vector3d(-33.94, -34.16, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_3"
        target: "hoop_start_4"
        position: Qt.vector3d(-33.94, -29.04, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_4"
        target: "hoop_start_5"
        position: Qt.vector3d(-33.94, -23.92, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_5"
        target: "hoop_start_6"
        position: Qt.vector3d(-33.94, -18.8, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_6"
        target: "hoop_start_7"
        position: Qt.vector3d(-33.94, -13.68, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_10"
        target: "hoop_start_11"
        position: Qt.vector3d(-33.94, 6.8, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_11"
        target: "hoop_start_12"
        position: Qt.vector3d(-33.94, 11.92, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_12"
        target: "hoop_start_13"
        position: Qt.vector3d(-33.94, 17.04, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_9"
        target: "hoop_start_10"
        position: Qt.vector3d(-33.94, 1.68, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_8"
        target: "hoop_start_9"
        position: Qt.vector3d(-33.94, -3.44, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_7"
        target: "hoop_start_8"
        position: Qt.vector3d(-33.94, -8.56, 33.7)
    }

    Train {
        body: map.model_1
        targetname: "hoop_1"
        target: "hoop_start_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    PathCorner {
        targetname: "hoop_start_13"
        target: "hoop_start_14"
        position: Qt.vector3d(-33.94, 22.16, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_14"
        target: "hoop_start_15"
        position: Qt.vector3d(-33.94, 27.28, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_15"
        target: "hoop_start_16"
        position: Qt.vector3d(-33.94, 32.4, 33.7)
    }

    PathCorner {
        targetname: "hoop_start_16"
        target: "hoop_start_1"
        position: Qt.vector3d(-33.94, 37.52, 33.7)
    }

    Train {
        body: map.model_2
        targetname: "hoop_1"
        target: "hoop_start_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    Train {
        body: map.model_3
        targetname: "hoop_1"
        target: "hoop_start_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    Train {
        body: map.model_4
        targetname: "hoop_1"
        target: "hoop_start_7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    Train {
        body: map.model_5
        targetname: "hoop_1"
        target: "hoop_start_9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    Train {
        body: map.model_6
        targetname: "hoop_1"
        target: "hoop_start_11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    Train {
        body: map.model_7
        targetname: "hoop_1"
        target: "hoop_start_13"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    Train {
        body: map.model_8
        targetname: "hoop_1"
        target: "hoop_start_15"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(-27.68, -2.22, 18.16)
        maxs: Qt.vector3d(-20.68, -1.58, 25.16)
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    GMan {
        targetname: "start_gman"
        position: Qt.vector3d(-34.08, -35.2, 34.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Shake {
        targetname: "shake"
        position: Qt.vector3d(-34.08, -33.66, 33.72)
        amplitude: 0
        frequency: 255
        duration: 30
        radius: 10
    }

    AutoTrigger {
        target: "start_gman_mm"
        position: Qt.vector3d(-29.5, 15.52, 31.4)
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "start_gman_mm"
        position: Qt.vector3d(-29.76, 15.52, 31.21)
        targets: [{ name: "shake#2", delay: 12 }, { name: "shake#1", delay: 7 }, { name: "zap_sound_2", delay: 21 }, { name: "zap_sound_1", delay: 21 }, { name: "start_flash", delay: 21 }, { name: "gman_start_talk", delay: 3 }, { name: "start_warzone_mm", delay: 21 }, { name: "teleport_ms_1", delay: 21 }, { name: "shake", delay: 0.5 }]
    }

    ScriptedSentence {
        targetname: "gman_start_talk"
        position: Qt.vector3d(-34.44, -35.19, 34.07)
        entity: "start_gman"
        sentence: "!GM_SUIT"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 16.6
        spawnflags: 12
    }

    TeleportTrigger {
        body: map.model_13
        target: "warzone"
        master: "teleport_ms_1"
    }

    MultiSource {
        targetname: "teleport_ms_1"
        position: Qt.vector3d(-29.87, 15.52, 30.73)
    }

    TeleportDestination {
        targetname: "bridge"
        position: Qt.vector3d(26.32, -27.84, 17.44)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    GMan {
        targetname: "bridge_gman"
        position: Qt.vector3d(25.98, -27.83, 17.11)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    TeleportDestination {
        targetname: "warzone"
        position: Qt.vector3d(-15.51, -1.36, 0.73)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "jet_flame_1"
        position: Qt.vector3d(-20.94, 1.96, -2.52)
        source: "sprites/mushroom.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "jet_flame_2"
        position: Qt.vector3d(-20.92, 2.04, -2.52)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "jet_flame_3"
        position: Qt.vector3d(-20.96, 2.16, -2.52)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "jet_flame_mm"
        position: Qt.vector3d(-20.86, 2.44, -1.26)
        targets: [{ name: "jet_flame_mm_loop", delay: 3 }, { name: "jet_flame_3", delay: 3 }, { name: "jet_flame_2", delay: 2.5 }, { name: "jet_flame_1", delay: 1 }]
    }

    MultiManager {
        targetname: "jet_flame_mm_loop"
        position: Qt.vector3d(-20.62, 2.44, -1.15)
        targets: [{ name: "jet_flame_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "jet_flame_mm"
        position: Qt.vector3d(-20.84, 2.44, -0.97)
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-19.17, 1.95, -1.65)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.47, 1.64, -2.25)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.32, 1.6, -2.08)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.11, 1.43, -1.87)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.36, 0.97, -2.62)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.57, -0.15, -2.06)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.47, -0.39, -2.41)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.28, 0.34, -2.06)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.85, -0.25, -0.25)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.78, 0.2, -1.01)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.99, -0.42, -1.31)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.73, -0.63, -1.31)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.77, -0.68, 0.03)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.27, -1.01, 3.98)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.88, -0.43, 3.96)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.81, 0.26, 4.5)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.85, -1.27, 3.64)
        source: "decals/_scorch3.png"
    }

    Sprite {
        targetname: "jet_flame_2"
        position: Qt.vector3d(-14.68, 0.66, 5.94)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        position: Qt.vector3d(-14.67, 0.63, 5.94)
        source: "sprites/rjet1.png"
        frameCount: 5
        spriteScale: 1
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-9.86, 1.02, -0.14)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-16.58, -0.64, -0.43)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "a_2"
        lightningEnd: "a_1"
        life: 0
        strikeTime: 10
        boltWidth: 120
        noiseAmplitude: 3
        textureScroll: 15
        framestart: 3
        framerate: 0
        renderamt: 60
        rendercolor: "#3c3c3c"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-16.02, -0.64, -0.11)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b_2"
        lightningEnd: "b_1"
        life: 0
        strikeTime: 10
        boltWidth: 120
        noiseAmplitude: 3
        textureScroll: 15
        framestart: 3
        framerate: 0
        renderamt: 60
        rendercolor: "#3c3c3c"
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-16.51, -1.51, 0.09)
        source: "decals/_scorch2.png"
    }

    InfoTarget {
        targetname: "a_2"
        position: Qt.vector3d(-17.68, 1.28, 0.05)
    }

    InfoTarget {
        targetname: "a_1"
        position: Qt.vector3d(-17.68, -1.04, 0.06)
    }

    InfoTarget {
        targetname: "b_1"
        position: Qt.vector3d(-17.09, -1.2, 2.06)
    }

    InfoTarget {
        targetname: "b_2"
        position: Qt.vector3d(-17.09, 1.28, 2.05)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-12.82, -1.36, -1.7)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.93, -0.86, -2.53)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.89, -1.36, -2.02)
        source: "decals/_scorch3.png"
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-11.89, -0.98, 1.61)
        source: "decals/_scorch1.png"
    }

    InfoTarget {
        targetname: "b_1b"
        position: Qt.vector3d(-14.65, 0.95, 2.2)
    }

    InfoTarget {
        targetname: "b_2b"
        position: Qt.vector3d(-14.65, 3.43, 2.19)
    }

    Beam {
        position: Qt.vector3d(-15.11, -1.2, 1.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b_2b"
        lightningEnd: "b_1b"
        life: 0
        strikeTime: 10
        boltWidth: 120
        noiseAmplitude: 3
        textureScroll: 15
        framestart: 3
        framerate: 0
        renderamt: 60
        rendercolor: "#3c3c3c"
        spawnflags: 1
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGruntDead {
        position: Qt.vector3d(-13.32, -1.04, -1.21)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 2
    }

    HumanGruntDead {
        position: Qt.vector3d(-12.68, -1.04, 0.12)
        eulerRotation: Qt.vector3d(0, -44, 0)
        modelBody: 2
    }

    HumanGruntDead {
        position: Qt.vector3d(-14.04, -1.04, 2.08)
        eulerRotation: Qt.vector3d(0, 71, 0)
        modelBody: 2
    }

    HumanGruntDead {
        position: Qt.vector3d(-16.16, -1.04, 2.36)
        eulerRotation: Qt.vector3d(0, 40, 0)
        pose: 1
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(-14.24, -1.36, 2.13)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.51, -1.36, 2.33)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.48, -1.36, 2.49)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.11, -1.25, 2.59)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.48, -1.36, -1.33)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.94, -1.36, -0.82)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.57, -1.36, -0.26)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.74, -1.36, -0.63)
        source: "decals/_blood1.png"
    }

    HumanGruntDead {
        position: Qt.vector3d(-16.16, -1.04, -0.48)
        eulerRotation: Qt.vector3d(0, -42, 0)
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(-17.14, -1.36, -0.15)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.42, -1.36, -1.23)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.86, -1.14, -1.58)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.34, -1.12, -0.63)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.82, -1.36, -0.15)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.9, -1.36, -1.13)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.46, -1.36, -1.03)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.03, -1.34, -1.57)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.33, -1.36, -1.46)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.61, -1.3, -1.62)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-18.99, -0.57, -0.93)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.64, -1.24, -1.66)
        source: "decals/_scorch3.png"
    }

    HumanGruntDead {
        position: Qt.vector3d(-15.2, -1.04, -0.64)
        eulerRotation: Qt.vector3d(0, 40, 0)
        pose: 1
        modelBody: 2
    }

    Sprite {
        position: Qt.vector3d(-15.85, 0.82, -3.11)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-15.74, -1.36, 0.69)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.58, -1.36, 0.8)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.05, -1.36, 0.1)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.49, -1.36, -0.28)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.16, -1.36, 1.45)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.6, -1.36, 1.39)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.83, -1.36, 1.24)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.56, -1.36, 0.94)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.59, -1.36, 1.65)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.52, -1.36, -0.55)
        source: "decals/_scorch3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.14, -1.36, -0.63)
        source: "decals/_scorch3.png"
    }

    HumanGruntDead {
        position: Qt.vector3d(-16.64, -1.04, 0.32)
        eulerRotation: Qt.vector3d(0, 33, 0)
        modelBody: 2
    }

    GMan {
        targetname: "warzone_gman"
        position: Qt.vector3d(-15.84, -1.36, 0.36)
        eulerRotation: Qt.vector3d(0, -131, 0)
    }

    Sprite {
        position: Qt.vector3d(-15.39, -1.25, -0.2)
        source: "sprites/rjet1.png"
        frameCount: 5
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 1
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-15.31, -1.34, -0.02)
        source: "decals/_scorch2.png"
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    PathCorner {
        targetname: "traindoor1"
        target: "traindoor2"
        position: Qt.vector3d(6.33, -2.05, 12.14)
        message: "traindoorsoundstop"
        spawnflags: 1
    }

    PathCorner {
        targetname: "traindoor2"
        target: "traindoor3"
        position: Qt.vector3d(6.27, -2.05, 12.14)
    }

    PathCorner {
        targetname: "traindoor3"
        target: "traindoor4"
        position: Qt.vector3d(6.27, -2.05, 11.56)
        message: "traindoorsoundstop"
        spawnflags: 1
    }

    TeleportDestination {
        targetname: "train"
        position: Qt.vector3d(7.29, -2.51, 12.23)
        eulerRotation: Qt.vector3d(0, 113, 0)
    }

    Train {
        body: map.model_36
        targetname: "traindoor"
        target: "traindoor1"
        position: Qt.vector3d(6.32, -2.13, 12.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
        speed: 0.32
        mins: Qt.vector3d(-0.28, -0.43, -0.02)
        maxs: Qt.vector3d(0.29, 0.51, 0.09)
    }

    GMan {
        targetname: "train_gman"
        position: Qt.vector3d(6.93, -2.51, 12.38)
        eulerRotation: Qt.vector3d(0, -39, 0)
    }

    Train {
        body: map.model_37
        targetname: "warp_train"
        target: "path_1_01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.14, 26.54)
        maxs: Qt.vector3d(9.86, -2.12, 27.18)
    }

    AutoTrigger {
        target: "warp_train"
        position: Qt.vector3d(8.6, -3.24, 11.4)
        delay: 1
        spawnflags: 1
    }

    Train {
        body: map.model_38
        targetname: "warp_train"
        target: "path_2_02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.24, 26.55)
        maxs: Qt.vector3d(9.86, -2.22, 27.19)
    }

    Train {
        body: map.model_39
        targetname: "warp_train"
        target: "path_3_03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.34, 26.57)
        maxs: Qt.vector3d(9.86, -2.32, 27.21)
    }

    Train {
        body: map.model_40
        targetname: "warp_train"
        target: "path_4_04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.47, 26.56)
        maxs: Qt.vector3d(9.86, -2.45, 27.2)
    }

    Train {
        body: map.model_41
        targetname: "warp_train"
        target: "path_5_05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.57, 26.58)
        maxs: Qt.vector3d(9.86, -2.55, 27.22)
    }

    Train {
        body: map.model_42
        targetname: "warp_train"
        target: "path_6_06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.69, 26.57)
        maxs: Qt.vector3d(9.86, -2.67, 27.21)
    }

    Train {
        body: map.model_43
        targetname: "warp_train"
        target: "path_7_07"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.79, 26.59)
        maxs: Qt.vector3d(9.86, -2.77, 27.23)
    }

    PathCorner {
        targetname: "path_1_"
        target: "path_1_01"
        position: Qt.vector3d(6.09, -0.96, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_1_01"
        target: "path_1_02"
        position: Qt.vector3d(6.42, -0.76, 24.32)
    }

    PathCorner {
        targetname: "path_1_02"
        target: "path_1_03"
        position: Qt.vector3d(6.78, -0.65, 17.28)
    }

    PathCorner {
        targetname: "path_1_03"
        target: "path_1_04"
        position: Qt.vector3d(7.17, -0.64, 5.12)
    }

    PathCorner {
        targetname: "path_1_04"
        target: "path_1_05"
        position: Qt.vector3d(7.54, -0.73, 0.64)
    }

    PathCorner {
        targetname: "path_1_05"
        target: "path_1_06"
        position: Qt.vector3d(7.87, -0.92, -5.12)
    }

    PathCorner {
        targetname: "path_1_06"
        target: "path_1_07"
        position: Qt.vector3d(6.09, -0.96, -8.32)
    }

    PathCorner {
        targetname: "path_1_07"
        target: "path_1_"
        position: Qt.vector3d(6.09, -0.96, -11.52)
    }

    PathCorner {
        targetname: "path_2_"
        target: "path_2_01"
        position: Qt.vector3d(5.61, -1.48, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_2_01"
        target: "path_2_02"
        position: Qt.vector3d(5.82, -1.14, 24.32)
    }

    PathCorner {
        targetname: "path_2_02"
        target: "path_2_03"
        position: Qt.vector3d(6.11, -0.86, 17.28)
    }

    PathCorner {
        targetname: "path_2_03"
        target: "path_2_04"
        position: Qt.vector3d(6.46, -0.67, 5.12)
    }

    PathCorner {
        targetname: "path_2_04"
        target: "path_2_05"
        position: Qt.vector3d(6.85, -0.58, 0.64)
    }

    PathCorner {
        targetname: "path_2_05"
        target: "path_2_06"
        position: Qt.vector3d(7.25, -0.59, -5.12)
    }

    PathCorner {
        targetname: "path_2_06"
        target: "path_2_07"
        position: Qt.vector3d(5.61, -1.48, -8.32)
    }

    PathCorner {
        targetname: "path_2_07"
        target: "path_2_"
        position: Qt.vector3d(5.61, -1.48, -11.52)
    }

    PathCorner {
        targetname: "path_3_"
        target: "path_3_01"
        position: Qt.vector3d(5.57, -2.2, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_3_01"
        target: "path_3_02"
        position: Qt.vector3d(5.59, -1.82, 24.32)
    }

    PathCorner {
        targetname: "path_3_02"
        target: "path_3_03"
        position: Qt.vector3d(5.71, -1.47, 17.28)
    }

    PathCorner {
        targetname: "path_3_03"
        target: "path_3_04"
        position: Qt.vector3d(5.92, -1.15, 5.12)
    }

    PathCorner {
        targetname: "path_3_04"
        target: "path_3_05"
        position: Qt.vector3d(6.2, -0.9, 0.64)
    }

    PathCorner {
        targetname: "path_3_05"
        target: "path_3_06"
        position: Qt.vector3d(6.54, -0.73, -5.12)
    }

    PathCorner {
        targetname: "path_3_06"
        target: "path_3_07"
        position: Qt.vector3d(5.57, -2.2, -8.32)
    }

    PathCorner {
        targetname: "path_3_07"
        target: "path_3_"
        position: Qt.vector3d(5.57, -2.2, -11.52)
    }

    PathCorner {
        targetname: "path_4_"
        target: "path_4_01"
        position: Qt.vector3d(5.67, -2.92, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_4_01"
        target: "path_4_02"
        position: Qt.vector3d(5.5, -2.55, 24.32)
    }

    PathCorner {
        targetname: "path_4_02"
        target: "path_4_03"
        position: Qt.vector3d(5.44, -2.14, 17.28)
    }

    PathCorner {
        targetname: "path_4_03"
        target: "path_4_04"
        position: Qt.vector3d(5.48, -1.73, 5.12)
    }

    PathCorner {
        targetname: "path_4_04"
        target: "path_4_05"
        position: Qt.vector3d(5.63, -1.35, 0.64)
    }

    PathCorner {
        targetname: "path_4_05"
        target: "path_4_06"
        position: Qt.vector3d(5.87, -1.02, -5.12)
    }

    PathCorner {
        targetname: "path_4_06"
        target: "path_4_07"
        position: Qt.vector3d(5.67, -2.92, -8.32)
    }

    PathCorner {
        targetname: "path_4_07"
        target: "path_4_"
        position: Qt.vector3d(5.67, -2.92, -11.52)
    }

    PathCorner {
        targetname: "path_5_"
        target: "path_5_01"
        position: Qt.vector3d(6.19, -3.2, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_5_01"
        target: "path_5_02"
        position: Qt.vector3d(5.93, -2.95, 24.32)
    }

    PathCorner {
        targetname: "path_5_02"
        target: "path_5_03"
        position: Qt.vector3d(5.75, -2.64, 17.28)
    }

    PathCorner {
        targetname: "path_5_03"
        target: "path_5_04"
        position: Qt.vector3d(5.65, -2.3, 5.12)
    }

    PathCorner {
        targetname: "path_5_04"
        target: "path_5_05"
        position: Qt.vector3d(5.65, -1.94, 0.64)
    }

    PathCorner {
        targetname: "path_5_05"
        target: "path_5_06"
        position: Qt.vector3d(5.74, -1.59, -5.12)
    }

    PathCorner {
        targetname: "path_5_06"
        target: "path_5_07"
        position: Qt.vector3d(6.19, -3.2, -8.32)
    }

    PathCorner {
        targetname: "path_5_07"
        target: "path_5_"
        position: Qt.vector3d(6.19, -3.2, -11.52)
    }

    PathCorner {
        targetname: "path_6_"
        target: "path_6_01"
        position: Qt.vector3d(7.01, -3.2, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_6_01"
        target: "path_6_02"
        position: Qt.vector3d(6.73, -3.16, 24.32)
    }

    PathCorner {
        targetname: "path_6_02"
        target: "path_6_03"
        position: Qt.vector3d(6.46, -3.05, 17.28)
    }

    PathCorner {
        targetname: "path_6_03"
        target: "path_6_04"
        position: Qt.vector3d(6.23, -2.88, 5.12)
    }

    PathCorner {
        targetname: "path_6_04"
        target: "path_6_05"
        position: Qt.vector3d(6.06, -2.65, 0.64)
    }

    PathCorner {
        targetname: "path_6_05"
        target: "path_6_06"
        position: Qt.vector3d(5.95, -2.38, -5.12)
    }

    PathCorner {
        targetname: "path_6_06"
        target: "path_6_07"
        position: Qt.vector3d(7.01, -3.2, -8.32)
    }

    PathCorner {
        targetname: "path_6_07"
        target: "path_6_"
        position: Qt.vector3d(7.01, -3.2, -11.52)
    }

    PathCorner {
        targetname: "path_7_"
        target: "path_7_01"
        position: Qt.vector3d(7.71, -3.24, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_7_01"
        target: "path_7_02"
        position: Qt.vector3d(7.39, -3.38, 24.32)
    }

    PathCorner {
        targetname: "path_7_02"
        target: "path_7_03"
        position: Qt.vector3d(7.05, -3.44, 17.28)
    }

    PathCorner {
        targetname: "path_7_03"
        target: "path_7_04"
        position: Qt.vector3d(6.7, -3.4, 5.12)
    }

    PathCorner {
        targetname: "path_7_04"
        target: "path_7_05"
        position: Qt.vector3d(6.37, -3.28, 0.64)
    }

    PathCorner {
        targetname: "path_7_05"
        target: "path_7_06"
        position: Qt.vector3d(6.09, -3.07, -5.12)
    }

    PathCorner {
        targetname: "path_7_06"
        target: "path_7_07"
        position: Qt.vector3d(7.71, -3.24, -8.32)
    }

    PathCorner {
        targetname: "path_7_07"
        target: "path_7_"
        position: Qt.vector3d(7.71, -3.24, -11.52)
    }

    PathCorner {
        targetname: "path_8_"
        target: "path_8_01"
        position: Qt.vector3d(8.37, -2.76, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_8_01"
        target: "path_8_02"
        position: Qt.vector3d(8.15, -3.09, 24.32)
    }

    PathCorner {
        targetname: "path_8_02"
        target: "path_8_03"
        position: Qt.vector3d(7.86, -3.35, 17.28)
    }

    PathCorner {
        targetname: "path_8_03"
        target: "path_8_04"
        position: Qt.vector3d(7.5, -3.53, 5.12)
    }

    PathCorner {
        targetname: "path_8_04"
        target: "path_8_05"
        position: Qt.vector3d(7.12, -3.61, 0.64)
    }

    PathCorner {
        targetname: "path_8_05"
        target: "path_8_06"
        position: Qt.vector3d(6.72, -3.58, -5.12)
    }

    PathCorner {
        targetname: "path_8_06"
        target: "path_8_07"
        position: Qt.vector3d(8.37, -2.76, -8.32)
    }

    PathCorner {
        targetname: "path_8_07"
        target: "path_8_"
        position: Qt.vector3d(8.37, -2.76, -11.52)
    }

    PathCorner {
        targetname: "path_9_"
        target: "path_9_01"
        position: Qt.vector3d(8.45, -2.24, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_9_01"
        target: "path_9_02"
        position: Qt.vector3d(8.36, -2.61, 24.32)
    }

    PathCorner {
        targetname: "path_9_02"
        target: "path_9_03"
        position: Qt.vector3d(8.19, -2.94, 17.28)
    }

    PathCorner {
        targetname: "path_9_03"
        target: "path_9_04"
        position: Qt.vector3d(7.93, -3.22, 5.12)
    }

    PathCorner {
        targetname: "path_9_04"
        target: "path_9_05"
        position: Qt.vector3d(7.61, -3.42, 0.64)
    }

    PathCorner {
        targetname: "path_9_05"
        target: "path_9_06"
        position: Qt.vector3d(7.25, -3.53, -5.12)
    }

    PathCorner {
        targetname: "path_9_06"
        target: "path_9_07"
        position: Qt.vector3d(8.45, -2.24, -8.32)
    }

    PathCorner {
        targetname: "path_9_07"
        target: "path_9_"
        position: Qt.vector3d(8.45, -2.24, -11.52)
    }

    PathCorner {
        targetname: "path_10_"
        target: "path_10_01"
        position: Qt.vector3d(8.37, -1.68, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_10_01"
        target: "path_10_02"
        position: Qt.vector3d(8.43, -2.05, 24.32)
    }

    PathCorner {
        targetname: "path_10_02"
        target: "path_10_03"
        position: Qt.vector3d(8.4, -2.42, 17.28)
    }

    PathCorner {
        targetname: "path_10_03"
        target: "path_10_04"
        position: Qt.vector3d(8.27, -2.76, 5.12)
    }

    PathCorner {
        targetname: "path_10_04"
        target: "path_10_05"
        position: Qt.vector3d(8.05, -3.07, 0.64)
    }

    PathCorner {
        targetname: "path_10_05"
        target: "path_10_06"
        position: Qt.vector3d(7.77, -3.3, -5.12)
    }

    PathCorner {
        targetname: "path_10_06"
        target: "path_10_07"
        position: Qt.vector3d(8.37, -1.68, -8.32)
    }

    PathCorner {
        targetname: "path_10_07"
        target: "path_10_"
        position: Qt.vector3d(8.37, -1.68, -11.52)
    }

    PathCorner {
        targetname: "path_11_"
        target: "path_11_01"
        position: Qt.vector3d(7.93, -1.08, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_11_01"
        target: "path_11_02"
        position: Qt.vector3d(8.16, -1.35, 24.32)
    }

    PathCorner {
        targetname: "path_11_02"
        target: "path_11_03"
        position: Qt.vector3d(8.32, -1.68, 17.28)
    }

    PathCorner {
        targetname: "path_11_03"
        target: "path_11_04"
        position: Qt.vector3d(8.38, -2.03, 5.12)
    }

    PathCorner {
        targetname: "path_11_04"
        target: "path_11_05"
        position: Qt.vector3d(8.35, -2.39, 0.64)
    }

    PathCorner {
        targetname: "path_11_05"
        target: "path_11_06"
        position: Qt.vector3d(8.23, -2.72, -5.12)
    }

    PathCorner {
        targetname: "path_11_06"
        target: "path_11_07"
        position: Qt.vector3d(7.93, -1.08, -8.32)
    }

    PathCorner {
        targetname: "path_11_07"
        target: "path_11_"
        position: Qt.vector3d(7.93, -1.08, -11.52)
    }

    PathCorner {
        targetname: "path_12_"
        target: "path_12_01"
        position: Qt.vector3d(7.05, -0.96, 31.36)
        spawnflags: 2
    }

    PathCorner {
        targetname: "path_12_01"
        target: "path_12_02"
        position: Qt.vector3d(7.34, -1.01, 24.32)
    }

    PathCorner {
        targetname: "path_12_02"
        target: "path_12_03"
        position: Qt.vector3d(7.61, -1.13, 17.28)
    }

    PathCorner {
        targetname: "path_12_03"
        target: "path_12_04"
        position: Qt.vector3d(7.84, -1.32, 5.12)
    }

    PathCorner {
        targetname: "path_12_04"
        target: "path_12_05"
        position: Qt.vector3d(8.02, -1.56, 0.64)
    }

    PathCorner {
        targetname: "path_12_05"
        target: "path_12_06"
        position: Qt.vector3d(8.12, -1.84, -5.12)
    }

    PathCorner {
        targetname: "path_12_06"
        target: "path_12_07"
        position: Qt.vector3d(7.05, -0.96, -8.32)
    }

    PathCorner {
        targetname: "path_12_07"
        target: "path_12_"
        position: Qt.vector3d(7.05, -0.96, -11.52)
    }

    Train {
        body: map.model_44
        targetname: "warp_train"
        target: "path_12_05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -3.4, 26.61)
        maxs: Qt.vector3d(9.86, -3.38, 27.25)
    }

    Train {
        body: map.model_45
        targetname: "warp_train"
        target: "path_11_04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -3.32, 26.6)
        maxs: Qt.vector3d(9.86, -3.3, 27.24)
    }

    Train {
        body: map.model_46
        targetname: "warp_train"
        target: "path_10_03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -3.18, 26.61)
        maxs: Qt.vector3d(9.86, -3.16, 27.25)
    }

    Train {
        body: map.model_47
        targetname: "warp_train"
        target: "path_9_02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -3.05, 26.6)
        maxs: Qt.vector3d(9.86, -3.03, 27.24)
    }

    Train {
        body: map.model_48
        targetname: "warp_train"
        target: "path_8_01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        mins: Qt.vector3d(9.84, -2.95, 26.58)
        maxs: Qt.vector3d(9.86, -2.93, 27.22)
    }

    Train {
        body: map.model_49
        targetname: "warp_train"
        target: "path_1_01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.14, 26.9)
        maxs: Qt.vector3d(10.07, -2.12, 27.09)
    }

    Train {
        body: map.model_50
        targetname: "warp_train"
        target: "path_2_02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.24, 26.9)
        maxs: Qt.vector3d(10.07, -2.22, 27.09)
    }

    Train {
        body: map.model_51
        targetname: "warp_train"
        target: "path_3_03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.34, 26.9)
        maxs: Qt.vector3d(10.07, -2.32, 27.09)
    }

    Train {
        body: map.model_52
        targetname: "warp_train"
        target: "path_4_04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.47, 26.9)
        maxs: Qt.vector3d(10.07, -2.45, 27.09)
    }

    Train {
        body: map.model_53
        targetname: "warp_train"
        target: "path_5_05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.57, 26.9)
        maxs: Qt.vector3d(10.07, -2.55, 27.09)
    }

    Train {
        body: map.model_54
        targetname: "warp_train"
        target: "path_6_06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.69, 26.9)
        maxs: Qt.vector3d(10.07, -2.67, 27.09)
    }

    Train {
        body: map.model_55
        targetname: "warp_train"
        target: "path_7_07"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.79, 26.9)
        maxs: Qt.vector3d(10.07, -2.77, 27.09)
    }

    Train {
        body: map.model_56
        targetname: "warp_train"
        target: "path_12_05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -3.4, 26.9)
        maxs: Qt.vector3d(10.07, -3.38, 27.09)
    }

    Train {
        body: map.model_57
        targetname: "warp_train"
        target: "path_11_04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -3.32, 26.9)
        maxs: Qt.vector3d(10.07, -3.3, 27.09)
    }

    Train {
        body: map.model_58
        targetname: "warp_train"
        target: "path_10_03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -3.18, 26.9)
        maxs: Qt.vector3d(10.07, -3.16, 27.09)
    }

    Train {
        body: map.model_59
        targetname: "warp_train"
        target: "path_9_02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -3.05, 26.9)
        maxs: Qt.vector3d(10.07, -3.03, 27.09)
    }

    Train {
        body: map.model_60
        targetname: "warp_train"
        target: "path_8_01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 14
        mins: Qt.vector3d(10.05, -2.95, 26.9)
        maxs: Qt.vector3d(10.07, -2.93, 27.09)
    }

    Train {
        body: map.model_61
        targetname: "warp_train"
        target: "path_1_01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.13, 26.07)
        maxs: Qt.vector3d(10.31, -2.12, 27.09)
    }

    Train {
        body: map.model_62
        targetname: "warp_train"
        target: "path_2_02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.23, 26.07)
        maxs: Qt.vector3d(10.31, -2.22, 27.09)
    }

    Train {
        body: map.model_63
        targetname: "warp_train"
        target: "path_3_03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.33, 26.07)
        maxs: Qt.vector3d(10.31, -2.32, 27.09)
    }

    Train {
        body: map.model_64
        targetname: "warp_train"
        target: "path_4_04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.46, 26.07)
        maxs: Qt.vector3d(10.31, -2.45, 27.09)
    }

    Train {
        body: map.model_65
        targetname: "warp_train"
        target: "path_5_05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.56, 26.07)
        maxs: Qt.vector3d(10.31, -2.55, 27.09)
    }

    Train {
        body: map.model_66
        targetname: "warp_train"
        target: "path_6_06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.68, 26.07)
        maxs: Qt.vector3d(10.31, -2.67, 27.09)
    }

    Train {
        body: map.model_67
        targetname: "warp_train"
        target: "path_7_07"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.78, 26.07)
        maxs: Qt.vector3d(10.31, -2.77, 27.09)
    }

    Train {
        body: map.model_68
        targetname: "warp_train"
        target: "path_12_05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -3.39, 26.07)
        maxs: Qt.vector3d(10.31, -3.38, 27.09)
    }

    Train {
        body: map.model_69
        targetname: "warp_train"
        target: "path_11_04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -3.31, 26.07)
        maxs: Qt.vector3d(10.31, -3.3, 27.09)
    }

    Train {
        body: map.model_70
        targetname: "warp_train"
        target: "path_10_03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -3.17, 26.07)
        maxs: Qt.vector3d(10.31, -3.16, 27.09)
    }

    Train {
        body: map.model_71
        targetname: "warp_train"
        target: "path_9_02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -3.04, 26.07)
        maxs: Qt.vector3d(10.31, -3.03, 27.09)
    }

    Train {
        body: map.model_72
        targetname: "warp_train"
        target: "path_8_01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        mins: Qt.vector3d(10.3, -2.94, 26.07)
        maxs: Qt.vector3d(10.31, -2.93, 27.09)
    }

    TeleportDestination {
        targetname: "loser"
        position: Qt.vector3d(20.23, 13.12, -1.42)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(20, 13.28, -0.8)
        eulerRotation: Qt.vector3d(0, -80, 0)
        spawnflags: 18
    }

    AlienGrunt {
        position: Qt.vector3d(18.24, 13.28, -1.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 18
    }

    AlienGrunt {
        position: Qt.vector3d(20, 13.28, -3.04)
        eulerRotation: Qt.vector3d(0, -119, 0)
        spawnflags: 18
    }

    AlienGrunt {
        position: Qt.vector3d(18.4, 13.28, -0.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 18
    }

    AlienGrunt {
        position: Qt.vector3d(18.4, 13.28, -2.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 18
    }

    Sprite {
        position: Qt.vector3d(17.28, 13.52, -0.96)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(16, 13.52, -0.93)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(14.72, 13.52, -0.96)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(16.92, 13.52, -1.96)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(15.64, 13.52, -1.93)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(14.36, 13.52, -1.98)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(17.24, 13.52, -2.92)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(15.96, 13.52, -2.89)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(14.68, 13.52, -2.9)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    AlienGrunt {
        position: Qt.vector3d(19.52, 13.28, -1.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 18
    }

    Sprite {
        position: Qt.vector3d(13.4, 13.52, -1.02)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(12.12, 13.52, -1.04)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(10.84, 13.52, -1)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(13.04, 13.52, -1.99)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(11.76, 13.52, -2.04)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(10.48, 13.52, -1.98)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(13.36, 13.52, -2.93)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(12.08, 13.52, -3)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(10.8, 13.52, -2.94)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(9.56, 13.52, -0.99)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(8.28, 13.52, -1.02)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(7, 13.52, -0.99)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(9.2, 13.52, -1.99)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(7.92, 13.52, -2.02)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(6.64, 13.52, -1.98)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(9.52, 13.52, -2.95)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(8.24, 13.52, -2.98)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(6.96, 13.52, -2.98)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(5.72, 13.52, -1.02)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(4.44, 13.52, -0.96)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(3.16, 13.52, -1.03)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(5.36, 13.52, -2.02)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(4.08, 13.52, -1.96)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(2.8, 13.52, -2.03)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(5.68, 13.52, -2.98)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(4.4, 13.52, -2.92)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    Sprite {
        position: Qt.vector3d(3.12, 13.52, -2.96)
        source: "sprites/agrunt1.png"
        frameCount: 14
        spriteScale: 1.5
        renderamt: 0
        rendercolor: "#672323"
    }

    AlienController {
        position: Qt.vector3d(17.04, 14.4, -2.96)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 16
    }

    AlienController {
        position: Qt.vector3d(1.76, 14.4, -3.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 16
    }

    Illusionary {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Train {
        body: map.model_85
        targetname: "flyer_1"
        target: "flyer_3_start"
        position: Qt.vector3d(-1.55, 15.32, 8.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        spawnflags: 10
        mins: Qt.vector3d(-4.13, -0.55, -1.76)
        maxs: Qt.vector3d(0.03, 0.48, 1.76)
    }

    Train {
        body: map.model_86
        targetname: "flyer_1"
        target: "flyer_4_start"
        position: Qt.vector3d(-1.55, 15.32, 8.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        spawnflags: 10
        mins: Qt.vector3d(-4.13, -0.55, -1.76)
        maxs: Qt.vector3d(0.03, 0.48, 1.76)
    }

    Train {
        body: map.model_87
        targetname: "flyer_1"
        target: "flyer_5_start"
        position: Qt.vector3d(-1.55, 15.32, 8.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        spawnflags: 10
        mins: Qt.vector3d(-4.13, -0.55, -1.76)
        maxs: Qt.vector3d(0.03, 0.48, 1.76)
    }

    Train {
        body: map.model_88
        targetname: "flyer_1"
        target: "flyer_2_start"
        position: Qt.vector3d(-1.55, 15.32, 8.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        spawnflags: 10
        mins: Qt.vector3d(-4.13, -0.55, -1.76)
        maxs: Qt.vector3d(0.03, 0.48, 1.76)
    }

    Train {
        body: map.model_89
        targetname: "flyer_1"
        target: "flyer_1_start"
        position: Qt.vector3d(-1.55, 15.32, 8.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        spawnflags: 10
        mins: Qt.vector3d(-4.13, -0.55, -1.76)
        maxs: Qt.vector3d(0.03, 0.48, 1.76)
    }

    PathCorner {
        targetname: "flyer_1_start"
        target: "flyer_1_end"
        position: Qt.vector3d(3.6, 19.44, 1.64)
        speed: 1
    }

    PathCorner {
        targetname: "flyer_1_end"
        position: Qt.vector3d(26.24, 19.44, 1.64)
    }

    PathCorner {
        targetname: "flyer_2_start"
        target: "flyer_2_end"
        position: Qt.vector3d(3.76, 19.44, -1.88)
        speed: 1
    }

    PathCorner {
        targetname: "flyer_2_end"
        position: Qt.vector3d(26.4, 19.44, -1.88)
    }

    PathCorner {
        targetname: "flyer_3_start"
        target: "flyer_3_end"
        position: Qt.vector3d(3.68, 19.44, -5.88)
        speed: 1
    }

    PathCorner {
        targetname: "flyer_3_end"
        position: Qt.vector3d(26.32, 19.44, -5.88)
    }

    PathCorner {
        targetname: "flyer_5_start"
        target: "flyer_5_end"
        position: Qt.vector3d(-3.98, 19.44, -3.31)
        speed: 1
    }

    PathCorner {
        targetname: "flyer_5_end"
        position: Qt.vector3d(26.14, 19.44, -3.31)
    }

    PathCorner {
        targetname: "flyer_4_start"
        target: "flyer_4_end"
        position: Qt.vector3d(-3.98, 19.44, -0.55)
        speed: 1
    }

    PathCorner {
        targetname: "flyer_4_end"
        position: Qt.vector3d(26.14, 19.44, -0.55)
    }

    Illusionary {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    ScriptedSentence {
        targetname: "gman_warzone_talk"
        position: Qt.vector3d(-15.24, -1.36, 0.4)
        entity: "warzone_gman"
        sentence: "!GM_NASTY"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 12.7
        spawnflags: 12
    }

    MultiManager {
        targetname: "start_warzone_mm"
        position: Qt.vector3d(-15.44, -0.96, 0.8)
        targets: [{ name: "zap_sound_2", delay: 17 }, { name: "zap_sound_1", delay: 17 }, { name: "start_bridge_mm", delay: 17 }, { name: "teleport_ms_2", delay: 17 }, { name: "start_flash", delay: 17 }, { name: "gman_warzone_talk", delay: 2 }]
    }

    Fade {
        targetname: "start_flash"
        position: Qt.vector3d(-30.16, 15.52, 31.28)
        rendercolor: "#00d200"
        renderamt: 255
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "start_fade"
        position: Qt.vector3d(-29.64, 15.44, 33.24)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 2
        spawnflags: 1
    }

    AutoTrigger {
        target: "start_fade"
        position: Qt.vector3d(-29.64, 15.6, 33.56)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    TeleportTrigger {
        body: map.model_100
        target: "bridge"
        master: "teleport_ms_2"
    }

    MultiSource {
        targetname: "teleport_ms_2"
        position: Qt.vector3d(-15.28, -0.96, 1)
    }

    MultiManager {
        targetname: "start_bridge_mm"
        position: Qt.vector3d(26.28, -27.72, 17.08)
        targets: [{ name: "zap_sound_1#1", delay: 25.5 }, { name: "zap_sound_1", delay: 25.5 }, { name: "start_train_mm", delay: 28 }, { name: "start_flash", delay: 25.5 }, { name: "teleport_ms_3", delay: 25.5 }, { name: "gman_bridge_talk", delay: 3 }]
    }

    ScriptedSentence {
        targetname: "gman_bridge_talk"
        position: Qt.vector3d(25.84, -27.8, 17.56)
        entity: "bridge_gman"
        sentence: "!GM_POTENTIAL"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 20.2
        spawnflags: 12
    }

    MultiSource {
        targetname: "teleport_ms_3"
        position: Qt.vector3d(26.72, -27.68, 17.08)
    }

    TeleportTrigger {
        body: map.model_101
        target: "train"
        master: "teleport_ms_3"
    }

    MultiManager {
        targetname: "start_train_mm"
        position: Qt.vector3d(7.4, -2, 12.44)
        targets: [{ name: "portal_start_sound1", delay: 29 }, { name: "traindoorsound", delay: 29 }, { name: "portal_beam", delay: 29 }, { name: "start_loser_mm", delay: 50 }, { name: "portal", delay: 29 }, { name: "gman_train_talk4", delay: 39 }, { name: "gman_train_talk3", delay: 31.5 }, { name: "traindoor", delay: 29 }, { name: "gman_train_talk2", delay: 13.5 }, { name: "gman_train_talk", delay: 0 }]
    }

    ScriptedSentence {
        targetname: "gman_train_talk"
        position: Qt.vector3d(6.63, -2.36, 10.93)
        entity: "train_gman"
        sentence: "!GM_STEPIN"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 13.5
        spawnflags: 12
    }

    ScriptedSentence {
        targetname: "gman_train_talk2"
        position: Qt.vector3d(6.95, -2.36, 10.92)
        entity: "train_gman"
        sentence: "!GM_OTHERWISE"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 13.3
        spawnflags: 12
    }

    Sprite {
        targetname: "portal"
        position: Qt.vector3d(5.99, -2.13, 12.11)
        source: "sprites/e-tele1.png"
        frameCount: 25
        framerate: 24
        rendermode: 5
        renderamt: 255
        rendercolor: "#00ff00"
        renderfx: 2
    }

    Light {
        targetname: "portal"
        position: Qt.vector3d(6.16, -2.13, 11.98)
        style: 32
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "gman_train_talk3"
        position: Qt.vector3d(7.26, -2.36, 10.91)
        entity: "train_gman"
        sentence: "!GM_1CHOOSE"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 1.9
        spawnflags: 12
    }

    ScriptedSentence {
        targetname: "gman_train_talk4"
        position: Qt.vector3d(7.58, -2.36, 10.91)
        entity: "train_gman"
        sentence: "!GM_2CHOOSE"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 1.6
        spawnflags: 12
    }

    TeleportTrigger {
        body: map.model_102
        targetname: "teleport_to_end"
        target: "endroom"
    }

    TeleportTrigger {
        body: map.model_103
        targetname: "v_green_room1"
        target: "v_exit_green_room1"
    }

    InfoTarget {
        targetname: "endroom"
        position: Qt.vector3d(-4.27, -27.08, 12.66)
    }

    AmbientGeneric {
        targetname: "v_green_room_telesounds_1"
        position: Qt.vector3d(-4.38, -26.27, 12.94)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    MultiManager {
        targetname: "end_mm"
        position: Qt.vector3d(-4.57, -26.33, 12.94)
        targets: [{ name: "kill_train_gman", delay: 0 }, { name: "v_black_room_sounds_mm1", delay: 1 }, { name: "v_green_room_telesounds_2", delay: 0.5 }, { name: "v_green_room_telesounds_1", delay: 0 }]
    }

    Beam {
        targetname: "v_green_room_wacky_beam"
        position: Qt.vector3d(-4.65, -26.94, 12.68)
        source: "sprites/laserbeam.png"
        lightningStart: "v_green_room_wacky_beam"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#189628"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "v_exit_green_room1"
        position: Qt.vector3d(-3.67, -29.79, 9.17)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    AmbientGeneric {
        targetname: "v_green_room_telesounds_2"
        position: Qt.vector3d(-4.49, -26.95, 12.67)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 52
    }

    MultiManager {
        targetname: "v_black_room_sounds_mm1"
        position: Qt.vector3d(-4.49, -28.91, 9.5)
        targets: [{ name: "cd_track_winner", delay: 11 }, { name: "win_cam", delay: 0.5 }, { name: "end_stuff_mm", delay: 9 }, { name: "end_hired_title", delay: 8 }, { name: "v_black_room_breathing1#1", delay: 7 }, { name: "v_black_room_heartbeat1#1", delay: 7 }, { name: "gman_end_talk1", delay: 1.5 }, { name: "v_black_room_breathing1", delay: 0 }, { name: "v_black_room_suckout1", delay: 6 }, { name: "v_black_room_heartbeat1", delay: 0 }, { name: "v_black_room_suckin1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "v_black_room_suckin1"
        position: Qt.vector3d(-4.26, -28.85, 9.5)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "v_black_room_breathing1"
        position: Qt.vector3d(-4.08, -28.85, 9.5)
        message: "player/breathe1.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "v_black_room_suckout1"
        position: Qt.vector3d(-3.89, -28.85, 9.5)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "v_black_room_heartbeat1"
        position: Qt.vector3d(-4.08, -28.85, 9.32)
        message: "player/heartbeat1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    OnceTrigger {
        body: map.model_104
        target: "end_mm"
    }

    GMan {
        targetname: "end_gman"
        position: Qt.vector3d(-4.14, -29.81, 9.17)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    ScriptedSentence {
        targetname: "gman_end_talk1"
        position: Qt.vector3d(-4.46, -29.81, 9.19)
        entity: "end_gman"
        sentence: "!GM_WISE"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 5.2
        spawnflags: 12
    }

    Message {
        targetname: "end_hired_title"
        position: Qt.vector3d(-4.48, -29.44, 8.88)
        message: "TRAITOR"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "kill_train_gman"
        position: Qt.vector3d(6.97, -2.14, 12.05)
        killtarget: "train_gman"
    }

    MultiManager {
        targetname: "start_loser_mm"
        position: Qt.vector3d(7.39, -2, 12)
        targets: [{ name: "portal_close_sound1", delay: 0 }, { name: "zap_sound_2", delay: 4 }, { name: "zap_sound_1", delay: 4 }, { name: "traindoorsound", delay: 0 }, { name: "portal_beam", delay: 0 }, { name: "flyer_1", delay: 2 }, { name: "loser_mm", delay: 4 }, { name: "loser_ms", delay: 4 }, { name: "end_push", delay: 0 }, { name: "start_flash", delay: 4 }, { name: "gman_train_loser_talk", delay: 0 }, { name: "traindoor", delay: 0 }, { name: "portal", delay: 0 }, { name: "kill_teleport_to_end", delay: 0 }]
    }

    RelayTrigger {
        targetname: "kill_teleport_to_end"
        position: Qt.vector3d(7.39, -2.14, 11.64)
        triggerstate: 1
        killtarget: "teleport_to_end"
    }

    RelayTrigger {
        targetname: "kill_train_gman"
        position: Qt.vector3d(7.39, -2.14, 11.81)
        killtarget: "start_loser_mm"
    }

    ScriptedSentence {
        targetname: "gman_train_loser_talk"
        position: Qt.vector3d(7.34, -2.36, 10.12)
        entity: "train_gman"
        sentence: "!GM_WONTWORK"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 3.4
        spawnflags: 12
    }

    PathCorner {
        targetname: "traindoor4"
        target: "traindoor1"
        position: Qt.vector3d(6.27, -2.05, 12.14)
    }

    PushTrigger {
        brush: map.model_105
        targetname: "end_push"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 10
        spawnflags: 2
        mins: Qt.vector3d(6.27, -2.58, 11.73)
        maxs: Qt.vector3d(6.48, -1.52, 12.41)
    }

    TeleportTrigger {
        body: map.model_106
        target: "loser"
        master: "loser_ms"
    }

    MultiSource {
        targetname: "loser_ms"
        position: Qt.vector3d(7.2, -2.1, 11.51)
    }

    MultiManager {
        targetname: "loser_mm"
        position: Qt.vector3d(21.8, 13.84, -2.32)
        targets: [{ name: "cd_track_winner", delay: 19 }, { name: "teleport_to_wincam_ms", delay: 5.8 }, { name: "end_stuff_mm", delay: 8 }, { name: "win_cam", delay: 6 }, { name: "cd_track_loser", delay: 0 }, { name: "end_fade_out", delay: 4 }, { name: "end_fired_title", delay: 7 }, { name: "loser_gman_talk", delay: 0.5 }]
    }

    GMan {
        targetname: "loser_gman"
        position: Qt.vector3d(20.62, 13.12, -1.42)
        eulerRotation: Qt.vector3d(0, -39, 0)
    }

    ScriptedSentence {
        targetname: "loser_gman_talk"
        position: Qt.vector3d(22.28, 13.76, -2.33)
        entity: "loser_gman"
        sentence: "!GM_REGRET"
        listener: "player"
        duration: 20
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 2.7
        spawnflags: 12
    }

    Render {
        targetname: "invis_gman"
        target: "loser_gman"
        position: Qt.vector3d(22.48, 14.14, -1.48)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AutoTrigger {
        target: "invis_gman"
        position: Qt.vector3d(22.46, 14.14, -0.9)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    Message {
        targetname: "end_fired_title"
        position: Qt.vector3d(21.77, 13.84, -2.72)
        message: "LOSER"
        spawnflags: 1
    }

    MultiManager {
        targetname: "start_flyers"
        position: Qt.vector3d(-5.12, 18.77, -1.84)
        targets: [{ name: "flyer_5_start", delay: 0 }, { name: "flyer_4_start", delay: 0 }, { name: "flyer_3_start", delay: 0 }, { name: "flyer_2_start", delay: 0 }, { name: "flyer_1_start", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "zap_sound_1"
        position: Qt.vector3d(-31.12, 15.6, 29.52)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 2
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "zap_sound_2"
        position: Qt.vector3d(-30.88, 15.6, 29.44)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 2
        spawnflags: 53
    }

    AmbientGeneric {
        position: Qt.vector3d(-16.15, 4, 0.68)
        message: "ambience/wind1.wav"
        looped: true
        health: 3
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-15.92, 2.08, -4.8)
        message: "ambience/burning1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(28.28, -26.22, 18.2)
        message: "ambience/alienwind2.wav"
        looped: true
        health: 1
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-34.04, -33.29, 33.49)
        message: "ambience/alien_builder.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(7.2, -3.1, 11.8)
        message: "ambience/alien_powernode.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(20.22, 15.52, -1.95)
        message: "ambience/alien_creeper.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(20.26, 15.52, -2.28)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    MusicTrigger {
        body: map.model_107
        targetname: "cd_track_loser"
        health: 16
    }

    Beam {
        targetname: "portal_beam"
        position: Qt.vector3d(5.99, -2.12, 12.11)
        source: "sprites/laserbeam.png"
        lightningStart: "portal_beam"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 20
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 0.64
        rendercolor: "#189628"
        spawnflags: 2
    }

    MusicTrigger {
        body: map.model_108
        targetname: "cd_track_winner"
        health: 25
    }

    MultiManager {
        targetname: "end_stuff_mm"
        position: Qt.vector3d(-3.52, -28.9, 9.48)
        targets: [{ name: "valveis", delay: 15 }, { name: "end3", delay: 30 }, { name: "end2", delay: 25 }, { name: "end1", delay: 20 }, { name: "gametitle", delay: 10 }]
    }

    Message {
        targetname: "gametitle"
        position: Qt.vector3d(-3.52, -29.44, 9.3)
        message: "GAMETITLE"
        spawnflags: 1
    }

    Message {
        targetname: "end1"
        position: Qt.vector3d(-3.52, -29.44, 9.11)
        message: "END1"
        spawnflags: 1
    }

    Message {
        targetname: "end2"
        position: Qt.vector3d(-3.52, -29.44, 8.94)
        message: "END2"
        spawnflags: 1
    }

    Message {
        targetname: "end3"
        position: Qt.vector3d(-3.52, -29.44, 8.77)
        message: "END3"
        spawnflags: 1
    }

    Message {
        targetname: "valveis"
        position: Qt.vector3d(-3.69, -29.44, 9.02)
        message: "VALVEIS"
        spawnflags: 1
    }

    CameraTrigger {
        targetname: "win_cam"
        target: "end_gman"
        position: Qt.vector3d(-3.87, -29.02, 9.16)
        wait: 9999
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Fade {
        targetname: "end_fade_out"
        position: Qt.vector3d(22.04, 13.84, -2.72)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 10
        duration: 2
    }

    FlyerFlock {
        position: Qt.vector3d(18.24, -26.72, 21.92)
        flockSize: 8
        flockRadius: 1.28
    }

    FlyerFlock {
        position: Qt.vector3d(16.16, -26.72, 8.48)
        flockSize: 8
        flockRadius: 1.28
    }

    FlyerFlock {
        position: Qt.vector3d(18.24, -26.72, -11.68)
        flockSize: 8
        flockRadius: 1.28
    }

    AmbientGeneric {
        targetname: "traindoorsound"
        position: Qt.vector3d(6, -2, 11.59)
        message: "doors/doormove2.wav"
        soundLength: 1.9
        health: 7
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "traindoorsoundstop"
        position: Qt.vector3d(6, -2, 11.76)
        message: "doors/doorstop7.wav"
        soundLength: 1.4
        health: 7
        spawnflags: 50
    }

    OnceTrigger {
        body: map.model_109
    }

    ChangeLevelTrigger {
        body: map.model_110
        targetname: "change_to_c5a1"
        nextMap: "c4a3"
        landmark: "c4a3toc5a1"
    }

    InfoLandmark {
        targetname: "c4a3toc5a1"
        position: Qt.vector3d(-33.99, -34.67, 28.16)
    }

    MultiSource {
        targetname: "tele_start_room_ms"
        position: Qt.vector3d(-33.82, -34.17, 28.62)
    }

    TeleportTrigger {
        body: map.model_111
        target: "start_dest_1"
        master: "tele_start_room_ms"
    }

    Player {
        id: player
        position: Qt.vector3d(-34.08, -34.84, 33.83)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    AutoTrigger {
        target: "strip_weapons"
        position: Qt.vector3d(-30.24, 3.52, 29.92)
        delay: 0.3
        spawnflags: 1
    }

    WeaponStrip {
        targetname: "strip_weapons"
        position: Qt.vector3d(-30.24, 3.52, 29.6)
    }

    MultiSource {
        targetname: "teleport_to_wincam_ms"
        position: Qt.vector3d(22.05, 13.84, -3.01)
    }

    TeleportTrigger {
        body: map.model_112
        target: "v_exit_green_room1"
        master: "teleport_to_wincam_ms"
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "portal_start_sound1"
        position: Qt.vector3d(5.98, -2.08, 12.26)
        message: "ambience/particle_suck1.wav"
        soundLength: 2.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "portal_start_sound2"
        position: Qt.vector3d(5.97, -2.08, 12.43)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "portal_close_sound1"
        position: Qt.vector3d(6.2, -2.08, 12.43)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 56
    }

    AutoTrigger {
        target: "tele_start_room_ms"
        position: Qt.vector3d(-33.76, -34.4, 28.32)
        triggerstate: 2
        delay: 0.3
        spawnflags: 1
    }
}
