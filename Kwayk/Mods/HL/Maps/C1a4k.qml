import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Blast Pit"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a4k/maps/lightmap.png")
    }

    Assets.C1a4k_map {
        id: map
    }

    Assets.C1a4k_map_hull0 {
        id: hull
    }

    Assets.C1a4k_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4k/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#7ba56b"
        fogDensity: 0.2875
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

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_12
        mins: Qt.vector3d(23.01, -34.07, 21.38)
        maxs: Qt.vector3d(23.04, -31.03, 21.7)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bullsquid {
        position: Qt.vector3d(19.36, -33.85, 25.04)
        eulerRotation: Qt.vector3d(0, -24, 0)
    }

    Train {
        body: map.model_14
        targetname: "lift"
        target: "lift_1"
        globalname: "c1a4h_lift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 50
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(2.59, -28.96, 4.98)
        maxs: Qt.vector3d(5.49, -28.24, 7.42)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bullsquid {
        position: Qt.vector3d(2.48, -33.92, 34.72)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Bullsquid {
        position: Qt.vector3d(0.8, -33.92, 15.04)
        eulerRotation: Qt.vector3d(0, -149, 0)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Glow {
        position: Qt.vector3d(3.35, -30.3, 16.5)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-0.65, -25.58, 18.26)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(2.41, -25.58, 26.64)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(0.19, -25.58, 33.93)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathCorner {
        targetname: "lift_1"
        target: "lift_2"
        position: Qt.vector3d(9.24, -33.02, 26.64)
        spawnflags: 1
    }

    Player {
        id: player
        position: Qt.vector3d(8.48, -29.36, 27.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathCorner {
        targetname: "lift_2"
        target: "lift_1"
        position: Qt.vector3d(9.24, -15.19, 26.64)
        spawnflags: 1
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_23
        nextMap: "c1a4b"
        landmark: "c1a4k_to_c1a4b"
    }

    InfoLandmark {
        targetname: "c1a4k_to_c1a4b"
        position: Qt.vector3d(9.11, -16.44, 26.64)
    }

    InfoDecal {
        position: Qt.vector3d(10.66, -34.72, 28.44)
        source: "decals/_gaussshot1.png"
    }

    Shooter {
        targetname: "slimeshoot1"
        position: Qt.vector3d(10.66, -34.71, 28.43)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 2
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    AutoTrigger {
        target: "slimeshoot1_mm"
        position: Qt.vector3d(10.63, -34.44, 28.1)
    }

    MultiManager {
        targetname: "slimeshoot1_mm"
        position: Qt.vector3d(10.89, -34.46, 28.08)
        targets: [{ name: "slimeshoot1_mm2", delay: 2 }, { name: "slimeshoot1", delay: 0 }]
    }

    MultiManager {
        targetname: "slimeshoot1_mm2"
        position: Qt.vector3d(11.07, -34.46, 28.08)
        targets: [{ name: "slimeshoot1_mm", delay: 1 }, { name: "slimeshoot1", delay: 0 }]
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_26
        target: "lift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(10.37, -32.62, 26.89)
        maxs: Qt.vector3d(10.5, -32.5, 26.99)
    }

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_28
        nextMap: "c1a4"
        landmark: "c1a4toc1a4k"
    }

    AmbientGeneric {
        position: Qt.vector3d(6.75, -33.56, 24.49)
        message: "ambience/pumper.wav"
        looped: true
        health: 6
        spawnflags: 2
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

    Illusionary {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Bullsquid {
        position: Qt.vector3d(16.12, -33.85, 29.56)
        eulerRotation: Qt.vector3d(0, -24, 0)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Healthkit {
        position: Qt.vector3d(16.99, -32.27, 25.28)
    }

    Healthkit {
        position: Qt.vector3d(16.99, -32.27, 24.94)
    }

    Battery {
        position: Qt.vector3d(16.95, -32.27, 24.58)
    }

    Battery {
        position: Qt.vector3d(16.9, -32.27, 24.29)
        eulerRotation: Qt.vector3d(0, 56, 0)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_36
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(9.13, -34.65, 14.97)
        maxs: Qt.vector3d(14.02, -34.27, 21.12)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_37
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(9.13, -34.65, 21.12)
        maxs: Qt.vector3d(14.02, -34.27, 27.27)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_38
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(9.13, -34.65, 27.27)
        maxs: Qt.vector3d(14.02, -34.27, 33.43)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_39
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(9.13, -34.65, 33.43)
        maxs: Qt.vector3d(14.02, -34.27, 39.57)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_40
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(4.24, -34.65, 33.43)
        maxs: Qt.vector3d(9.13, -34.27, 39.57)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_41
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(4.24, -34.65, 27.27)
        maxs: Qt.vector3d(9.13, -34.27, 33.43)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_42
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(4.24, -34.65, 21.12)
        maxs: Qt.vector3d(9.13, -34.27, 27.27)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_43
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(4.24, -34.65, 14.97)
        maxs: Qt.vector3d(9.13, -34.27, 21.12)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_44
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(-0.65, -34.65, 14.97)
        maxs: Qt.vector3d(4.24, -34.27, 21.12)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_45
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(-0.65, -34.65, 21.12)
        maxs: Qt.vector3d(4.24, -34.27, 27.27)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_46
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(-0.65, -34.65, 27.27)
        maxs: Qt.vector3d(4.24, -34.27, 33.43)
        spawnflags: 32
    }

    HurtTrigger {
        body: map.model_47
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(-0.65, -34.65, 33.43)
        maxs: Qt.vector3d(4.24, -34.27, 39.57)
        spawnflags: 32
    }

    Breakable {
        body: map.model_48
        target: "slime_barrel_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(1.6, -34.72, 15.5)
        maxs: Qt.vector3d(2.24, -34.12, 16.14)
    }

    Shooter {
        targetname: "slime_barrel_1"
        position: Qt.vector3d(1.92, -34.14, 15.82)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 3
        variance: 0.9
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.6
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    Shooter {
        targetname: "slime_barrel_1"
        position: Qt.vector3d(1.92, -34.46, 15.82)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 2
        variance: 0.7
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.6
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    Shooter {
        targetname: "slime_barrel_1"
        position: Qt.vector3d(1.92, -34.61, 15.82)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 1
        variance: 0.5
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.6
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    Sprite {
        targetname: "slime_barrel_1"
        position: Qt.vector3d(1.92, -33.84, 15.82)
        source: "sprites/cexplo.png"
        frameCount: 25
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 150
        rendercolor: "#1ffa3a"
        spawnflags: 2
    }

    Breakable {
        body: map.model_49
        target: "slime_barrel_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(13.88, -33.12, 31.16)
        maxs: Qt.vector3d(14.52, -32.52, 31.8)
    }

    Shooter {
        targetname: "slime_barrel_2"
        position: Qt.vector3d(14.2, -32.54, 31.48)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 3
        variance: 0.9
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.6
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    Shooter {
        targetname: "slime_barrel_2"
        position: Qt.vector3d(14.2, -32.86, 31.48)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 2
        variance: 0.7
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.6
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    Shooter {
        targetname: "slime_barrel_2"
        position: Qt.vector3d(14.2, -33.01, 31.48)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 5
        speed: 1
        variance: 0.5
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.6
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    Sprite {
        targetname: "slime_barrel_2"
        position: Qt.vector3d(14.2, -32.24, 31.48)
        source: "sprites/cexplo.png"
        frameCount: 25
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 150
        rendercolor: "#1ffa3a"
        spawnflags: 2
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Healthkit {
        position: Qt.vector3d(12.05, -32.81, 38.35)
    }

    Healthkit {
        position: Qt.vector3d(12.39, -32.81, 38.35)
    }

    Battery {
        position: Qt.vector3d(12.75, -32.81, 38.31)
    }

    Battery {
        position: Qt.vector3d(13.04, -32.81, 38.26)
        eulerRotation: Qt.vector3d(0, 56, 0)
    }

    Trigger {
        body: map.model_51
    }

    AmbientGeneric {
        position: Qt.vector3d(8.8, -29.28, 22.72)
        message: "ambience/wind1.wav"
        looped: true
        health: 5
        spawnflags: 8
    }

    HurtTrigger {
        body: map.model_52
        dmg: 4
        damagetype: 262144
        mins: Qt.vector3d(14.96, -33.94, 26.08)
        maxs: Qt.vector3d(18.24, -33.72, 30.72)
        spawnflags: 32
    }

    EnvSound {
        position: Qt.vector3d(14.16, -32.42, 20.6)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(15.88, -32.42, 20.59)
        radius: 1.28
    }

    AmbientGeneric {
        position: Qt.vector3d(21.24, -30.72, 23.14)
        message: "ambience/drips.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(17.45, -33.52, 29.18)
        message: "ambience/boomer.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(9.08, -17.58, 26.65)
        radius: 1.28
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoLandmark {
        targetname: "c1a4toc1a4k"
        position: Qt.vector3d(23.71, -32.12, 20.56)
    }
}
