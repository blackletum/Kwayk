import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Interloper"
    skyname: "neb7"
    chaptertitle: "C4A1ATITLE"
    startdark: true
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a1a/maps/lightmap.png")
    }

    Assets.C4a1a_map {
        id: map
    }

    Assets.C4a1a_map_hull0 {
        id: hull
    }

    Assets.C4a1a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a1a/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#321c19"
        fogDensity: 0.1675
    }

    Player {
        id: player
        position: Qt.vector3d(7.88, 2.76, 1.64)
        eulerRotation: Qt.vector3d(0, 57, 0)
    }

    MultiManager {
        targetname: "h1_1"
        position: Qt.vector3d(4.08, 1.28, 1.12)
        targets: [{ name: "1_1", delay: 1 }, { name: "h1_2", delay: 2 }]
    }

    MultiManager {
        targetname: "h1_2"
        position: Qt.vector3d(4.08, 1.28, 0.64)
        targets: [{ name: "1_1", delay: 1 }, { name: "h1_1", delay: 3 }]
    }

    MultiManager {
        targetname: "anus_1"
        position: Qt.vector3d(4.48, 0.96, 0.88)
        targets: [{ name: "h5_1", delay: 0 }, { name: "h4_1", delay: 3 }, { name: "h3_1", delay: 2 }, { name: "h2_1", delay: 1 }, { name: "h1_1", delay: 0 }, { name: "stalks_1", delay: 0 }, { name: "b3b_1", delay: 0 }, { name: "b3a_1", delay: 0 }, { name: "b2b_1", delay: 0 }, { name: "b2a_1", delay: 0 }, { name: "b1b_1", delay: 0 }, { name: "b1a_1", delay: 0 }]
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    Rotating {
        body: map.model_1
        position: Qt.vector3d(2.88, 15.52, -5.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Train {
        body: map.model_2
        targetname: "b1b_1"
        target: "bp1b_1"
        position: Qt.vector3d(-14.24, 4.96, -12.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.6
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.71, -0.32, -1.71)
        maxs: Qt.vector3d(0.48, 3.2, 0.48)
    }

    Train {
        body: map.model_3
        targetname: "b2b_1"
        target: "bp2b_4"
        position: Qt.vector3d(-2.72, 1.04, 1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.72
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.71, -0.4, -1.71)
        maxs: Qt.vector3d(0.48, 0.88, 0.48)
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    LightSpot {
        targetname: "bspot_3"
        position: Qt.vector3d(-7.74, 2.48, 3.63)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Train {
        body: map.model_7
        targetname: "b3b_1"
        target: "bp3b_2"
        position: Qt.vector3d(-13.28, 0.7, -13.33)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.1
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.71, -0.47, -1.71)
        maxs: Qt.vector3d(0.48, 1.94, 0.48)
    }

    Train {
        body: map.model_8
        targetname: "b2a_1"
        target: "bp2a_4"
        position: Qt.vector3d(-2.72, 3.03, 1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.72
        renderamt: 90
        mins: Qt.vector3d(-1.71, -0.15, -1.71)
        maxs: Qt.vector3d(0.68, 0.49, 0.68)
    }

    Illusionary {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    LightSpot {
        targetname: "bspot_2"
        position: Qt.vector3d(-2.72, 2.4, 1.12)
        style: 33
        spawnflags: 1
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Beam {
        targetname: "beam_3"
        position: Qt.vector3d(-9.12, 3.36, -16.32)
        source: "sprites/laserbeam.png"
        lightningStart: "b3b_1"
        lightningEnd: "b3a_1"
        life: 0
        strikeTime: 0
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 125
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 130
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_14
        targetname: "stalk_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2.8
        lip: 0.72
        wait: -1
        spawnflags: 33
        mins: Qt.vector3d(-2.32, -3.2, 3.2)
        maxs: Qt.vector3d(0.64, 22.39, 6.16)
    }

    Door {
        body: map.model_15
        targetname: "stalk_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2.5
        lip: 0.14
        wait: -1
        spawnflags: 33
        mins: Qt.vector3d(-10.4, 1.12, -2.88)
        maxs: Qt.vector3d(-7.84, 17.75, -0.32)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "stalks_1"
        position: Qt.vector3d(5.44, 0.08, 3.44)
        targets: [{ name: "stalk_3", delay: 3 }, { name: "stalk_2", delay: 0 }]
    }

    MultipleTrigger {
        body: map.model_17
        target: "stalk_3"
        wait: 10
        delay: 2
    }

    Rotating {
        body: map.model_18
        position: Qt.vector3d(-0.8, 19.04, 4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_19
        position: Qt.vector3d(-9.13, 6.24, -1.59)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 3
    }

    Rotating {
        body: map.model_20
        position: Qt.vector3d(-9.12, 9.6, -1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_21
        position: Qt.vector3d(2.86, 13.36, -5.29)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 10
        fanfriction: 20
        volume: 10
        spawnflags: 3
    }

    Beam {
        targetname: "beam_2"
        position: Qt.vector3d(-7.84, 3.36, -15.12)
        source: "sprites/xenobeam.png"
        lightningStart: "b2b_1"
        lightningEnd: "b2a_1"
        life: 0
        strikeTime: 0
        boltWidth: 255
        noiseAmplitude: 3
        textureScroll: 40
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#fef4e9"
        spawnflags: 130
    }

    Door {
        body: map.model_22
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, 0.9239)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(5.52, -0.58, -2.88)
        maxs: Qt.vector3d(6.56, -0.34, -2.16)
    }

    Door {
        body: map.model_23
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, 0.3827)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(5.52, -0.58, -3.2)
        maxs: Qt.vector3d(6.24, -0.34, -2.16)
    }

    Door {
        body: map.model_24
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, -0.3827)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(4.8, -0.58, -3.2)
        maxs: Qt.vector3d(5.52, -0.34, -2.16)
    }

    Door {
        body: map.model_25
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, -0.9239)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(4.48, -0.58, -2.88)
        maxs: Qt.vector3d(5.52, -0.34, -2.16)
    }

    Door {
        body: map.model_26
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, -0.9239)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(4.48, -0.58, -2.16)
        maxs: Qt.vector3d(5.52, -0.34, -1.44)
    }

    Door {
        body: map.model_27
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, -0.3827)
        speed: 1.2
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(4.8, -0.58, -2.16)
        maxs: Qt.vector3d(5.52, -0.34, -1.12)
    }

    Door {
        body: map.model_28
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, 0.3827)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(5.52, -0.58, -2.16)
        maxs: Qt.vector3d(6.24, -0.34, -1.12)
    }

    Door {
        body: map.model_29
        targetname: "1_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, 0.9239)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(5.52, -0.58, -2.16)
        maxs: Qt.vector3d(6.56, -0.34, -1.44)
    }

    Door {
        body: map.model_30
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, 0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-5.84, 0.06, 1.44)
        maxs: Qt.vector3d(-4.8, 0.3, 2.16)
    }

    Door {
        body: map.model_31
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, 0.3827)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-5.84, 0.06, 1.12)
        maxs: Qt.vector3d(-5.12, 0.3, 2.16)
    }

    Door {
        body: map.model_32
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, -0.3827)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-6.56, 0.06, 1.12)
        maxs: Qt.vector3d(-5.84, 0.3, 2.16)
    }

    Door {
        body: map.model_33
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, -0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-6.88, 0.06, 1.44)
        maxs: Qt.vector3d(-5.84, 0.3, 2.16)
    }

    Door {
        body: map.model_34
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, -0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-6.88, 0.06, 2.16)
        maxs: Qt.vector3d(-5.84, 0.3, 2.88)
    }

    Door {
        body: map.model_35
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, -0.3827)
        speed: 1.5
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-6.56, 0.06, 2.16)
        maxs: Qt.vector3d(-5.84, 0.3, 3.2)
    }

    Door {
        body: map.model_36
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, 0.3827)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-5.84, 0.06, 2.16)
        maxs: Qt.vector3d(-5.12, 0.3, 3.2)
    }

    Door {
        body: map.model_37
        targetname: "1_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, 0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-5.84, 0.06, 2.16)
        maxs: Qt.vector3d(-4.8, 0.3, 2.88)
    }

    Door {
        body: map.model_38
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, 0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-8.24, 0.06, -8.32)
        maxs: Qt.vector3d(-7.2, 0.3, -7.6)
    }

    Door {
        body: map.model_39
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, 0.3827)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-8.24, 0.06, -8.64)
        maxs: Qt.vector3d(-7.52, 0.3, -7.6)
    }

    Door {
        body: map.model_40
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, -0.3827)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-8.96, 0.06, -8.64)
        maxs: Qt.vector3d(-8.24, 0.3, -7.6)
    }

    Door {
        body: map.model_41
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, -0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-9.28, 0.06, -8.32)
        maxs: Qt.vector3d(-8.24, 0.3, -7.6)
    }

    Door {
        body: map.model_42
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, -0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-9.28, 0.06, -7.6)
        maxs: Qt.vector3d(-8.24, 0.3, -6.88)
    }

    Door {
        body: map.model_43
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, -0.3827)
        speed: 1.5
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-8.96, 0.06, -7.6)
        maxs: Qt.vector3d(-8.24, 0.3, -6.56)
    }

    Door {
        body: map.model_44
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, 0.3827)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-8.24, 0.06, -7.6)
        maxs: Qt.vector3d(-7.52, 0.3, -6.56)
    }

    Door {
        body: map.model_45
        targetname: "1_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, 0.9239)
        speed: 1.5
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-8.24, 0.06, -7.6)
        maxs: Qt.vector3d(-7.2, 0.3, -6.88)
    }

    Beam {
        targetname: "beam_1"
        position: Qt.vector3d(-7.84, 3.36, -15.76)
        source: "sprites/xenobeam.png"
        lightningStart: "b1b_1"
        lightningEnd: "b1a_1"
        life: 0
        strikeTime: 0
        boltWidth: 255
        noiseAmplitude: 3
        textureScroll: 40
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#fef4e9"
        spawnflags: 130
    }

    Door {
        body: map.model_46
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, 0.9239)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(2.16, -0.26, 0.48)
        maxs: Qt.vector3d(3.2, -0.02, 1.2)
    }

    Door {
        body: map.model_47
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, 0.3827)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(2.16, -0.26, 0.16)
        maxs: Qt.vector3d(2.88, -0.02, 1.2)
    }

    Door {
        body: map.model_48
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, -0.3827)
        speed: 1.2
        wait: 4
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(1.44, -0.26, 0.16)
        maxs: Qt.vector3d(2.16, -0.02, 1.2)
    }

    Door {
        body: map.model_49
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, -0.9239)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(1.12, -0.26, 0.48)
        maxs: Qt.vector3d(2.16, -0.02, 1.2)
    }

    Door {
        body: map.model_50
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, -0.9239)
        speed: 1.2
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(1.12, -0.26, 1.2)
        maxs: Qt.vector3d(2.16, -0.02, 1.92)
    }

    Door {
        body: map.model_51
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, -0.3827)
        speed: 1.2
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(1.44, -0.26, 1.2)
        maxs: Qt.vector3d(2.16, -0.02, 2.24)
    }

    Door {
        body: map.model_52
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, 0.3827)
        speed: 1.2
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(2.16, -0.26, 1.2)
        maxs: Qt.vector3d(2.88, -0.02, 2.24)
    }

    Door {
        body: map.model_53
        targetname: "1_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, 0.9239)
        speed: 1.2
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(2.16, -0.26, 1.2)
        maxs: Qt.vector3d(3.2, -0.02, 1.92)
    }

    MultiManager {
        targetname: "h2_2"
        position: Qt.vector3d(6.8, 1.28, -2.48)
        targets: [{ name: "1_2", delay: 1 }, { name: "h2_1", delay: 3 }]
    }

    MultiManager {
        targetname: "h2_1"
        position: Qt.vector3d(6.8, 1.28, -2)
        targets: [{ name: "1_2", delay: 1 }, { name: "h2_2", delay: 2 }]
    }

    MultiManager {
        targetname: "h3_1"
        position: Qt.vector3d(1.04, 1.28, -4.4)
        targets: [{ name: "h3_2", delay: 2 }, { name: "1_3", delay: 1 }]
    }

    MultiManager {
        targetname: "h3_2"
        position: Qt.vector3d(1.04, 1.28, -4.88)
        targets: [{ name: "1_3", delay: 1 }, { name: "h3_1", delay: 3 }]
    }

    Door {
        body: map.model_54
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, 0.9239)
        speed: 1.4
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-0.24, -0.58, -4.56)
        maxs: Qt.vector3d(0.8, -0.34, -3.84)
    }

    Door {
        body: map.model_55
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, 0.3827)
        speed: 1.4
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-0.24, -0.58, -4.56)
        maxs: Qt.vector3d(0.48, -0.34, -3.52)
    }

    Door {
        body: map.model_56
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.9239, 0, -0.3827)
        speed: 1.4
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-0.96, -0.58, -4.56)
        maxs: Qt.vector3d(-0.24, -0.34, -3.52)
    }

    Door {
        body: map.model_57
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.3827, 0, -0.9239)
        speed: 1.4
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-1.28, -0.58, -4.56)
        maxs: Qt.vector3d(-0.24, -0.34, -3.84)
    }

    Door {
        body: map.model_58
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, -0.9239)
        speed: 1.4
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-1.28, -0.58, -5.28)
        maxs: Qt.vector3d(-0.24, -0.34, -4.56)
    }

    Door {
        body: map.model_59
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, -0.3827)
        speed: 1.4
        lip: 0
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-0.96, -0.58, -5.6)
        maxs: Qt.vector3d(-0.24, -0.34, -4.56)
    }

    Door {
        body: map.model_60
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.9239, 0, 0.3827)
        speed: 1.4
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-0.24, -0.58, -5.6)
        maxs: Qt.vector3d(0.48, -0.34, -4.56)
    }

    Door {
        body: map.model_61
        targetname: "1_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.3827, 0, 0.9239)
        speed: 1.4
        wait: -1
        dmg: 2000
        spawnflags: 36
        mins: Qt.vector3d(-0.24, -0.58, -5.28)
        maxs: Qt.vector3d(0.8, -0.34, -4.56)
    }

    MultiManager {
        targetname: "h4_2"
        position: Qt.vector3d(-4.56, 1.28, 2)
        targets: [{ name: "1_4", delay: 1 }, { name: "h4_1", delay: 3 }]
    }

    MultiManager {
        targetname: "h4_1"
        position: Qt.vector3d(-4.56, 1.28, 2.48)
        targets: [{ name: "h4_2", delay: 2 }, { name: "1_4", delay: 0 }]
    }

    MultiManager {
        targetname: "h5_2"
        position: Qt.vector3d(-6.96, 1.28, -7.92)
        targets: [{ name: "1_5", delay: 1 }, { name: "h5_1", delay: 3 }]
    }

    MultiManager {
        targetname: "h5_1"
        position: Qt.vector3d(-6.96, 1.28, -7.44)
        targets: [{ name: "h5_2", delay: 2 }, { name: "1_5", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.88, 16.96, -3.2)
        message: "ambience/alienwind1.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    Beam {
        targetname: "beam_3"
        position: Qt.vector3d(-7.84, 3.36, -16.32)
        source: "sprites/xenobeam.png"
        lightningStart: "b3b_1"
        lightningEnd: "b3a_1"
        life: 0
        strikeTime: 0
        boltWidth: 255
        noiseAmplitude: 3
        textureScroll: 40
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#fef4e9"
        spawnflags: 130
    }

    MultiManager {
        targetname: "bm_1a"
        position: Qt.vector3d(-10, 3.36, -15.76)
        targets: [{ name: "bspot_1", delay: 0.2 }, { name: "bm_1b", delay: 0 }, { name: "beam_1", delay: 0.2 }]
    }

    MultiManager {
        targetname: "bm_1b"
        position: Qt.vector3d(-9.68, 3.36, -15.76)
        targets: [{ name: "bspot_1", delay: 2 }, { name: "beam_1", delay: 2 }]
    }

    MultiManager {
        targetname: "bm_2b"
        position: Qt.vector3d(-9.68, 3.36, -15.04)
        targets: [{ name: "bspot_2", delay: 2 }, { name: "beam_2", delay: 2 }]
    }

    MultiManager {
        targetname: "bm_2a"
        position: Qt.vector3d(-10, 3.36, -15.04)
        targets: [{ name: "bspot_2", delay: 0.2 }, { name: "bm_2b", delay: 0 }, { name: "beam_2", delay: 0.2 }]
    }

    MultiManager {
        targetname: "bm_3b"
        position: Qt.vector3d(-9.68, 3.36, -16.32)
        targets: [{ name: "bspot_3", delay: 2 }, { name: "beam_3", delay: 2 }]
    }

    MultiManager {
        targetname: "bm_3a"
        position: Qt.vector3d(-10, 3.36, -16.32)
        targets: [{ name: "bspot_3", delay: 0.2 }, { name: "bm_3b", delay: 0 }, { name: "beam_3", delay: 0.2 }]
    }

    Beam {
        targetname: "beam_2"
        position: Qt.vector3d(-9.12, 3.36, -15.12)
        source: "sprites/laserbeam.png"
        lightningStart: "b2b_1"
        lightningEnd: "b2a_1"
        life: 0
        strikeTime: 0
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 125
        rendercolor: "#ffffff"
        spawnflags: 130
    }

    Beam {
        targetname: "beam_1"
        position: Qt.vector3d(-9.12, 3.36, -15.76)
        source: "sprites/laserbeam.png"
        lightningStart: "b1b_1"
        lightningEnd: "b1a_1"
        life: 0
        strikeTime: 0
        boltWidth: 30
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 125
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 130
    }

    GravityTrigger {
        body: map.model_62
        target: "anus_1"
        gravity: 0.6
        delay: 1
    }

    Sprite {
        targetname: "sprite_1"
        position: Qt.vector3d(10.56, 3.52, 12.08)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite_1"
        position: Qt.vector3d(-11.84, 3.52, -9.4)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(7.84, 6.32, 17.12)
        message: "ambience/alienwind1.wav"
        looped: true
        health: 1.5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "bsnd2_4"
        position: Qt.vector3d(-3.92, 3.2, -1.84)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "bsnd2_3"
        position: Qt.vector3d(-6.64, 3.2, -4.4)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "bsnd2_2"
        position: Qt.vector3d(-10.56, 3.2, -8.16)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "bsnd2_5"
        position: Qt.vector3d(-0.32, 3.2, 1.68)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    EnvSound {
        position: Qt.vector3d(7.36, 5.12, 0.96)
        radius: 2.56
        roomtype: 22
    }

    Shake {
        targetname: "stalk_3"
        position: Qt.vector3d(-0.88, 1.68, 6.56)
        amplitude: 5
        frequency: 125
        duration: 6
        radius: 3.2
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "stalk_3"
        position: Qt.vector3d(-0.64, 1.76, 4.48)
        message: "debris/bustconcrete1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    Shooter {
        targetname: "stalk_3"
        position: Qt.vector3d(-0.66, 0.96, 2.78)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 4
        speed: 4
        variance: 0.15
        life: 0.1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Rockgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "stalk_3"
        position: Qt.vector3d(0.78, 0.96, 3.66)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 4
        speed: 4
        variance: 0.15
        life: 0.1
        shootsounds: 4
        shot: Debris {
            model: Component {
                Assets.Rockgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shake {
        targetname: "stalk_2"
        position: Qt.vector3d(-11.2, 1.68, -1.6)
        amplitude: 3
        frequency: 85
        duration: 6
        radius: 3.2
        spawnflags: 1
    }

    Shake {
        targetname: "stalk_4"
        position: Qt.vector3d(2.8, 1.68, -7.12)
        amplitude: 6
        frequency: 145
        duration: 6
        radius: 3.2
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "bsnd1_1"
        position: Qt.vector3d(-9.04, 3.2, -11.52)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "bsnd2_2"
        position: Qt.vector3d(-10, 3.2, -11.52)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "bsnd1_4"
        position: Qt.vector3d(0.56, 3.2, -1.84)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    Sprite {
        targetname: "sprite_2"
        position: Qt.vector3d(-11.52, 4.96, -14)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite_2"
        position: Qt.vector3d(10.16, 4.96, 7.68)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite_3"
        position: Qt.vector3d(-7.68, 3.84, -18.08)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite_3"
        position: Qt.vector3d(11.28, 3.84, 0.08)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 2
        framerate: 20
        rendermode: 5
        renderamt: 180
        rendercolor: "#525eeb"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "bsnd3_1"
        position: Qt.vector3d(-2.8, 2.96, -13.36)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "bsnd3_2"
        position: Qt.vector3d(-0.16, 2.96, -10.88)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "bsnd3_4"
        position: Qt.vector3d(6.8, 2.96, -4.16)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    Train {
        body: map.model_63
        targetname: "b3a_1"
        target: "bp3a_2"
        position: Qt.vector3d(-7.74, 3.19, 3.63)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.1
        renderamt: 90
        mins: Qt.vector3d(-1.71, -0.15, -1.71)
        maxs: Qt.vector3d(0.68, 0.49, 0.68)
    }

    Illusionary {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    LightSpot {
        targetname: "bspot_1"
        position: Qt.vector3d(-9.53, 2.52, 1.67)
        style: 34
        spawnflags: 1
    }

    Train {
        body: map.model_66
        targetname: "b1a_1"
        target: "bp1a_1"
        position: Qt.vector3d(-9.49, 3.19, 1.71)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.6
        renderamt: 90
        mins: Qt.vector3d(-1.71, -0.15, -1.71)
        maxs: Qt.vector3d(0.68, 0.49, 0.68)
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    InfoLandmark {
        targetname: "c4a1a"
        position: Qt.vector3d(7.92, 3.4, 1.6)
    }

    ChangeLevelTrigger {
        body: map.model_68
        nextMap: "c4a2b"
        landmark: "c4a1a"
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    Water {
        body: map.model_69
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
        mins: Qt.vector3d(1.44, -1.12, -14.56)
        maxs: Qt.vector3d(8.08, -0.96, -9.28)
    }

    AmbientGeneric {
        position: Qt.vector3d(5.92, -0.96, -12.96)
        message: "ambience/aliencave1.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    XenPlantLight {
        target: "pl_1"
        position: Qt.vector3d(-0.88, -0.37, -14.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#029915"
        glowAmount: 255
    }

    XenPlantLight {
        target: "pl_2"
        position: Qt.vector3d(3.36, -1.12, -13)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#4203fe"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_2"
        position: Qt.vector3d(3.36, -0.6, -13)
        style: 35
    }

    LightSpot {
        targetname: "pl_1"
        position: Qt.vector3d(-0.88, 0.35, -14.28)
        style: 36
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(1.44, -1.12, -13.88)
        maxs: Qt.vector3d(1.48, 1.28, -12.16)
    }

    MonsterMaker {
        targetname: "buster"
        position: Qt.vector3d(0.32, -0.16, -12.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 900
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_72
        dmg: -2
    }

    MultipleTrigger {
        body: map.model_73
        target: "heal"
        wait: 10
    }

    AmbientGeneric {
        position: Qt.vector3d(5.88, -0.63, -12.88)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    ChangeLevelTrigger {
        body: map.model_74
        targetname: "change"
        nextMap: "c4a1b"
        landmark: "c4a1b"
    }

    XenPlantLight {
        target: "pl_8"
        position: Qt.vector3d(-9.2, -2.48, -2.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6ba1d"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_8"
        position: Qt.vector3d(-9.2, -1.76, -2.8)
        style: 37
    }

    XenPlantLight {
        target: "pl_10"
        position: Qt.vector3d(-3.36, -3.04, 2.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#b3920d"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_10"
        position: Qt.vector3d(-3.36, -2.32, 2.72)
        style: 38
    }

    Breakable {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-0.44, -0.4, -14.56)
        maxs: Qt.vector3d(-0.4, 1.44, -13.52)
    }

    Illusionary {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-15, 135, 0)
    }

    Illusionary {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_78
        target: "stalk_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-2.8, -2.88, 2.6)
        maxs: Qt.vector3d(-0.48, -1.52, 4.08)
    }

    Breakable {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-4.39, -3.04, 0.68)
        maxs: Qt.vector3d(-3.43, -1.44, 1.26)
    }

    XenPlantLight {
        target: "pl_5"
        position: Qt.vector3d(-4.96, -2.8, -3.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a38d16"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_5"
        position: Qt.vector3d(-4.96, -2.08, -3.28)
        style: 39
    }

    XenPlantLight {
        target: "pl_7"
        position: Qt.vector3d(-5.84, -2.8, -9.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6ba1d"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_7"
        position: Qt.vector3d(-5.84, -2.08, -9.04)
        style: 40
    }

    XenPlantLight {
        target: "pl_6"
        position: Qt.vector3d(-6.45, -2.99, -6.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#b8a018"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_6"
        position: Qt.vector3d(-6.48, -2.32, -6.4)
        style: 41
    }

    XenPlantLight {
        target: "pl_9"
        position: Qt.vector3d(-8.48, -2.48, 1.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6ba1d"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_9"
        position: Qt.vector3d(-8.48, -1.76, 1.2)
        style: 42
    }

    XenPlantLight {
        target: "plx"
        position: Qt.vector3d(0.08, -2.89, -0.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#a38d16"
        glowAmount: 210
    }

    LightSpot {
        targetname: "plx"
        position: Qt.vector3d(0.08, -2.17, -0.4)
        style: 43
    }

    XenPlantLight {
        position: Qt.vector3d(2.08, -3.04, -5.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        glowColor: "#d6ba1d"
        glowAmount: 210
    }

    LightSpot {
        targetname: "pl_4"
        position: Qt.vector3d(2.08, -2.32, -5.36)
        style: 44
    }

    XenSporeMedium {
        position: Qt.vector3d(-3.02, -3.04, -5.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-6.88, -2.81, -5.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-8.64, -2.48, -1.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(3.28, -2.88, -2.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightSpot {
        targetname: "pl_4"
        position: Qt.vector3d(2.08, -2.98, -5.36)
        style: 44
    }

    MultipleTrigger {
        body: map.model_80
        target: "sp_1a"
        wait: 25
        delay: 1
    }

    Breakable {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.24, -3.04, -5.92)
        maxs: Qt.vector3d(6.28, -2.24, -5.12)
    }

    Door {
        body: map.model_82
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.25
        lip: 0
        wait: 6
        spawnflags: 1
        mins: Qt.vector3d(4.72, -2.96, -4.96)
        maxs: Qt.vector3d(5.2, -1.04, -4.48)
    }

    Door {
        body: map.model_83
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.6
        lip: 0
        wait: 5
        spawnflags: 1
        mins: Qt.vector3d(3.36, -2.96, -3.36)
        maxs: Qt.vector3d(3.84, -1.12, -2.88)
    }

    Door {
        body: map.model_84
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        lip: 0
        wait: 5
        spawnflags: 1
        mins: Qt.vector3d(5.6, -2.96, -5.76)
        maxs: Qt.vector3d(6.08, -1.52, -5.28)
    }

    Door {
        body: map.model_85
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.6
        lip: 0
        wait: 6
        spawnflags: 1
        mins: Qt.vector3d(2.72, -2.96, -3.68)
        maxs: Qt.vector3d(3.36, -1.44, -3.2)
    }

    Door {
        body: map.model_86
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.6
        lip: 0
        wait: 6
        spawnflags: 1
        mins: Qt.vector3d(1.6, -2.96, -4)
        maxs: Qt.vector3d(2.08, -1.12, -3.52)
    }

    Headcrab {
        position: Qt.vector3d(1.12, -2.8, -0.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 516
    }

    Door {
        body: map.model_87
        targetname: "sp_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.6
        lip: 0
        wait: 6
        spawnflags: 1
        mins: Qt.vector3d(2.08, -2.96, -3.68)
        maxs: Qt.vector3d(2.56, -1.12, -3.2)
    }

    MultiManager {
        targetname: "sp_1a"
        position: Qt.vector3d(5.92, -2.4, -4.96)
        targets: [{ name: "puff_1#1", delay: 8 }, { name: "piss_1#1", delay: 7 }, { name: "piss_1", delay: 6 }, { name: "pain_1#1", delay: 7 }, { name: "pain_1", delay: 6 }, { name: "puff_1", delay: 6 }, { name: "sp_1", delay: 0 }]
    }

    HurtTrigger {
        body: map.model_88
        targetname: "pain_1"
        dmg: 10
        damagetype: 1048576
        spawnflags: 2
    }

    Bullsquid {
        position: Qt.vector3d(-10.08, -2.48, -3.36)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 516
    }

    Barnacle {
        position: Qt.vector3d(-5.92, -0.96, -3.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Barnacle {
        position: Qt.vector3d(-3.92, -0.96, -6.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    Barnacle {
        position: Qt.vector3d(-3.12, -0.96, -2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 4
    }

    AmbientGeneric {
        targetname: "piss_1"
        position: Qt.vector3d(3.52, -2, -4.96)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 20
    }

    HevDead {
        position: Qt.vector3d(-6.32, -2.72, -10.09)
        eulerRotation: Qt.vector3d(0, -152, 0)
        pose: 1
    }

    Healthkit {
        position: Qt.vector3d(-6.32, -2.72, -9.29)
    }

    Healthkit {
        position: Qt.vector3d(-5.93, -2.72, -9.52)
    }

    Headcrab {
        position: Qt.vector3d(2.4, -2.4, -2.64)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 516
    }

    Sprite {
        targetname: "puff_1"
        position: Qt.vector3d(2.88, -1.56, -3.52)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#43c754"
        spawnflags: 2
    }

    LightSpot {
        targetname: "pl_10"
        position: Qt.vector3d(-3.36, -2.9, 2.72)
        style: 38
    }

    Healthkit {
        position: Qt.vector3d(-9.13, -2.48, 1.51)
    }

    Healthkit {
        position: Qt.vector3d(-9.44, -2.48, 1.59)
    }

    Trigger {
        body: map.model_89
    }

    Illusionary {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_91
    }

    MultiManager {
        targetname: "heal"
        position: Qt.vector3d(3.48, -0.84, -13.28)
        targets: [{ name: "hs_3", delay: 2.5 }, { name: "relay_1", delay: 4 }, { name: "hs_2", delay: 1.5 }, { name: "hs_1", delay: 0 }]
    }

    Sprite {
        targetname: "hs_1"
        position: Qt.vector3d(7.52, 0.16, -12.8)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "relay_1"
        position: Qt.vector3d(3.52, -0.84, -13.6)
        targets: [{ name: "heal", delay: 0 }]
    }

    Sprite {
        targetname: "hs_2"
        position: Qt.vector3d(6.4, -0.4, -11.36)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "hs_3"
        position: Qt.vector3d(4.4, -0.24, -13.28)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        spawnflags: 2
    }

    Breakable {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(0.64, -1.5, -12.16)
        maxs: Qt.vector3d(1.44, -1.46, -10.88)
    }

    Fade {
        targetname: "deathcam"
        position: Qt.vector3d(-16, 5.6, 16.32)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 4
    }

    Fade {
        targetname: "fade"
        position: Qt.vector3d(10, -2.16, 1.52)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 0
        duration: 5
        spawnflags: 1
    }

    AutoTrigger {
        target: "fade"
        position: Qt.vector3d(10, -2, 1.84)
        triggerstate: 1
        delay: 0.2
        spawnflags: 1
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "d1a"
        position: Qt.vector3d(7, -1.52, -17.88)
    }

    InfoTarget {
        targetname: "d2a"
        position: Qt.vector3d(-7.64, -1.48, -17.04)
    }

    InfoTarget {
        targetname: "d3a"
        position: Qt.vector3d(10.12, -1.52, -16.2)
    }

    InfoTarget {
        targetname: "d4a"
        position: Qt.vector3d(-12.56, -2.52, -16)
    }

    InfoTarget {
        targetname: "d5a"
        position: Qt.vector3d(-13.28, -0.68, 0.16)
    }

    InfoTarget {
        targetname: "d6a"
        position: Qt.vector3d(-10.28, -1.32, 7.08)
    }

    InfoTarget {
        targetname: "d7a"
        position: Qt.vector3d(7.21, -1.32, 5.12)
    }

    LoadSaved {
        targetname: "deathfall"
        position: Qt.vector3d(13.28, 7.36, -7.36)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 1
        loadtime: 1.2
    }

    InfoTarget {
        targetname: "d9a"
        position: Qt.vector3d(14.41, 6.88, -4.81)
    }

    TrackTrain {
        body: map.model_94
        targetname: "gonad"
        target: "drop_1g"
        position: Qt.vector3d(-21.28, 10.88, 16.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        startspeed: 7
        height: 0.04
        wheels: 7
        bank: 45
        volume: 10
        spawnflags: 10
    }

    AutoTrigger {
        target: "anus_1"
        position: Qt.vector3d(6.24, 0.32, 17.76)
        triggerstate: 1
        delay: 4
        spawnflags: 1
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "dsprite_1"
        position: Qt.vector3d(10.32, 11.92, 2.24)
        source: "sprites/stmbal1.png"
        frameCount: 20
        spriteScale: 2
        framerate: 25
        rendermode: 5
        renderamt: 180
        rendercolor: "#5bbce1"
        spawnflags: 2
    }

    MultipleTrigger {
        body: map.model_96
        target: "dropstop"
        wait: 10
    }

    Breakable {
        body: map.model_97
        targetname: "rocker_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 8
        mins: Qt.vector3d(7.21, 1.6, 0.51)
        maxs: Qt.vector3d(8.69, 2.4, 2.53)
    }

    AutoTrigger {
        target: "rocker_1"
        position: Qt.vector3d(6.04, 0.32, 17.76)
        triggerstate: 1
        delay: 10
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "fade"
        position: Qt.vector3d(7.92, 3.12, 1.28)
        message: "ambience/port_suckin1.wav"
        soundLength: 3.1
        health: 10
        spawnflags: 52
    }

    XenHair {
        position: Qt.vector3d(6.4, -1.12, -11.04)
    }

    XenHair {
        position: Qt.vector3d(-0.96, -2.74, 3.04)
    }

    XenHair {
        position: Qt.vector3d(-2.16, -1.36, 3.6)
        eulerRotation: Qt.vector3d(0, 0, -180)
    }

    XenHair {
        position: Qt.vector3d(-3.04, -3.04, 3.36)
    }

    XenHair {
        position: Qt.vector3d(-2.24, -2.8, 3.68)
    }

    XenHair {
        position: Qt.vector3d(4.56, -3.04, -4.4)
    }

    XenHair {
        position: Qt.vector3d(4.88, -3.04, -6.32)
    }

    XenHair {
        position: Qt.vector3d(3.12, -3.04, -5.76)
    }

    XenHair {
        position: Qt.vector3d(4, -3.04, -3.92)
    }

    XenHair {
        position: Qt.vector3d(3.28, -3.04, -3.92)
    }

    XenHair {
        position: Qt.vector3d(2.24, -3.04, -4.8)
    }

    XenHair {
        position: Qt.vector3d(4.08, -3.04, -6)
    }

    XenHair {
        position: Qt.vector3d(5.44, -3.04, -4.96)
    }

    XenHair {
        position: Qt.vector3d(-2.24, -2.96, 3.28)
    }

    XenHair {
        position: Qt.vector3d(-2.88, -3.04, 2.88)
    }

    XenHair {
        position: Qt.vector3d(-0.96, -2.92, 2.64)
    }

    XenHair {
        position: Qt.vector3d(-1.44, -1.36, 2.88)
        eulerRotation: Qt.vector3d(0, 0, -180)
    }

    XenHair {
        position: Qt.vector3d(-1.12, -1.36, 2.48)
        eulerRotation: Qt.vector3d(0, 0, -180)
    }

    XenHair {
        position: Qt.vector3d(7.68, -1.28, -13.44)
    }

    XenHair {
        position: Qt.vector3d(6.4, -1.28, -14.08)
    }

    Sprite {
        targetname: "puff_1"
        position: Qt.vector3d(3.94, -1.8, -6)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        spriteScale: 2
        framerate: 15
        rendermode: 5
        renderamt: 128
        rendercolor: "#43c754"
        spawnflags: 2
    }

    Sprite {
        targetname: "puff_1"
        position: Qt.vector3d(4.26, -1.64, -4.32)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#43c754"
        spawnflags: 2
    }

    Sprite {
        targetname: "puff_1"
        position: Qt.vector3d(2.26, -1.64, -4.72)
        source: "sprites/xsmoke4.png"
        frameCount: 14
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 128
        rendercolor: "#43c754"
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_98
        target: "solved"
    }

    MultiManager {
        position: Qt.vector3d(17.84, 7.44, -5.76)
        targets: []
    }

    MultiManager {
        targetname: "go"
        position: Qt.vector3d(20.96, 6.64, -12.16)
        targets: [{ name: "blocker", delay: 0 }, { name: "flash_3#1", delay: 1.3 }, { name: "flash_1#1", delay: 1.2 }, { name: "zap_1", delay: 0 }, { name: "flash_3", delay: 0.8 }, { name: "flash_1", delay: 0.5 }, { name: "flash_2", delay: 1.5 }, { name: "zap_2", delay: 0 }, { name: "change", delay: 4 }]
    }

    Fade {
        targetname: "flash_2"
        position: Qt.vector3d(20.64, 6.56, -11.76)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 8
        duration: 0.5
    }

    Fade {
        targetname: "flash_1"
        position: Qt.vector3d(20.64, 6.56, -12.16)
        rendercolor: "#5cad2c"
        renderamt: 200
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_3"
        position: Qt.vector3d(20.64, 6.56, -12.56)
        rendercolor: "#1fa96b"
        renderamt: 255
        holdtime: 0.1
        duration: 0.5
        spawnflags: 1
    }

    Battery {
        position: Qt.vector3d(7.68, -0.8, -9.92)
    }

    Sprite {
        targetname: "111"
        position: Qt.vector3d(12.68, 4.33, 9.75)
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
        position: Qt.vector3d(12.68, 5.37, 9.75)
        source: "sprites/flare3.png"
        spriteScale: 0.7
        framerate: 10
        rendermode: 5
        renderamt: 200
        rendercolor: "#f7f7f7"
        renderfx: 14
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(13.64, 5.53, 8.49)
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
        position: Qt.vector3d(13.64, 5.53, 8.15)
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

    InfoLandmark {
        targetname: "c4a1b"
        position: Qt.vector3d(12.91, 5.29, 9.76)
    }

    AmbientGeneric {
        position: Qt.vector3d(12.64, 4.97, 9.71)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 8
        fadein: 1
        fadeout: 3
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_99
        targetname: "solved"
        dmg: 10000
        master: "solved"
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(12.64, 6.02, 10.56)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(12.64, 6.02, 8.96)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    TransitionTrigger {
        body: map.model_100
        targetname: "c4a1b"
    }

    OnceTrigger {
        body: map.model_101
        target: "go"
    }

    Rotating {
        body: map.model_102
        position: Qt.vector3d(12.64, 4.16, 9.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 10
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_103
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_104
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_105
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_106
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_107
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_108
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_109
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_110
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_111
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_112
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_113
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_114
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_115
        target: "deathfall"
    }

    OnceTrigger {
        body: map.model_116
        target: "deathfall"
    }

    MultiManager {
        targetname: "deathcam_9"
        position: Qt.vector3d(20.64, 7.76, -8)
        targets: [{ name: "d9", delay: 0 }, { name: "deathcam", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "rumble_1"
        position: Qt.vector3d(8.96, 1.76, -2.08)
        message: "ambience/disgusting.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "rumble_1"
        position: Qt.vector3d(8.96, 1.68, -1.76)
        amplitude: 5
        frequency: 125
        duration: 3
        radius: 3.2
        spawnflags: 1
    }

    MultiManager {
        targetname: "push_1"
        position: Qt.vector3d(8.64, -1.12, -2.08)
        targets: [{ name: "spit_1", delay: 4.2 }, { name: "pshot_1#1", delay: 6.2 }, { name: "rumble_1", delay: 2.2 }, { name: "pshot_1", delay: 4.5 }]
    }

    MultipleTrigger {
        body: map.model_117
        target: "push_1"
        wait: 6
    }

    AmbientGeneric {
        targetname: "spit_1"
        position: Qt.vector3d(5.52, -0.96, -2.16)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 56
    }

    PushTrigger {
        brush: map.model_118
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2.5
        mins: Qt.vector3d(-0.56, -0.64, -4.88)
        maxs: Qt.vector3d(0.08, 0.48, -4.24)
    }

    MultipleTrigger {
        body: map.model_119
        target: "push_1"
        wait: 6
    }

    AmbientGeneric {
        targetname: "spit_1"
        position: Qt.vector3d(-0.24, -0.96, -4.56)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 56
    }

    PushTrigger {
        brush: map.model_120
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2.5
        mins: Qt.vector3d(1.84, -0.32, 0.88)
        maxs: Qt.vector3d(2.48, 0.8, 1.52)
    }

    MultipleTrigger {
        body: map.model_121
        target: "push_1"
        wait: 6
    }

    AmbientGeneric {
        targetname: "spit_1"
        position: Qt.vector3d(2.16, -0.64, 1.2)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 56
    }

    PushTrigger {
        brush: map.model_122
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 60
        spawnflags: 2
        mins: Qt.vector3d(4.72, -2, -2.96)
        maxs: Qt.vector3d(6.32, -0.64, -1.36)
    }

    PushTrigger {
        brush: map.model_123
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 60
        spawnflags: 2
        mins: Qt.vector3d(-1.04, -2, -5.36)
        maxs: Qt.vector3d(0.56, -0.64, -3.76)
    }

    PushTrigger {
        brush: map.model_124
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 60
        spawnflags: 2
        mins: Qt.vector3d(1.36, -1.68, 0.4)
        maxs: Qt.vector3d(2.96, -0.32, 2)
    }

    PushTrigger {
        brush: map.model_125
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 60
        spawnflags: 2
        mins: Qt.vector3d(-9.04, -1.36, -8.4)
        maxs: Qt.vector3d(-7.44, 0, -6.8)
    }

    PushTrigger {
        brush: map.model_126
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 60
        spawnflags: 2
        mins: Qt.vector3d(-6.64, -1.36, 1.36)
        maxs: Qt.vector3d(-5.04, 0, 2.96)
    }

    PushTrigger {
        brush: map.model_127
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2.5
        mins: Qt.vector3d(5.2, -0.64, -2.48)
        maxs: Qt.vector3d(5.84, 0.48, -1.84)
    }

    PushTrigger {
        brush: map.model_128
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(6.16, -0.32, -2.88)
        maxs: Qt.vector3d(7.2, -0.08, -1.44)
    }

    PushTrigger {
        brush: map.model_129
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        mins: Qt.vector3d(4.8, -0.32, -1.52)
        maxs: Qt.vector3d(6.24, -0.08, -0.48)
    }

    PushTrigger {
        brush: map.model_130
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        mins: Qt.vector3d(4.8, -0.32, -3.84)
        maxs: Qt.vector3d(6.24, -0.08, -2.8)
    }

    PushTrigger {
        brush: map.model_131
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(3.84, -0.32, -2.88)
        maxs: Qt.vector3d(4.88, -0.08, -1.44)
    }

    MultipleTrigger {
        body: map.model_132
        target: "push_1"
        wait: 6
    }

    AmbientGeneric {
        targetname: "spit_1"
        position: Qt.vector3d(-8.24, -0.72, -7.6)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 56
    }

    PushTrigger {
        brush: map.model_133
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2.5
        mins: Qt.vector3d(-8.56, 0, -7.92)
        maxs: Qt.vector3d(-7.92, 1.12, -7.28)
    }

    PushTrigger {
        brush: map.model_134
        targetname: "pshot_1"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2.5
        mins: Qt.vector3d(-6.16, 0, 1.84)
        maxs: Qt.vector3d(-5.52, 1.12, 2.48)
    }

    MultipleTrigger {
        body: map.model_135
        target: "push_1"
        wait: 6
    }

    AmbientGeneric {
        targetname: "spit_1"
        position: Qt.vector3d(-5.84, -0.32, 2.16)
        message: "doors/aliendoor3.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 56
    }

    PushTrigger {
        brush: map.model_136
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(2.8, 0, 0.48)
        maxs: Qt.vector3d(3.84, 0.24, 1.92)
    }

    PushTrigger {
        brush: map.model_137
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        mins: Qt.vector3d(1.44, 0, 1.84)
        maxs: Qt.vector3d(2.88, 0.24, 2.88)
    }

    PushTrigger {
        brush: map.model_138
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(0.48, 0, 0.48)
        maxs: Qt.vector3d(1.52, 0.24, 1.92)
    }

    PushTrigger {
        brush: map.model_139
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        mins: Qt.vector3d(1.44, 0, -0.48)
        maxs: Qt.vector3d(2.88, 0.24, 0.56)
    }

    PushTrigger {
        brush: map.model_140
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(-5.2, 0.32, 1.44)
        maxs: Qt.vector3d(-4.16, 0.56, 2.88)
    }

    PushTrigger {
        brush: map.model_141
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        mins: Qt.vector3d(-6.56, 0.32, 2.8)
        maxs: Qt.vector3d(-5.12, 0.56, 3.84)
    }

    PushTrigger {
        brush: map.model_142
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(-7.52, 0.32, 1.44)
        maxs: Qt.vector3d(-6.48, 0.56, 2.88)
    }

    PushTrigger {
        brush: map.model_143
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        mins: Qt.vector3d(-6.56, 0.32, 0.48)
        maxs: Qt.vector3d(-5.12, 0.56, 1.52)
    }

    PushTrigger {
        brush: map.model_144
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(-7.6, 0.32, -8.32)
        maxs: Qt.vector3d(-6.56, 0.56, -6.88)
    }

    PushTrigger {
        brush: map.model_145
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        mins: Qt.vector3d(-8.96, 0.32, -6.96)
        maxs: Qt.vector3d(-7.52, 0.56, -5.92)
    }

    PushTrigger {
        brush: map.model_146
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(-9.92, 0.32, -8.32)
        maxs: Qt.vector3d(-8.88, 0.56, -6.88)
    }

    PushTrigger {
        brush: map.model_147
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        mins: Qt.vector3d(-8.96, 0.32, -9.28)
        maxs: Qt.vector3d(-7.52, 0.56, -8.24)
    }

    PushTrigger {
        brush: map.model_148
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(0.4, -0.32, -5.28)
        maxs: Qt.vector3d(1.44, -0.08, -3.84)
    }

    PushTrigger {
        brush: map.model_149
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        mins: Qt.vector3d(-0.96, -0.32, -3.92)
        maxs: Qt.vector3d(0.48, -0.08, -2.88)
    }

    PushTrigger {
        brush: map.model_150
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(-1.92, -0.32, -5.28)
        maxs: Qt.vector3d(-0.88, -0.08, -3.84)
    }

    PushTrigger {
        brush: map.model_151
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        mins: Qt.vector3d(-0.96, -0.32, -6.24)
        maxs: Qt.vector3d(0.48, -0.08, -5.2)
    }

    MonsterClip {
        body: map.model_152
    }

    MonsterClip {
        body: map.model_153
    }

    MonsterClip {
        body: map.model_154
    }

    MonsterClip {
        body: map.model_155
    }

    MonsterClip {
        body: map.model_156
    }

    LightSpot {
        targetname: "pl_6"
        position: Qt.vector3d(-6.48, -2.89, -6.4)
        style: 41
    }

    AmbientGeneric {
        targetname: "fade"
        position: Qt.vector3d(10.08, -0.64, -0.96)
        message: "nihilanth/nil_done.wav"
        soundLength: 4.6
        health: 10
        spawnflags: 49
    }

    HurtTrigger {
        body: map.model_157
        targetname: "pshot_1"
        dmg: 10
        delay: 2
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_158
        targetname: "pshot_1"
        dmg: 10
        delay: 2
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_159
        targetname: "pshot_1"
        dmg: 10
        delay: 2
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_160
        targetname: "pshot_1"
        dmg: 10
        delay: 2
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_161
        targetname: "pshot_1"
        dmg: 10
        delay: 2
        spawnflags: 2
    }

    PathTrack {
        targetname: "drop_1e"
        target: "drop_1f"
        position: Qt.vector3d(13.76, -8.48, 4.16)
        speed: 1
    }

    PathTrack {
        targetname: "drop_1f"
        target: "drop_1g"
        position: Qt.vector3d(17.6, -8.48, 2.88)
        speed: 13
    }

    PathTrack {
        targetname: "drop_1h"
        target: "drop_1i"
        position: Qt.vector3d(-13.76, -4.96, -16.8)
        speed: 4
    }

    PathTrack {
        targetname: "drop_1j"
        target: "drop_1a"
        position: Qt.vector3d(-16.08, 11.84, -10)
        speed: 7
    }

    PathTrack {
        targetname: "drop1_1b"
        target: "drop1_1c"
        position: Qt.vector3d(17.76, -7.84, 0.64)
        speed: 13
    }

    PathTrack {
        targetname: "drop1_1d"
        target: "drop1_1e"
        position: Qt.vector3d(-10.56, -7.84, -16.64)
        speed: 4
    }

    PathTrack {
        targetname: "drop1_1f"
        target: "drop1_1g"
        position: Qt.vector3d(-14.64, 7.04, -15.28)
        speed: 8
    }

    PathTrack {
        targetname: "drop1_1m"
        target: "drop1_1n"
        position: Qt.vector3d(4, 7.04, -1.28)
        speed: 4
    }

    PathTrack {
        targetname: "make_3"
        target: "drop1_1j"
        position: Qt.vector3d(4.08, 7.04, -11.76)
        speed: 6
    }

    PathTrack {
        targetname: "drop1_1k"
        target: "drop1_1l"
        position: Qt.vector3d(6.32, 7.04, -6.8)
        speed: 6
    }

    PathTrack {
        targetname: "drop1_1n"
        target: "drop1_1o"
        position: Qt.vector3d(-6.96, 7.04, 5.04)
        speed: 8
    }

    PathTrack {
        targetname: "drop1_1p"
        target: "drop1_1q"
        position: Qt.vector3d(-8.8, 7.04, 12.64)
        speed: 7
    }

    PathTrack {
        targetname: "drop1_1r"
        target: "drop1_1s"
        position: Qt.vector3d(-3.68, 7.04, 15.2)
        speed: 5
    }

    PathTrack {
        targetname: "drop1_1t"
        target: "drop1_1u"
        position: Qt.vector3d(15.36, -8.48, 3.2)
        speed: 5
    }

    PathTrack {
        targetname: "drop1_1v"
        target: "drop1_1w"
        position: Qt.vector3d(9.93, 30.4, -4.64)
        speed: 3
    }

    PathTrack {
        targetname: "drop1_1x"
        target: "drop1_1y"
        position: Qt.vector3d(-4.33, 30.4, 1.52)
        message: "spawn_6"
        speed: 5
    }

    PathTrack {
        targetname: "drop2_1d"
        target: "drop2_1e"
        position: Qt.vector3d(-10.56, 30.4, 14.72)
        speed: 20
    }

    PathTrack {
        targetname: "drop2_1f"
        target: "drop2_1g"
        position: Qt.vector3d(1.92, -7.68, 12.8)
        speed: 20
    }

    PathTrack {
        targetname: "xdrop2_1i"
        target: "drop2_1i"
        position: Qt.vector3d(8.65, 30.72, 15.04)
        speed: 4
    }

    PathTrack {
        targetname: "drop2_1j"
        target: "drop_1e"
        position: Qt.vector3d(3.91, -8.48, -7.6)
        speed: 15
    }

    PathTrack {
        targetname: "drop3_1j"
        target: "drop2_1j"
        position: Qt.vector3d(3.92, 30.08, -7.6)
        speed: 25
    }

    PathTrack {
        targetname: "aa"
        target: "bb"
        position: Qt.vector3d(4.8, -3.84, 10.72)
        speed: 10
    }

    PathTrack {
        targetname: "cc"
        target: "drop2_1h"
        position: Qt.vector3d(3.53, 13.12, 11.52)
        speed: 6
    }

    PathTrack {
        targetname: "make_2"
        target: "drop_1b"
        position: Qt.vector3d(1.12, 10.88, -2.24)
        message: "spawn_2"
        speed: 7
    }

    PathTrack {
        targetname: "drop1_1i"
        target: "make_3"
        position: Qt.vector3d(-0.8, 7.04, -12.88)
        message: "spawn_3"
        speed: 6
        spawnflags: 2
    }

    PathTrack {
        targetname: "make_1"
        target: "make_2"
        position: Qt.vector3d(-3.92, 10.88, -4.56)
        message: "spawn_1"
        speed: 7
    }

    PathTrack {
        targetname: "bb"
        target: "cc"
        position: Qt.vector3d(4.16, 4.8, 10.72)
        speed: 8
    }

    PathTrack {
        targetname: "drop2_1h"
        target: "xdrop2_1i"
        position: Qt.vector3d(8.65, 29.12, 15.04)
        speed: 4
    }

    PathTrack {
        targetname: "drop1_1y"
        target: "drop2_1a"
        position: Qt.vector3d(-9.04, 30.4, 5.36)
        message: "spawn_7"
        speed: 5
        spawnflags: 2
    }

    PathTrack {
        targetname: "drop2_1i"
        target: "drop3_1j"
        position: Qt.vector3d(3.92, 29.76, -7.36)
        speed: 2
    }

    PathTrack {
        targetname: "drop2_1g"
        target: "aa"
        position: Qt.vector3d(3.36, -6.72, 10.72)
        speed: 15
    }

    PathTrack {
        targetname: "drop2_1e"
        target: "drop2_1f"
        position: Qt.vector3d(-1.28, -6.72, 13.44)
        speed: 20
    }

    PathTrack {
        targetname: "drop2_1a"
        target: "drop2_1d"
        position: Qt.vector3d(-13.76, 30.4, 9.6)
        speed: 5
    }

    PathTrack {
        targetname: "drop1_1w"
        target: "drop1_1x"
        position: Qt.vector3d(0.96, 30.72, -0.96)
        speed: 5
    }

    PathTrack {
        targetname: "drop1_1u"
        target: "drop1_1v"
        position: Qt.vector3d(11.04, -8.48, -4)
        speed: 15
    }

    PathTrack {
        targetname: "drop1_1s"
        target: "drop1_1t"
        position: Qt.vector3d(-0.48, 7.04, 14.24)
        speed: 20
    }

    PathTrack {
        targetname: "drop1_1q"
        target: "drop1_1r"
        position: Qt.vector3d(-6.56, 7.04, 14.72)
        speed: 6
    }

    PathTrack {
        targetname: "drop1_1o"
        target: "drop1_1p"
        position: Qt.vector3d(-8.8, 7.04, 9.12)
        speed: 8
    }

    PathTrack {
        targetname: "drop1_1l"
        target: "drop1_1m"
        position: Qt.vector3d(5.76, 7.04, -4)
        message: "spawn_4"
        speed: 6
        spawnflags: 2
    }

    PathTrack {
        targetname: "drop1_1j"
        target: "drop1_1k"
        position: Qt.vector3d(5.84, 7.04, -9.68)
        speed: 6
    }

    PathTrack {
        targetname: "drop1_1h"
        target: "drop1_1i"
        position: Qt.vector3d(-3.68, 7.04, -12.24)
        speed: 6
    }

    PathTrack {
        targetname: "drop1_1g"
        target: "drop1_1h"
        position: Qt.vector3d(-9.28, 8.16, -12.08)
        speed: 8
    }

    PathTrack {
        targetname: "drop1_1e"
        target: "drop1_1f"
        position: Qt.vector3d(-14.8, 7.36, -15.28)
        speed: 7
    }

    PathTrack {
        targetname: "drop1_1c"
        target: "drop1_1d"
        position: Qt.vector3d(11.52, -7.84, -9.28)
        speed: 13
    }

    PathTrack {
        targetname: "drop1_1a"
        target: "drop1_1b"
        position: Qt.vector3d(18.4, -7.84, 1.92)
        speed: 1.5
    }

    PathTrack {
        targetname: "drop_1i"
        target: "drop_1a"
        position: Qt.vector3d(-16.24, 12.16, -10)
        speed: 7
    }

    PathTrack {
        targetname: "drop_1g"
        target: "drop_1h"
        position: Qt.vector3d(7.36, -8.48, -1.6)
        speed: 8
    }

    PathTrack {
        targetname: "drop_1c"
        target: "drop1_1a"
        position: Qt.vector3d(10.56, 11.52, 2.24)
        message: "dsprite_1"
        speed: 20
    }

    PathTrack {
        targetname: "drop_1b"
        target: "drop_1c"
        position: Qt.vector3d(10.56, 10.88, 2.24)
        speed: 4
    }

    PathTrack {
        targetname: "drop_1a"
        target: "make_1"
        position: Qt.vector3d(-15.36, 10.88, -9.6)
        speed: 7
    }

    PathCorner {
        targetname: "bp2a_1"
        target: "bp2a_2"
        position: Qt.vector3d(-12.4, 3.52, -10)
        spawnflags: 2
    }

    PathCorner {
        targetname: "bp2a_4"
        target: "bp2a_5"
        position: Qt.vector3d(-4.09, 3.52, -2.07)
        message: "bm_2a"
    }

    PathCorner {
        targetname: "bp3a_3"
        target: "bp3a_4"
        position: Qt.vector3d(-0.32, 3.84, -11.04)
        message: "bm_3a"
    }

    PathCorner {
        targetname: "bp1b_1"
        target: "bp1b_2"
        position: Qt.vector3d(-12.07, 0.32, -14.57)
        spawnflags: 2
    }

    PathCorner {
        targetname: "bp2b_4"
        target: "bp2b_5"
        position: Qt.vector3d(-4.09, 0.32, -2.07)
        message: "bsnd2_4"
    }

    PathCorner {
        targetname: "bp2b_5"
        target: "bp2b_6"
        position: Qt.vector3d(-0.4, 0.32, 1.44)
        message: "bsnd2_5"
    }

    PathCorner {
        targetname: "bp2b_2"
        target: "bp2b_3"
        position: Qt.vector3d(-10.73, 0.32, -8.41)
        message: "bsnd2_2"
    }

    PathCorner {
        targetname: "bp2b_3"
        target: "bp2b_4"
        position: Qt.vector3d(-6.81, 0.32, -4.65)
        message: "bsnd2_3"
    }

    PathCorner {
        targetname: "bp2b_6"
        target: "bp2b_1"
        position: Qt.vector3d(10.55, 0.32, 12.07)
    }

    PathCorner {
        targetname: "bp3a_5"
        target: "bp3a_6"
        position: Qt.vector3d(6.64, 3.84, -4.32)
        message: "bm_3a"
    }

    PathCorner {
        targetname: "bp1a_3"
        target: "bp1a_4"
        position: Qt.vector3d(-6.31, 4.96, -8.73)
    }

    PathCorner {
        targetname: "bp1a_4"
        target: "bp1a_5"
        position: Qt.vector3d(-2.72, 4.96, -5.12)
    }

    PathCorner {
        targetname: "bp1a_5"
        target: "bp1a_6"
        position: Qt.vector3d(0.4, 4.96, -2)
        message: "bm_1a"
    }

    PathCorner {
        targetname: "bp1a_6"
        target: "bp1a_7"
        position: Qt.vector3d(3.85, 4.96, 1.51)
    }

    PathCorner {
        targetname: "bp1a_7"
        target: "bp1a_1"
        position: Qt.vector3d(10.16, 4.96, 7.68)
        message: "sprite_2"
    }

    PathCorner {
        targetname: "bp3b_6"
        target: "bp3b_1"
        position: Qt.vector3d(11.28, 0.72, 0.08)
    }

    PathCorner {
        targetname: "bp3b_3"
        target: "bp3b_4"
        position: Qt.vector3d(-0.32, 0.72, -11.04)
        message: "bsnd3_2"
    }

    PathCorner {
        targetname: "bp3b_2"
        target: "bp3b_3"
        position: Qt.vector3d(-2.95, 0.72, -13.51)
        message: "bsnd3_1"
    }

    PathCorner {
        targetname: "bp3b_1"
        target: "bp3b_2"
        position: Qt.vector3d(-7.68, 0.72, -18.08)
        spawnflags: 2
    }

    PathCorner {
        targetname: "bp3b_4"
        target: "bp3b_5"
        position: Qt.vector3d(2.24, 0.72, -8.56)
        message: "bsnd3_3"
    }

    PathCorner {
        targetname: "bp3b_5"
        target: "bp3b_6"
        position: Qt.vector3d(6.64, 0.72, -4.32)
        message: "bsnd3_4"
    }

    PathCorner {
        targetname: "bp1b_7"
        target: "bp1b_1"
        position: Qt.vector3d(10.16, 0.32, 7.68)
    }

    PathCorner {
        targetname: "bp1b_6"
        target: "bp1b_7"
        position: Qt.vector3d(3.85, 0.32, 1.51)
        message: "bsnd1_5"
    }

    PathCorner {
        targetname: "bp1b_5"
        target: "bp1b_6"
        position: Qt.vector3d(0.4, 0.32, -2)
        message: "bsnd1_4"
    }

    PathCorner {
        targetname: "bp1b_4"
        target: "bp1b_5"
        position: Qt.vector3d(-2.72, 0.32, -5.12)
        message: "bsnd1_3"
    }

    PathCorner {
        targetname: "bp1b_3"
        target: "bp1b_4"
        position: Qt.vector3d(-6.31, 0.32, -8.73)
    }

    PathCorner {
        targetname: "bp3a_6"
        target: "bp3a_1"
        position: Qt.vector3d(11.28, 3.84, 0.08)
        message: "sprite_3"
    }

    PathCorner {
        targetname: "bp3a_4"
        target: "bp3a_5"
        position: Qt.vector3d(2.24, 3.84, -8.56)
        message: "bm_3a"
    }

    PathCorner {
        targetname: "bp2a_6"
        target: "bp2a_1"
        position: Qt.vector3d(10.55, 3.52, 12.07)
        message: "sprite_1"
    }

    PathCorner {
        targetname: "bp2a_3"
        target: "bp2a_4"
        position: Qt.vector3d(-6.81, 3.52, -4.65)
        message: "bm_2a"
    }

    PathCorner {
        targetname: "bp2a_2"
        target: "bp2a_3"
        position: Qt.vector3d(-10.73, 3.52, -8.41)
        message: "bm_2a"
    }

    PathCorner {
        targetname: "bp1b_2"
        target: "bp1b_3"
        position: Qt.vector3d(-9.19, 0.32, -11.67)
        message: "bsnd1_1"
    }

    PathCorner {
        targetname: "bp2b_1"
        target: "bp2b_2"
        position: Qt.vector3d(-12.4, 0.32, -10)
        spawnflags: 2
    }

    PathCorner {
        targetname: "bp3a_2"
        target: "bp3a_3"
        position: Qt.vector3d(-2.95, 3.84, -13.51)
        message: "bm_3a"
    }

    PathCorner {
        targetname: "bp3a_1"
        target: "bp3a_2"
        position: Qt.vector3d(-7.68, 3.84, -18.08)
        spawnflags: 2
    }

    PathCorner {
        targetname: "bp2a_5"
        target: "bp2a_6"
        position: Qt.vector3d(-0.4, 3.52, 1.44)
        message: "bm_2a"
    }

    PathCorner {
        targetname: "bp1a_2"
        target: "bp1a_3"
        position: Qt.vector3d(-9.19, 4.96, -11.67)
        message: "bm_1a"
    }

    PathCorner {
        targetname: "bp1a_1"
        target: "bp1a_2"
        position: Qt.vector3d(-12.07, 4.96, -14.57)
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "spawn_4"
        position: Qt.vector3d(-0.96, 3.84, 7.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 900
        spawnflags: 12
    }

    MonsterMaker {
        targetname: "spawn_1"
        position: Qt.vector3d(-4.24, 10.08, -4.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 3
        maxLiveChildren: 1
        delay: 60
        spawnflags: 12
    }

    MonsterMaker {
        targetname: "spawn_2"
        position: Qt.vector3d(0.8, 10.08, -2.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 10
        spawnflags: 12
    }

    AlienController {
        position: Qt.vector3d(-13.12, 8.96, -9.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 516
    }

    AmbientGeneric {
        targetname: "bsnd1_3"
        position: Qt.vector3d(-2.56, 3.2, -4.96)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    LightSpot {
        targetname: "pl_5"
        position: Qt.vector3d(-6.08, -2.08, -0.64)
        style: 39
    }

    OnceTrigger {
        body: map.model_162
        target: "buster"
    }

    AmbientGeneric {
        targetname: "1_2"
        position: Qt.vector3d(5.52, -0.08, -2.16)
        message: "doors/aliendoor5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "1_1"
        position: Qt.vector3d(2.16, 0.4, 1.2)
        message: "doors/aliendoor5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "1_3"
        position: Qt.vector3d(-0.24, -0.08, -4.56)
        message: "doors/aliendoor5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "1_4"
        position: Qt.vector3d(-5.84, 0.72, 2.16)
        message: "doors/aliendoor5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "1_5"
        position: Qt.vector3d(-8.24, 0.8, -7.6)
        message: "doors/aliendoor5.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 50
    }

    WallToggle {
        body: map.model_163
        targetname: "blocker"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(12, 4.16, 8.96)
        maxs: Qt.vector3d(13.28, 5.44, 10.4)
    }

    Trigger {
        body: map.model_164
    }

    WeaponBox {
        position: Qt.vector3d(-11.2, 3.92, -5.52)
        contents: ({ mp5Grenades: 5, ammo9mm: 5 })
    }

    OnceTrigger {
        body: map.model_165
        target: "cont_1"
        delay: 4
    }

    MonsterMaker {
        targetname: "cont_1"
        position: Qt.vector3d(3.04, 18.72, -7.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 120
        spawnflags: 8
    }

    AlienController {
        position: Qt.vector3d(-9.2, 21.04, -5.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 4
    }

    InfoDecal {
        position: Qt.vector3d(-11.38, 3.91, -5.85)
        source: "decals/_bigblood1.png"
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.72, -4.32, 7.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.72, 5.12, 7.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(-1.6, 9.76, -0.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(1.04, 5.44, -7.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(-5.6, 2.48, -0.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(-10.24, 3.04, -13.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(-8.24, 3.04, -16.16)
    }

    InfoNodeAir {
        position: Qt.vector3d(-4.8, 3.04, -16)
    }

    InfoNodeAir {
        position: Qt.vector3d(5.2, 3.04, -12.8)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.4, 3.04, -7.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.56, 3.04, -8.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(5.36, 4.56, -8.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(3.84, 3.28, -0.32)
    }

    InfoNodeAir {
        position: Qt.vector3d(5.76, 4.56, 3.44)
    }

    InfoNodeAir {
        position: Qt.vector3d(-0.4, 3.76, 1.6)
    }

    InfoNodeAir {
        position: Qt.vector3d(9.84, 6.32, -2.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(7.92, 3.76, -1.12)
    }

    InfoNodeAir {
        position: Qt.vector3d(-12.56, 5.68, -0.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(-12.24, 6.32, 6.64)
    }

    InfoNodeAir {
        position: Qt.vector3d(-5.36, 7.6, 9.28)
    }

    InfoNodeAir {
        position: Qt.vector3d(3.12, 6.96, 10.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(-14.56, 5.68, -8.24)
    }

    InfoNodeAir {
        position: Qt.vector3d(-9.6, 5.04, -12.4)
    }

    InfoNodeAir {
        position: Qt.vector3d(2.24, 6.32, -15.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(10.56, 7.6, -11.04)
    }

    InfoNodeAir {
        position: Qt.vector3d(10, 7.6, 4.88)
    }

    InfoNodeAir {
        position: Qt.vector3d(-1.92, 21.76, -0.08)
    }

    MonsterMaker {
        targetname: "spawn_4"
        position: Qt.vector3d(6.08, 6.24, -4.4)
        eulerRotation: Qt.vector3d(0, 135, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 900
        spawnflags: 12
    }

    MonsterMaker {
        targetname: "spawn_7"
        position: Qt.vector3d(-8.72, 29.68, 5.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 900
        spawnflags: 12
    }

    AlienSlave {
        position: Qt.vector3d(-3.2, 3.2, -12.8)
        eulerRotation: Qt.vector3d(0, -114, 0)
        spawnflags: 516
    }

    WeaponBox {
        position: Qt.vector3d(-9.52, -2.48, 1.2)
        contents: ({ egonAmmo: 30, ammo357: 24, mp5Grenades: 5, ammo9mm: 5 })
    }

    MonsterMaker {
        targetname: "cont_1"
        position: Qt.vector3d(6.72, 16.64, 8.64)
        eulerRotation: Qt.vector3d(0, 45, 0)
        monstertype: "monster_alien_controller"
        monsterComponent: AlienController {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 60
        spawnflags: 8
    }

    InfoNodeAir {
        position: Qt.vector3d(5.12, 18.56, -0.08)
    }

    InfoNodeAir {
        position: Qt.vector3d(-1.92, 18.56, -8.96)
    }

    InfoNodeAir {
        position: Qt.vector3d(-3.52, 18.56, 5.76)
    }

    InfoNodeAir {
        position: Qt.vector3d(-11.52, 18.56, -2.56)
    }

    InfoNodeAir {
        position: Qt.vector3d(4.48, 18.56, 2.56)
    }

    InfoDecal {
        position: Qt.vector3d(-9.23, -2.48, 1.1)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.75, -2.48, 0.48)
        source: "decals/_blood1.png"
    }
}
