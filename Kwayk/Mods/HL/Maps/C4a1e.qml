import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "interloper"
    skyname: "xen8"
    chaptertitle: "c4a1etitle"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a1e/maps/lightmap.png")
    }

    Assets.C4a1e_map {
        id: map
    }

    Assets.C4a1e_map_hull0 {
        id: hull
    }

    Assets.C4a1e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a1e/meshes/solid_0_hull0_mesh.mesh")
    }

    MultiManager {
        targetname: "3"
        position: Qt.vector3d(6.4, 5.12, -1.92)
        targets: [{ name: "door_1", delay: 2 }, { name: "door_1a", delay: 0 }]
    }

    Player {
        id: player
        position: Qt.vector3d(13.44, -8.73, -15.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PlatRot {
        body: map.model_1
        targetname: "dn_1"
        position: Qt.vector3d(4.8, 1.28, -6.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        height: 6.4
        rotationAngle: 360
        movesnd: 12
        volume: 0.4
        spawnflags: 1
        mins: Qt.vector3d(-1.28, -0.16, -1.28)
        maxs: Qt.vector3d(1.28, 0, 1.28)
    }

    HurtTrigger {
        body: map.model_2
        dmg: -3
    }

    Sprite {
        position: Qt.vector3d(4.04, -2.42, -2.07)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "fl0_a"
        position: Qt.vector3d(4.04, -2.42, -2.07)
    }

    InfoTarget {
        targetname: "fl0_b"
        position: Qt.vector3d(4.04, -3.4, -2.07)
    }

    InfoTarget {
        targetname: "fl0_b2"
        position: Qt.vector3d(4.04, -2.86, -2.07)
    }

    Beam {
        position: Qt.vector3d(3.52, -2.42, -1.28)
        source: "sprites/xbeam3.png"
        lightningStart: "fl0_b"
        lightningEnd: "fl0_a"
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
        position: Qt.vector3d(3.52, -2.42, -0.96)
        source: "sprites/xbeam3.png"
        lightningStart: "fl0_b2"
        lightningEnd: "fl0_a"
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

    AlienSlave {
        position: Qt.vector3d(11.84, -8, -17.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 514
    }

    Sprite {
        position: Qt.vector3d(12, -8.12, -16.56)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(12, -6.76, -16.56)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Conveyor {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        spawnflags: 3
        rendermode: 2
        renderamt: 80
    }

    Sprite {
        position: Qt.vector3d(-2.4, -2.42, -3.36)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "fl0a_a"
        position: Qt.vector3d(-2.4, -2.42, -3.36)
    }

    InfoTarget {
        targetname: "fl0a_b"
        position: Qt.vector3d(-2.4, -3.4, -3.36)
    }

    InfoTarget {
        targetname: "fl0a_b2"
        position: Qt.vector3d(-2.4, -2.86, -3.36)
    }

    Beam {
        position: Qt.vector3d(-1.44, -2.42, -3.28)
        source: "sprites/xbeam3.png"
        lightningStart: "fl0a_b"
        lightningEnd: "fl0a_a"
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
        position: Qt.vector3d(-0.96, -2.42, -3.28)
        source: "sprites/xbeam3.png"
        lightningStart: "fl0a_b2"
        lightningEnd: "fl0a_a"
        life: 0
        strikeTime: 1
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

    Sprite {
        position: Qt.vector3d(12.28, -8, -7.94)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
    }

    InfoTarget {
        targetname: "fl3_a"
        position: Qt.vector3d(12.28, -8, -7.94)
    }

    InfoTarget {
        targetname: "fl3_b"
        position: Qt.vector3d(12.28, -8.98, -7.94)
    }

    Beam {
        position: Qt.vector3d(2.56, 3.67, -1.44)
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
        position: Qt.vector3d(2.88, 3.67, -1.44)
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
        position: Qt.vector3d(12.28, -8.36, -7.94)
    }

    InfoTarget {
        targetname: "fl7_b"
        position: Qt.vector3d(9.32, -1.65, -12.08)
    }

    InfoTarget {
        targetname: "fl7_b2"
        position: Qt.vector3d(9.32, -0.71, -12.08)
    }

    InfoTarget {
        targetname: "fl7_a"
        position: Qt.vector3d(9.32, -0.03, -12.08)
    }

    Beam {
        position: Qt.vector3d(9.28, 0.17, -11.72)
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
        position: Qt.vector3d(9.6, 0.17, -12.04)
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

    Beam {
        position: Qt.vector3d(2.08, 0.97, -9.36)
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
        position: Qt.vector3d(1.8, 0.77, -9.4)
    }

    InfoTarget {
        targetname: "fl2_b"
        position: Qt.vector3d(1.8, -0.85, -9.4)
    }

    InfoTarget {
        targetname: "fl2_b2"
        position: Qt.vector3d(1.8, 0.09, -9.4)
    }

    Beam {
        position: Qt.vector3d(1.76, 0.97, -9.04)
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

    Sprite {
        position: Qt.vector3d(10.16, -6.08, -16.08)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#fff86c"
    }

    InfoTarget {
        targetname: "yl8_a"
        position: Qt.vector3d(10.16, -6.08, -16.08)
    }

    InfoTarget {
        targetname: "yl8_c"
        position: Qt.vector3d(10.16, -7.08, -16.08)
    }

    Beam {
        position: Qt.vector3d(10.4, -5.92, -16.24)
        source: "sprites/xbeam3.png"
        lightningStart: "yl8_c"
        lightningEnd: "yl8_a"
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
        position: Qt.vector3d(10.4, -5.92, -15.92)
        source: "sprites/xbeam3.png"
        lightningStart: "yl8_b"
        lightningEnd: "yl8_a"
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
        targetname: "beam1_2"
        position: Qt.vector3d(5.12, 10.4, -9.12)
        source: "sprites/laserbeam.png"
        lightningStart: "beam1_2"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 15
        noiseAmplitude: 80
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 120
        radius: 1.28
        rendercolor: "#288665"
        spawnflags: 1
    }

    PlatRot {
        body: map.model_4
        targetname: "dn_2"
        position: Qt.vector3d(7.04, -5.11, -12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        height: 3.36
        rotationAngle: -360
        movesnd: 12
        volume: 0.4
        spawnflags: 1
        mins: Qt.vector3d(-1.28, -0.17, -1.28)
        maxs: Qt.vector3d(1.28, -0.01, 1.28)
    }

    PlatRot {
        body: map.model_5
        targetname: "dn_3"
        position: Qt.vector3d(7.04, 1.28, -12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        height: -9.76
        rotationAngle: 720
        movesnd: 12
        volume: 0.4
        spawnflags: 1
        mins: Qt.vector3d(-1.28, -0.16, -1.28)
        maxs: Qt.vector3d(1.28, 0, 1.28)
    }

    HurtTrigger {
        body: map.model_6
        dmg: -3
    }

    Sprite {
        position: Qt.vector3d(-2.72, 1.48, -1.92)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(-2.72, 2.84, -1.92)
        source: "sprites/glow01.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#64e6fd"
        renderfx: 14
    }

    Conveyor {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        spawnflags: 3
        rendermode: 2
        renderamt: 80
    }

    MultiManager {
        targetname: "start_1a"
        position: Qt.vector3d(12.08, 0, -12)
        targets: [{ name: "start_1b", delay: 5 }, { name: "dn_1", delay: 0 }]
    }

    MultiManager {
        targetname: "start_2a"
        position: Qt.vector3d(12.08, 0, -12.4)
        targets: [{ name: "start_2b", delay: 5 }, { name: "dn_2", delay: 0 }]
    }

    AutoTrigger {
        target: "start_1a"
        position: Qt.vector3d(12.32, 0, -12)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "start_2a"
        position: Qt.vector3d(12.32, 0, -12.4)
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "start_3a"
        position: Qt.vector3d(12.32, 0, -12.8)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "start_3a"
        position: Qt.vector3d(12.08, 0, -12.8)
        targets: [{ name: "start_3b", delay: 6 }, { name: "dn_3", delay: 0 }]
    }

    MultiManager {
        targetname: "start_1b"
        position: Qt.vector3d(11.84, 0, -12)
        targets: [{ name: "start_1a", delay: 0 }]
    }

    MultiManager {
        targetname: "start_2b"
        position: Qt.vector3d(11.84, 0, -12.4)
        targets: [{ name: "start_2a", delay: 0 }]
    }

    MultiManager {
        targetname: "start_3b"
        position: Qt.vector3d(11.84, 0, -12.8)
        targets: [{ name: "start_3a", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(12, -7.32, -16.8)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.08, 2.28, -1.92)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Beam {
        position: Qt.vector3d(1.91, 3.12, -1.44)
        source: "sprites/xbeam3.png"
        lightningStart: "al6_c"
        lightningEnd: "al6_a"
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

    InfoTarget {
        targetname: "al6_a"
        position: Qt.vector3d(2.86, 3.48, -1.37)
    }

    InfoTarget {
        targetname: "al6_c"
        position: Qt.vector3d(2.86, 2.48, -1.37)
    }

    InfoTarget {
        targetname: "al6_b"
        position: Qt.vector3d(2.86, 3.12, -1.37)
    }

    Sprite {
        position: Qt.vector3d(5.12, 10.4, -9.12)
        source: "sprites/flare3.png"
        spriteScale: 1.5
        framerate: 10
        rendermode: 3
        renderamt: 210
        rendercolor: "#57f467"
        renderfx: 14
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c4a1e"
        position: Qt.vector3d(14.64, -4.4, -10.96)
    }

    ChangeLevelTrigger {
        body: map.model_8
        nextMap: "c4a1d"
        landmark: "c4a1e"
    }

    Sprite {
        position: Qt.vector3d(15.12, -4.16, -11.68)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.64, -4.32, -12.64)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(15.08, -4.24, -13.48)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.88, -4.12, -14.56)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.72, -4.24, -16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.92, -3.84, -15.88)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.44, -4.72, -16.24)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.08, -4, -16.16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.24, -5.68, -15.68)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.6, -4.08, -14.88)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.36, -4.64, -15.04)
        source: "sprites/flare3.png"
        spriteScale: 0.4
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14, -3.52, -15.36)
        source: "sprites/flare3.png"
        spriteScale: 0.4
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.88, -6.64, -15.68)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.44, -6.8, -14.84)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14, -5.6, -14.76)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.16, -5.6, -16.16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.6, -6.32, -15.64)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.68, -4.28, -15.04)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.72, -4.4, -13.2)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.6, -4.28, -13.88)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.08, -6.96, -15.2)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.84, -4.36, -15.56)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(15.16, -4.32, -14.92)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(15.16, -4.44, -14.08)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.8, -4.44, -15.56)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.64, -4.16, -11.2)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(15.04, -4.32, -10.96)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.96, -4.32, -12.32)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.68, -8.8, -10.92)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.6, -8.96, -10.2)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.2, -8.8, -10.44)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.52, -8.96, -11.56)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.2, -8.96, -11.88)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.28, -9.04, -12.44)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.64, -8.88, -12.72)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.72, -9.08, -13.32)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.16, -8.92, -13.12)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.44, -8.76, -13.8)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.72, -8.96, -14.16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.28, -8.64, -14.88)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.36, -9.08, -14.8)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.28, -8.32, -15.24)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.28, -8.96, -16.16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.24, -9.04, -15.76)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.12, -9.04, -15.36)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.92, -7.52, -15.76)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.92, -8.24, -15.24)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14, -8, -15.84)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.2, -8, -16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.6, -8.32, -16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.24, -8.64, -15.04)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.6, -8.64, -16.16)
        source: "sprites/flare3.png"
        spriteScale: 0.2
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    TeleportTrigger {
        body: map.model_9
        target: "tele_1"
    }

    InfoLandmark {
        targetname: "c4a1f"
        position: Qt.vector3d(13.68, 9.68, -18.08)
    }

    AlienController {
        position: Qt.vector3d(2.88, 5.44, -7.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 514
    }

    AlienController {
        position: Qt.vector3d(3.84, -12.8, -7.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 514
    }

    AlienSlave {
        position: Qt.vector3d(3.04, -5.12, -3.44)
        eulerRotation: Qt.vector3d(0, -49, 0)
        spawnflags: 514
    }

    AlienSlave {
        position: Qt.vector3d(7.04, -5.12, -15.84)
        eulerRotation: Qt.vector3d(0, -149, 0)
        spawnflags: 515
    }

    AlienSlave {
        position: Qt.vector3d(0.64, -10.24, -11.2)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 515
    }

    AlienSlave {
        position: Qt.vector3d(4, -8.32, -11.68)
        eulerRotation: Qt.vector3d(0, -125, 0)
        spawnflags: 514
    }

    AlienSlave {
        position: Qt.vector3d(5.76, -8.32, -16.8)
        eulerRotation: Qt.vector3d(0, -125, 0)
        spawnflags: 514
    }

    AlienSlave {
        position: Qt.vector3d(7.84, -4.96, -12.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 514
    }

    AlienSlave {
        position: Qt.vector3d(6.08, 1.28, -12.16)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 514
    }

    AlienSlave {
        position: Qt.vector3d(4.8, 1.28, -7.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 514
    }

    AlienController {
        position: Qt.vector3d(5.12, 9.28, -7.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 514
    }

    MonsterMaker {
        targetname: "aspawn19_2"
        position: Qt.vector3d(2.64, -8.16, -11.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn19_2s"
        position: Qt.vector3d(2.64, -7.68, -11.68)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn19_2l"
        position: Qt.vector3d(2.64, -7.92, -11.68)
        style: 32
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn19_2"
        position: Qt.vector3d(3, -7.12, -11.68)
        targets: [{ name: "aspawn19_2s", delay: 0 }, { name: "aspawn19_2l#1", delay: 0.5 }, { name: "aspawn19_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn19_2s"
        position: Qt.vector3d(2.64, -7.76, -11.68)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn19_2"
        position: Qt.vector3d(2.64, -7.76, -11.68)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_10
        target: "aspawn19_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(2.08, -8.32, -12.24)
        maxs: Qt.vector3d(3.2, -7.2, -11.12)
    }

    MonsterMaker {
        targetname: "aspawn16_2"
        position: Qt.vector3d(7.92, -4.96, -16.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Breakable {
        body: map.model_11
        target: "aspawn16_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(7.36, -5.12, -16.72)
        maxs: Qt.vector3d(8.48, -4, -15.6)
    }

    Sprite {
        targetname: "aspawn16_2s"
        position: Qt.vector3d(7.92, -4.48, -16.16)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn16_2l"
        position: Qt.vector3d(7.92, -4.72, -16.16)
        style: 33
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn16_2"
        position: Qt.vector3d(8.28, -3.92, -16.16)
        targets: [{ name: "aspawn16_2s", delay: 0 }, { name: "aspawn16_2l#1", delay: 0.5 }, { name: "aspawn16_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn16_2s"
        position: Qt.vector3d(7.92, -4.56, -16.16)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn16_2"
        position: Qt.vector3d(7.92, -4.56, -16.16)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "aspawn18_2"
        position: Qt.vector3d(2.24, -4.96, -2.79)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Breakable {
        body: map.model_12
        target: "aspawn18_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(1.68, -5.12, -3.35)
        maxs: Qt.vector3d(2.8, -4, -2.23)
    }

    Sprite {
        targetname: "aspawn18_2s"
        position: Qt.vector3d(2.24, -4.48, -2.79)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn18_2l"
        position: Qt.vector3d(2.24, -4.72, -2.79)
        style: 34
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn18_2"
        position: Qt.vector3d(2.6, -3.92, -2.79)
        targets: [{ name: "aspawn18_2s", delay: 0 }, { name: "aspawn18_2l#1", delay: 0.5 }, { name: "aspawn18_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn18_2s"
        position: Qt.vector3d(2.24, -4.56, -2.79)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn18_2"
        position: Qt.vector3d(2.24, -4.56, -2.79)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Beam {
        position: Qt.vector3d(1.64, -8.92, -10.64)
        source: "sprites/xbeam3.png"
        lightningStart: "bl4_c"
        lightningEnd: "bl4_a"
        life: 0
        boltWidth: 120
        noiseAmplitude: 0
        textureScroll: 30
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(0.67, -8.76, -8.12)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "bl4_a"
        position: Qt.vector3d(0.67, -8.76, -8.12)
    }

    InfoTarget {
        targetname: "bl4_c"
        position: Qt.vector3d(0.67, -9.6, -8.12)
    }

    Sprite {
        position: Qt.vector3d(4.82, -6, -14.46)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "bl1_a"
        position: Qt.vector3d(4.82, -6, -14.46)
    }

    InfoTarget {
        targetname: "bl1_c"
        position: Qt.vector3d(4.82, -7, -14.46)
    }

    Beam {
        position: Qt.vector3d(6.24, -6.24, -13.28)
        source: "sprites/xbeam3.png"
        lightningStart: "bl1_c"
        lightningEnd: "bl1_a"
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

    Sprite {
        position: Qt.vector3d(7.84, -6, -15.7)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "bl2_a"
        position: Qt.vector3d(7.84, -6, -15.7)
    }

    InfoTarget {
        targetname: "bl2_c"
        position: Qt.vector3d(7.84, -7, -15.7)
    }

    Beam {
        position: Qt.vector3d(6.24, -6.24, -14.08)
        source: "sprites/xbeam3.png"
        lightningStart: "bl2_c"
        lightningEnd: "bl2_a"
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

    Sprite {
        position: Qt.vector3d(9.32, -0.12, -12.08)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f8f89a"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(1.8, 0.68, -9.4)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f8f89a"
        renderfx: 14
    }

    Rotating {
        body: map.model_13
        position: Qt.vector3d(5.12, 10.4, -9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    InfoTarget {
        targetname: "yl8_b"
        position: Qt.vector3d(10.16, -6.44, -16.08)
    }

    Sprite {
        position: Qt.vector3d(7.68, -8, -3.43)
        source: "sprites/flare1.png"
        spriteScale: 0.5
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "1bl2_a"
        position: Qt.vector3d(7.68, -8, -3.43)
    }

    InfoTarget {
        targetname: "1bl2_c"
        position: Qt.vector3d(7.68, -9, -3.43)
    }

    Beam {
        position: Qt.vector3d(7.84, -8.24, -4)
        source: "sprites/xbeam3.png"
        lightningStart: "1bl2_c"
        lightningEnd: "1bl2_a"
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

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MonsterMaker {
        targetname: "aspawn19_2"
        position: Qt.vector3d(20.88, 0.16, -4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn19_2s"
        position: Qt.vector3d(20.88, 0.64, -4.16)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn19_2l"
        position: Qt.vector3d(20.88, 0.4, -4.16)
        style: 32
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn19_2"
        position: Qt.vector3d(21.24, 1.2, -4.16)
        targets: [{ name: "aspawn19_2s", delay: 0 }, { name: "aspawn19_2l#1", delay: 0.5 }, { name: "aspawn19_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn19_2s"
        position: Qt.vector3d(20.88, 0.56, -4.16)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn19_2"
        position: Qt.vector3d(20.88, 0.56, -4.16)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_15
        target: "aspawn19_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(20.32, 0, -4.72)
        maxs: Qt.vector3d(21.44, 1.12, -3.6)
    }

    Breakable {
        body: map.model_16
        target: "aspawn10_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 8
        mins: Qt.vector3d(20.16, -8, -6.39)
        maxs: Qt.vector3d(21.28, -6.88, -5.27)
    }

    Sprite {
        targetname: "aspawn10_2s"
        position: Qt.vector3d(20.72, -7.36, -5.83)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn10_2l"
        position: Qt.vector3d(20.72, -7.76, -5.83)
        style: 35
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn10_2"
        position: Qt.vector3d(21.04, -6.8, -5.83)
        targets: [{ name: "aspawn10_2s", delay: 0 }, { name: "aspawn10_2l#1", delay: 0.5 }, { name: "aspawn10_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn10_2s"
        position: Qt.vector3d(20.72, -7.44, -5.83)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn10_2"
        position: Qt.vector3d(20.72, -7.44, -5.83)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "aspawn10_2"
        position: Qt.vector3d(20.72, -7.84, -5.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "aspawn17_2"
        position: Qt.vector3d(19.76, -4.8, -6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Sprite {
        targetname: "aspawn17_2s"
        position: Qt.vector3d(19.76, -4.32, -6)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn17_2l"
        position: Qt.vector3d(19.76, -4.56, -6)
        style: 36
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn17_2"
        position: Qt.vector3d(20.12, -3.76, -6)
        targets: [{ name: "aspawn17_2s", delay: 0 }, { name: "aspawn17_2l#1", delay: 0.5 }, { name: "aspawn17_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn17_2s"
        position: Qt.vector3d(19.76, -4.4, -6)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn17_2"
        position: Qt.vector3d(19.76, -4.4, -6)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Breakable {
        body: map.model_17
        target: "aspawn17_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(19.2, -4.96, -6.56)
        maxs: Qt.vector3d(20.32, -3.84, -5.44)
    }

    Breakable {
        body: map.model_18
        target: "aspawn8_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 8
        mins: Qt.vector3d(18.48, -3.2, -3.76)
        maxs: Qt.vector3d(19.6, -2.08, -2.64)
    }

    Sprite {
        targetname: "aspawn8_2s"
        position: Qt.vector3d(19.04, -2.56, -3.2)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn8_2l"
        position: Qt.vector3d(19.04, -2.96, -3.2)
        style: 37
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn8_2"
        position: Qt.vector3d(19.4, -2, -3.2)
        targets: [{ name: "aspawn8_2s", delay: 0 }, { name: "aspawn8_2l#1", delay: 0.5 }, { name: "aspawn8_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn8_2s"
        position: Qt.vector3d(19.04, -2.64, -3.2)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn8_2"
        position: Qt.vector3d(19.04, -2.64, -3.2)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    MonsterMaker {
        targetname: "aspawn8_2"
        position: Qt.vector3d(19.04, -3.04, -3.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "aspawn18_2"
        position: Qt.vector3d(18.1, 0.16, -5.19)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 1000
        spawnflags: 4
    }

    Breakable {
        body: map.model_19
        target: "aspawn18_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 8
        mins: Qt.vector3d(17.54, 0, -5.75)
        maxs: Qt.vector3d(18.66, 1.12, -4.63)
    }

    Sprite {
        targetname: "aspawn18_2s"
        position: Qt.vector3d(18.1, 0.64, -5.19)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 25
        rendermode: 3
        renderamt: 128
        rendercolor: "#22c62f"
        renderfx: 14
        spawnflags: 2
    }

    LightSpot {
        targetname: "aspawn18_2l"
        position: Qt.vector3d(18.1, 0.4, -5.19)
        style: 34
        pattern: "mg"
        spawnflags: 1
    }

    MultiManager {
        targetname: "aspawn18_2"
        position: Qt.vector3d(18.46, 1.2, -5.19)
        targets: [{ name: "aspawn18_2s", delay: 0 }, { name: "aspawn18_2l#1", delay: 0.5 }, { name: "aspawn18_2l", delay: 0 }]
    }

    Sprite {
        targetname: "aspawn18_2s"
        position: Qt.vector3d(18.1, 0.56, -5.19)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 20
        rendermode: 3
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 14
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "aspawn18_2"
        position: Qt.vector3d(18.1, 0.56, -5.19)
        message: "bullchicken/bc_spithit1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 52
    }

    Sprite {
        position: Qt.vector3d(18.94, 2.96, -5.1)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "9bl1_a"
        position: Qt.vector3d(18.94, 2.96, -5.1)
    }

    InfoTarget {
        targetname: "9bl1_c"
        position: Qt.vector3d(18.94, 1.96, -5.1)
    }

    Beam {
        position: Qt.vector3d(19.12, 3.12, -5.96)
        source: "sprites/xbeam3.png"
        lightningStart: "9bl1_c"
        lightningEnd: "9bl1_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 15
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(19.8, 2.96, -4.2)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "9bl2_a"
        position: Qt.vector3d(19.8, 2.96, -4.2)
    }

    InfoTarget {
        targetname: "9bl2_c"
        position: Qt.vector3d(19.8, 1.96, -4.2)
    }

    Beam {
        position: Qt.vector3d(19.92, 3.12, -3.92)
        source: "sprites/xbeam3.png"
        lightningStart: "9bl2_c"
        lightningEnd: "9bl2_a"
        life: 0
        strikeTime: 1
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 15
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(19.94, -1.12, -4.64)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "bl3_a"
        position: Qt.vector3d(19.94, -1.12, -4.64)
    }

    InfoTarget {
        targetname: "bl3_c"
        position: Qt.vector3d(19.94, -2.12, -4.64)
    }

    Beam {
        position: Qt.vector3d(20.14, -0.96, -5.34)
        source: "sprites/xbeam3.png"
        lightningStart: "bl3_c"
        lightningEnd: "bl3_a"
        life: 0
        boltWidth: 120
        noiseAmplitude: 0
        textureScroll: 15
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(18.76, -3.53, -4.64)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "9bl4_a"
        position: Qt.vector3d(18.76, -3.53, -4.64)
    }

    InfoTarget {
        targetname: "9bl4_c"
        position: Qt.vector3d(18.76, -4.53, -4.64)
    }

    Beam {
        position: Qt.vector3d(18.8, -3.53, -4.08)
        source: "sprites/xbeam3.png"
        lightningStart: "9bl4_c"
        lightningEnd: "9bl4_a"
        life: 0
        boltWidth: 130
        noiseAmplitude: 0
        textureScroll: 15
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(19.36, -5.6, -5.23)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#98c9fa"
        renderfx: 14
    }

    InfoTarget {
        targetname: "bl5_a"
        position: Qt.vector3d(19.36, -5.6, -5.23)
    }

    InfoTarget {
        targetname: "bl5_c"
        position: Qt.vector3d(19.36, -6.6, -5.23)
    }

    Beam {
        position: Qt.vector3d(19.72, -5.48, -5.36)
        source: "sprites/xbeam3.png"
        lightningStart: "bl5_c"
        lightningEnd: "bl5_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 15
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#645aff"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(18.2, -4.32, -9.22)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "2bl5_a"
        position: Qt.vector3d(18.2, -4.32, -9.22)
    }

    InfoTarget {
        targetname: "2bl5_c"
        position: Qt.vector3d(18.2, -4.88, -9.22)
    }

    Beam {
        position: Qt.vector3d(17.9, -4.28, -9)
        source: "sprites/xbeam3.png"
        lightningStart: "2bl5_c"
        lightningEnd: "2bl5_a"
        life: 0
        boltWidth: 130
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(15.14, -3.68, -3.84)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "3bl5_a"
        position: Qt.vector3d(15.14, -3.68, -3.84)
    }

    InfoTarget {
        targetname: "3bl5_c"
        position: Qt.vector3d(15.14, -4.24, -3.84)
    }

    Beam {
        position: Qt.vector3d(15.42, -3.64, -3.84)
        source: "sprites/xbeam3.png"
        lightningStart: "3bl5_c"
        lightningEnd: "3bl5_a"
        life: 0
        boltWidth: 130
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(16.9, -6, -7.58)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "4bl5_a"
        position: Qt.vector3d(16.9, -6, -7.58)
    }

    InfoTarget {
        targetname: "4bl5_c"
        position: Qt.vector3d(16.9, -6.6, -7.58)
    }

    Beam {
        position: Qt.vector3d(17.18, -5.96, -7.58)
        source: "sprites/xbeam3.png"
        lightningStart: "4bl5_c"
        lightningEnd: "4bl5_a"
        life: 0
        boltWidth: 100
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(17.68, -5.36, -3)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "5bl5_a"
        position: Qt.vector3d(17.68, -5.36, -3)
    }

    InfoTarget {
        targetname: "5bl5_c"
        position: Qt.vector3d(17.68, -5.84, -3)
    }

    Beam {
        position: Qt.vector3d(17.96, -5.32, -3)
        source: "sprites/xbeam3.png"
        lightningStart: "5bl5_c"
        lightningEnd: "5bl5_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(22.76, -4.56, -5.64)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "6bl5_a"
        position: Qt.vector3d(22.76, -4.56, -5.64)
    }

    InfoTarget {
        targetname: "6bl5_c"
        position: Qt.vector3d(22.76, -5.04, -5.64)
    }

    Beam {
        position: Qt.vector3d(23.04, -4.52, -5.64)
        source: "sprites/xbeam3.png"
        lightningStart: "6bl5_c"
        lightningEnd: "6bl5_a"
        life: 0
        boltWidth: 120
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(20.16, 0.4, 0.34)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "7bl5_a"
        position: Qt.vector3d(20.16, 0.4, 0.34)
    }

    InfoTarget {
        targetname: "7bl5_c"
        position: Qt.vector3d(20.16, -0.56, 0.34)
    }

    Beam {
        position: Qt.vector3d(20.44, 0.44, 0.34)
        source: "sprites/xbeam3.png"
        lightningStart: "7bl5_c"
        lightningEnd: "7bl5_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(24.48, 0, -4.88)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "8bl5_a"
        position: Qt.vector3d(24.48, 0, -4.88)
    }

    InfoTarget {
        targetname: "8bl5_c"
        position: Qt.vector3d(24.48, -0.88, -4.88)
    }

    Beam {
        position: Qt.vector3d(24.2, 0.04, -4.88)
        source: "sprites/xbeam3.png"
        lightningStart: "8bl5_c"
        lightningEnd: "8bl5_a"
        life: 0
        boltWidth: 150
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    HevDead {
        position: Qt.vector3d(19.4, 0, -2.92)
        eulerRotation: Qt.vector3d(0, 45, 0)
        pose: 2
    }

    SatchelItem {
        position: Qt.vector3d(20.88, -8, -4.56)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    SatchelItem {
        position: Qt.vector3d(20.8, -8, -4.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    SatchelItem {
        position: Qt.vector3d(20.48, -8, -4.56)
    }

    SatchelItem {
        position: Qt.vector3d(20.64, -8, -4.16)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    SatchelItem {
        position: Qt.vector3d(20.32, -8, -4.96)
    }

    Healthkit {
        position: Qt.vector3d(18.96, -8, -4)
    }

    Healthkit {
        position: Qt.vector3d(18.64, -8, -4.32)
    }

    TripmineItem {
        position: Qt.vector3d(18.64, -4.87, -6.16)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(19.12, -4.88, -5.44)
    }

    TripmineItem {
        position: Qt.vector3d(18.32, -4.88, -5.76)
    }

    TripmineItem {
        position: Qt.vector3d(18.72, -4.88, -5.6)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(18.24, -4.88, -6.24)
    }

    Healthkit {
        position: Qt.vector3d(19.84, -4.92, -5.2)
    }

    WeaponBox {
        position: Qt.vector3d(20.16, 0, -5.56)
        contents: ({ egonAmmo: 10, ammoRockets: 5, ammoBolts: 5, mp5Grenades: 5, ammo9mm: 20 })
    }

    HandgrenadeItem {
        position: Qt.vector3d(20.24, -4.88, -5.04)
    }

    HandgrenadeItem {
        position: Qt.vector3d(20.72, -4.88, -5.04)
    }

    HandgrenadeItem {
        position: Qt.vector3d(20.48, -4.88, -4.64)
    }

    AlienSlave {
        position: Qt.vector3d(20.32, -3.15, -4.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 515
    }

    AlienSlave {
        position: Qt.vector3d(19.2, 0, -6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 515
    }

    AlienSlave {
        position: Qt.vector3d(20.32, -4.96, -4.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 515
    }

    AlienSlave {
        position: Qt.vector3d(21.12, -8, -4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 515
    }

    Beam {
        position: Qt.vector3d(17.18, 0.76, -7.58)
        source: "sprites/xbeam3.png"
        lightningStart: "9bl5_c"
        lightningEnd: "9bl5_a"
        life: 0
        boltWidth: 100
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Sprite {
        position: Qt.vector3d(16.9, 0.72, -7.58)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "9bl5_c"
        position: Qt.vector3d(16.9, 0.2, -7.58)
    }

    InfoTarget {
        targetname: "9bl5_a"
        position: Qt.vector3d(16.9, 0.72, -7.58)
    }

    EnvSound {
        position: Qt.vector3d(19.52, -4.24, -9.44)
        radius: 2.56
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(14.96, -4.24, -4.88)
        radius: 2.56
        roomtype: 22
    }

    AmbientGeneric {
        targetname: "horror"
        position: Qt.vector3d(19.36, -2.88, -4.64)
        message: "ambience/the_horror3.wav"
        soundLength: 9.4
        health: 4
        spawnflags: 24
    }

    OnceTrigger {
        body: map.model_20
        target: "horror_a"
    }

    OnceTrigger {
        body: map.model_21
        target: "horror_a"
    }

    MultiManager {
        targetname: "horror_a"
        position: Qt.vector3d(20.08, -4.48, -9.44)
        targets: [{ name: "horror", delay: 0 }, { name: "horror_b", delay: 18 }]
    }

    MultiManager {
        targetname: "horror_b"
        position: Qt.vector3d(20.48, -4.48, -9.44)
        targets: [{ name: "horror_a", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(19.36, -2.56, -4.64)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    OnceTrigger {
        body: map.model_22
        target: "con_maker"
        delay: 2
    }

    MonsterMaker {
        targetname: "con_maker"
        position: Qt.vector3d(20.08, 7.28, -0.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 10000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "con_maker"
        position: Qt.vector3d(26.4, 4.08, -4.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 10000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "con_maker"
        position: Qt.vector3d(22, -12.64, -4.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 10000
        spawnflags: 4
    }

    MonsterMaker {
        targetname: "con_maker"
        position: Qt.vector3d(16.72, -15.2, -3.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 10000
        spawnflags: 4
    }

    InfoNodeAir {
        position: Qt.vector3d(24.96, 0.88, -2.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(25.04, 0.88, -7.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.64, 0.88, 1.04)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.84, 0.88, 1.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.68, 0.88, -1.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.68, 0.88, -7.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.16, 0.88, 2.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.48, 0.88, -4.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.24, -8, -1.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.6, -8, -6.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.8, -8.32, -3.2)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.48, -8.32, -3.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.16, -6.08, 0.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.24, -6.08, -3.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(21.44, -6.08, -4.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.28, -6.08, -6.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.88, -6.08, -4.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(16.88, -4.16, -0.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(21.84, -4.08, -0.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(22.16, -4.16, -4.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(19.76, -4.16, -1.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.44, -4.16, -5.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(17.44, -2.32, -5.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(18.96, -2.32, -1.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(22, -2.32, -3.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(20.24, -2.32, -6.8)
    }

    EnvSound {
        position: Qt.vector3d(12.32, -4.08, -11.52)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(12.32, -4.08, -8.48)
        radius: 2.56
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(13.6, -4.4, -7.84)
        radius: 2.56
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(13.44, -4.4, -11.04)
        radius: 2.56
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(19.04, -4.4, -10.4)
        radius: 2.56
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(13.92, -4.4, -5.44)
        radius: 2.56
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(12.32, -9.76, -11.12)
        radius: 2.56
        roomtype: 25
    }

    Sprite {
        position: Qt.vector3d(13.48, -4.92, -7.48)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.92, -4.48, -7.88)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.64, -4.84, -6.28)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.96, -4.44, -5.84)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.68, -4.44, -4.84)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.16, -4.76, -5.08)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.88, -4.72, -6.92)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.76, -4.84, -8.64)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.08, -4.56, -8.32)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(12.8, -4.68, -11.76)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.2, -4.48, -11.44)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.28, -4.96, -11.2)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.36, -4.48, -10.88)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.6, -4.88, -10.56)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.36, -4.56, -9.36)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(13.92, -4.24, -9.76)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.64, -4.4, -9.28)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(15.12, -4.48, -9.52)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(15.68, -4.88, -9.28)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(16.24, -4.8, -9.68)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.4, -4.8, -9.68)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(16.64, -5.08, -9.52)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(17.04, -5.04, -10.08)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(17.2, -4.48, -10.56)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(18, -4.24, -10.32)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(18.8, -4.88, -10.64)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(19.2, -4.72, -10.4)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(19.68, -4.4, -10.72)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(19.36, -4.8, -9.92)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(19.68, -4.4, -9.6)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.48, -4.76, -4.64)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(14.8, -4.44, -5.12)
        source: "sprites/flare3.png"
        spriteScale: 0.3
        framerate: 10
        rendermode: 5
        renderamt: 120
        rendercolor: "#b42005"
        spawnflags: 1
    }

    InfoNodeAir {
        position: Qt.vector3d(8.32, -1.92, -10.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(10.24, -1.92, -12.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(8.96, -1.92, -14.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(8.32, -1.92, -16.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(3.84, -1.92, -14.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(0, -1.92, -10.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(-4.48, -1.92, -1.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.64, -1.92, -1.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.48, -1.92, -0.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(2.56, -1.92, -3.84)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.64, -1.92, -4.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(2.56, -1.92, -5.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(6.72, -1.92, -7.36)
    }

    InfoNodeAir {
        position: Qt.vector3d(11.2, -1.92, -9.92)
    }

    InfoNodeAir {
        position: Qt.vector3d(8.64, -1.92, -6.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(8.96, -7.36, -13.44)
    }

    InfoNodeAir {
        position: Qt.vector3d(5.44, -7.36, -13.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(2.88, -7.36, -7.04)
    }

    InfoNodeAir {
        position: Qt.vector3d(9.92, -15.36, -11.52)
    }

    InfoNodeAir {
        position: Qt.vector3d(10.88, -15.36, -7.68)
    }

    InfoNodeAir {
        position: Qt.vector3d(7.36, -15.36, -16)
    }

    InfoNodeAir {
        position: Qt.vector3d(2.24, -15.36, -12.48)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.8, -15.36, -8)
    }

    InfoNodeAir {
        position: Qt.vector3d(7.04, -15.36, -5.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(1.92, -9.6, -6.72)
    }

    InfoNodeAir {
        position: Qt.vector3d(3.52, -9.6, -8.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(0.32, -9.6, -8.64)
    }

    Battery {
        position: Qt.vector3d(20, 0, -2.24)
    }

    Battery {
        position: Qt.vector3d(19.52, 0, -2.24)
    }

    Trigger {
        body: map.model_23
    }

    OnceTrigger {
        body: map.model_24
        target: "con_maker_2"
    }

    MonsterMaker {
        targetname: "con_maker_2"
        position: Qt.vector3d(5.12, 9.92, -9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 3
        maxLiveChildren: 3
        delay: 3
    }

    ChangeLevelTrigger {
        body: map.model_25
        targetname: "change"
        nextMap: "c4a1f"
        landmark: "c4a1f"
        spawnflags: 2
    }

    TeleportDestination {
        targetname: "tele_1"
        position: Qt.vector3d(13.68, 8.96, -18.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Fade {
        targetname: "flash_1"
        position: Qt.vector3d(13.48, 9.92, -17.4)
        rendercolor: "#5cad2c"
        renderamt: 200
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_3"
        position: Qt.vector3d(13.48, 9.92, -17.72)
        rendercolor: "#1fa96b"
        renderamt: 255
        holdtime: 0.1
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_2"
        position: Qt.vector3d(13.48, 9.92, -18.12)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 8
        duration: 0.5
    }

    MultiManager {
        targetname: "go"
        position: Qt.vector3d(13.08, 10, -17.72)
        targets: [{ name: "flash_3#1", delay: 1.3 }, { name: "flash_1#1", delay: 1.2 }, { name: "zap_1", delay: 0 }, { name: "flash_3", delay: 0.8 }, { name: "flash_1", delay: 0.5 }, { name: "flash_2", delay: 1.5 }, { name: "zap_2", delay: 0 }, { name: "change", delay: 4 }]
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(13.96, 9.52, -17.68)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(13.96, 9.52, -18.48)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    OnceTrigger {
        body: map.model_26
        target: "go"
    }

    OnceTrigger {
        body: map.model_27
        target: "con_maker_3"
    }

    MonsterMaker {
        targetname: "con_maker_3"
        position: Qt.vector3d(5.12, 9.92, -9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 3
        maxLiveChildren: 3
        delay: 3
    }

    Sprite {
        position: Qt.vector3d(22.76, -2.56, -5.64)
        source: "sprites/flare3.png"
        spriteScale: 1
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#f33710"
        renderfx: 14
    }

    InfoTarget {
        targetname: "11bl5_a"
        position: Qt.vector3d(22.76, -2.56, -5.64)
    }

    InfoTarget {
        targetname: "11bl5_c"
        position: Qt.vector3d(22.76, -3.04, -5.64)
    }

    Beam {
        position: Qt.vector3d(23.04, -2.52, -5.64)
        source: "sprites/xbeam3.png"
        lightningStart: "11bl5_c"
        lightningEnd: "11bl5_a"
        life: 0
        boltWidth: 120
        noiseAmplitude: 0
        textureScroll: 12
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#c0220c"
        spawnflags: 129
    }

    Healthkit {
        position: Qt.vector3d(20.16, 0, -2.72)
    }

    Healthkit {
        position: Qt.vector3d(20, 0, -3.04)
    }

    Healthkit {
        position: Qt.vector3d(20.32, 0, -3.04)
    }

    Healthkit {
        position: Qt.vector3d(20.16, -3.2, -3.2)
    }
}
