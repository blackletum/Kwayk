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
        value: Qt.resolvedUrl("../Assets/maps/c1a4g/maps/lightmap.png")
    }

    Assets.C1a4g_map {
        id: map
    }

    Assets.C1a4g_map_hull0 {
        id: hull
    }

    Assets.C1a4g_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4g/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#7ba56b"
        fogDensity: 0.2875
    }

    Rotating {
        body: map.model_1
        position: Qt.vector3d(12.12, -25.03, 8.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 500
        dmg: 200
        sounds: 1
        looped: true
        volume: 1
        spawnflags: 131
    }

    Rotating {
        body: map.model_2
        position: Qt.vector3d(12.12, -25.03, 6.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 500
        dmg: 200
        sounds: 1
        looped: true
        volume: 1
        spawnflags: 131
    }

    Rotating {
        body: map.model_3
        position: Qt.vector3d(12.12, -25.03, 4.25)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 500
        dmg: 200
        sounds: 1
        looped: true
        volume: 1
        spawnflags: 131
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(18.88, -26.72, 6.58)
        maxs: Qt.vector3d(19.2, -25.68, 6.6)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PushTrigger {
        brush: map.model_14
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        mins: Qt.vector3d(19.18, -25.84, 2.44)
        maxs: Qt.vector3d(20.98, -24.34, 3.04)
    }

    PushTrigger {
        brush: map.model_15
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        mins: Qt.vector3d(19, -26.72, 1.54)
        maxs: Qt.vector3d(23.04, -25.84, 9.92)
    }

    PushTrigger {
        brush: map.model_16
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        mins: Qt.vector3d(22.68, -26.72, -10.92)
        maxs: Qt.vector3d(26.26, -25.84, 2.88)
    }

    PushTrigger {
        brush: map.model_17
        movedir: Qt.vector3d(0.4848, 0, -0.8746)
        speed: 1
        mins: Qt.vector3d(22.76, -26.72, 1.56)
        maxs: Qt.vector3d(26.28, -25.84, 9.92)
    }

    AmbientGeneric {
        position: Qt.vector3d(20.04, -23.72, 3.24)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PushTrigger {
        brush: map.model_19
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        mins: Qt.vector3d(13.55, -26.72, -14.3)
        maxs: Qt.vector3d(22.68, -25.84, -10.92)
    }

    PushTrigger {
        brush: map.model_20
        movedir: Qt.vector3d(-0.515, 0, -0.8572)
        speed: 1
        mins: Qt.vector3d(22.68, -26.72, -14.5)
        maxs: Qt.vector3d(26.26, -25.84, -10.92)
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PushTrigger {
        brush: map.model_24
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.5
        mins: Qt.vector3d(19.18, -24.98, -3.32)
        maxs: Qt.vector3d(20.98, -24.34, 2.44)
    }

    PushTrigger {
        brush: map.model_25
        movedir: Qt.vector3d(0.9659, 0, 0.2588)
        speed: 3
        mins: Qt.vector3d(14.55, -24.98, -3.32)
        maxs: Qt.vector3d(20.94, -24.34, -1.52)
    }

    PushTrigger {
        brush: map.model_26
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 6
        mins: Qt.vector3d(12.48, -27.24, -14.3)
        maxs: Qt.vector3d(13.58, -25.84, -10.92)
    }

    PushTrigger {
        brush: map.model_27
        movedir: Qt.vector3d(0, -1, 0)
        speed: 4
        mins: Qt.vector3d(11.64, -37.44, -14.8)
        maxs: Qt.vector3d(13.98, -27.24, -10.41)
    }

    Water {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 80
        mins: Qt.vector3d(14.28, -26.66, 1.34)
        maxs: Qt.vector3d(15.4, -20.56, 10.78)
    }

    PushTrigger {
        brush: map.model_29
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.75
        mins: Qt.vector3d(11.81, -24.88, 5.92)
        maxs: Qt.vector3d(12.44, -24.03, 6.55)
    }

    PushTrigger {
        brush: map.model_30
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.75
        mins: Qt.vector3d(11.79, -24.88, 3.96)
        maxs: Qt.vector3d(12.42, -24.03, 4.59)
    }

    PushTrigger {
        brush: map.model_31
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.75
        mins: Qt.vector3d(11.81, -24.88, 8.02)
        maxs: Qt.vector3d(12.44, -24.03, 8.65)
    }

    Bubbles {
        body: map.model_32
        density: 2
        frequency: 4
        current: 0.1
        angle: 273
        mins: Qt.vector3d(12.6, -23.36, 6.02)
        maxs: Qt.vector3d(13.28, -20.9, 6.44)
    }

    Bubbles {
        body: map.model_33
        density: 5
        frequency: 3
        current: 0.1
        angle: 273
        mins: Qt.vector3d(10.66, -21.86, 7.36)
        maxs: Qt.vector3d(11.34, -19.86, 7.78)
    }

    Bubbles {
        body: map.model_34
        density: 8
        frequency: 1
        current: 0.1
        angle: 273
        mins: Qt.vector3d(10.66, -21.86, 4.68)
        maxs: Qt.vector3d(11.34, -19.86, 5.1)
    }

    Bubbles {
        body: map.model_35
        density: 5
        frequency: 2
        current: 0.1
        angle: 273
        mins: Qt.vector3d(14.56, -21.18, 6.9)
        maxs: Qt.vector3d(15.24, -20.57, 7.32)
    }

    Bubbles {
        body: map.model_36
        density: 8
        frequency: 3
        current: 0.1
        angle: 273
        mins: Qt.vector3d(14.56, -21.18, 4.22)
        maxs: Qt.vector3d(15.24, -20.57, 4.64)
    }

    Bubbles {
        body: map.model_37
        density: 5
        frequency: 4
        current: 0.1
        angle: 273
        mins: Qt.vector3d(14.56, -21.18, 7.78)
        maxs: Qt.vector3d(15.24, -20.57, 8.2)
    }

    Bubbles {
        body: map.model_38
        density: 8
        frequency: 1
        current: 0.1
        angle: 273
        mins: Qt.vector3d(14.56, -21.18, 5.1)
        maxs: Qt.vector3d(15.24, -20.57, 5.52)
    }

    Illusionary {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_41
        mins: Qt.vector3d(21.51, -26.72, 8.12)
        maxs: Qt.vector3d(21.53, -25.68, 8.44)
    }

    PushTrigger {
        brush: map.model_42
        movedir: Qt.vector3d(-0.9848, 0, -0.1736)
        speed: 3
        mins: Qt.vector3d(3.52, -38.84, -18.4)
        maxs: Qt.vector3d(14.08, -37.36, -6.88)
    }

    PushTrigger {
        brush: map.model_43
        movedir: Qt.vector3d(0, 1, 0)
        speed: 3
        mins: Qt.vector3d(1.59, -38.92, -14.13)
        maxs: Qt.vector3d(3.71, -24.18, -11.14)
    }

    PushTrigger {
        brush: map.model_44
        movedir: Qt.vector3d(1, 0, 0)
        speed: 3
        mins: Qt.vector3d(1.67, -24.9, -3.17)
        maxs: Qt.vector3d(14.55, -22.7, -1.66)
    }

    PushTrigger {
        brush: map.model_45
        movedir: Qt.vector3d(0, -1, 0)
        speed: 2
        mins: Qt.vector3d(3.53, -38.92, -14.13)
        maxs: Qt.vector3d(5.49, -37.32, -11.14)
    }

    PushTrigger {
        brush: map.model_46
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3
        mins: Qt.vector3d(2.95, -38.92, -14.13)
        maxs: Qt.vector3d(5.51, -38.46, -11.14)
    }

    PushTrigger {
        brush: map.model_47
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3
        mins: Qt.vector3d(10.11, -38.92, -13.41)
        maxs: Qt.vector3d(13.99, -37.58, -10.42)
    }

    PushTrigger {
        brush: map.model_48
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3
        mins: Qt.vector3d(10.11, -38.92, -14.93)
        maxs: Qt.vector3d(13.99, -37.44, -10.42)
    }

    PushTrigger {
        brush: map.model_49
        movedir: Qt.vector3d(0, 0, 1)
        speed: 3
        mins: Qt.vector3d(1.67, -24.9, -14.13)
        maxs: Qt.vector3d(3.44, -22.7, -1.66)
    }

    PushTrigger {
        brush: map.model_50
        movedir: Qt.vector3d(-0.3584, 0, 0.9336)
        speed: 2
        mins: Qt.vector3d(2.95, -38.92, -15.85)
        maxs: Qt.vector3d(4.63, -37.34, -13.44)
    }

    PushTrigger {
        brush: map.model_51
        movedir: Qt.vector3d(-0.5, 0, -0.866)
        speed: 2
        mins: Qt.vector3d(2.95, -38.92, -11.93)
        maxs: Qt.vector3d(4.63, -37.34, -9.52)
    }

    PushTrigger {
        brush: map.model_52
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2
        mins: Qt.vector3d(25.91, -26.72, -6.8)
        maxs: Qt.vector3d(26.26, -25.14, -6.37)
    }

    PushTrigger {
        brush: map.model_53
        movedir: Qt.vector3d(1, 0, 0)
        speed: 2
        mins: Qt.vector3d(22.75, -26.72, -6.8)
        maxs: Qt.vector3d(23.1, -25.14, -6.37)
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_55
        mins: Qt.vector3d(18.08, -25.68, 7.12)
        maxs: Qt.vector3d(18.1, -20.4, 7.44)
    }

    HurtTrigger {
        body: map.model_56
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(3.52, -38.8, -18.4)
        maxs: Qt.vector3d(14.08, -37.32, -6.88)
    }

    HurtTrigger {
        body: map.model_57
        dmg: 3
    }

    Water {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 80
        mins: Qt.vector3d(8.8, -26.67, 1.42)
        maxs: Qt.vector3d(14.28, -19.04, 10.86)
    }

    Light {
        targetname: "waterlight"
        position: Qt.vector3d(12.08, -20.86, 6.28)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.08, -20.34, 8.28)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(11.15, -22.22, 7.94)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.09, -21.36, 7.96)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.56, -21.36, 5.25)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.62, -21.04, 7.29)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.77, -21.04, 5.01)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.06, -21.04, 4.46)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.39, -21.84, 4.81)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.42, -20.22, 7.53)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.08, -21.46, 8.26)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.24, -22.78, 7.8)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.3, -19.68, 6.26)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.14, -20.76, 4.24)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.85, -20.28, 6.26)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.87, -22.54, 6.59)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.14, -22.26, 4.19)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.35, -22.26, 6.27)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.16, -22, 8.29)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.34, -20.58, 7.74)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.31, -20.02, 4.92)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.97, -19.74, 4.78)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.94, -19.5, 7.65)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.34, -20.32, 7.67)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.85, -20.26, 6.24)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.31, -20, 4.9)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.97, -19.72, 4.76)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.14, -20.74, 4.22)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.3, -19.66, 6.24)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.94, -19.48, 7.66)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.08, -20.32, 8.26)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.14, -23.08, 4.56)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.53, -19.56, 4.06)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.52, -23.05, 6.22)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.65, -23.02, 6.26)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.93, -23.37, 6.98)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.93, -23.22, 5.57)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(11.69, -23.24, 7.81)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.41, -23.01, 7.98)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.13, -23.42, 7.63)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.13, -23.08, 4.67)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.9, -22.24, 6)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.91, -21.83, 5.85)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.89, -21.29, 6.53)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.92, -20.56, 6.12)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.24, -23.35, 6.22)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.32, -23.42, 7.24)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.22, -23.51, 5.42)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.14, -21.89, 4.08)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(11.74, -21.02, 4.08)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(11.74, -19.8, 4.08)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.5, -20.98, 4.08)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(12.56, -22.38, 4.08)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.5, -22.64, 6.61)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.28, -21.46, 6.61)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.29, -21.46, 5.89)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.29, -21.04, 6.24)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.29, -20.22, 6.58)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(10.29, -19.84, 5.9)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.72, -22.76, 7.63)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.49, -22.02, 7.49)
        style: 32
    }

    LightSpot {
        targetname: "waterlight"
        position: Qt.vector3d(13.49, -21.18, 7.52)
        style: 32
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(18.16, -24.58, -31.05)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "c1a4gtoc2a1"
        position: Qt.vector3d(14.12, -25.96, -26.41)
    }

    ChangeLevelTrigger {
        body: map.model_60
        nextMap: "c1a4j"
        landmark: "c1a4gtoc2a1"
    }

    HurtTrigger {
        body: map.model_61
        dmg: 3
    }

    Pushable {
        body: map.model_62
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_63
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_64
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_65
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_66
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_67
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_68
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_69
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_70
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_71
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_72
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_73
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_74
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_75
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    Pushable {
        body: map.model_76
        mins: Qt.vector3d(-0.16, -0.24, -0.17)
        maxs: Qt.vector3d(0.16, 0.24, 0.17)
    }

    HurtTrigger {
        body: map.model_77
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(19, -26.7, 1.54)
        maxs: Qt.vector3d(23.04, -25.82, 9.92)
    }

    HurtTrigger {
        body: map.model_78
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(22.76, -26.7, 1.56)
        maxs: Qt.vector3d(26.28, -25.82, 9.92)
    }

    HurtTrigger {
        body: map.model_79
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(22.68, -26.7, -10.92)
        maxs: Qt.vector3d(26.26, -25.82, 2.88)
    }

    HurtTrigger {
        body: map.model_80
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(22.68, -26.7, -14.5)
        maxs: Qt.vector3d(26.26, -25.82, -10.92)
    }

    HurtTrigger {
        body: map.model_81
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(13.55, -26.7, -14.3)
        maxs: Qt.vector3d(22.68, -25.82, -10.92)
    }

    AmbientGeneric {
        position: Qt.vector3d(12.32, -26.52, -12.65)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    ChangeLevelTrigger {
        body: map.model_82
        nextMap: "c1a4i"
        landmark: "c1a4itoc1a4g"
    }

    InfoLandmark {
        targetname: "c1a4itoc1a4g"
        position: Qt.vector3d(12.28, -2, 6.18)
    }

    Illusionary {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Player {
        id: player
        position: Qt.vector3d(12.48, -2.16, 6.24)
        eulerRotation: Qt.vector3d(0, -88, 0)
    }

    Wall {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MomentaryRotatingButton {
        body: map.model_86
        target: "pipedoor2"
        position: Qt.vector3d(9.12, -23.75, -12.55)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 360
        speed: 100
        returnspeed: 0
        sounds: 21
        spawnflags: 128
        mins: Qt.vector3d(-0.01, -0.11, -0.11)
        maxs: Qt.vector3d(0.01, 0.11, 0.11)
    }

    MomentaryDoor {
        body: map.model_87
        targetname: "pipedoor2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.4
        movesnd: 2
        stopsnd: 6
        mins: Qt.vector3d(7.65, -26.65, -13.54)
        maxs: Qt.vector3d(9.94, -24.4, -9.68)
    }

    Ladder {
        brush: map.model_88
        mins: Qt.vector3d(9.6, -26.34, -9.15)
        maxs: Qt.vector3d(9.62, -24.55, -8.83)
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HealthCharger {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(17.6, -25.36, 8.34)
        maxs: Qt.vector3d(17.68, -24.88, 8.66)
    }

    ArmorCharger {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(17.6, -25.36, 7.78)
        maxs: Qt.vector3d(17.68, -24.88, 8.1)
    }

    BarneyDead {
        position: Qt.vector3d(12.7, -18.88, 7.84)
        eulerRotation: Qt.vector3d(0, -93, 0)
        pose: 2
    }

    PythonItem {
        position: Qt.vector3d(12.18, -18.88, 7.83)
        eulerRotation: Qt.vector3d(0, 177, 0)
    }

    Wall {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(12.08, -18.19, 6.26)
        message: "ambience/flies.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_103
        mins: Qt.vector3d(18.14, -25.68, 7.12)
        maxs: Qt.vector3d(18.16, -20.95, 7.44)
    }

    Wall {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PythonAmmoItem {
        position: Qt.vector3d(11.88, -18.68, 7.56)
        eulerRotation: Qt.vector3d(0, 36, 0)
    }

    PythonAmmoItem {
        position: Qt.vector3d(11.86, -18.68, 4.76)
        eulerRotation: Qt.vector3d(0, 151, 0)
    }

    ScientistDead {
        position: Qt.vector3d(10.09, -18.88, 6.23)
        eulerRotation: Qt.vector3d(0, -91, 0)
        pose: 2
        modelBody: 1
    }

    Trigger {
        body: map.model_107
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_109
        dmg: 3
        damagetype: 262144
        mins: Qt.vector3d(12.14, -18.88, 7.99)
        maxs: Qt.vector3d(12.36, -18.83, 8.24)
    }

    Wall {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
