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
        value: Qt.resolvedUrl("../Assets/maps/c2a5x/maps/lightmap.png")
    }

    Assets.C2a5x_map {
        id: map
    }

    Assets.C2a5x_map_hull0 {
        id: hull
    }

    Assets.C2a5x_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5x/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(6.72, 9.42, 11.84)
        eulerRotation: Qt.vector3d(0, 31, 0)
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c2a5w"
        landmark: "wtoxa"
    }

    EnvSound {
        position: Qt.vector3d(0.32, 14.4, 9.28)
        radius: 7
        roomtype: 21
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoLandmark {
        targetname: "wtoxa"
        target: "A"
        position: Qt.vector3d(9.6, 10.08, 8.96)
    }

    AmbientGeneric {
        position: Qt.vector3d(7.04, 10.24, 14.72)
        message: "ambience/crickets.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    Speaker {
        position: Qt.vector3d(-0.64, 10.24, 13.92)
        health: 6
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Speaker {
        position: Qt.vector3d(0.64, 10.4, 7.04)
        health: 6
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Speaker {
        position: Qt.vector3d(5.92, 10.24, 8.96)
        health: 6
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(1.32, 8.98, 9.77)
        maxs: Qt.vector3d(1.73, 9.56, 10.14)
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(1.51, 8.98, 7.68)
        maxs: Qt.vector3d(1.92, 9.56, 8.05)
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(1.35, 8.97, 6.77)
        maxs: Qt.vector3d(1.69, 9.55, 7.26)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(2, 8.98, 5.97)
        maxs: Qt.vector3d(2.55, 9.56, 6.37)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(0.88, 8.98, 10.24)
        maxs: Qt.vector3d(1.12, 10.22, 10.5)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(7.07, 8.98, 6.03)
        maxs: Qt.vector3d(7.24, 10.16, 6.22)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(5.47, 8.98, 11.26)
        maxs: Qt.vector3d(5.67, 10.16, 11.46)
    }

    Apache {
        target: "ap1"
        globalname: "apache1"
        position: Qt.vector3d(23.04, 12.8, 28.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
    }

    PathCorner {
        targetname: "ap1"
        target: "ap2"
        position: Qt.vector3d(20.48, 17.92, 23.04)
        eulerRotation: Qt.vector3d(0, 62, 0)
    }

    PathCorner {
        targetname: "ap2"
        target: "ap3"
        position: Qt.vector3d(-13.44, 17.92, 0.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    PathCorner {
        targetname: "ap3"
        target: "ap4"
        position: Qt.vector3d(21.76, 17.92, -3.2)
        eulerRotation: Qt.vector3d(0, 108, 0)
    }

    PathCorner {
        targetname: "ap4"
        target: "ap5"
        position: Qt.vector3d(-12.16, 17.92, 18.56)
        eulerRotation: Qt.vector3d(0, -35, 0)
    }

    PathCorner {
        targetname: "ap5"
        target: "ap6"
        position: Qt.vector3d(-9.6, 17.92, -10.88)
        eulerRotation: Qt.vector3d(0, -146, 0)
    }

    PathCorner {
        targetname: "ap6"
        target: "ap7"
        position: Qt.vector3d(1.28, 17.92, 26.24)
        eulerRotation: Qt.vector3d(0, -6, 0)
    }

    PathCorner {
        targetname: "ap7"
        target: "ap1"
        position: Qt.vector3d(11.52, 17.92, -15.36)
        eulerRotation: Qt.vector3d(0, -154, 0)
    }

    InfoLandmark {
        targetname: "c2a5a"
        position: Qt.vector3d(10.72, 5.2, -24.48)
    }

    ChangeLevelTrigger {
        body: map.model_10
        nextMap: "c2a5w"
        landmark: "wtoxb"
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-3.44, 8.98, -6.94)
        maxs: Qt.vector3d(-3.08, 11.02, -6.77)
    }

    InfoLandmark {
        targetname: "wtoxb"
        position: Qt.vector3d(9.76, 10.08, -6.4)
    }

    ChangeLevelTrigger {
        body: map.model_12
        nextMap: "c2a5a"
        landmark: "c2a5a"
    }

    EnvSound {
        position: Qt.vector3d(3.02, 5.43, -14.48)
        radius: 1.28
        roomtype: 5
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.96, 11.52, -13.28)
        message: "ambience/crickets.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    Speaker {
        position: Qt.vector3d(-1.84, 10.24, -4.56)
        health: 6
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Speaker {
        position: Qt.vector3d(-0.56, 10.4, -11.44)
        health: 6
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    Speaker {
        position: Qt.vector3d(4.72, 10.24, -9.52)
        health: 6
        phrases: [
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.3 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.75 },
            { record: "ambience/bee2.wav", length: 1.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.3 },
            { record: "ambience/hawk1.wav", length: 0.2, volume: 0.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2, volume: 0.5 },
            { record: "ambience/bee1.wav", length: 1.2 },
            { record: "ambience/quail1.wav", length: 0.3, volume: 0.2 },
            { record: "ambience/des_wind1.wav", length: 3.9, volume: 0.5 },
            { record: "ambience/des_wind2.wav", length: 2.9, volume: 0.5 },
            { record: "ambience/des_wind3.wav", length: 4.4, volume: 0.5 },
            { record: "ambience/wren1.wav", length: 1.2, volume: 0.8 }
        ]
    }

    EnvSound {
        position: Qt.vector3d(2.56, 13.24, -8.32)
        radius: 7
        roomtype: 22
    }

    Mp5clipItem {
        position: Qt.vector3d(-5, 9.45, -9.35)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-4.6, 9.14, -9.38)
    }

    Mp5clipItem {
        position: Qt.vector3d(-4.16, 9.13, -9.44)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.8, 4.92, -21.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.74, 4.92, -21.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.9, 4.92, -22.34)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(5.8, 4.92, -24.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(5.42, 4.92, -24.46)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(6.71, 8.99, -10.56)
        maxs: Qt.vector3d(7.17, 10.21, -10.09)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_19
        target: "mine1_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.96, 8.96, -13.44)
        maxs: Qt.vector3d(3.44, 8.98, -12.96)
    }

    MultiManager {
        targetname: "mine1_mm"
        position: Qt.vector3d(2.96, 9.12, -13.2)
        targets: [{ name: "mine1_hurt#1", delay: 1 }, { name: "mine1_hurt", delay: 0 }, { name: "mine1_expl_wav", delay: 1.3 }, { name: "mine1_expl", delay: 0 }]
    }

    InfoDecal {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.19, 8.96, -13.19)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.04, 9.2, -13.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.04, 9.2, -13.36)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.36, 9.2, -13.36)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.36, 9.2, -13.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.2, 9.2, -13.2)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.2, 9.6, -13.2)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine1_expl_wav"
        position: Qt.vector3d(2.8, 9.52, -13.2)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.2, 9.52, -13.2)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_20
        targetname: "mine1_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine1_expl"
        position: Qt.vector3d(3.2, 9.36, -13.2)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_21
        target: "mine2_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.52, 8.96, -13.12)
        maxs: Qt.vector3d(2, 8.98, -12.64)
    }

    MultiManager {
        targetname: "mine2_mm"
        position: Qt.vector3d(1.52, 9.12, -12.88)
        targets: [{ name: "mine2_hurt#1", delay: 1 }, { name: "mine2_hurt", delay: 0 }, { name: "mine2_expl", delay: 0 }, { name: "mine2_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.75, 8.96, -12.87)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.6, 9.2, -12.72)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.6, 9.2, -13.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.92, 9.2, -13.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.92, 9.2, -12.72)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.76, 9.2, -12.88)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.76, 9.6, -12.88)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine2_expl_wav"
        position: Qt.vector3d(1.36, 9.52, -12.88)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.76, 9.52, -12.88)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_22
        targetname: "mine2_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine2_expl"
        position: Qt.vector3d(1.76, 9.36, -12.88)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_23
        target: "mine3_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.8, 8.96, -10.64)
        maxs: Qt.vector3d(1.28, 8.98, -10.16)
    }

    MultiManager {
        targetname: "mine3_mm"
        position: Qt.vector3d(0.8, 9.12, -10.4)
        targets: [{ name: "mine3_hurt#1", delay: 1 }, { name: "mine3_hurt", delay: 0 }, { name: "mine3_expl", delay: 0 }, { name: "mine3_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine3_expl"
        position: Qt.vector3d(1.03, 8.96, -10.39)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(0.88, 9.2, -10.24)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(0.88, 9.2, -10.56)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(1.2, 9.2, -10.56)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(1.2, 9.2, -10.24)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine3_expl"
        position: Qt.vector3d(1.04, 9.2, -10.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine3_expl"
        position: Qt.vector3d(1.04, 9.6, -10.4)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine3_expl_wav"
        position: Qt.vector3d(0.64, 9.52, -10.4)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine3_expl"
        position: Qt.vector3d(1.04, 9.52, -10.4)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_24
        targetname: "mine3_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine3_expl"
        position: Qt.vector3d(1.04, 9.36, -10.4)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_25
        target: "mine4_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.56, 8.96, -10.08)
        maxs: Qt.vector3d(3.04, 8.98, -9.6)
    }

    MultiManager {
        targetname: "mine4_mm"
        position: Qt.vector3d(2.56, 9.12, -9.84)
        targets: [{ name: "mine4_hurt#1", delay: 1 }, { name: "mine4_hurt", delay: 0 }, { name: "mine4_expl", delay: 0 }, { name: "mine4_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.79, 8.96, -9.83)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.64, 9.2, -9.68)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.64, 9.2, -10)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.96, 9.2, -10)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.96, 9.2, -9.68)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.8, 9.2, -9.84)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.8, 9.6, -9.84)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine4_expl_wav"
        position: Qt.vector3d(2.4, 9.52, -9.84)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.8, 9.52, -9.84)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_26
        targetname: "mine4_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine4_expl"
        position: Qt.vector3d(2.8, 9.36, -9.84)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_27
        target: "mine5_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4.24, 8.96, -11.12)
        maxs: Qt.vector3d(4.72, 8.98, -10.64)
    }

    MultiManager {
        targetname: "mine5_mm"
        position: Qt.vector3d(4.24, 9.12, -10.88)
        targets: [{ name: "mine5_hurt#1", delay: 1 }, { name: "mine5_hurt", delay: 0 }, { name: "mine5_expl", delay: 0 }, { name: "mine5_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.47, 8.96, -10.87)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.32, 9.2, -10.72)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.32, 9.2, -11.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.64, 9.2, -11.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.64, 9.2, -10.72)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.48, 9.2, -10.88)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.48, 9.6, -10.88)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine5_expl_wav"
        position: Qt.vector3d(4.08, 9.52, -10.88)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.48, 9.52, -10.88)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_28
        targetname: "mine5_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine5_expl"
        position: Qt.vector3d(4.48, 9.36, -10.88)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_29
        target: "mine6_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(5.44, 8.96, -10)
        maxs: Qt.vector3d(5.92, 8.98, -9.52)
    }

    MultiManager {
        targetname: "mine6_mm"
        position: Qt.vector3d(5.44, 9.12, -9.76)
        targets: [{ name: "mine6_hurt#1", delay: 1 }, { name: "mine6_hurt", delay: 0 }, { name: "mine6_expl", delay: 0 }, { name: "mine6_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.67, 8.96, -9.75)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.52, 9.2, -9.6)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.52, 9.2, -9.92)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.84, 9.2, -9.92)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.84, 9.2, -9.6)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.68, 9.2, -9.76)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.68, 9.6, -9.76)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine6_expl_wav"
        position: Qt.vector3d(5.28, 9.52, -9.76)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.68, 9.52, -9.76)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_30
        targetname: "mine6_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine6_expl"
        position: Qt.vector3d(5.68, 9.36, -9.76)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_31
        target: "mine7_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(5.12, 8.96, -6.96)
        maxs: Qt.vector3d(5.6, 8.98, -6.48)
    }

    MultiManager {
        targetname: "mine7_mm"
        position: Qt.vector3d(5.12, 9.12, -6.72)
        targets: [{ name: "mine7_hurt#1", delay: 1 }, { name: "mine7_hurt", delay: 0 }, { name: "mine7_expl", delay: 0 }, { name: "mine7_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.35, 8.96, -6.71)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.2, 9.2, -6.56)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.2, 9.2, -6.88)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.52, 9.2, -6.88)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.52, 9.2, -6.56)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.36, 9.2, -6.72)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.36, 9.6, -6.72)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine7_expl_wav"
        position: Qt.vector3d(4.96, 9.52, -6.72)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.36, 9.52, -6.72)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_32
        targetname: "mine7_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine7_expl"
        position: Qt.vector3d(5.36, 9.36, -6.72)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_33
        target: "mine8_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.4, 8.96, -7.6)
        maxs: Qt.vector3d(2.88, 8.98, -7.12)
    }

    MultiManager {
        targetname: "mine8_mm"
        position: Qt.vector3d(2.4, 9.12, -7.36)
        targets: [{ name: "mine8_hurt#1", delay: 1 }, { name: "mine8_hurt", delay: 0 }, { name: "mine8_expl", delay: 0 }, { name: "mine8_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.63, 8.96, -7.35)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.48, 9.2, -7.2)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.48, 9.2, -7.52)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.8, 9.2, -7.52)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.8, 9.2, -7.2)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.64, 9.2, -7.36)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.64, 9.6, -7.36)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine8_expl_wav"
        position: Qt.vector3d(2.24, 9.52, -7.36)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.64, 9.52, -7.36)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_34
        targetname: "mine8_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine8_expl"
        position: Qt.vector3d(2.64, 9.36, -7.36)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_35
        target: "mine9_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.32, 8.96, -8.56)
        maxs: Qt.vector3d(0.8, 8.98, -8.08)
    }

    MultiManager {
        targetname: "mine9_mm"
        position: Qt.vector3d(0.32, 9.12, -8.32)
        targets: [{ name: "mine9_hurt#1", delay: 1 }, { name: "mine9_hurt", delay: 0 }, { name: "mine9_expl", delay: 0 }, { name: "mine9_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.55, 8.96, -8.31)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.4, 9.2, -8.16)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.4, 9.2, -8.48)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.72, 9.2, -8.48)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.72, 9.2, -8.16)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.56, 9.2, -8.32)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.56, 9.6, -8.32)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine9_expl_wav"
        position: Qt.vector3d(0.16, 9.52, -8.32)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.56, 9.52, -8.32)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_36
        targetname: "mine9_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine9_expl"
        position: Qt.vector3d(0.56, 9.36, -8.32)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Breakable {
        body: map.model_37
        target: "mine0_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(1.2, 8.96, -5.84)
        maxs: Qt.vector3d(1.68, 8.98, -5.36)
    }

    MultiManager {
        targetname: "mine0_mm"
        position: Qt.vector3d(1.2, 9.12, -5.6)
        targets: [{ name: "mine0_hurt#1", delay: 1 }, { name: "mine0_hurt", delay: 0 }, { name: "mine0_expl", delay: 0 }, { name: "mine0_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.43, 8.96, -5.59)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.28, 9.2, -5.44)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.28, 9.2, -5.76)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.6, 9.2, -5.76)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.6, 9.2, -5.44)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.44, 9.2, -5.6)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.44, 9.6, -5.6)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine0_expl_wav"
        position: Qt.vector3d(1.04, 9.52, -5.6)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.44, 9.52, -5.6)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_38
        targetname: "mine0_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine0_expl"
        position: Qt.vector3d(1.44, 9.36, -5.6)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    Healthkit {
        position: Qt.vector3d(-5.12, 8.96, -8.8)
    }

    Healthkit {
        position: Qt.vector3d(-4.48, 8.96, -8.96)
    }

    Breakable {
        body: map.model_39
        target: "mine_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.88, 8.96, -8.8)
        maxs: Qt.vector3d(-2.4, 8.98, -8.32)
    }

    MultiManager {
        targetname: "mine_mm"
        position: Qt.vector3d(-2.88, 9.12, -8.56)
        targets: [{ name: "mine_hurt#1", delay: 1 }, { name: "mine_hurt", delay: 0 }, { name: "mine_expl", delay: 0 }, { name: "mine_expl_wav", delay: 1.3 }]
    }

    InfoDecal {
        targetname: "mine_expl"
        position: Qt.vector3d(-2.65, 8.96, -8.55)
        source: "decals/_scorch1.png"
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(-2.8, 9.2, -8.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine_expl"
        position: Qt.vector3d(-2.8, 9.2, -8.72)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(-2.48, 9.2, -8.72)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine9_expl"
        position: Qt.vector3d(-2.48, 9.2, -8.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Shooter {
        targetname: "mine_expl"
        position: Qt.vector3d(-2.64, 9.2, -8.56)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 8
        variance: 0.25
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.1
            rendermode: 5
            renderamt: 64
            rendercolor: "#f4f5cd"
        }
    }

    Sprite {
        targetname: "mine_expl"
        position: Qt.vector3d(-2.64, 9.6, -8.56)
        source: "sprites/blast.png"
        frameCount: 13
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "mine_expl_wav"
        position: Qt.vector3d(-3.04, 9.52, -8.56)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "mine_expl"
        position: Qt.vector3d(-2.64, 9.52, -8.56)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 56
    }

    HurtTrigger {
        body: map.model_40
        targetname: "mine_hurt"
        dmg: 400
        spawnflags: 2
    }

    Shake {
        targetname: "mine_expl"
        position: Qt.vector3d(-2.64, 9.36, -8.56)
        amplitude: 4
        frequency: 2.5
        duration: 1
        radius: 5
        spawnflags: 56
    }

    MultiManager {
        targetname: "crabpop_mm_1"
        position: Qt.vector3d(0.56, 9.12, 13.15)
        targets: [{ name: "crabpop_crab_1", delay: 0.7 }, { name: "crabpop_doors_1#1", delay: 5 }, { name: "crabpop_doors_1", delay: 0 }]
    }

    Door {
        body: map.model_41
        targetname: "crabpop_doors_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.42
        wait: 4
        spawnflags: 45
        mins: Qt.vector3d(-0.49, 8.96, 12.59)
        maxs: Qt.vector3d(0.41, 9.16, 13.44)
    }

    MonsterMaker {
        targetname: "crabpop_crab_1"
        position: Qt.vector3d(-0.04, 9.04, 12.97)
        eulerRotation: Qt.vector3d(0, -37, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "crabpop_doors_1"
        position: Qt.vector3d(0.56, 9.52, 12.83)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 52
    }

    Tentacle {
        targetname: "tentacle"
        position: Qt.vector3d(2.24, 8.96, 7.04)
        eulerRotation: Qt.vector3d(0, -113, 0)
        sweeparc: 360
        sound: 1
    }

    HumanGruntDead {
        position: Qt.vector3d(1.12, 8.96, 7.68)
        eulerRotation: Qt.vector3d(0, -64, 0)
        modelBody: 2
    }

    Healthkit {
        position: Qt.vector3d(2.24, 8.96, 7.84)
    }

    GaussclipItem {
        position: Qt.vector3d(2.72, 8.96, 7.68)
        eulerRotation: Qt.vector3d(0, -64, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(1.6, 8.96, 6.4)
        eulerRotation: Qt.vector3d(0, -64, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(0.96, 8.96, 7.2)
        eulerRotation: Qt.vector3d(0, -64, 0)
    }

    OnceTrigger {
        body: map.model_42
        target: "crabpop_mm_1"
    }

    MultiManager {
        targetname: "crabpop_mm_2"
        position: Qt.vector3d(3.01, 9.12, 14.64)
        targets: [{ name: "crabpop_doors_2#1", delay: 5 }, { name: "crabpop_crab_2", delay: 0.7 }, { name: "crabpop_doors_2", delay: 0 }]
    }

    Door {
        body: map.model_43
        targetname: "crabpop_doors_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.42
        wait: 4
        spawnflags: 45
        mins: Qt.vector3d(2.72, 8.96, 13.59)
        maxs: Qt.vector3d(3.57, 9.16, 14.49)
    }

    MonsterMaker {
        targetname: "crabpop_crab_2"
        position: Qt.vector3d(3.19, 9.04, 14.04)
        eulerRotation: Qt.vector3d(0, -37, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "crabpop_doors_2"
        position: Qt.vector3d(3.33, 9.52, 14.64)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_44
        target: "crabpop_mm_1"
    }

    MultiManager {
        targetname: "crabpop_mm_3"
        position: Qt.vector3d(-3.44, 9.12, 10.91)
        targets: [{ name: "crabpop_crab_3", delay: 0.7 }, { name: "crabpop_doors_3#1", delay: 5 }, { name: "crabpop_doors_3", delay: 0 }]
    }

    Door {
        body: map.model_45
        targetname: "crabpop_doors_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.42
        wait: 4
        spawnflags: 45
        mins: Qt.vector3d(-4.49, 8.96, 10.35)
        maxs: Qt.vector3d(-3.59, 9.16, 11.2)
    }

    MonsterMaker {
        targetname: "crabpop_crab_3"
        position: Qt.vector3d(-4.04, 9.04, 10.73)
        eulerRotation: Qt.vector3d(0, -37, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "crabpop_doors_3"
        position: Qt.vector3d(-3.44, 9.52, 10.59)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_46
        target: "crabpop_mm_3"
    }

    MultiManager {
        targetname: "crabpop_mm_4"
        position: Qt.vector3d(8.56, 9.12, 6.75)
        targets: [{ name: "crabpop_crab_4", delay: 0.7 }, { name: "crabpop_doors_4#1", delay: 5 }, { name: "crabpop_doors_4", delay: 0 }]
    }

    Door {
        body: map.model_47
        targetname: "crabpop_doors_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.42
        wait: 4
        spawnflags: 45
        mins: Qt.vector3d(7.51, 8.96, 6.19)
        maxs: Qt.vector3d(8.41, 9.16, 7.04)
    }

    MonsterMaker {
        targetname: "crabpop_crab_4"
        position: Qt.vector3d(7.96, 9.04, 6.57)
        eulerRotation: Qt.vector3d(0, -37, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "crabpop_doors_4"
        position: Qt.vector3d(8.56, 9.52, 6.43)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_48
        target: "crabpop_mm_4"
    }

    MultiManager {
        targetname: "crabpop_mm_5"
        position: Qt.vector3d(-4.35, 9.12, 7.92)
        targets: [{ name: "crabpop_doors_5#1", delay: 5 }, { name: "crabpop_crab_5", delay: 0.7 }, { name: "crabpop_doors_5", delay: 0 }]
    }

    Door {
        body: map.model_49
        targetname: "crabpop_doors_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.42
        wait: 4
        spawnflags: 45
        mins: Qt.vector3d(-4.64, 8.96, 6.87)
        maxs: Qt.vector3d(-3.79, 9.16, 7.77)
    }

    MonsterMaker {
        targetname: "crabpop_crab_5"
        position: Qt.vector3d(-4.17, 9.04, 7.32)
        eulerRotation: Qt.vector3d(0, -37, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "crabpop_doors_5"
        position: Qt.vector3d(-4.03, 9.52, 7.92)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_50
        target: "crabpop_mm_5"
    }

    MultiManager {
        targetname: "crabpop_mm_6"
        position: Qt.vector3d(7.01, 9.12, -5.52)
        targets: [{ name: "crabpop_doors_6#1", delay: 5 }, { name: "crabpop_crab_6", delay: 0.7 }, { name: "crabpop_doors_6", delay: 0 }]
    }

    Door {
        body: map.model_51
        targetname: "crabpop_doors_6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.42
        wait: 4
        spawnflags: 45
        mins: Qt.vector3d(6.72, 8.96, -6.57)
        maxs: Qt.vector3d(7.57, 9.16, -5.67)
    }

    MonsterMaker {
        targetname: "crabpop_crab_6"
        position: Qt.vector3d(7.19, 9.04, -6.12)
        eulerRotation: Qt.vector3d(0, -37, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "crabpop_doors_6"
        position: Qt.vector3d(7.33, 9.52, -5.52)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_52
        target: "crabpop_mm_6"
    }

    MultiManager {
        targetname: "crabpop_mm_7"
        position: Qt.vector3d(10.21, 9.12, -7.6)
        targets: [{ name: "crabpop_doors_7#1", delay: 5 }, { name: "crabpop_crab_7", delay: 0.7 }, { name: "crabpop_doors_7", delay: 0 }]
    }

    Door {
        body: map.model_53
        targetname: "crabpop_doors_7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.42
        wait: 4
        spawnflags: 45
        mins: Qt.vector3d(9.92, 8.96, -8.65)
        maxs: Qt.vector3d(10.77, 9.16, -7.75)
    }

    MonsterMaker {
        targetname: "crabpop_crab_7"
        position: Qt.vector3d(10.39, 9.04, -8.2)
        eulerRotation: Qt.vector3d(0, -37, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "crabpop_doors_7"
        position: Qt.vector3d(10.53, 9.52, -7.6)
        message: "ambience/sandfall1.wav"
        soundLength: 3.3
        health: 10
        spawnflags: 52
    }

    OnceTrigger {
        body: map.model_54
        target: "crabpop_mm_7"
    }

    Healthkit {
        position: Qt.vector3d(2.72, 8.96, 6.4)
    }

    AutoTrigger {
        target: "stormhatch"
        position: Qt.vector3d(2.72, 10.08, -14.56)
        triggerstate: 1
        globalstate: "stormdrain_ms"
        spawnflags: 1
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(2.4, 4.88, -15.04)
        maxs: Qt.vector3d(3.2, 5.68, -14.96)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_57
        mins: Qt.vector3d(2.68, 4.96, -14.16)
        maxs: Qt.vector3d(2.92, 8.64, -14.12)
    }

    SnarkItem {
        position: Qt.vector3d(-2.88, 9.12, 5.6)
    }

    SnarkItem {
        position: Qt.vector3d(0.32, 9.12, 6.24)
    }

    InfoDecal {
        position: Qt.vector3d(1.05, 8.96, 7.65)
        source: "decals/_bigblood2.png"
    }

    RotatingDoor {
        body: map.model_58
        targetname: "stormhatch"
        position: Qt.vector3d(2.8, 8.96, -14.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 110
        speed: 100
        wait: -1
        spawnflags: 128
    }

    MultipleTrigger {
        body: map.model_59
        target: "tent_relay"
        wait: 10
    }

    RelayTrigger {
        targetname: "tent_relay"
        target: "tentacle"
        position: Qt.vector3d(3.2, 9.6, 7.2)
        triggerstate: 1
    }

    Breakable {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(3.32, 8.98, -5.23)
        maxs: Qt.vector3d(3.61, 9.74, -4.68)
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(3.8, 8.97, -5.27)
        maxs: Qt.vector3d(4.15, 10.17, -4.94)
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(4.3, 8.97, -8.54)
        maxs: Qt.vector3d(4.7, 10.17, -8.15)
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(4.12, 8.98, -9.1)
        maxs: Qt.vector3d(4.32, 10.16, -8.9)
    }

    Breakable {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(1.6, 8.98, -10.92)
        maxs: Qt.vector3d(1.8, 10.16, -10.72)
    }

    MusicTarget {
        position: Qt.vector3d(3.04, 10.08, 6.88)
        health: 12
        radius: 10.24
    }
}
