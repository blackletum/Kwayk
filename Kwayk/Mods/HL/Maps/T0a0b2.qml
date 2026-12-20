import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Hazard Course"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/t0a0b2/maps/lightmap.png")
    }

    Assets.T0a0b2_map {
        id: map
    }

    Assets.T0a0b2_map_hull0 {
        id: hull
    }

    Assets.T0a0b2_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/t0a0b2/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#252834"
        fogDensity: 0.32
    }

    Player {
        id: player
        position: Qt.vector3d(-6.76, -1.52, 17.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-11.26, -1.88, 12.12)
        maxs: Qt.vector3d(-10.74, -1.52, 13.04)
    }

    Mp5Item {
        target: "mp5mm"
        position: Qt.vector3d(-10.8, -1.5, 12.56)
    }

    Light {
        targetname: "td11l"
        position: Qt.vector3d(-6.8, -1, 16.16)
        style: 32
        spawnflags: 1
    }

    Door {
        body: map.model_2
        targetname: "td11"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        spawnflags: 32
        mins: Qt.vector3d(-7.28, -1.88, 16.24)
        maxs: Qt.vector3d(-6.32, -0.92, 16.32)
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "mp5mm"
        position: Qt.vector3d(-10.6, -1.42, 11.56)
        targets: [{ name: "td11l", delay: 0 }, { name: "td11", delay: 0 }, { name: "td10l", delay: 0 }, { name: "td10", delay: 0 }]
    }

    Illusionary {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-4.98, -0.57, 18.94)
        style: 33
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-4.96, -0.5, 18.94)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-4.98, -0.42, 18.94)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-8.86, -0.57, 18.94)
        style: 33
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-8.84, -0.5, 18.94)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-8.86, -0.42, 18.94)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-8.86, -0.57, 21.87)
        style: 33
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-8.84, -0.5, 21.87)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-8.86, -0.42, 21.87)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-4.99, -0.57, 21.87)
        style: 33
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-4.97, -0.5, 21.87)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-4.99, -0.42, 21.87)
        style: 33
    }

    Illusionary {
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

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-8.86, -0.57, 24.91)
        style: 33
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-8.84, -0.5, 24.91)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-8.86, -0.42, 24.91)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-4.99, -0.57, 24.91)
        style: 33
    }

    Light {
        targetname: "rangel"
        position: Qt.vector3d(-4.97, -0.5, 24.91)
        style: 33
    }

    LightSpot {
        targetname: "rangel"
        position: Qt.vector3d(-4.99, -0.42, 24.91)
        style: 33
    }

    GunTarget {
        body: map.model_15
        targetname: "target1"
        target: "targ1b"
        position: Qt.vector3d(-8.7, -2.68, 25.26)
        speed: 0.96
        health: 5
        message: "target1mm"
        mins: Qt.vector3d(-0.26, -0.48, -0.02)
        maxs: Qt.vector3d(0.26, 0.48, 0.02)
    }

    PathTrack {
        targetname: "targ1a"
        target: "targ1b"
        position: Qt.vector3d(-8.72, -1.84, 25.2)
    }

    PathTrack {
        targetname: "targ1b"
        target: "targ1a"
        position: Qt.vector3d(-8.72, -2.68, 25.2)
    }

    OnceTrigger {
        body: map.model_16
        target: "firingmm"
    }

    MultiManager {
        targetname: "firingmm2"
        position: Qt.vector3d(-6.04, -1.76, 21.04)
        targets: [{ name: "firingmm3", delay: 9.2 }, { name: "target2upbeep", delay: 9.1 }, { name: "target1upbeep", delay: 5.1 }, { name: "targ2light", delay: 9 }, { name: "targ1light", delay: 5 }, { name: "target2", delay: 9.2 }, { name: "target1", delay: 5.2 }]
    }

    PathTrack {
        targetname: "targ2a"
        target: "targ2b"
        position: Qt.vector3d(-5.76, -2.8, 21.24)
    }

    GunTarget {
        body: map.model_17
        targetname: "target2"
        target: "targ2a"
        position: Qt.vector3d(-5.74, -2.8, 21.3)
        speed: 1
        health: 5
        message: "target2mm"
        mins: Qt.vector3d(-0.26, -0.48, -0.02)
        maxs: Qt.vector3d(0.26, 0.48, 0.02)
    }

    PathTrack {
        targetname: "targ2b"
        target: "targ2a"
        position: Qt.vector3d(-5.72, -2.8, 24.32)
    }

    GunTarget {
        body: map.model_18
        targetname: "target3"
        target: "targ3a"
        position: Qt.vector3d(-3.78, -2.8, 25.7)
        speed: 1
        health: 5
        message: "target3mm"
        mins: Qt.vector3d(-0.26, -0.48, -0.02)
        maxs: Qt.vector3d(0.26, 0.48, 0.02)
    }

    PathTrack {
        targetname: "targ3a"
        target: "targ3b"
        position: Qt.vector3d(-3.8, -2.8, 25.72)
    }

    PathTrack {
        targetname: "targ3b"
        target: "targ3a"
        position: Qt.vector3d(-5.76, -2.8, 25.72)
    }

    GunTarget {
        body: map.model_19
        targetname: "target4"
        target: "targ4a"
        position: Qt.vector3d(-10.74, -2.48, 20.62)
        speed: 0.96
        health: 5
        message: "target4mm"
        mins: Qt.vector3d(-0.02, -0.48, -0.26)
        maxs: Qt.vector3d(0.02, 0.48, 0.26)
    }

    PathTrack {
        targetname: "targ4a"
        target: "targ4b"
        position: Qt.vector3d(-10.76, -2.52, 20.64)
    }

    PathTrack {
        targetname: "targ4b"
        target: "targ4a"
        position: Qt.vector3d(-10.76, -1.68, 21.52)
    }

    GunTarget {
        body: map.model_20
        targetname: "target5"
        target: "targ5a"
        position: Qt.vector3d(-4.98, -2.8, 20.9)
        speed: 1
        health: 5
        message: "target5mm"
        mins: Qt.vector3d(-0.02, -0.48, -0.26)
        maxs: Qt.vector3d(0.02, 0.48, 0.26)
    }

    PathTrack {
        targetname: "targ5a"
        target: "targ5b"
        position: Qt.vector3d(-4.92, -2.8, 20.92)
    }

    PathTrack {
        targetname: "targ5b"
        target: "targ5a"
        position: Qt.vector3d(-4.92, -1.52, 20.92)
    }

    GunTarget {
        body: map.model_21
        targetname: "target6"
        target: "targ6a"
        position: Qt.vector3d(-3.1, -1.44, 20.42)
        speed: 1
        health: 5
        message: "target6mm"
        mins: Qt.vector3d(-0.02, -0.48, -0.26)
        maxs: Qt.vector3d(0.02, 0.48, 0.26)
    }

    PathTrack {
        targetname: "targ6a"
        target: "targ6b"
        position: Qt.vector3d(-3.08, -1.44, 20.24)
    }

    PathTrack {
        targetname: "targ6b"
        target: "targ6a"
        position: Qt.vector3d(-3.08, -1.44, 19.6)
    }

    Illusionary {
        body: map.model_22
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_23
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Light {
        targetname: "targ2a"
        target: "targ2b"
        position: Qt.vector3d(-3.76, -2.8, 25.56)
        style: 34
    }

    Illusionary {
        body: map.model_24
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_25
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_26
        mins: Qt.vector3d(-0.24, -1.88, 17.16)
        maxs: Qt.vector3d(-0.2, 0.96, 17.48)
    }

    Illusionary {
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

    Cockroach {
        position: Qt.vector3d(-1.72, -2.52, 17.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-1.53, -2.52, 17.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-1.92, -2.52, 17.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-0.65, -2.52, 17.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-1.36, -2.52, 16.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rat {
        target: "rat1"
        position: Qt.vector3d(-9.6, -3.28, 22.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rat {
        target: "rat2"
        position: Qt.vector3d(-3.16, -3.28, 24.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rat {
        position: Qt.vector3d(-4.28, -3.28, 19.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_34
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.24, -2.07, 15.6)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9, -2.07, 15.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.24, -2.07, 15.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.48, -2.07, 15.8)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-9.48, -2.07, 15.6)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-9, -2.07, 15.6)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-9.24, -2.07, 15.44)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9, -2.07, 15.44)
    }

    Mp5clipItem {
        position: Qt.vector3d(-9.48, -2.07, 15.44)
    }

    Door {
        body: map.model_35
        targetname: "swimblock1"
        globalname: "t0a0bswimdoors1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 33
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.28, -3.96, 15.76)
        maxs: Qt.vector3d(7.36, -2.64, 17.28)
    }

    Door {
        body: map.model_36
        targetname: "swimblock1"
        globalname: "t0a0bswimdoors1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 33
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.28, -3.96, 17.28)
        maxs: Qt.vector3d(7.36, -2.64, 18.8)
    }

    Door {
        body: map.model_37
        targetname: "swimblock2"
        globalname: "t0a0bswimdoors2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.5
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.44, -3.96, 14.56)
        maxs: Qt.vector3d(9.96, -2.64, 14.64)
    }

    Door {
        body: map.model_38
        targetname: "swimblock2"
        globalname: "t0a0bswimdoors2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.5
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(9.96, -3.96, 14.56)
        maxs: Qt.vector3d(11.48, -2.64, 14.64)
    }

    OnceTrigger {
        body: map.model_39
        target: "swimblockmm"
    }

    MultiManager {
        targetname: "swimblockmm"
        position: Qt.vector3d(9.96, -0.88, 17.52)
        targets: [{ name: "sent_breath", delay: 0 }, { name: "swimblock2", delay: 0 }, { name: "swimblock1", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_40
        target: "swimblock2"
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(0.69, -1.15, 17.3)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(9.94, -1.06, 13.43)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(9.94, -0.18, 15.21)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(2.16, 2.45, 17.31)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(5.16, 2.45, 17.31)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(9.96, 1.53, 12.27)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(9.96, 1.53, 10.03)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    RotatingDoor {
        body: map.model_42
        targetname: "shootingexit"
        position: Qt.vector3d(-2.84, -1.32, 17.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        movesnd: 1
        stopsnd: 7
        lockedSound: 2
        master: "rangedone"
        spawnflags: 2
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_43
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(9.56, -0.24, 4.56)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    Bubbles {
        body: map.model_44
        density: 2
        frequency: 2
        mins: Qt.vector3d(9.88, -4.52, 17.24)
        maxs: Qt.vector3d(9.94, -1.32, 17.3)
    }

    Bubbles {
        body: map.model_45
        density: 2
        frequency: 2
        mins: Qt.vector3d(3.92, -4.52, 16.96)
        maxs: Qt.vector3d(3.98, -2.48, 17.02)
    }

    ChangeLevelTrigger {
        body: map.model_46
        nextMap: "t0a0c"
        landmark: "t0a0bt0a0c"
    }

    InfoLandmark {
        targetname: "t0a0bt0a0c"
        position: Qt.vector3d(9.96, -2.36, 12.44)
    }

    MultiManager {
        targetname: "target1mm"
        position: Qt.vector3d(-9.04, -1.84, 25.2)
        targets: [{ name: "rangedone", delay: 0 }, { name: "targ1light", delay: 0 }, { name: "targ1score", delay: 1 }, { name: "targ1beep", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "targ1beep"
        position: Qt.vector3d(-6.32, -0.76, 20.72)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 8
        spawnflags: 49
    }

    InfoDecal {
        position: Qt.vector3d(-6.33, -0.48, 26.2)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "targ1score"
        position: Qt.vector3d(-6.32, -0.5, 26.12)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "targ2score"
        position: Qt.vector3d(-6.8, -0.5, 26.12)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "targ3score"
        position: Qt.vector3d(-7.28, -0.5, 26.12)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "targ6score"
        position: Qt.vector3d(-7.28, -0.98, 26.12)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "targ5score"
        position: Qt.vector3d(-6.8, -0.98, 26.12)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "targ4score"
        position: Qt.vector3d(-6.32, -0.98, 26.12)
        style: 40
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-6.81, -0.48, 26.2)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.32, -0.98, 26.2)
        source: "decals/_med%23s4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.28, -0.48, 26.2)
        source: "decals/_med%23s3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.8, -0.98, 26.2)
        source: "decals/_med%23s5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.28, -0.98, 26.2)
        source: "decals/_med%23s6.png"
    }

    AmbientGeneric {
        targetname: "targ2beep"
        position: Qt.vector3d(-6.56, -0.76, 20.72)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "targ3beep"
        position: Qt.vector3d(-6.8, -0.76, 20.72)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "targ4beep"
        position: Qt.vector3d(-7.04, -0.76, 20.72)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "targ5beep"
        position: Qt.vector3d(-7.28, -0.76, 20.72)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "targ6beep"
        position: Qt.vector3d(-7.52, -0.76, 20.72)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 8
        spawnflags: 49
    }

    LightSpot {
        targetname: "targ1light"
        position: Qt.vector3d(-8.72, -1.16, 25.2)
        style: 41
        spawnflags: 1
    }

    MultiManager {
        targetname: "target3mm"
        position: Qt.vector3d(-5, -1.84, 25.64)
        targets: [{ name: "rangedone", delay: 0 }, { name: "targ3score", delay: 1 }, { name: "targ3beep", delay: 0 }, { name: "targ3light", delay: 0 }]
    }

    LightSpot {
        targetname: "targ3light"
        position: Qt.vector3d(-4.68, -1.84, 25.64)
        style: 42
        spawnflags: 1
    }

    MultiManager {
        targetname: "target2mm"
        position: Qt.vector3d(-6.12, -1.84, 22.76)
        targets: [{ name: "rangedone", delay: 0 }, { name: "targ2score", delay: 1 }, { name: "targ2beep", delay: 0 }, { name: "targ2light", delay: 0 }]
    }

    LightSpot {
        targetname: "targ2light"
        position: Qt.vector3d(-5.8, -1.84, 22.76)
        style: 43
        spawnflags: 1
    }

    MultiManager {
        targetname: "target4mm"
        position: Qt.vector3d(-10.48, -1.28, 21.44)
        targets: [{ name: "rangedone", delay: 0 }, { name: "targ4score", delay: 1 }, { name: "targ4beep", delay: 0 }, { name: "targ4light", delay: 0 }]
    }

    LightSpot {
        targetname: "targ4light"
        position: Qt.vector3d(-10.48, -1.28, 21.12)
        style: 44
        spawnflags: 1
    }

    MultiManager {
        targetname: "target5mm"
        position: Qt.vector3d(-5, -1.28, 21.24)
        targets: [{ name: "rangedone", delay: 0 }, { name: "targ5score", delay: 1 }, { name: "targ5beep", delay: 0 }, { name: "targ5light", delay: 0 }]
    }

    LightSpot {
        targetname: "targ5light"
        position: Qt.vector3d(-5, -1.28, 20.92)
        style: 45
        spawnflags: 1
    }

    MultiManager {
        targetname: "target6mm"
        position: Qt.vector3d(-3.28, -1.28, 20.04)
        targets: [{ name: "rangedone", delay: 0 }, { name: "targ6score", delay: 0 }, { name: "targ6beep", delay: 0 }, { name: "targ6light", delay: 0 }]
    }

    LightSpot {
        targetname: "targ6light"
        position: Qt.vector3d(-3.28, -1.28, 19.84)
        style: 46
        spawnflags: 1
    }

    MultiSource {
        targetname: "rangedone"
        target: "shootingexitmm"
        position: Qt.vector3d(-6.92, -1.76, 21.04)
    }

    Light {
        targetname: "shootingexit"
        position: Qt.vector3d(-6.8, -0.12, 26.08)
        style: 47
        spawnflags: 1
    }

    Light {
        targetname: "shootingexit"
        position: Qt.vector3d(-2.67, -0.4, 17.48)
        style: 47
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_47
        target: "sent_target"
    }

    ScriptedSentence {
        targetname: "sent_target"
        position: Qt.vector3d(-10.44, -1.08, 12.64)
        entity: "targetholo"
        sentence: "!HOLO_TARGET"
        duration: 11
        radius: 5.12
        soundLength: 12
    }

    ScriptedSentence {
        targetname: "sent_hitall"
        position: Qt.vector3d(-6.2, -0.96, 18.92)
        entity: "shoot2holo"
        sentence: "!HOLO_HITALL"
        duration: 13
        radius: 5.12
        soundLength: 13.6
    }

    ScriptedSentence {
        targetname: "sent_commencing"
        position: Qt.vector3d(-6.2, -0.96, 19.28)
        entity: "shoot2holo"
        sentence: "!HOLO_COMMENCING"
        duration: 5
        radius: 5.12
        soundLength: 5.2
    }

    MultiManager {
        targetname: "firingmm"
        position: Qt.vector3d(-6.52, -1.76, 21.04)
        targets: [{ name: "sent_grenade", delay: 14 }, { name: "firingmm2", delay: 22.6 }, { name: "sent_commencing", delay: 22.5 }, { name: "sent_hitall", delay: 0 }]
    }

    MultiManager {
        targetname: "shootingexitmm"
        position: Qt.vector3d(-7.12, -1.76, 21.04)
        targets: [{ name: "td11", delay: 0 }, { name: "sent_congrats", delay: 0 }, { name: "shootingexit", delay: 1 }]
    }

    ScriptedSentence {
        targetname: "sent_congrats"
        position: Qt.vector3d(-6.2, -0.96, 19.64)
        entity: "shoot2holo"
        sentence: "!HOLO_CONGRATS"
        duration: 5
        radius: 5.12
        soundLength: 5.9
    }

    OnceTrigger {
        body: map.model_48
        target: "sent_drown"
    }

    ScriptedSentence {
        targetname: "sent_drown"
        position: Qt.vector3d(0.6, 1.76, 16.56)
        entity: "swimholo"
        sentence: "!HOLO_DROWN"
        duration: 15
        radius: 5.12
        soundLength: 15.2
    }

    AmbientGeneric {
        targetname: "sent_breath"
        position: Qt.vector3d(9.96, -0.88, 17.16)
        message: "holo/tr_holo_breath.wav"
        soundLength: 11
        health: 9
        spawnflags: 49
    }

    HealthCharger {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(0.16, -1.52, 16.44)
        maxs: Qt.vector3d(0.24, -1.04, 16.76)
    }

    HealthCharger {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(11.92, -0.8, 17.16)
        maxs: Qt.vector3d(12, -0.32, 17.48)
    }

    Button {
        body: map.model_51
        target: "sent_target"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-10.64, -1.6, 13.27)
        maxs: Qt.vector3d(-10.52, -1.42, 13.37)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "targetholo"
        position: Qt.vector3d(-10.88, -1.52, 13.3)
        eulerRotation: Qt.vector3d(0, -78, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_53
        target: "sent_hitall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-6.25, -1.6, 18.2)
        maxs: Qt.vector3d(-6.15, -1.42, 18.32)
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "shoot2holo"
        position: Qt.vector3d(-6.2, -1.52, 18.56)
        eulerRotation: Qt.vector3d(0, 5, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_55
        target: "sent_drown"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(0.82, 1.24, 16.49)
        maxs: Qt.vector3d(0.94, 1.42, 16.59)
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "swimholo"
        position: Qt.vector3d(1.16, 1.32, 16.56)
        eulerRotation: Qt.vector3d(0, 95, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    EnvSound {
        position: Qt.vector3d(-10.16, -1.28, 8.24)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-6.8, -1.28, 15.44)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-6.76, -1.28, 17.16)
        radius: 0.64
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-2.92, -1.28, 17.56)
        radius: 0.64
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-1.8, -1.28, 17.44)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-0.36, 1.76, 17.28)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(0.72, 1.76, 17.28)
        radius: 0.64
        roomtype: 21
    }

    ScriptedSequence {
        targetname: "kickup"
        target: "treadwater"
        position: Qt.vector3d(9.96, -2.8, 17.28)
        entity: "holo2"
        play: "kickup"
        radius: 5.12
        angle: 90
        delay: 3
        spawnflags: 4
    }

    Hologram {
        targetname: "holo2"
        position: Qt.vector3d(9.96, -2.48, 17.28)
        eulerRotation: Qt.vector3d(0, 90, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    OnceTrigger {
        body: map.model_57
        target: "kickupmm"
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-9.68, -2.44, 15.4)
        maxs: Qt.vector3d(-8.76, -2.08, 15.92)
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.4, -2.07, 15.6)
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.16, -2.07, 15.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.4, -2.07, 15.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.64, -2.07, 15.8)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-10.64, -2.07, 15.6)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-10.16, -2.07, 15.6)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-10.4, -2.07, 15.44)
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.16, -2.07, 15.44)
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.64, -2.07, 15.44)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-10.84, -2.44, 15.4)
        maxs: Qt.vector3d(-9.92, -2.08, 15.92)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.48, -2.07, 15.6)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.24, -2.07, 15.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.48, -2.07, 15.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.72, -2.07, 15.8)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-11.72, -2.07, 15.6)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-11.24, -2.07, 15.6)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-11.48, -2.07, 15.44)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.24, -2.07, 15.44)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.72, -2.07, 15.44)
    }

    Breakable {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-11.92, -2.44, 15.4)
        maxs: Qt.vector3d(-11, -2.08, 15.92)
    }

    InfoDecal {
        position: Qt.vector3d(-6.7, -1.87, 20.09)
        source: "decals/_target2.png"
    }

    AmbientGeneric {
        targetname: "target1upbeep"
        position: Qt.vector3d(-8.72, -0.76, 25.04)
        message: "buttons/lever1.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "target2upbeep"
        position: Qt.vector3d(-5.76, -0.76, 21.96)
        message: "buttons/lever1.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "target3upbeep"
        position: Qt.vector3d(-4.88, -0.76, 25.4)
        message: "buttons/lever1.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "target4upbeep"
        position: Qt.vector3d(-10.12, -0.76, 20.64)
        message: "buttons/lever1.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "target5upbeep"
        position: Qt.vector3d(-5.24, -0.76, 20.92)
        message: "buttons/lever1.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "target6upbeep"
        position: Qt.vector3d(-3.92, -0.76, 19.56)
        message: "buttons/lever1.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 49
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 350
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-10.36, -1.9, 18.48)
        maxs: Qt.vector3d(-10.32, -1.2, 19.88)
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-10.36, -1.88, 20.36)
        maxs: Qt.vector3d(-10.32, -1.2, 21.8)
    }

    PathTrack {
        targetname: "targ7a"
        target: "targ7b"
        position: Qt.vector3d(-10.88, -2.52, 19.2)
    }

    LightSpot {
        targetname: "targ7light"
        position: Qt.vector3d(-10.44, -1.28, 19.2)
        style: 48
        spawnflags: 1
    }

    MultiManager {
        targetname: "target7mm"
        position: Qt.vector3d(-10.56, -1.28, 19.56)
        targets: [{ name: "targ7score", delay: 0 }, { name: "targ7beep", delay: 0 }, { name: "targ7light", delay: 0 }, { name: "rangedone", delay: 0 }]
    }

    PathTrack {
        targetname: "targ7b"
        target: "targ7a"
        position: Qt.vector3d(-10.88, -1.68, 19.2)
    }

    Light {
        targetname: "targ7score"
        position: Qt.vector3d(-6.8, -1.48, 26.12)
        style: 49
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-6.81, -1.46, 26.2)
        source: "decals/_med%23s7.png"
    }

    AmbientGeneric {
        targetname: "target7upbeep"
        position: Qt.vector3d(-10.08, -0.76, 19.16)
        message: "buttons/lever1.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "targ7beep"
        position: Qt.vector3d(-7.72, -0.76, 20.72)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 8
        spawnflags: 49
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.8, -1.51, 12.88)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-10.98, -1.51, 12.98)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.2, -1.51, 12.24)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.2, -1.51, 12.88)
    }

    Mp5clipItem {
        position: Qt.vector3d(-11.2, -1.51, 12.56)
    }

    ScriptedSentence {
        targetname: "sent_grenade"
        position: Qt.vector3d(-6.2, -0.96, 20)
        entity: "shoot2holo"
        sentence: "!HOLO_GRENADE"
        duration: 7
        radius: 5.12
        soundLength: 7.1
    }

    MultiManager {
        targetname: "firingmm3"
        position: Qt.vector3d(-6.04, -1.76, 20.8)
        targets: [{ name: "firingmm4", delay: 9.2 }, { name: "target4upbeep", delay: 9.1 }, { name: "target3upbeep", delay: 5.1 }, { name: "targ4light", delay: 9 }, { name: "targ3light", delay: 5 }, { name: "target4", delay: 9.2 }, { name: "target3", delay: 5.2 }]
    }

    MultiManager {
        targetname: "firingmm4"
        position: Qt.vector3d(-6.04, -1.76, 20.56)
        targets: [{ name: "targ7light", delay: 12 }, { name: "target7upbeep", delay: 12.1 }, { name: "target7", delay: 12.2 }, { name: "target6upbeep", delay: 8.1 }, { name: "target5upbeep", delay: 4.1 }, { name: "targ6light", delay: 8 }, { name: "targ5light", delay: 4 }, { name: "target6", delay: 8.2 }, { name: "target5", delay: 4.2 }]
    }

    GunTarget {
        body: map.model_63
        targetname: "target7"
        target: "targ7a"
        position: Qt.vector3d(-10.86, -2.48, 19.18)
        speed: 0.96
        health: 5
        message: "target7mm"
        mins: Qt.vector3d(-0.02, -0.48, -0.26)
        maxs: Qt.vector3d(0.02, 0.48, 0.26)
    }

    InfoLandmark {
        targetname: "t0a0bt0a0c2"
        position: Qt.vector3d(9.96, -2.92, 12.44)
    }

    ChangeLevelTrigger {
        body: map.model_64
        nextMap: "t0a0c"
        landmark: "t0a0bt0a0c2"
    }

    OnceTrigger {
        body: map.model_65
        target: "WEAPONTEXT"
    }

    OnceTrigger {
        body: map.model_66
        target: "HZFIRETEXT"
    }

    OnceTrigger {
        body: map.model_67
    }

    PushTrigger {
        brush: map.model_68
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.5
        mins: Qt.vector3d(5.28, -3.96, 15.68)
        maxs: Qt.vector3d(7.92, -2.64, 18.88)
    }

    OnceTrigger {
        body: map.model_69
        target: "SWIMTEXT"
    }

    Render {
        targetname: "swimupon"
        target: "holo2"
        position: Qt.vector3d(9.96, -2.8, 17.76)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        rendercolor: "#000000"
    }

    Render {
        targetname: "swimupoff"
        target: "holo2"
        position: Qt.vector3d(9.6, -2.8, 17.76)
        rendermode: 2
        renderamt: 0
        renderfx: 6
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "kickupmm"
        position: Qt.vector3d(9.24, -2.8, 17.76)
        targets: [{ name: "kickup", delay: 0 }, { name: "swimupoff", delay: 3.5 }, { name: "swimupon", delay: 0 }]
    }

    InfoDecal {
        position: Qt.vector3d(-9.23, -1.24, 15.96)
        source: "decals/_ammo.png"
    }

    Message {
        targetname: "WEAPONTEXT"
        position: Qt.vector3d(-9.28, -0.96, 12.48)
        message: "HZWEAPON"
    }

    Message {
        targetname: "HZFIRETEXT"
        position: Qt.vector3d(-6.72, -0.96, 19.52)
        message: "HZFIREWEAP"
    }

    Message {
        targetname: "SWIMTEXT"
        position: Qt.vector3d(4.8, -3.2, 16.64)
        message: "HZSWIM"
    }

    Illusionary {
        body: map.model_70
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_71
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_72
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 21.56)
        source: "decals/_capsb.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 21.44)
        source: "decals/_capsr.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 21.32)
        source: "decals/_capse.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 21.2)
        source: "decals/_capsa.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 21.08)
        source: "decals/_capsk.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 20.94)
        source: "decals/_capsa.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 20.8)
        source: "decals/_capsb.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 20.68)
        source: "decals/_capsl.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 20.56)
        source: "decals/_capse.png"
    }

    PathCorner {
        targetname: "rat1"
        target: "rat101"
        position: Qt.vector3d(-9.44, -3.24, 22.92)
    }

    PathCorner {
        targetname: "rat101"
        target: "rat102"
        position: Qt.vector3d(-6.48, -3.24, 23.56)
    }

    PathCorner {
        targetname: "rat102"
        target: "rat103"
        position: Qt.vector3d(-3.52, -3.24, 22.32)
    }

    PathCorner {
        targetname: "rat2"
        target: "rat201"
        position: Qt.vector3d(-3.12, -3.24, 24.6)
    }

    PathCorner {
        targetname: "rat201"
        target: "rat202"
        position: Qt.vector3d(-3.28, -3.24, 22.64)
    }

    PathCorner {
        targetname: "rat202"
        target: "rat203"
        position: Qt.vector3d(-2.72, -3.24, 20.76)
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 19.56)
        source: "decals/_capsb.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 19.44)
        source: "decals/_capsr.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 19.32)
        source: "decals/_capse.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 19.2)
        source: "decals/_capsa.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 19.08)
        source: "decals/_capsk.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 18.94)
        source: "decals/_capsa.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 18.8)
        source: "decals/_capsb.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 18.68)
        source: "decals/_capsl.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 18.56)
        source: "decals/_capse.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 19.68)
        source: "decals/_capsn.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.32, -1.48, 19.8)
        source: "decals/_capsu.png"
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-11, -1.51, 12.18)
    }

    Mp5clipItem {
        position: Qt.vector3d(-10.8, -1.51, 12.24)
    }

    InfoLandmark {
        targetname: "t0a0b12"
        position: Qt.vector3d(-8.32, -0.76, 9.84)
    }

    ChangeLevelTrigger {
        body: map.model_73
        nextMap: "t0a0b1"
        landmark: "t0a0b12"
        spawnflags: 2
    }
}
