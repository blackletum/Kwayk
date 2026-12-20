import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Interloper"
    skyname: "xen8"
    chaptertitle: "c4a1ctitle"
    startdark: true

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a1c/maps/lightmap.png")
    }

    Assets.C4a1c_map {
        id: map
    }

    Assets.C4a1c_map_hull0 {
        id: hull
    }

    Assets.C4a1c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a1c/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(7.12, -8.4, 15.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    AlienSlave {
        targetname: "aslave_5"
        position: Qt.vector3d(22.48, -7.36, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "cont2"
        spawnflags: 608
    }

    Train {
        body: map.model_1
        targetname: "sack1"
        target: "sack1_1c"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 500
        mins: Qt.vector3d(2.88, -4.16, 0.32)
        maxs: Qt.vector3d(4.16, -2.88, 1.6)
    }

    Train {
        body: map.model_2
        targetname: "sack1"
        target: "sack1_1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 500
        mins: Qt.vector3d(2.88, -4.16, 0.32)
        maxs: Qt.vector3d(4.16, -2.88, 1.6)
    }

    Train {
        body: map.model_3
        targetname: "sack2"
        target: "sack2_1a"
        globalname: "c4a3a_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 500
        mins: Qt.vector3d(2.56, -4.16, 6.72)
        maxs: Qt.vector3d(3.84, -2.88, 8)
    }

    AlienSlave {
        targetname: "aslave_1"
        position: Qt.vector3d(23.36, -8.8, 10.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 4
        triggerTarget: "cont1"
        spawnflags: 704
    }

    ScriptedSequence {
        targetname: "a_lift1"
        target: "but_1a"
        position: Qt.vector3d(25.12, -8.8, 9.12)
        entity: "aslave_1"
        play: "grab"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    Train {
        body: map.model_4
        targetname: "sack1"
        target: "sack1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 500
        mins: Qt.vector3d(2.88, -4.16, 0.32)
        maxs: Qt.vector3d(4.16, -2.88, 1.6)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathCorner {
        targetname: "sack1_3"
        target: "sack1_4"
        position: Qt.vector3d(28.48, -3.52, 0.92)
    }

    PathCorner {
        targetname: "sack1_4"
        target: "sack1_5"
        position: Qt.vector3d(16.16, -3.52, 13.28)
    }

    PathCorner {
        targetname: "sack1_1b"
        target: "sack1_4"
        position: Qt.vector3d(27.44, -3.52, 2)
    }

    PathCorner {
        targetname: "sack1_1c"
        target: "sack1_4"
        position: Qt.vector3d(21.76, -3.52, 7.68)
        message: "splash_2"
    }

    PathCorner {
        targetname: "sack1_5"
        target: "sack1_1"
        position: Qt.vector3d(16.16, -0.32, 13.28)
    }

    Conveyor {
        body: map.model_6
        targetname: "slam_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 64
    }

    Conveyor {
        body: map.model_7
        targetname: "slam_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 64
    }

    PathCorner {
        targetname: "sack2_2"
        target: "sack2_3"
        position: Qt.vector3d(14.63, -3.52, 10.47)
    }

    PathCorner {
        targetname: "sack2_1"
        target: "sack2_2"
        position: Qt.vector3d(14.64, -0.32, 10.48)
        spawnflags: 2
    }

    PathCorner {
        targetname: "sack2_3"
        target: "sack2_4"
        position: Qt.vector3d(24.16, -3.52, 0.88)
        message: "splash_2"
    }

    PathCorner {
        targetname: "sack2_1a"
        target: "sack2_3"
        position: Qt.vector3d(18, -3.52, 7.12)
    }

    Train {
        body: map.model_8
        targetname: "sack2"
        target: "sack2_3"
        globalname: "c4a3a_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 500
        mins: Qt.vector3d(2.56, -4.16, 6.72)
        maxs: Qt.vector3d(3.84, -2.88, 8)
    }

    Train {
        body: map.model_9
        targetname: "sack2"
        target: "sack2_1"
        globalname: "c4a3a_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 500
        mins: Qt.vector3d(2.56, -4.16, 6.72)
        maxs: Qt.vector3d(3.84, -2.88, 8)
    }

    AiScriptedSequence {
        targetname: "go_1"
        position: Qt.vector3d(18.4, -7.36, 4.16)
        entity: "monster_alien_slave"
        moveTo: 2
        radius: 2.56
        angle: 315
        spawnflags: 4
    }

    Sprite {
        position: Qt.vector3d(18.49, -7.16, 16.71)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(18.49, -5.8, 16.71)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Conveyor {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        spawnflags: 3
        rendermode: 2
        renderamt: 80
    }

    HurtTrigger {
        body: map.model_11
        dmg: -2
    }

    ScriptedSequence {
        targetname: "swalk_1"
        target: "swalk_2"
        position: Qt.vector3d(18.88, -9.6, 9.6)
        entity: "aslave_2"
        play: "pushup"
        moveTo: 2
        radius: 5.12
        angle: 270
        delay: 1
        spawnflags: 4
    }

    Sprite {
        position: Qt.vector3d(14.34, -7.36, 11.36)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "fl1_a"
        position: Qt.vector3d(14.34, -7.36, 11.36)
    }

    InfoTarget {
        targetname: "fl1_b"
        position: Qt.vector3d(14.34, -8.34, 11.36)
    }

    Beam {
        position: Qt.vector3d(14.24, -7.2, 11.68)
        source: "sprites/xbeam3.png"
        lightningStart: "fl1_b"
        lightningEnd: "fl1_a"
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
        position: Qt.vector3d(14.24, -7.2, 12)
        source: "sprites/xbeam3.png"
        lightningStart: "fl1_b2"
        lightningEnd: "fl1_a"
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

    InfoTarget {
        targetname: "fl1_b2"
        position: Qt.vector3d(14.34, -7.72, 11.36)
    }

    OnceTrigger {
        body: map.model_12
        target: "scripts_1"
    }

    AlienSlave {
        targetname: "aslave_2"
        position: Qt.vector3d(16.54, -9.44, 7.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
        triggerCondition: 9
        triggerTarget: "spawns"
        spawnflags: 704
    }

    AutoTrigger {
        target: "sack1"
        position: Qt.vector3d(14.24, -9.12, 9.6)
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "sack2"
        position: Qt.vector3d(14.24, -9.12, 9.44)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "scripts_1"
        position: Qt.vector3d(14.24, -8.96, 10.72)
        targets: [{ name: "lift_1", delay: 2 }, { name: "a_walk1", delay: 0 }, { name: "a1_lift1", delay: 0 }, { name: "sounds_x", delay: 0 }, { name: "a_lift2", delay: 8 }, { name: "swalk_1", delay: 0 }, { name: "a_lift1", delay: 0 }]
    }

    Beam {
        position: Qt.vector3d(20, -1.92, 7.68)
        source: "sprites/xbeam3.png"
        lightningStart: "fl2_b2"
        lightningEnd: "fl2_a"
        life: 0
        boltWidth: 200
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#fdfdb0"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(20.32, -1.92, 7.36)
        source: "sprites/xbeam3.png"
        lightningStart: "fl2_b"
        lightningEnd: "fl2_a"
        life: 0
        boltWidth: 200
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f1910e"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "fl2_a"
        position: Qt.vector3d(20.04, -2.12, 7.32)
    }

    InfoTarget {
        targetname: "fl2_b"
        position: Qt.vector3d(20.04, -3.74, 7.32)
    }

    InfoTarget {
        targetname: "fl2_b2"
        position: Qt.vector3d(20.04, -2.8, 7.32)
    }

    Sprite {
        position: Qt.vector3d(20.88, -8, 13.28)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "fl3_a"
        position: Qt.vector3d(20.88, -8, 13.28)
    }

    InfoTarget {
        targetname: "fl3_b"
        position: Qt.vector3d(20.88, -8.98, 13.28)
    }

    Beam {
        position: Qt.vector3d(20.96, -7.84, 14.04)
        source: "sprites/xbeam3.png"
        lightningStart: "fl3_b"
        lightningEnd: "fl3_a"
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
        position: Qt.vector3d(20.96, -7.84, 14.36)
        source: "sprites/xbeam3.png"
        lightningStart: "fl3_b2"
        lightningEnd: "fl3_a"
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

    InfoTarget {
        targetname: "fl3_b2"
        position: Qt.vector3d(20.88, -8.36, 13.28)
    }

    Sprite {
        position: Qt.vector3d(23.1, -6.4, 10.18)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl4_a"
        position: Qt.vector3d(23.1, -6.4, 10.18)
    }

    InfoTarget {
        targetname: "fl4_b"
        position: Qt.vector3d(23.1, -7.38, 10.18)
    }

    InfoTarget {
        targetname: "fl4_b2"
        position: Qt.vector3d(23.1, -6.76, 10.18)
    }

    Beam {
        position: Qt.vector3d(22.84, -7.2, 11.56)
        source: "sprites/xbeam3.png"
        lightningStart: "fl4_b2"
        lightningEnd: "fl4_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(22.84, -7.2, 11.24)
        source: "sprites/xbeam3.png"
        lightningStart: "fl4_b"
        lightningEnd: "fl4_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(29.2, -4.76, 2.08)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl5_a"
        position: Qt.vector3d(29.2, -4.76, 2.08)
    }

    InfoTarget {
        targetname: "fl5_b"
        position: Qt.vector3d(29.2, -5.74, 2.08)
    }

    InfoTarget {
        targetname: "fl5_b2"
        position: Qt.vector3d(29.2, -5.12, 2.08)
    }

    Beam {
        position: Qt.vector3d(28.94, -5.56, 3.14)
        source: "sprites/xbeam3.png"
        lightningStart: "fl5_b"
        lightningEnd: "fl5_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(28.94, -5.56, 3.46)
        source: "sprites/xbeam3.png"
        lightningStart: "fl5_b2"
        lightningEnd: "fl5_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(19.8, -5.32, 13.2)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl6_a"
        position: Qt.vector3d(19.8, -5.32, 13.2)
    }

    InfoTarget {
        targetname: "fl6_b"
        position: Qt.vector3d(19.8, -6.3, 13.2)
    }

    InfoTarget {
        targetname: "fl6_b2"
        position: Qt.vector3d(19.8, -5.68, 13.2)
    }

    Beam {
        position: Qt.vector3d(19.32, -6.27, 12.96)
        source: "sprites/xbeam3.png"
        lightningStart: "fl6_b"
        lightningEnd: "fl6_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(19, -6.27, 12.96)
        source: "sprites/xbeam3.png"
        lightningStart: "fl6_b2"
        lightningEnd: "fl6_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    InfoTarget {
        targetname: "fl7_b"
        position: Qt.vector3d(23.64, -4.54, 3.72)
    }

    InfoTarget {
        targetname: "fl7_b2"
        position: Qt.vector3d(23.64, -3.6, 3.72)
    }

    InfoTarget {
        targetname: "fl7_a"
        position: Qt.vector3d(23.64, -2.92, 3.72)
    }

    Beam {
        position: Qt.vector3d(23.6, -2.72, 4.08)
        source: "sprites/xbeam3.png"
        lightningStart: "fl7_b2"
        lightningEnd: "fl7_a"
        life: 0
        boltWidth: 200
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#fdfdb0"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(23.92, -2.72, 3.76)
        source: "sprites/xbeam3.png"
        lightningStart: "fl7_b"
        lightningEnd: "fl7_a"
        life: 0
        boltWidth: 200
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f1910e"
        spawnflags: 129
    }

    ScriptedSequence {
        targetname: "a_lift2"
        target: "a_lift3"
        position: Qt.vector3d(17.25, -9.6, 8.41)
        entity: "aslave_1"
        play: "downup"
        moveTo: 2
        radius: 5.12
        angle: 45
        delay: 2
        spawnflags: 4
    }

    Sprite {
        position: Qt.vector3d(16.82, -6.79, 8.04)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl8_a"
        position: Qt.vector3d(16.82, -6.79, 8.04)
    }

    InfoTarget {
        targetname: "fl8_b"
        position: Qt.vector3d(16.82, -7.77, 8.04)
    }

    InfoTarget {
        targetname: "fl8_b2"
        position: Qt.vector3d(16.82, -7.15, 8.04)
    }

    Beam {
        position: Qt.vector3d(16.32, -7.2, 7.84)
        source: "sprites/xbeam3.png"
        lightningStart: "fl8_b2"
        lightningEnd: "fl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(16.16, -7.2, 7.52)
        source: "sprites/xbeam3.png"
        lightningStart: "fl8_b"
        lightningEnd: "fl8_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(20.39, -5.06, 3.15)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl9_a"
        position: Qt.vector3d(20.39, -5.06, 3.15)
    }

    InfoTarget {
        targetname: "fl9_b"
        position: Qt.vector3d(20.39, -6.04, 3.15)
    }

    InfoTarget {
        targetname: "fl9_b2"
        position: Qt.vector3d(20.39, -5.42, 3.15)
    }

    Beam {
        position: Qt.vector3d(20.8, -5.79, 3.62)
        source: "sprites/xbeam3.png"
        lightningStart: "fl9_b"
        lightningEnd: "fl9_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(20.8, -5.79, 3.3)
        source: "sprites/xbeam3.png"
        lightningStart: "fl9_b2"
        lightningEnd: "fl9_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(21.67, -7.94, 6.42)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "fl10_a"
        position: Qt.vector3d(21.67, -7.94, 6.42)
    }

    InfoTarget {
        targetname: "fl10_b"
        position: Qt.vector3d(21.67, -8.92, 6.42)
    }

    InfoTarget {
        targetname: "fl10_b2"
        position: Qt.vector3d(21.67, -8.3, 6.42)
    }

    Beam {
        position: Qt.vector3d(22.08, -8.67, 6.89)
        source: "sprites/xbeam3.png"
        lightningStart: "fl10_b"
        lightningEnd: "fl10_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f49d46"
        spawnflags: 129
    }

    Beam {
        position: Qt.vector3d(22.08, -8.67, 6.57)
        source: "sprites/xbeam3.png"
        lightningStart: "fl10_b2"
        lightningEnd: "fl10_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#f5fa3d"
        spawnflags: 129
    }

    EnvSound {
        position: Qt.vector3d(17.28, -6.88, 10.24)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(16.32, -6.88, 10.24)
        radius: 2.56
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(28.48, -2.4, 0.16)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(24.16, -2.4, 0.16)
        radius: 2.56
        roomtype: 25
    }

    AmbientGeneric {
        position: Qt.vector3d(22.08, -6.72, 7.68)
        message: "ambience/alien_creeper.wav"
        looped: true
        health: 8
        fadein: 30
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "squit"
        position: Qt.vector3d(22.08, -6.72, 7.68)
        message: "ambience/alien_squit.wav"
        looped: true
        health: 5
        fadeout: 2
        spawnflags: 24
    }

    MultiManager {
        targetname: "sounds_x"
        position: Qt.vector3d(14.24, -8.96, 10.56)
        targets: [{ name: "sounds_1", delay: 0 }]
    }

    MultiManager {
        targetname: "sounds_1"
        position: Qt.vector3d(14.4, -8.96, 10.56)
        targets: [{ name: "clickers#1", delay: 9 }, { name: "clickers", delay: 6 }, { name: "sounds_x", delay: 15 }, { name: "squit#1", delay: 4 }, { name: "squit", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(17.87, -5.12, 17.42)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        fadein: 30
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "clickers"
        position: Qt.vector3d(20.16, -6.4, 14.56)
        message: "ambience/alienclicker1.wav"
        looped: true
        health: 2
        spawnflags: 18
    }

    MultiManager {
        targetname: "tele_mm1"
        position: Qt.vector3d(16.16, -6.72, 6.56)
        targets: [{ name: "sloop_1a", delay: 5 }, { name: "tele_spawner1", delay: 4 }]
    }

    MultiManager {
        targetname: "sloop_1a"
        position: Qt.vector3d(16.4, -6.72, 6.56)
        targets: [{ name: "sloop_1b", delay: 2 }, { name: "go_1", delay: 0 }]
    }

    MultiManager {
        targetname: "sloop_1b"
        position: Qt.vector3d(16.64, -6.72, 6.56)
        targets: [{ name: "sloop_1a", delay: 0 }]
    }

    AlienSlave {
        targetname: "aslave_3"
        position: Qt.vector3d(21.52, -7.33, 13.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 2
        triggerTarget: "health_1"
        spawnflags: 576
    }

    AiScriptedSequence {
        targetname: "health_1"
        position: Qt.vector3d(18.48, -7.2, 16.72)
        entity: "aslave_3"
        play: "pushup"
        moveTo: 2
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    MultiManager {
        targetname: "tele_2"
        position: Qt.vector3d(22.64, -9.68, 8)
        targets: [{ name: "tele_spawner2", delay: 4 }]
    }

    MultiManager {
        targetname: "tele_3"
        position: Qt.vector3d(28.88, -6.8, 5.12)
        targets: [{ name: "tele_spawner3", delay: 4 }]
    }

    Sprite {
        position: Qt.vector3d(26.48, -7.84, 4.14)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "fl11_a"
        position: Qt.vector3d(26.48, -7.84, 4.14)
    }

    InfoTarget {
        targetname: "fl11_b"
        position: Qt.vector3d(26.48, -8.58, 4.14)
    }

    InfoTarget {
        targetname: "fl11_b2"
        position: Qt.vector3d(26.48, -8.12, 4.14)
    }

    Beam {
        position: Qt.vector3d(27.04, -7.84, 5)
        source: "sprites/xbeam3.png"
        lightningStart: "fl11_b"
        lightningEnd: "fl11_a"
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
        position: Qt.vector3d(27.04, -7.84, 5.32)
        source: "sprites/xbeam3.png"
        lightningStart: "fl11_b2"
        lightningEnd: "fl11_a"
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

    Healthkit {
        position: Qt.vector3d(18.88, -10.24, 13.44)
    }

    GlockclipItem {
        position: Qt.vector3d(19.2, -10.24, 13.76)
    }

    ScriptedSequence {
        targetname: "swalk_2"
        target: "swalk_3"
        position: Qt.vector3d(16.72, -9.6, 7.68)
        entity: "aslave_2"
        play: "updown"
        moveTo: 1
        radius: 5.12
        angle: 215
        delay: 4
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "swalk_3"
        target: "swalk_4"
        position: Qt.vector3d(16.72, -9.6, 7.68)
        entity: "aslave_2"
        play: "pushup"
        moveTo: 1
        radius: 5.12
        angle: 215
        delay: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "a_lift3"
        target: "a_lift2"
        position: Qt.vector3d(25.12, -8.8, 9.12)
        entity: "aslave_1"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 0
        delay: 3
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "swalk_4"
        target: "swalk_5"
        position: Qt.vector3d(19.92, -10.24, 9)
        entity: "aslave_2"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 45
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "swalk_5"
        target: "swalk_6"
        position: Qt.vector3d(20.12, -10.24, 7.76)
        entity: "aslave_2"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 135
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "swalk_6"
        target: "swalk_1"
        position: Qt.vector3d(18.4, -9.6, 9.2)
        entity: "aslave_2"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 315
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "a1_lift1"
        target: "a1_lift2"
        position: Qt.vector3d(22, -7.36, 14.32)
        entity: "aslave_4"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 61
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "a1_lift2"
        target: "a1_lift1"
        position: Qt.vector3d(20.8, -7.36, 4.88)
        entity: "aslave_4"
        play: "pushup"
        moveTo: 2
        radius: 5.12
        angle: 90
        delay: 4
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "a_walk1"
        target: "a_walk2"
        position: Qt.vector3d(16.24, -7.36, 6.72)
        entity: "aslave_5"
        play: "updown"
        moveTo: 2
        radius: 5.12
        angle: 225
        delay: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "a_walk2"
        target: "a_walk3"
        position: Qt.vector3d(19.84, -7.36, 4.88)
        entity: "aslave_5"
        play: "downup"
        moveTo: 2
        radius: 5.12
        angle: 270
        delay: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "a_walk3"
        target: "a_walk4"
        position: Qt.vector3d(19.76, -7.36, 1.28)
        entity: "aslave_5"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 225
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "a_walk4"
        target: "a_walk1"
        position: Qt.vector3d(19.84, -7.36, 4.88)
        entity: "aslave_5"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 270
        delay: 4
        spawnflags: 4
    }

    Conveyor {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, 0.7071)
        speed: 1
    }

    Conveyor {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
    }

    Train {
        body: map.model_15
        targetname: "lift_1"
        target: "lift1_2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.8
        spawnflags: 1
        mins: Qt.vector3d(24.4, -7.52, 3.92)
        maxs: Qt.vector3d(27.28, -4.4, 7.04)
    }

    PathCorner {
        targetname: "lift1_1"
        target: "lift1_2"
        position: Qt.vector3d(25.8, -8.68, 5.4)
        wait: 3
    }

    PathCorner {
        targetname: "lift1_3"
        target: "lift1_1"
        position: Qt.vector3d(25.8, -3.96, 5.4)
        wait: 3
    }

    PathCorner {
        targetname: "lift1_2"
        target: "lift1_3"
        position: Qt.vector3d(25.8, -5.76, 5.4)
        wait: 3
    }

    PathCorner {
        targetname: "lift1_2a"
        target: "lift1_1"
        position: Qt.vector3d(25.8, -5.76, 5.4)
        spawnflags: 1
    }

    Conveyor {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
    }

    Conveyor {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.7071, 0, -0.7071)
        speed: 1
    }

    AlienSlave {
        targetname: "aslave_6"
        position: Qt.vector3d(25.08, -7.17, 6.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 576
    }

    ScriptedSequence {
        targetname: "fiddle_1"
        target: "fiddle_2"
        position: Qt.vector3d(26.4, -9.6, 1.76)
        entity: "aslave_6"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 270
        delay: 1
        spawnflags: 4
    }

    AutoTrigger {
        target: "fiddle_1"
        position: Qt.vector3d(14.4, -9.12, 9.44)
        triggerstate: 1
        delay: 7
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "fiddle_2"
        target: "fiddle_3"
        position: Qt.vector3d(27.36, -9.6, 2.72)
        entity: "aslave_6"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 0
        delay: 2
        spawnflags: 4
    }

    ScriptedSequence {
        targetname: "fiddle_3"
        target: "fiddle_1"
        position: Qt.vector3d(28.32, -9.6, 1.76)
        entity: "aslave_6"
        play: "grab"
        moveTo: 2
        radius: 5.12
        angle: 90
        spawnflags: 4
    }

    AlienSlave {
        targetname: "aslave_4"
        position: Qt.vector3d(26.56, -7.36, 1.12)
        eulerRotation: Qt.vector3d(0, 135, 0)
        triggerCondition: 4
        triggerTarget: "con2"
        spawnflags: 576
    }

    MultiManager {
        targetname: "spawns"
        position: Qt.vector3d(14.72, -8.96, 9.44)
        targets: [{ name: "gfield_xa", delay: 0 }, { name: "tele_spawner6", delay: 3 }, { name: "tele_spawner", delay: 2 }, { name: "tele_spawner5", delay: 1 }, { name: "tele_spawner4", delay: 0 }]
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_19
        target: "bubs"
    }

    PathCorner {
        targetname: "sack1_2"
        target: "sack1_3"
        position: Qt.vector3d(28.48, -3.52, -1.92)
    }

    PathCorner {
        targetname: "sack2_4"
        target: "sack2_5"
        position: Qt.vector3d(24.15, -3.52, -2.09)
        speed: 6
        message: "splash_1"
    }

    PathCorner {
        targetname: "sack2_5"
        target: "sack2_1"
        position: Qt.vector3d(24.15, -9.68, -2.09)
        speed: 1
        message: "splosh"
    }

    PathCorner {
        targetname: "sack1_1"
        target: "sack1_2"
        position: Qt.vector3d(28.48, -9.68, -1.92)
        spawnflags: 2
    }

    PathCorner {
        targetname: "sack2_5"
        target: "sack2_1"
        position: Qt.vector3d(24.15, -9.68, -2.09)
    }

    PathCorner {
        targetname: "sack2_4"
        target: "sack2_5"
        position: Qt.vector3d(24.15, -3.52, -2.09)
        speed: 4
        message: "splash_1"
    }

    PathCorner {
        targetname: "pis1_2"
        target: "pis1_1"
        position: Qt.vector3d(23.44, -7.2, -5.36)
    }

    Door {
        body: map.model_20
        targetname: "plat_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.32
        wait: 4
        spawnflags: 1
        mins: Qt.vector3d(25.36, -10.24, -2.08)
        maxs: Qt.vector3d(26.4, -8, -1.28)
    }

    AmbientGeneric {
        targetname: "bubs"
        position: Qt.vector3d(24.16, -7.04, -1.6)
        message: "ambience/alien_blipper.wav"
        looped: true
        health: 5
        spawnflags: 18
    }

    InfoTarget {
        targetname: "sin_a"
        position: Qt.vector3d(24.64, -8.32, -2.4)
    }

    InfoTarget {
        targetname: "sin_b"
        position: Qt.vector3d(24.64, -6.56, -2.4)
    }

    Beam {
        position: Qt.vector3d(24.64, -7.2, -3.04)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "sin_b"
        lightningEnd: "sin_a"
        life: 0
        strikeTime: 1
        boltWidth: 160
        noiseAmplitude: 0
        textureScroll: 10
        framestart: 0
        framerate: 0
        renderamt: 120
        radius: 2.56
        rendercolor: "#acae55"
        spawnflags: 129
    }

    Sprite {
        targetname: "splash_1"
        position: Qt.vector3d(23.92, -7.2, -1.84)
        source: "sprites/wsplash3.png"
        frameCount: 14
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#e1e474"
        spawnflags: 2
    }

    Sprite {
        targetname: "splash_2"
        position: Qt.vector3d(24.32, -7.92, -2.08)
        source: "sprites/wsplash3.png"
        frameCount: 14
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#e1e474"
        spawnflags: 2
    }

    ChangeLevelTrigger {
        body: map.model_21
        nextMap: "c4a1d"
        landmark: "c4a1d"
    }

    InfoLandmark {
        targetname: "c4a1d"
        position: Qt.vector3d(23.44, -2.64, -2.64)
    }

    AmbientGeneric {
        targetname: "clickers"
        position: Qt.vector3d(19.52, -8.8, 8)
        message: "ambience/alienclicker1.wav"
        looped: true
        health: 2
        spawnflags: 18
    }

    InfoLandmark {
        targetname: "c4a1c"
        position: Qt.vector3d(4.24, -2.41, 10.48)
    }

    ChangeLevelTrigger {
        body: map.model_22
        nextMap: "c4a1b"
        landmark: "c4a1c"
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        position: Qt.vector3d(12.08, -7.52, 16.84)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "bl3_a"
        position: Qt.vector3d(12.08, -7.52, 16.84)
    }

    InfoTarget {
        targetname: "bl3_c"
        position: Qt.vector3d(12.08, -8.52, 16.84)
    }

    InfoTarget {
        targetname: "bl3_b"
        position: Qt.vector3d(12.08, -7.88, 16.84)
    }

    Beam {
        position: Qt.vector3d(12, -7.52, 16.44)
        source: "sprites/xbeam3.png"
        lightningStart: "bl3_c"
        lightningEnd: "bl3_a"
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

    Water {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#97c3c2"
        fogDensity: 0.3375
        rendermode: 2
        renderamt: 128
        rendercolor: "#097b0e"
        mins: Qt.vector3d(23.36, -9.76, -2.72)
        maxs: Qt.vector3d(24.96, -8.16, -1.28)
    }

    Fade {
        targetname: "push_1"
        position: Qt.vector3d(17.28, -3.6, 12.72)
        rendercolor: "#3851fa"
        renderamt: 200
        holdtime: 0.2
        duration: 0.5
        spawnflags: 1
    }

    Shake {
        targetname: "push_1"
        position: Qt.vector3d(17.12, -3.6, 12.56)
        amplitude: 10
        frequency: 2.5
        duration: 5
        radius: 5
    }

    AmbientGeneric {
        targetname: "push_1"
        position: Qt.vector3d(16.96, -3.6, 12.4)
        message: "debris/beamstart13.wav"
        health: 10
        spawnflags: 52
    }

    MultipleTrigger {
        body: map.model_25
        target: "push_1"
        wait: 1
    }

    MultipleTrigger {
        body: map.model_26
        target: "push_2"
        wait: 1
    }

    Fade {
        targetname: "push_2"
        position: Qt.vector3d(15.82, -3.6, 10.02)
        rendercolor: "#3851fa"
        renderamt: 200
        holdtime: 0.2
        duration: 0.5
        spawnflags: 1
    }

    Shake {
        targetname: "push_2"
        position: Qt.vector3d(15.66, -3.6, 9.86)
        amplitude: 10
        frequency: 2.5
        duration: 5
        radius: 5
    }

    AmbientGeneric {
        targetname: "push_2"
        position: Qt.vector3d(15.5, -3.6, 9.7)
        message: "debris/beamstart13.wav"
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "splosh"
        position: Qt.vector3d(24.16, -7.84, -2.08)
        message: "gonarch/gon_birth1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    MultiManager {
        targetname: "but_1a"
        position: Qt.vector3d(23.68, -8.12, 8.8)
        targets: [{ name: "a_lift2", delay: 4 }]
    }

    AmbientGeneric {
        targetname: "alone"
        position: Qt.vector3d(9.28, -7.84, 15.36)
        message: "nihilanth/nil_alone.wav"
        soundLength: 7.9
        health: 8
        spawnflags: 1
    }

    AutoTrigger {
        target: "alone"
        position: Qt.vector3d(9.28, -9.12, 16)
        triggerstate: 1
        spawnflags: 1
    }

    TeleportDestination {
        targetname: "tele_1"
        position: Qt.vector3d(7.1, -8.81, 15.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Fade {
        targetname: "fade"
        position: Qt.vector3d(6, -7.44, 15.28)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 5
        spawnflags: 1
    }

    AutoTrigger {
        target: "fade"
        position: Qt.vector3d(6, -7.28, 15.6)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    TeleportTrigger {
        body: map.model_27
        target: "tele_1"
    }

    Trigger {
        body: map.model_28
    }

    MultipleTrigger {
        body: map.model_29
        target: "push_3"
        wait: 1
    }

    Fade {
        targetname: "push_3"
        position: Qt.vector3d(28.27, -3.6, -0.31)
        rendercolor: "#3851fa"
        renderamt: 200
        holdtime: 0.2
        duration: 0.5
        spawnflags: 1
    }

    Shake {
        targetname: "push_3"
        position: Qt.vector3d(28.5, -3.6, -0.31)
        amplitude: 10
        frequency: 2.5
        duration: 5
        radius: 5
    }

    AmbientGeneric {
        targetname: "push_3"
        position: Qt.vector3d(28.72, -3.6, -0.31)
        message: "debris/beamstart13.wav"
        health: 10
        spawnflags: 52
    }

    Conveyor {
        body: map.model_30
        targetname: "slam_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 64
    }

    MonsterMaker {
        targetname: "cont1"
        position: Qt.vector3d(26.56, -0.32, 6.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 5
        delay: 30
    }

    MonsterMaker {
        targetname: "cont2"
        position: Qt.vector3d(20.32, -0.16, 3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 5
        delay: 30
    }

    InfoNodeAir {
        position: Qt.vector3d(21.44, -0.32, 4.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.52, -3.04, 2.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.8, -3.04, 1.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.2, -3.04, 3.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.2, -3.04, 8.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(29.6, -3.04, 2.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(27.36, -3.04, 8.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.68, -3.04, 12.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.36, -0.48, 12.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.16, -0.48, 6.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.6, -0.48, 6.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.6, -0.48, 9.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.84, -0.48, 11.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.92, -8.8, 10.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.72, -8.8, 10.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(14.72, -8.8, 15.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(11.68, -8.8, 15.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(11.04, -7.36, 15.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(8.96, -6.24, 15.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.68, -6.24, 7.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.96, -6.24, 11.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.36, -6.24, 13.44)
    }

    InfoNodeAir {
        position: Qt.vector3d(26.08, -6.24, 10.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(28.96, -6.24, 5.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.44, -6.24, 5.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.36, -4.8, 2.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(21.12, -3.68, 9.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.56, -5.92, 4.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(20, -5.92, 4)
    }

    InfoNodeAir {
        position: Qt.vector3d(20, -5.92, 7.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.04, -5.92, 7.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(23.36, -8.64, 6.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.24, -8.64, 3.04)
    }

    InfoNodeAir {
        position: Qt.vector3d(21.44, -8.64, 12.16)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.88, -8.64, 13.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(26.4, -3.04, 6.24)
    }
}
