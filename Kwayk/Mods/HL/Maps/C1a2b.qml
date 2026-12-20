import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Office Complex"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a2b/maps/lightmap.png")
    }

    Assets.C1a2b_map {
        id: map
    }

    Assets.C1a2b_map_hull0 {
        id: hull
    }

    Assets.C1a2b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a2b/meshes/solid_0_hull0_mesh.mesh")
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c1a2a"
        landmark: "ab"
    }

    Barney {
        targetname: "barney_speak"
        position: Qt.vector3d(1.23, 1.08, -10.34)
        eulerRotation: Qt.vector3d(0, -32, 0)
    }

    MultipleTrigger {
        body: map.model_2
        target: "2door4"
        wait: 4
        killtarget: "notopening2"
        spawnflags: 1
    }

    Headcrab {
        position: Qt.vector3d(3.64, 2.34, -12.96)
        eulerRotation: Qt.vector3d(0, -84, 0)
        spawnflags: 2
    }

    Breakable {
        body: map.model_3
        targetname: "boxes"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(2.4, -0.9, -10.7)
        maxs: Qt.vector3d(3.04, -0.2, -10.06)
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1.76, -0.9, -11.54)
        maxs: Qt.vector3d(2.4, -0.26, -10.9)
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(8.38, -0.52, -14.88)
        maxs: Qt.vector3d(9.02, 0.12, -14.24)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.26, -0.52, -10.34)
        maxs: Qt.vector3d(7.9, 0.12, -9.7)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(0.8, 1.92, -7.52)
        maxs: Qt.vector3d(2.42, 2.08, -6.42)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(1.32, 1.92, -6.63)
        maxs: Qt.vector3d(1.56, 2.08, -6.42)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 260
        mins: Qt.vector3d(1.65, 1.92, -7.52)
        maxs: Qt.vector3d(1.88, 2.08, -7.31)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(2.26, 1.92, -7.22)
        maxs: Qt.vector3d(2.42, 2.08, -6.74)
    }

    OnceTrigger {
        body: map.model_11
        target: "zombie_getup_mm"
    }

    InfoLandmark {
        targetname: "vents"
        position: Qt.vector3d(15.18, 2, -5.08)
    }

    ChangeLevelTrigger {
        body: map.model_12
        nextMap: "c1a2c"
        landmark: "vents"
    }

    Bullsquid {
        position: Qt.vector3d(1.42, -0.34, -9.72)
        eulerRotation: Qt.vector3d(0, -81, 0)
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_13
        target: "boxes"
    }

    ScientistDead {
        position: Qt.vector3d(1.76, -0.9, -10.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 1
        modelBody: 1
    }

    InfoDecal {
        position: Qt.vector3d(1.65, -0.9, -10.41)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.96, -0.9, -10.41)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.08, -0.9, -10.16)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.43, -0.9, -10.03)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.51, -0.9, -10.21)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.86, -0.9, -9.93)
        source: "decals/_blood6.png"
    }

    Headcrab {
        position: Qt.vector3d(3, 2.52, -8.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(7.62, 0.62, -3.82)
        radius: 1.28
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(8.56, 0.62, -7.22)
        radius: 1.28
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(9.48, 0.62, -7.18)
        radius: 1.28
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(10.6, 0.62, -7.1)
        radius: 1.28
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(10.6, 0.96, -8.26)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(9.48, 0.96, -8.34)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(8.56, 0.96, -8.38)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(6.94, 1.1, -5.76)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(6.62, 1.1, -3.8)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(17.08, 2, -6.7)
        radius: 0.5
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(15.2, 2, -4.7)
        radius: 1.28
        roomtype: 27
    }

    AmbientGeneric {
        position: Qt.vector3d(17.08, 2.02, -7.62)
        message: "ambience/wind1.wav"
        looped: true
        health: 1
        volstart: 1
        spawnflags: 2
    }

    MultipleTrigger {
        body: map.model_14
        target: "2door4"
        wait: 4
        master: "multi3"
    }

    MultiSource {
        targetname: "multi3"
        target: "2door4"
        position: Qt.vector3d(12.6, 0.96, -7.78)
    }

    OnceTrigger {
        body: map.model_15
        target: "multi3"
    }

    Pushable {
        body: map.model_16
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_17
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_18
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Headcrab {
        position: Qt.vector3d(18.24, 4.06, -8.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(6.28, 1.36, -18.14)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(1.74, 1.36, -13)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(13.52, 1, -8.3)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(12.48, 1, -8.3)
        radius: 1.28
        roomtype: 1
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        renderfx: 8
    }

    Rotating {
        body: map.model_20
        position: Qt.vector3d(-0.46, 3.15, -12.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 75
        fanfriction: 20
        dmg: 50
        volume: 1
        spawnflags: 139
        renderfx: 8
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_23
        mins: Qt.vector3d(-1.48, 0.64, -11.4)
        maxs: Qt.vector3d(-0.88, 2.94, -11.38)
    }

    Headcrab {
        position: Qt.vector3d(4.48, 2.34, -13.12)
        eulerRotation: Qt.vector3d(0, -84, 0)
        spawnflags: 2
    }

    Headcrab {
        position: Qt.vector3d(6.44, 2.52, -10.82)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 2
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(8.42, 2.2, -13.46)
        maxs: Qt.vector3d(8.94, 2.72, -13.44)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(8.42, 2.2, -10.4)
        maxs: Qt.vector3d(8.94, 2.72, -10.38)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(5.6, 2.08, -13.28)
        maxs: Qt.vector3d(5.62, 2.62, -12.72)
    }

    Breakable {
        body: map.model_27
        target: "dyingbarney"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(16.72, 1.8, -7.82)
        maxs: Qt.vector3d(17.44, 2.24, -7.8)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(1.52, 3.16, -12.4)
        maxs: Qt.vector3d(2.76, 3.18, -11.68)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(11.22, 5.12, -2.76)
        maxs: Qt.vector3d(12.8, 5.16, -1.44)
    }

    Breakable {
        body: map.model_30
        targetname: "crab_spawn_debris_3"
        target: "crab_spawn_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(11.22, 5.12, -4.06)
        maxs: Qt.vector3d(12.8, 5.16, -2.76)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(11.22, 5.12, -5.34)
        maxs: Qt.vector3d(12.8, 5.16, -4.06)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(11.22, 5.12, -6.62)
        maxs: Qt.vector3d(12.8, 5.16, -5.34)
    }

    Breakable {
        body: map.model_33
        targetname: "crab_spawn_debris_5"
        target: "crab_spawn_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(9.6, 5.12, -6.62)
        maxs: Qt.vector3d(11.22, 5.16, -5.34)
    }

    Breakable {
        body: map.model_34
        targetname: "crab_spawn_debris_4"
        target: "crab_spawn_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(9.6, 5.12, -5.34)
        maxs: Qt.vector3d(11.22, 5.16, -4.06)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(9.6, 5.12, -4.06)
        maxs: Qt.vector3d(11.22, 5.16, -2.76)
    }

    Breakable {
        body: map.model_36
        targetname: "crab_spawn_debris_1"
        target: "crab_spawn_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(9.6, 5.12, -2.76)
        maxs: Qt.vector3d(11.22, 5.16, -1.44)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(8, 5.12, -6.62)
        maxs: Qt.vector3d(9.6, 5.16, -5.4)
    }

    Breakable {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(8, 5.12, -5.4)
        maxs: Qt.vector3d(9.6, 5.16, -4.06)
    }

    Breakable {
        body: map.model_39
        targetname: "crab_spawn_debris_2"
        target: "crab_spawn_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(8, 5.12, -4.06)
        maxs: Qt.vector3d(9.6, 5.16, -2.76)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(8, 5.12, -2.76)
        maxs: Qt.vector3d(9.6, 5.16, -1.44)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(7.68, 5.12, -4.06)
        maxs: Qt.vector3d(8, 5.16, -2.76)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(7.68, 5.12, -2.76)
        maxs: Qt.vector3d(8, 5.16, -1.44)
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(7.68, 5.12, -5.4)
        maxs: Qt.vector3d(8, 5.16, -4.06)
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 260
        mins: Qt.vector3d(7.68, 5.12, -6.62)
        maxs: Qt.vector3d(8, 5.16, -5.4)
    }

    InfoLandmark {
        targetname: "ab"
        position: Qt.vector3d(5.9, 1.98, -17.38)
    }

    Player {
        id: player
        position: Qt.vector3d(6.1, 1.36, -17.5)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    OnceTrigger {
        body: map.model_45
        target: "from2a"
    }

    EnvSound {
        position: Qt.vector3d(1.78, 1.36, -14.16)
        radius: 1.28
        roomtype: 18
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(7.2, 2.22, -14.94)
        maxs: Qt.vector3d(7.22, 2.72, -14.42)
    }

    Breakable {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(2.72, 2.1, -13.62)
        maxs: Qt.vector3d(3.24, 2.7, -13.6)
    }

    Breakable {
        body: map.model_48
        targetname: "crableap"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 400
        material: 4
        mins: Qt.vector3d(6.66, 2.08, -11.2)
        maxs: Qt.vector3d(6.68, 3.12, -10.4)
    }

    OnceTrigger {
        body: map.model_49
        target: "crableap"
    }

    Headcrab {
        position: Qt.vector3d(6.06, 2.52, -10.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 2
    }

    Headcrab {
        position: Qt.vector3d(6.04, 2.52, -10.94)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 2
    }

    MultiSource {
        targetname: "multi1"
        target: "script1"
        position: Qt.vector3d(2.34, 0.94, -13.16)
    }

    Spark {
        position: Qt.vector3d(-0.54, 3.2, -12.04)
        spawnflags: 96
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_54
        targetname: "boxes"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        spawnobject: 9
        spawnflags: 256
        mins: Qt.vector3d(1.92, -0.9, -10.08)
        maxs: Qt.vector3d(2.82, -0.26, -9.18)
    }

    Glow {
        position: Qt.vector3d(3.84, 1.69, -12.04)
        source: "sprites/glow03.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#ff0000"
    }

    Beam {
        position: Qt.vector3d(3.54, 2.95, -12.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "s1b"
        lightningEnd: "s1a"
        life: 0
        strikeTime: 1
        boltWidth: 250
        noiseAmplitude: 2
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 75
        rendercolor: "#46463c"
        spawnflags: 257
    }

    InfoTarget {
        targetname: "s1a"
        position: Qt.vector3d(3.54, 1.82, -12.24)
    }

    InfoTarget {
        targetname: "s1b"
        position: Qt.vector3d(3.54, 2.69, -12.24)
    }

    Spark {
        position: Qt.vector3d(3.54, 1.82, -12.24)
        spawnflags: 96
    }

    Glow {
        position: Qt.vector3d(3.04, 1.69, -12.03)
        source: "sprites/glow03.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#ff0000"
    }

    Barney {
        targetname: "friend"
        position: Qt.vector3d(18.46, 0.64, -8.98)
        eulerRotation: Qt.vector3d(0, 41, 0)
        spawnflags: 2
    }

    Barney {
        targetname: "dying"
        position: Qt.vector3d(18.04, 0.64, -9.34)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "bubblestop"
        position: Qt.vector3d(14.78, 0.64, -8.96)
        entity: "bubbles"
        play: "idle1"
        moveTo: 1
        radius: 5.12
        angle: 270
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "dyingbarney"
        position: Qt.vector3d(18.4, 0.64, -9.06)
        entity: "friend"
        play: "dying_friend"
        idle: "dying_friendidle"
        moveTo: 4
        radius: 5.12
        angle: 68
        spawnflags: 2
    }

    Zombie {
        targetname: "bubbles"
        position: Qt.vector3d(14.74, 0.64, -11.08)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    ScriptedSequence {
        targetname: "dyingbarney"
        position: Qt.vector3d(18.28, 0.64, -9.32)
        entity: "dying"
        play: "dying_barney"
        idle: "dying_barneyidle"
        moveTo: 4
        radius: 5.12
        angle: 100
        spawnflags: 10
    }

    InfoDecal {
        position: Qt.vector3d(6.79, 0.48, -3.69)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.17, 0.32, -3.63)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.34, 0.16, -3.69)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.36, 1.19, -4.66)
        source: "decals/_hand1.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.43, 0, -3.58)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.2, 0, -3.69)
        source: "decals/_blood4.png"
    }

    ScriptedSequence {
        targetname: "dyingbarney"
        target: "bubblestop"
        position: Qt.vector3d(14.73, 0.64, -11.08)
        entity: "bubbles"
        idle: "idle1"
        moveTo: 4
        radius: 5.12
        angle: 185
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(17.12, 2, -7.97)
        radius: 0.5
        roomtype: 1
    }

    Scientist {
        targetname: "doorgetterguy"
        position: Qt.vector3d(18.19, 2.24, -14.14)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "doorgetter1"
        target: "doorgetter2"
        position: Qt.vector3d(17.8, 2.24, -14.14)
        entity: "doorgetterguy"
        idle: "idle1"
        moveTo: 4
        angle: 90
    }

    ScriptedSequence {
        targetname: "doorgetter2"
        target: "doorgetter3"
        position: Qt.vector3d(13.4, 0.64, -8.32)
        entity: "doorgetterguy"
        moveTo: 2
        angle: 90
    }

    OnceTrigger {
        body: map.model_55
        target: "doorgetter1"
    }

    ScriptedSequence {
        targetname: "doorgetter3"
        position: Qt.vector3d(11.84, 0.64, -8.48)
        entity: "doorgetterguy"
        moveTo: 2
        angle: 90
    }

    OnceTrigger {
        body: map.model_56
        target: "2door4"
        delay: 3.2
        spawnflags: 3
    }

    RotatingDoor {
        body: map.model_57
        targetname: "keypad_door1"
        position: Qt.vector3d(2.93, 1.12, -8.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 16
    }

    RotatingDoor {
        body: map.model_58
        targetname: "keypad_door1"
        position: Qt.vector3d(2.93, 1.12, -8.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 16
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        rendermode: 2
        renderamt: 15
        mins: Qt.vector3d(2.93, 0.76, -8.15)
        maxs: Qt.vector3d(3.01, 1.64, -7.91)
    }

    OnceTrigger {
        body: map.model_60
        target: "keypad_door1"
        killtarget: "keypad_door_sound"
    }

    Door {
        body: map.model_61
        targetname: "keypad_door_sound"
        target: "keypad_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0
        wait: 1
        lockedSound: 12
        killtarget: "keypad_door_sound"
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(3.04, 0.97, -8.4)
        maxs: Qt.vector3d(3.06, 1.15, -8.26)
    }

    Illusionary {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pendulum {
        body: map.model_67
        position: Qt.vector3d(2.89, 0.46, -10.39)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 129
    }

    Pendulum {
        body: map.model_68
        position: Qt.vector3d(4.21, 0.46, -10.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Pendulum {
        body: map.model_69
        position: Qt.vector3d(1.57, 0.46, -10.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Glow {
        position: Qt.vector3d(4.21, 0.38, -10.4)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(1.57, 0.38, -10.4)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    AutoTrigger {
        target: "exitsignmm1"
        position: Qt.vector3d(1.5, 1.97, -15.07)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "exitsignmm1"
        position: Qt.vector3d(1.49, 1.97, -14.86)
        targets: [{ name: "exitsignmm2", delay: 0.5 }, { name: "exitsign1", delay: 0.5 }]
    }

    MultiManager {
        targetname: "exitsignmm2"
        position: Qt.vector3d(1.49, 1.97, -14.68)
        targets: [{ name: "exitsignmm3", delay: 0.7 }, { name: "exitsign1", delay: 0.7 }]
    }

    MultiManager {
        targetname: "exitsignmm3"
        position: Qt.vector3d(1.49, 1.97, -14.46)
        targets: [{ name: "exitsignmm1", delay: 0.3 }, { name: "exitsign1", delay: 0.3 }]
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Glow {
        position: Qt.vector3d(4.59, 1.86, -11.38)
        source: "sprites/flare3.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#ff0000"
    }

    Glow {
        position: Qt.vector3d(2.88, 1.86, -11.4)
        source: "sprites/flare3.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#ff0000"
    }

    Breakable {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-1.16, 0.64, -13.1)
        maxs: Qt.vector3d(-0.68, 1.12, -13.08)
    }

    Headcrab {
        position: Qt.vector3d(1.6, 2.26, -13.98)
        eulerRotation: Qt.vector3d(0, -30, 0)
    }

    OnceTrigger {
        body: map.model_72
        target: "tilebreak"
    }

    OnceTrigger {
        body: map.model_73
        target: "tilebreak"
    }

    OnceTrigger {
        body: map.model_74
        target: "tilebreak"
    }

    OnceTrigger {
        body: map.model_75
        target: "divestart"
    }

    Scientist {
        targetname: "divingbob"
        position: Qt.vector3d(18.42, 4.12, -4.7)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Breakable {
        body: map.model_76
        targetname: "window"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(17.64, 4.28, -5.16)
        maxs: Qt.vector3d(17.72, 4.82, -4.32)
    }

    ScriptedSequence {
        targetname: "dive"
        target: "dive1"
        position: Qt.vector3d(18.08, 3.84, -4.7)
        entity: "divingbob"
        play: "divewindow"
        idle: "idle1"
        moveTo: 4
        radius: 40.98
        angle: 90
    }

    ScriptedSequence {
        targetname: "dive1"
        target: "dive2"
        position: Qt.vector3d(16.06, 3.84, -4.74)
        entity: "divingbob"
        play: "pause"
        moveTo: 2
        radius: 40.98
        angle: 90
    }

    ScriptedSequence {
        targetname: "zombiebob3"
        position: Qt.vector3d(16.6, 3.84, -4.7)
        entity: "zombiebob"
        play: "idle1"
        moveTo: 1
        radius: 40.98
        angle: 90
    }

    MultiManager {
        targetname: "divestart"
        position: Qt.vector3d(17.32, 4.32, -5.28)
        targets: [{ name: "zombie", delay: 2 }, { name: "sci_tackle", delay: 1.3 }, { name: "kill_sci_tackle", delay: 1.4 }, { name: "dive", delay: 0 }, { name: "window", delay: 0.4 }]
    }

    MultiManager {
        targetname: "zombie"
        position: Qt.vector3d(17.5, 4.28, -1.99)
        targets: [{ name: "break5", delay: 4 }, { name: "break2c", delay: 2.6 }, { name: "break2b", delay: 2.5 }, { name: "break2a", delay: 2.4 }, { name: "break4", delay: 3.9 }, { name: "break3", delay: 3.6 }, { name: "break1", delay: 0.7 }]
    }

    Zombie {
        targetname: "breakout"
        position: Qt.vector3d(18.88, 3.84, -2.37)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    OnceTrigger {
        body: map.model_77
        target: "zombie"
    }

    Breakable {
        body: map.model_78
        targetname: "break5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(17.6, 3.84, -2.92)
        maxs: Qt.vector3d(17.76, 4.64, -2.3)
    }

    Breakable {
        body: map.model_79
        targetname: "break1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(17.6, 3.84, -2.78)
        maxs: Qt.vector3d(17.76, 4.2, -2.58)
    }

    Breakable {
        body: map.model_80
        targetname: "break4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(17.6, 3.84, -2.54)
        maxs: Qt.vector3d(17.76, 4.2, -2.42)
    }

    Breakable {
        body: map.model_81
        targetname: "break3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(17.6, 4.2, -2.56)
        maxs: Qt.vector3d(17.76, 4.34, -2.46)
    }

    Breakable {
        body: map.model_82
        targetname: "break2c"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(17.6, 4.34, -2.64)
        maxs: Qt.vector3d(17.76, 4.48, -2.44)
    }

    Breakable {
        body: map.model_83
        targetname: "break2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(17.6, 4.48, -2.64)
        maxs: Qt.vector3d(17.76, 4.64, -2.44)
    }

    Breakable {
        body: map.model_84
        targetname: "break2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(17.6, 4.48, -2.56)
        maxs: Qt.vector3d(17.76, 4.73, -2.41)
    }

    ScriptedSequence {
        targetname: "zombie"
        position: Qt.vector3d(17.88, 3.84, -2.66)
        entity: "breakout"
        play: "kick_punch_wall"
        idle: "pause"
        moveTo: 4
        radius: 40.98
        angle: 90
        spawnflags: 2
    }

    PushTrigger {
        brush: map.model_85
        targetname: "sci_tackle"
        movedir: Qt.vector3d(-0.9272, 0, -0.3746)
        speed: 10
        spawnflags: 2
        mins: Qt.vector3d(16.28, 3.86, -5.03)
        maxs: Qt.vector3d(17.03, 4.5, -4.35)
    }

    RelayTrigger {
        targetname: "kill_sci_tackle"
        position: Qt.vector3d(16.45, 4.24, -5.16)
        killtarget: "sci_tackle"
    }

    InfoDecal {
        targetname: "splatter"
        position: Qt.vector3d(16.6, 3.84, -1.32)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        targetname: "splatter"
        position: Qt.vector3d(16.28, 3.84, -1.5)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        targetname: "splatter"
        position: Qt.vector3d(16.63, 3.84, -1.77)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        targetname: "splatter"
        position: Qt.vector3d(16.52, 3.84, -1.94)
        source: "decals/_bigblood2.png"
    }

    AmbientGeneric {
        targetname: "splatsound"
        position: Qt.vector3d(16.26, 4.16, -1.88)
        message: "common/bodysplat.wav"
        soundLength: 2
        health: 10
        spawnflags: 18
    }

    Zombie {
        targetname: "jumperz"
        position: Qt.vector3d(16.4, 5.18, 0.05)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "zjump"
        position: Qt.vector3d(16.4, 5.18, 0.05)
        entity: "jumperz"
        play: "bust_window"
        idle: "idle1"
        moveTo: 4
        radius: 40.98
        angle: 0
    }

    HurtTrigger {
        body: map.model_86
        dmg: 250
    }

    EnvSound {
        position: Qt.vector3d(16.4, 4.48, 1.68)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(16.34, 11.64, 2.2)
        radius: 1.28
        roomtype: 8
    }

    Breakable {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(15.68, 12.24, 1.68)
        maxs: Qt.vector3d(16.32, 12.32, 2.32)
    }

    Door {
        body: map.model_88
        targetname: "brokenele"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.06
        wait: 4
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(15.76, 11.16, 1.52)
        maxs: Qt.vector3d(16.4, 12.12, 1.6)
    }

    Door {
        body: map.model_89
        targetname: "brokenele"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.06
        wait: 4
        movesnd: 2
        stopsnd: 5
        mins: Qt.vector3d(16.4, 11.16, 1.52)
        maxs: Qt.vector3d(17.04, 12.12, 1.6)
    }

    ScriptedSequence {
        targetname: "dangler"
        position: Qt.vector3d(16.4, 9.52, 3.56)
        entity: "cliff"
        play: "fall_elevator"
        idle: "hanging_idle"
        moveTo: 4
        radius: 40.98
        angle: 180
        spawnflags: 40
    }

    OnceTrigger {
        body: map.model_90
        target: "dangler"
        delay: 1
    }

    Scientist {
        targetname: "cliff"
        position: Qt.vector3d(16.82, 12.56, 2.86)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
        triggerCondition: 2
        triggerTarget: "dangler"
        spawnflags: 128
    }

    MultiManager {
        targetname: "zombie"
        position: Qt.vector3d(17.42, 5.34, -0.86)
        targets: [{ name: "kill_zombie_tackle", delay: 3.8 }, { name: "zombie_tackle", delay: 3.6 }, { name: "splatsound", delay: 2.4 }, { name: "splatter", delay: 2.4 }, { name: "zjump", delay: 0 }, { name: "zwindow", delay: 1.5 }]
    }

    Breakable {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(15.2, 5.18, -0.62)
        maxs: Qt.vector3d(15.7, 6.32, -0.61)
    }

    Breakable {
        body: map.model_92
        targetname: "zwindow"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(15.74, 5.18, -0.62)
        maxs: Qt.vector3d(17.06, 6.32, -0.61)
    }

    Breakable {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(17.1, 5.18, -0.62)
        maxs: Qt.vector3d(17.6, 6.32, -0.61)
    }

    Breakable {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(15.74, 5.18, 0.63)
        maxs: Qt.vector3d(17.06, 6.32, 0.64)
    }

    Breakable {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(17.1, 5.18, 0.63)
        maxs: Qt.vector3d(17.6, 6.32, 0.64)
    }

    Breakable {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 40
        mins: Qt.vector3d(15.2, 5.18, 0.63)
        maxs: Qt.vector3d(15.7, 6.32, 0.64)
    }

    PushTrigger {
        brush: map.model_97
        targetname: "zombie_tackle"
        movedir: Qt.vector3d(-0.1564, 0, -0.9877)
        speed: 10
        spawnflags: 2
        mins: Qt.vector3d(15.94, 3.86, -2.33)
        maxs: Qt.vector3d(16.85, 4.5, -1.17)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#1e1e8c"
    }

    RelayTrigger {
        targetname: "kill_zombie_tackle"
        position: Qt.vector3d(17.12, 4.24, -1.6)
        triggerstate: 1
        killtarget: "zombie_tackle"
    }

    InfoDecal {
        position: Qt.vector3d(3.39, 1.09, -9.08)
        source: "decals/_smscorch3.png"
    }

    Spark {
        position: Qt.vector3d(3.32, 1.14, -9.01)
        maxDelay: 6
        spawnflags: 64
    }

    Breakable {
        body: map.model_99
        target: "keycard_boom"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 6
        spawnflags: 256
        mins: Qt.vector3d(3.3, 1.02, -9.07)
        maxs: Qt.vector3d(3.42, 1.2, -8.93)
    }

    Explosion {
        targetname: "keycard_boom"
        position: Qt.vector3d(3.35, 0.81, -9.02)
        magnitude: 2
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_100
        targetname: "transition_to_c1a3"
        nextMap: "c1a3"
        landmark: "c1a2_to_c1a3"
    }

    InfoLandmark {
        targetname: "c1a2_to_c1a3"
        position: Qt.vector3d(15.68, 12.12, 3.2)
    }

    MultipleTrigger {
        body: map.model_101
        target: "transition_to_c1a3"
        wait: 5
    }

    Button {
        body: map.model_102
        target: "broken_ele_button_sound"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 0
        lockedSound: 10
        spawnflags: 65
        mins: Qt.vector3d(15.63, 11.48, 1.68)
        maxs: Qt.vector3d(15.71, 11.64, 1.7)
    }

    AmbientGeneric {
        targetname: "broken_ele_button_sound"
        position: Qt.vector3d(15.67, 11.64, 1.82)
        message: "buttons/button10.wav"
        soundLength: 0.4
        health: 4
        spawnflags: 50
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_105
        mins: Qt.vector3d(16.24, 2.72, 4.8)
        maxs: Qt.vector3d(16.56, 5.44, 4.82)
    }

    Wall {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_109
        mins: Qt.vector3d(17.93, 7.51, 3.12)
        maxs: Qt.vector3d(17.95, 10.23, 3.44)
    }

    Wall {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_112
        mins: Qt.vector3d(16.24, 10.3, 3.53)
        maxs: Qt.vector3d(16.56, 12.29, 3.55)
    }

    Wall {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_114
        mins: Qt.vector3d(14.85, 5.14, 3.16)
        maxs: Qt.vector3d(14.87, 7.86, 3.48)
    }

    Wall {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Button {
        body: map.model_118
        target: "broken_ele_button_sound2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 0
        lockedSound: 10
        spawnflags: 65
        mins: Qt.vector3d(17.13, 4.18, 1.26)
        maxs: Qt.vector3d(17.21, 4.34, 1.28)
    }

    AmbientGeneric {
        targetname: "broken_ele_button_sound2"
        position: Qt.vector3d(17.16, 4.39, 1.17)
        message: "buttons/button10.wav"
        soundLength: 0.4
        health: 4
        spawnflags: 50
    }

    Wall {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_120
        target: "spawn_vort_ms_enable"
    }

    HandgrenadeItem {
        position: Qt.vector3d(3.1, -0.22, -11.98)
    }

    HandgrenadeItem {
        position: Qt.vector3d(3.43, -0.22, -11.99)
    }

    HandgrenadeItem {
        position: Qt.vector3d(3.79, -0.22, -12.02)
        eulerRotation: Qt.vector3d(0, 97, 0)
    }

    OnceTrigger {
        body: map.model_121
        target: "vort_spawner_mm"
        master: "spawn_vort_ms_enable"
    }

    MultiSource {
        targetname: "spawn_vort_ms_enable"
        position: Qt.vector3d(3.96, -0.43, -11.3)
    }

    Sprite {
        targetname: "tele_sprite1"
        position: Qt.vector3d(8.6, -0.17, -12.28)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beam_chaos"
        position: Qt.vector3d(8.6, -0.19, -12.28)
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
        radius: 2
        rendercolor: "#00ff00"
        spawnflags: 34
    }

    Sprite {
        targetname: "tele_sprite2"
        position: Qt.vector3d(8.6, -0.17, -12.28)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    InfoTarget {
        targetname: "center"
        position: Qt.vector3d(8.6, -0.17, -12.28)
    }

    InfoTarget {
        targetname: "atarget2"
        position: Qt.vector3d(8.26, -0.17, -12.28)
    }

    InfoTarget {
        targetname: "btarget2"
        position: Qt.vector3d(8.31, -0.17, -12.45)
    }

    InfoTarget {
        targetname: "ctarget2"
        position: Qt.vector3d(8.43, -0.17, -12.57)
    }

    InfoTarget {
        targetname: "dtarget2"
        position: Qt.vector3d(8.6, -0.17, -12.62)
    }

    InfoTarget {
        targetname: "etarget2"
        position: Qt.vector3d(8.77, -0.17, -12.57)
    }

    InfoTarget {
        targetname: "ftarget2"
        position: Qt.vector3d(8.89, -0.17, -12.45)
    }

    InfoTarget {
        targetname: "gtarget2"
        position: Qt.vector3d(8.94, -0.17, -12.28)
    }

    InfoTarget {
        targetname: "htarget2"
        position: Qt.vector3d(8.89, -0.17, -12.11)
    }

    InfoTarget {
        targetname: "itarget2"
        position: Qt.vector3d(8.77, -0.17, -11.99)
    }

    InfoTarget {
        targetname: "jtarget2"
        position: Qt.vector3d(8.6, -0.17, -11.94)
    }

    InfoTarget {
        targetname: "ktarget2"
        position: Qt.vector3d(8.43, -0.17, -11.99)
    }

    InfoTarget {
        targetname: "ltarget2"
        position: Qt.vector3d(8.31, -0.17, -12.11)
    }

    MultiManager {
        targetname: "teleport_mm1"
        position: Qt.vector3d(9.13, -0.13, -12.3)
        targets: [{ name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "teleport_spawner", delay: 0.5 }, { name: "tele_sprite2", delay: 0 }, { name: "tele_sprite1", delay: 0 }, { name: "teleport_beam_chaos#1", delay: 1 }, { name: "teleport_beam_chaos", delay: 0 }, { name: "teleport_beams#1", delay: 1 }, { name: "teleport_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "teleport_spawner"
        position: Qt.vector3d(8.61, -0.24, -12.28)
        eulerRotation: Qt.vector3d(0, 101, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(8.6, 0.01, -12.28)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(8.6, 0.17, -12.28)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.23, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "atarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.56, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "btarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.89, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ctarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(9.21, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "dtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.22, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "etarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.55, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ftarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.88, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "gtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(9.2, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "htarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.22, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "itarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.55, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "jtarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(8.88, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ktarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "teleport_beams"
        position: Qt.vector3d(9.21, -0.02, -12.91)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "center"
        lightningEnd: "ltarget2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    BuckshotItem {
        position: Qt.vector3d(4.3, -0.19, -11.94)
        eulerRotation: Qt.vector3d(0, 33, 0)
    }

    Pushable {
        body: map.model_122
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Pushable {
        body: map.model_123
        mins: Qt.vector3d(-0.21, -0.28, -0.21)
        maxs: Qt.vector3d(0.21, 0.28, 0.21)
    }

    Sprite {
        targetname: "2tele_sprite1"
        position: Qt.vector3d(8.65, -0.2, -10.94)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beam_chaos"
        position: Qt.vector3d(8.65, -0.22, -10.94)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2teleport_beam_chaos"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#00ff00"
        spawnflags: 34
    }

    Sprite {
        targetname: "2tele_sprite2"
        position: Qt.vector3d(8.65, -0.2, -10.94)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    InfoTarget {
        targetname: "2center"
        position: Qt.vector3d(8.65, -0.2, -10.94)
    }

    InfoTarget {
        targetname: "a_2target2"
        position: Qt.vector3d(8.31, -0.2, -10.94)
    }

    InfoTarget {
        targetname: "b_2target2"
        position: Qt.vector3d(8.36, -0.2, -11.11)
    }

    InfoTarget {
        targetname: "c_2target2"
        position: Qt.vector3d(8.48, -0.2, -11.23)
    }

    InfoTarget {
        targetname: "d_2target2"
        position: Qt.vector3d(8.65, -0.2, -11.28)
    }

    InfoTarget {
        targetname: "e_2target2"
        position: Qt.vector3d(8.82, -0.2, -11.23)
    }

    InfoTarget {
        targetname: "f_2target2"
        position: Qt.vector3d(8.94, -0.2, -11.11)
    }

    InfoTarget {
        targetname: "g_2target2"
        position: Qt.vector3d(8.99, -0.2, -10.94)
    }

    InfoTarget {
        targetname: "h_2target2"
        position: Qt.vector3d(8.94, -0.2, -10.77)
    }

    InfoTarget {
        targetname: "i_2target2"
        position: Qt.vector3d(8.82, -0.2, -10.65)
    }

    InfoTarget {
        targetname: "j_2target2"
        position: Qt.vector3d(8.65, -0.2, -10.6)
    }

    InfoTarget {
        targetname: "k_2target2"
        position: Qt.vector3d(8.48, -0.2, -10.65)
    }

    InfoTarget {
        targetname: "l_2target2"
        position: Qt.vector3d(8.36, -0.2, -10.77)
    }

    MultiManager {
        targetname: "2teleport_mm1"
        position: Qt.vector3d(9.18, -0.16, -10.96)
        targets: [{ name: "2teleport_spawner", delay: 0.5 }, { name: "teleport_sound2", delay: 0.5 }, { name: "teleport_sound", delay: 0 }, { name: "2tele_sprite2", delay: 0 }, { name: "2tele_sprite1", delay: 0 }, { name: "2teleport_beam_chaos#1", delay: 1 }, { name: "2teleport_beam_chaos", delay: 0 }, { name: "2teleport_beams#1", delay: 1 }, { name: "2teleport_beams", delay: 0 }]
    }

    MonsterMaker {
        targetname: "2teleport_spawner"
        position: Qt.vector3d(8.66, -0.22, -10.94)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "teleport_sound"
        position: Qt.vector3d(8.65, -0.02, -10.94)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "teleport_sound2"
        position: Qt.vector3d(8.65, 0.14, -10.94)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.28, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "a_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.61, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "b_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.94, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "c_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(9.26, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "d_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.27, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "e_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.6, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "f_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.93, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "g_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(9.25, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "h_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.27, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "i_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.6, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "j_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(8.93, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "k_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    Beam {
        targetname: "2teleport_beams"
        position: Qt.vector3d(9.26, -0.05, -11.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "2center"
        lightningEnd: "l_2target2"
        life: 0
        strikeTime: 0
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2
        rendercolor: "#c5f3a9"
        spawnflags: 2
    }

    MultiManager {
        targetname: "vort_spawner_mm"
        position: Qt.vector3d(5.71, -0.2, -9.97)
        targets: [{ name: "teleport_mm1", delay: 0 }, { name: "2teleport_mm1#1", delay: 2 }]
    }

    HealthCharger {
        body: map.model_124
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(0, 0.92, -8.09)
        maxs: Qt.vector3d(0.08, 1.4, -7.77)
    }

    GlockclipItem {
        position: Qt.vector3d(1.37, 1, -8.39)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(1.05, 1, -8.38)
        eulerRotation: Qt.vector3d(0, 29, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(0.5, 0.94, -7.44)
    }

    HandgrenadeItem {
        position: Qt.vector3d(0.84, 0.94, -7.69)
    }

    HandgrenadeItem {
        position: Qt.vector3d(1.18, 0.94, -7.43)
    }

    ShotgunItem {
        position: Qt.vector3d(1.7, 0.94, -8.04)
        eulerRotation: Qt.vector3d(0, 79, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(2.03, 0.94, -8.17)
    }

    BuckshotItem {
        position: Qt.vector3d(2.11, 0.94, -7.75)
        eulerRotation: Qt.vector3d(0, -50, 0)
    }

    InfoLandmark {
        targetname: "freezer"
        position: Qt.vector3d(16.56, 1.16, 7.68)
    }

    ChangeLevelTrigger {
        body: map.model_125
        nextMap: "c1a2c"
        landmark: "freezer"
    }

    Pendulum {
        body: map.model_126
        position: Qt.vector3d(1.89, 1.9, -10.98)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 3
        speed: 5
        spawnflags: 129
    }

    Pendulum {
        body: map.model_127
        position: Qt.vector3d(3.21, 1.9, -10.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Pendulum {
        body: map.model_128
        position: Qt.vector3d(0.57, 1.9, -10.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 6
        speed: 10
        spawnflags: 129
    }

    Glow {
        position: Qt.vector3d(3.21, 1.82, -10.99)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(0.57, 1.82, -10.99)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#f4f188"
        renderfx: 14
    }

    GMan {
        targetname: "gman"
        position: Qt.vector3d(12.63, 4.27, -9.13)
        eulerRotation: Qt.vector3d(0, 180, 0)
        triggerCondition: 2
        triggerTarget: "gman_flee1"
    }

    EnvSound {
        position: Qt.vector3d(8, 0.62, -5.58)
        radius: 1.28
        roomtype: 10
    }

    Wall {
        body: map.model_129
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_130
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScientistDead {
        position: Qt.vector3d(10.31, 0, -5.04)
        eulerRotation: Qt.vector3d(0, -107, 0)
        pose: 4
        modelBody: -1
    }

    ScientistDead {
        position: Qt.vector3d(10.06, 0, -2.68)
        eulerRotation: Qt.vector3d(0, -88, 0)
        pose: 6
        modelBody: -1
    }

    ScientistDead {
        position: Qt.vector3d(9.25, 0, -3.94)
        eulerRotation: Qt.vector3d(0, -60, 0)
        pose: 5
        modelBody: -1
    }

    Zombie {
        targetname: "hungry2"
        position: Qt.vector3d(8.81, 0, -4.04)
        eulerRotation: Qt.vector3d(0, -140, 0)
        triggerCondition: 2
        triggerTarget: "zombie_getup_mm"
    }

    ScriptedSequence {
        targetname: "zombie_exit_idle"
        position: Qt.vector3d(8.81, 0, -4.04)
        entity: "hungry2"
        play: "eatbodystand"
        idle: "eatbody"
        moveTo: 4
        radius: 5.12
        angle: 220
    }

    InfoDecal {
        position: Qt.vector3d(9.38, 0.32, -3.99)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.23, 0.32, -2.57)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.25, 0.1, -5.32)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.7, 0, -2.28)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.19, 0, -2.76)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.01, 0, -3.52)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.62, 0, -4.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.08, 0, -3.71)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.24, 0, -5.05)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.09, 0, -3.79)
        source: "decals/_bigblood2.png"
    }

    Illusionary {
        body: map.model_132
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MonsterMaker {
        targetname: "crab_spawn_1"
        position: Qt.vector3d(10.42, 5.5, -1.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "crab_spawn_2"
        position: Qt.vector3d(8.84, 5.5, -3.38)
        eulerRotation: Qt.vector3d(0, -79, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "crab_spawn_3"
        position: Qt.vector3d(11.96, 5.5, -3.38)
        eulerRotation: Qt.vector3d(0, 81, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "crab_spawn_4"
        position: Qt.vector3d(9.9, 5.5, -4.66)
        eulerRotation: Qt.vector3d(0, -120, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "crab_spawn_5"
        position: Qt.vector3d(10.36, 5.5, -5.98)
        eulerRotation: Qt.vector3d(0, 169, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MultiManager {
        targetname: "tilebreak_mm"
        position: Qt.vector3d(12.52, 0.8, -1.78)
        targets: [{ name: "crab_spawn_relay_3", delay: 0.6 }, { name: "crab_spawn_relay_5", delay: 0 }, { name: "crab_spawn_relay_4", delay: 0.8 }, { name: "crab_spawn_relay_2", delay: 0.3 }, { name: "crab_spawn_relay_1", delay: 0 }, { name: "crab_spawn_5", delay: 0 }, { name: "crab_spawn_4", delay: 0.8 }, { name: "crab_spawn_3", delay: 0.6 }, { name: "crab_spawn_2", delay: 0.3 }, { name: "crab_spawn_1", delay: 0 }]
    }

    MultiManager {
        targetname: "zombie_getup_mm"
        position: Qt.vector3d(8.84, 0.86, -4.32)
        targets: [{ name: "zombie_exit_idle", delay: 0 }, { name: "tilebreak_mm", delay: 0 }]
    }

    Breakable {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.78, 0.39, -4.62)
        maxs: Qt.vector3d(12.8, 1.23, -3.11)
    }

    Breakable {
        body: map.model_134
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(13.23, 0, -5.05)
        maxs: Qt.vector3d(13.25, 1.28, -4.89)
    }

    Breakable {
        body: map.model_135
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.78, 0.1, -4.61)
        maxs: Qt.vector3d(12.8, 0.65, -3)
    }

    Breakable {
        body: map.model_136
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.76, 0.93, -4.62)
        maxs: Qt.vector3d(12.8, 1.17, -2.96)
    }

    Breakable {
        body: map.model_137
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.76, 0.09, -4.62)
        maxs: Qt.vector3d(12.8, 0.33, -2.96)
    }

    Breakable {
        body: map.model_138
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(13.12, 0.93, -4.62)
        maxs: Qt.vector3d(13.14, 1.17, -2.96)
    }

    Breakable {
        body: map.model_139
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(13.12, 0.43, -4.66)
        maxs: Qt.vector3d(13.14, 0.67, -3)
    }

    Breakable {
        body: map.model_140
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(13.12, 0.01, -4.66)
        maxs: Qt.vector3d(13.14, 0.25, -3)
    }

    Wall {
        body: map.model_141
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_142
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_143
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_144
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_145
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_146
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_147
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_148
        target: "zombie_getup_mm"
    }

    Wall {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ScriptedSentence {
        targetname: "cliff_sentence"
        position: Qt.vector3d(16.91, 12.24, 4.28)
        entity: "cliff"
        sentence: "!sc_dangling"
        listener: "player"
        duration: 10
        refire: 3
        radius: 5.12
        soundLength: 3.9
    }

    OnceTrigger {
        body: map.model_150
        target: "cliff_sentence"
        delay: 1
    }

    RotatingDoor {
        body: map.model_151
        targetname: "2door4"
        position: Qt.vector3d(12.99, 1.12, -7.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 16
    }

    RotatingDoor {
        body: map.model_152
        targetname: "2door4"
        position: Qt.vector3d(12.99, 1.12, -7.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 16
        rendermode: 2
        renderamt: 96
    }

    Door {
        body: map.model_153
        targetname: "notopening2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(12.93, 0.96, -8.64)
        maxs: Qt.vector3d(12.94, 1.14, -8.62)
    }

    Door {
        body: map.model_154
        targetname: "notopening2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        mins: Qt.vector3d(13.17, 4.16, -8.64)
        maxs: Qt.vector3d(13.18, 4.34, -8.62)
    }

    Wall {
        body: map.model_155
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 40
    }

    RotatingDoor {
        body: map.model_156
        targetname: "from2a"
        position: Qt.vector3d(1.35, 1.12, -13.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 18
    }

    RotatingDoor {
        body: map.model_157
        targetname: "from2a"
        position: Qt.vector3d(1.35, 1.12, -13.47)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        spawnflags: 18
        rendermode: 2
        renderamt: 50
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(1.74, 1.8, -13.3)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(1.74, 1.8, -13.1)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_158
        targetname: "exitsign1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(6.82, 5, -8.82)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(6.82, 5, -8.62)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_159
        targetname: "exitsign1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_160
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 40
    }

    ScriptedSequence {
        targetname: "gman_glare1"
        target: "gman_glare2"
        position: Qt.vector3d(12.83, 3.84, -8.32)
        entity: "gman"
        play: "idlebrush"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    OnceTrigger {
        body: map.model_161
        target: "gman_glare1"
    }

    ScriptedSequence {
        targetname: "gman_glare2"
        position: Qt.vector3d(6.85, 3.84, -9.38)
        entity: "gman"
        play: "idlebrush"
        moveTo: 1
        radius: 5.12
        angle: 270
        killtarget: "gman"
    }

    Light {
        targetname: "exitsign1"
        position: Qt.vector3d(12.68, 5, -8.33)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "exitsign1"
        position: Qt.vector3d(12.8, 4.09, -8.25)
        style: 32
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "dive2"
        position: Qt.vector3d(14.66, 3.84, -9.39)
        entity: "divingbob"
        play: "pause"
        moveTo: 2
        radius: 40.98
        angle: 0
    }

    OnceTrigger {
        body: map.model_162
        target: "talking_barney_1"
    }

    ScriptedSentence {
        targetname: "talking_barney_1"
        position: Qt.vector3d(1.34, 1.11, -9.98)
        entity: "barney_speak"
        sentence: "!BA_BULLSQUID"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        soundLength: 5
        spawnflags: 5
    }

    OnceTrigger {
        body: map.model_163
        target: "talking_barney2"
    }

    ScriptedSentence {
        targetname: "talking_barney2"
        target: "talking_barney3"
        position: Qt.vector3d(18.88, 1.15, -8.82)
        entity: "friend"
        sentence: "!BA_SURFACE"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        soundLength: 4.3
        delay: 5
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "talking_barney3"
        position: Qt.vector3d(18.92, 1.15, -9.25)
        entity: "friend"
        sentence: "!BA_CLIMB"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        soundLength: 3.2
        spawnflags: 5
    }

    Render {
        targetname: "render_off"
        target: "gman"
        position: Qt.vector3d(13.46, 1.62, -9.58)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "render_off"
        target: "friend"
        position: Qt.vector3d(13.46, 1.62, -9.94)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "render_off"
        target: "dying"
        position: Qt.vector3d(13.46, 1.62, -10.34)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "render_off"
        target: "bubbles"
        position: Qt.vector3d(13.47, 1.62, -10.71)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "render_on"
        target: "gman"
        position: Qt.vector3d(13.82, 1.62, -9.58)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "render_on"
        target: "friend"
        position: Qt.vector3d(13.82, 1.62, -9.94)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "render_on"
        target: "dying"
        position: Qt.vector3d(13.82, 1.62, -10.34)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "render_on"
        target: "bubbles"
        position: Qt.vector3d(13.83, 1.62, -10.71)
        rendermode: 0
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AutoTrigger {
        target: "render_off"
        position: Qt.vector3d(13.49, 1.62, -11.04)
        delay: 1
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_164
        target: "render_on"
    }

    Breakable {
        body: map.model_165
        targetname: "crab_spawn_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(8.47, 5.24, -3.66)
        maxs: Qt.vector3d(9.32, 5.28, -3.15)
    }

    Breakable {
        body: map.model_166
        targetname: "crab_spawn_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(9.95, 5.24, -4.94)
        maxs: Qt.vector3d(10.8, 5.28, -4.43)
    }

    Breakable {
        body: map.model_167
        targetname: "crab_spawn_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(9.95, 5.24, -6.22)
        maxs: Qt.vector3d(10.8, 5.28, -5.71)
    }

    Breakable {
        body: map.model_168
        targetname: "crab_spawn_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(11.65, 5.24, -3.64)
        maxs: Qt.vector3d(12.5, 5.28, -3.13)
    }

    Breakable {
        body: map.model_169
        targetname: "crab_spawn_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 5
        spawnflags: 260
        mins: Qt.vector3d(9.93, 5.24, -2.34)
        maxs: Qt.vector3d(10.78, 5.28, -1.83)
    }

    RelayTrigger {
        targetname: "crab_spawn_relay_1"
        position: Qt.vector3d(12.39, 0.8, -2.11)
        killtarget: "crab_spawn_debris_1"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crab_spawn_relay_2"
        position: Qt.vector3d(12.39, 0.8, -2.29)
        killtarget: "crab_spawn_debris_2"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crab_spawn_relay_3"
        position: Qt.vector3d(12.39, 0.8, -2.48)
        killtarget: "crab_spawn_debris_3"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crab_spawn_relay_4"
        position: Qt.vector3d(12.58, 0.8, -2.21)
        killtarget: "crab_spawn_debris_4"
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "crab_spawn_relay_5"
        position: Qt.vector3d(12.58, 0.8, -2.4)
        killtarget: "crab_spawn_debris_5"
        spawnflags: 1
    }

    HealthCharger {
        body: map.model_170
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(0, 1.01, -10.13)
        maxs: Qt.vector3d(0.08, 1.49, -9.81)
    }

    Trigger {
        body: map.model_171
    }

    Trigger {
        body: map.model_172
    }

    ShotgunItem {
        position: Qt.vector3d(18.49, 4.3, -5.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(18.81, 4.22, -5.68)
    }

    BuckshotItem {
        position: Qt.vector3d(19.14, 4.22, -5.82)
    }

    Healthkit {
        position: Qt.vector3d(19.53, 3.84, -5.8)
    }

    Healthkit {
        position: Qt.vector3d(19.92, 3.84, -5.78)
    }

    InfoDecal {
        position: Qt.vector3d(19.03, 3.84, -1.94)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.9, 3.84, -2.12)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.8, 3.84, -2.57)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(20.16, 4.26, -2.46)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(20.16, 4.69, -2.81)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.33, 4.33, -2.99)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.37, 4.05, -3.01)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(18.3, 3.84, -1.82)
        source: "decals/_blood4.png"
    }

    BarneyDead {
        position: Qt.vector3d(19.24, 3.84, -2.57)
        eulerRotation: Qt.vector3d(0, 90, 0)
        pose: 1
    }

    HandgrenadeItem {
        position: Qt.vector3d(19.56, 4.06, -2.07)
    }

    HandgrenadeItem {
        position: Qt.vector3d(19.2, 4.06, -1.99)
        eulerRotation: Qt.vector3d(0, 49, 0)
    }

    Breakable {
        body: map.model_173
        target: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 3.85, -4.33)
        maxs: Qt.vector3d(20.14, 4.16, -4.32)
    }

    Breakable {
        body: map.model_174
        target: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 3.85, -4.02)
        maxs: Qt.vector3d(20.14, 4.16, -4.01)
    }

    Breakable {
        body: map.model_175
        target: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(20.14, 3.85, -4.32)
        maxs: Qt.vector3d(20.15, 4.16, -4.02)
    }

    Breakable {
        body: map.model_176
        targetname: "bottom_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(19.83, 3.85, -4.32)
        maxs: Qt.vector3d(20.14, 4.16, -4.02)
    }

    Breakable {
        body: map.model_177
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.49, -4.33)
        maxs: Qt.vector3d(20.14, 4.8, -4.32)
    }

    Breakable {
        body: map.model_178
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.49, -4.02)
        maxs: Qt.vector3d(20.14, 4.81, -4.01)
    }

    Breakable {
        body: map.model_179
        target: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(20.14, 4.49, -4.32)
        maxs: Qt.vector3d(20.15, 4.81, -4.02)
    }

    Breakable {
        body: map.model_180
        targetname: "top_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(19.83, 4.49, -4.32)
        maxs: Qt.vector3d(20.12, 4.8, -4.02)
    }

    Breakable {
        body: map.model_181
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.83, 4.8, -4.32)
        maxs: Qt.vector3d(20.14, 4.81, -4.02)
    }

    Breakable {
        body: map.model_182
        targetname: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(19.83, 4.17, -4.32)
        maxs: Qt.vector3d(20.14, 4.48, -4.02)
    }

    Breakable {
        body: map.model_183
        target: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(20.14, 4.17, -4.32)
        maxs: Qt.vector3d(20.15, 4.48, -4.02)
    }

    Breakable {
        body: map.model_184
        target: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.17, -4.02)
        maxs: Qt.vector3d(20.14, 4.48, -4.01)
    }

    Breakable {
        body: map.model_185
        target: "middle_file_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.17, -4.33)
        maxs: Qt.vector3d(20.14, 4.48, -4.32)
    }

    Breakable {
        body: map.model_186
        target: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 3.85, -5.09)
        maxs: Qt.vector3d(20.14, 4.16, -5.08)
    }

    Breakable {
        body: map.model_187
        target: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 3.85, -4.78)
        maxs: Qt.vector3d(20.14, 4.16, -4.77)
    }

    Breakable {
        body: map.model_188
        target: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(20.14, 3.85, -5.08)
        maxs: Qt.vector3d(20.15, 4.16, -4.78)
    }

    Breakable {
        body: map.model_189
        targetname: "bottom_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(19.83, 3.85, -5.08)
        maxs: Qt.vector3d(20.14, 4.16, -4.78)
    }

    Breakable {
        body: map.model_190
        target: "top_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.49, -5.09)
        maxs: Qt.vector3d(20.14, 4.8, -5.08)
    }

    Breakable {
        body: map.model_191
        target: "top_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.49, -4.78)
        maxs: Qt.vector3d(20.14, 4.81, -4.77)
    }

    Breakable {
        body: map.model_192
        target: "top_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(20.14, 4.49, -5.08)
        maxs: Qt.vector3d(20.15, 4.81, -4.78)
    }

    Breakable {
        body: map.model_193
        targetname: "top_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(19.83, 4.49, -5.08)
        maxs: Qt.vector3d(20.12, 4.8, -4.78)
    }

    Breakable {
        body: map.model_194
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.83, 4.8, -5.08)
        maxs: Qt.vector3d(20.14, 4.81, -4.78)
    }

    Breakable {
        body: map.model_195
        targetname: "middle_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(19.83, 4.17, -5.08)
        maxs: Qt.vector3d(20.14, 4.48, -4.78)
    }

    Breakable {
        body: map.model_196
        target: "middle_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(20.14, 4.17, -5.08)
        maxs: Qt.vector3d(20.15, 4.48, -4.78)
    }

    Breakable {
        body: map.model_197
        target: "middle_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.17, -4.78)
        maxs: Qt.vector3d(20.14, 4.48, -4.77)
    }

    Breakable {
        body: map.model_198
        target: "middle_file_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.84, 4.17, -5.09)
        maxs: Qt.vector3d(20.14, 4.48, -5.08)
    }

    MusicTrigger {
        body: map.model_199
        health: 8
    }

    ScriptedSentence {
        targetname: "dyingbarney"
        position: Qt.vector3d(17.52, 1.15, -9.34)
        entity: "dying"
        sentence: "!BA_MORTAL0"
        listener: "player"
        duration: 9999
        refire: 3
        radius: 5.12
        volume: 5
        soundLength: 3.9
        spawnflags: 5
    }

    Trigger {
        body: map.model_200
    }

    Breakable {
        body: map.model_201
        target: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.23, 3.85, -1.59)
        maxs: Qt.vector3d(19.24, 4.16, -1.29)
    }

    Breakable {
        body: map.model_202
        target: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(18.92, 3.85, -1.59)
        maxs: Qt.vector3d(18.93, 4.16, -1.29)
    }

    Breakable {
        body: map.model_203
        target: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(18.93, 3.85, -1.29)
        maxs: Qt.vector3d(19.23, 4.16, -1.28)
    }

    Breakable {
        body: map.model_204
        targetname: "bottom_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(18.93, 3.85, -1.6)
        maxs: Qt.vector3d(19.23, 4.16, -1.29)
    }

    Breakable {
        body: map.model_205
        target: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.23, 4.49, -1.59)
        maxs: Qt.vector3d(19.24, 4.8, -1.29)
    }

    Breakable {
        body: map.model_206
        target: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(18.92, 4.49, -1.59)
        maxs: Qt.vector3d(18.93, 4.81, -1.29)
    }

    Breakable {
        body: map.model_207
        target: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(18.93, 4.49, -1.29)
        maxs: Qt.vector3d(19.23, 4.81, -1.28)
    }

    Breakable {
        body: map.model_208
        targetname: "top_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(18.93, 4.49, -1.6)
        maxs: Qt.vector3d(19.23, 4.8, -1.31)
    }

    Breakable {
        body: map.model_209
        target: "top_file_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(18.93, 4.8, -1.6)
        maxs: Qt.vector3d(19.23, 4.81, -1.29)
    }

    Breakable {
        body: map.model_210
        targetname: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 5
        mins: Qt.vector3d(18.93, 4.17, -1.6)
        maxs: Qt.vector3d(19.23, 4.48, -1.29)
    }

    Breakable {
        body: map.model_211
        target: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(18.93, 4.17, -1.29)
        maxs: Qt.vector3d(19.23, 4.48, -1.28)
    }

    Breakable {
        body: map.model_212
        target: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(18.92, 4.17, -1.59)
        maxs: Qt.vector3d(18.93, 4.48, -1.29)
    }

    Breakable {
        body: map.model_213
        target: "middle_file_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(19.23, 4.17, -1.59)
        maxs: Qt.vector3d(19.24, 4.48, -1.29)
    }

    Breakable {
        body: map.model_214
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(0.37, 0.64, -13.46)
        maxs: Qt.vector3d(0.85, 1.12, -13.44)
    }
}
