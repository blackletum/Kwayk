import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Power Up"
    chaptertitle: "C2A1TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a1/maps/lightmap.png")
    }

    Assets.C2a1_map {
        id: map
    }

    Assets.C2a1_map_hull0 {
        id: hull
    }

    Assets.C2a1_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a1/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(4.32, 0.4, -3.68)
        eulerRotation: Qt.vector3d(0, 127, 0)
    }

    InfoLandmark {
        targetname: "c1a4-c2a1"
        position: Qt.vector3d(12.64, 0.64, -1.12)
    }

    Headcrab {
        targetname: "herdcrab1"
        position: Qt.vector3d(-0.16, -1.12, 9.44)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 128
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Friction {
        body: map.model_3
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-14.32, -1.92, 5.2)
        maxs: Qt.vector3d(-13.44, -1.91, 7.48)
    }

    Friction {
        body: map.model_4
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-15.36, -1.92, 6.28)
        maxs: Qt.vector3d(-14.48, -1.91, 8.56)
    }

    Friction {
        body: map.model_5
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-15.36, -1.92, 5.6)
        maxs: Qt.vector3d(-15.04, -1.91, 6.4)
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.76, -1.28, 6.72)
        message: "ambience/drips.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    Headcrab {
        targetname: "pipecrabs1"
        position: Qt.vector3d(-13.68, 0.79, 11.64)
        eulerRotation: Qt.vector3d(0, -86, 0)
    }

    Headcrab {
        targetname: "pipecrabs1"
        position: Qt.vector3d(-13.68, 0.79, 10.72)
        eulerRotation: Qt.vector3d(0, -123, 0)
    }

    Friction {
        body: map.model_6
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-15.36, -1.92, 9.41)
        maxs: Qt.vector3d(-14.48, -1.91, 11.39)
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.68, -0.96, -2.56)
        message: "ambience/industrial4.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.68, -0.96, 0.64)
        message: "ambience/industrial4.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    Friction {
        body: map.model_7
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-13.36, -1.92, -0.96)
        maxs: Qt.vector3d(-12.48, -1.91, 0.24)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Friction {
        body: map.model_10
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-11.12, -1.92, 14.08)
        maxs: Qt.vector3d(-10.24, -1.91, 15.28)
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.52, -0.96, 11.76)
        message: "ambience/industrial4.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    TrackChange {
        body: map.model_11
        targetname: "trackch"
        eulerRotation: Qt.vector3d(0, 0, 0)
        toptrack: "track01"
        bottomtrack: "tracks01"
        train: "train"
        angle: 90
        speed: 25
        movesnd: 1
        stopsnd: 1
        volume: 1
        spawnflags: 16
        mins: Qt.vector3d(-1.28, -0.16, -1.44)
        maxs: Qt.vector3d(1.28, 0, 1.44)
    }

    PathTrack {
        targetname: "track02"
        target: "track03"
        position: Qt.vector3d(3.04, 0, 0)
        spawnflags: 1
    }

    PathTrack {
        targetname: "tracks03"
        target: "tracks04"
        position: Qt.vector3d(0.64, 0, -10.24)
    }

    PathTrack {
        targetname: "track03"
        position: Qt.vector3d(0.16, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-5.79, 0.32, 4.52)
        source: "decals/_water1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.88, 0.32, 3.64)
        source: "decals/_water3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.74, 0.96, 5.12)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.82, 1.1, 5.12)
        source: "decals/_drip3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.55, -1.53, 11.99)
        source: "decals/_dent3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.39, -1.52, 14.79)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -0.88, 3.35)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.33, 0.73)
        source: "decals/_moss001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.28, 0.48)
        source: "decals/_moss004.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.27, 0.32)
        source: "decals/_moss002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.27, -2.85)
        source: "decals/_moss002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.36, -2.69)
        source: "decals/_moss004.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.33, -2.44)
        source: "decals/_moss001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.4, -1.92, 1.08)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.44, -0.84, 10.88)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.04, 0.97, 9.11)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.04, 0.4, 8.67)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.88, 0.96, 8.21)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.47, 0.96, 7.69)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-1.15, 0.96, 7.96)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.62, 2.91, 8.14)
        source: "decals/_water1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.62, 2.91, 9.11)
        source: "decals/_water3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.32, 2.6, 0.22)
        source: "decals/_med%23s0.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.32, 2.61, -0.02)
        source: "decals/_med%23s4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.25, 2.62, -4.32)
        source: "decals/_med%23s0.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.02, 2.62, -4.32)
        source: "decals/_med%23s4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.24, 2.63, -4.32)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.32, 2.61, -0.28)
        source: "decals/_med%23s7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-2.81, 4.32, -2.58)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.69, 4.31, 0.75)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.7, 3.21, 3.32)
        source: "decals/_crack1.png"
    }

    AlienSlave {
        position: Qt.vector3d(-12.16, -1.92, 12.96)
        eulerRotation: Qt.vector3d(0, -5, 0)
    }

    PathTrack {
        targetname: "tracks02"
        target: "tracks03"
        position: Qt.vector3d(0, 0, -8.96)
    }

    EnvSound {
        position: Qt.vector3d(0.48, 1.28, 0)
        radius: 5.12
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-3.92, 1.28, 3.92)
        radius: 0.8
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(4.56, 1.28, -3.92)
        radius: 0.8
        roomtype: 23
    }

    InfoDecal {
        position: Qt.vector3d(-15.36, -0.84, 4.72)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.36, -0.68, 6.24)
        source: "decals/_rust002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.44, -0.87, 7.44)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.84, 0.13, 10.24)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.53, 0.13, 10.24)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.52, 0.3, 12.32)
        source: "decals/_rust002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.83, 0.3, 12.32)
        source: "decals/_rust001.png"
    }

    AlienSlave {
        targetname: "slaverush_slave"
        position: Qt.vector3d(-10.56, -0.16, 8.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 128
    }

    InfoDecal {
        position: Qt.vector3d(-0.8, 2.89, 7.68)
        source: "decals/_water2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.16, 2.89, 7.68)
        source: "decals/_water2.png"
    }

    RotatingDoor {
        body: map.model_12
        targetname: "trkdoor"
        position: Qt.vector3d(-1.48, 1.44, 7.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 120
        wait: -1
        movesnd: 9
    }

    RotatingDoor {
        body: map.model_13
        targetname: "trkdoor"
        position: Qt.vector3d(-2.36, 1.44, 7.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 120
        wait: -1
        dmg: 50
        movesnd: 9
    }

    OnceTrigger {
        body: map.model_14
        target: "trkdoor"
    }

    InfoDecal {
        position: Qt.vector3d(-3.7, 3.21, 3.32)
        source: "decals/_crack1.png"
    }

    EnvSound {
        position: Qt.vector3d(-3.92, 1.28, 3.92)
        radius: 0.8
        roomtype: 23
    }

    EnvSound {
        position: Qt.vector3d(-1.36, 2.96, 4.8)
        radius: 1.28
    }

    InfoDecal {
        position: Qt.vector3d(3.26, 1.3, 3.16)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.28, 1.3, 3.2)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.07, 0.75, 3.16)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.22, 0.82, 3.16)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.11, 0.93, 3.04)
        source: "decals/_blood6.png"
    }

    Button {
        body: map.model_15
        targetname: "poweron"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.05
        lip: 0.1
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(4.46, 2.28, 5.12)
        maxs: Qt.vector3d(4.48, 2.6, 5.76)
    }

    RotatingDoor {
        body: map.model_16
        target: "trackch"
        position: Qt.vector3d(3.07, 1.07, 3.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 55
        speed: 50
        wait: 2
        movesnd: 1
        stopsnd: 6
        spawnflags: 424
    }

    AmbientGeneric {
        position: Qt.vector3d(2.46, 1.28, 6.17)
        message: "ambience/dronemachine2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    Gargantua {
        targetname: "garg"
        position: Qt.vector3d(-6.88, 0, 0)
        eulerRotation: Qt.vector3d(0, -90, 0)
        triggerCondition: 4
        triggerTarget: "gargbeams_mm"
        spawnflags: 4
    }

    Ladder {
        brush: map.model_17
        mins: Qt.vector3d(-1.88, -1.12, 8.84)
        maxs: Qt.vector3d(-1.86, 0.96, 9.08)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_20
        targetname: "cavein3_light"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 50
        mins: Qt.vector3d(-2.12, 0, 9.76)
        maxs: Qt.vector3d(-2.08, 3.2, 10.56)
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
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_24
        nextMap: "c1a4j"
        landmark: "c1a4-c2a1"
    }

    ChangeLevelTrigger {
        body: map.model_25
        nextMap: "c2a2"
        landmark: "c2a1-c2a2"
    }

    InfoLandmark {
        targetname: "c2a1-c2a2"
        position: Qt.vector3d(16.64, 1.12, -20.16)
    }

    PathTrack {
        targetname: "tracks04"
        target: "tracks05"
        position: Qt.vector3d(1.92, 0, -10.88)
    }

    PathTrack {
        targetname: "tracks05"
        target: "tracks06"
        position: Qt.vector3d(5.92, 0, -10.88)
        message: "crate_barrier"
    }

    PathTrack {
        targetname: "tracks06"
        target: "tracks07"
        position: Qt.vector3d(14.72, 0, -10.88)
    }

    PathTrack {
        targetname: "tracks07"
        target: "tracks08"
        position: Qt.vector3d(16, 0, -11.52)
    }

    PathTrack {
        targetname: "tracks08"
        target: "tracks09"
        position: Qt.vector3d(16.64, 0, -12.8)
    }

    PathTrack {
        targetname: "tracks09"
        target: "tracks10"
        position: Qt.vector3d(16.64, 0, -23.68)
    }

    InfoDecal {
        position: Qt.vector3d(1.01, 4.32, -3.68)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.76, 4.21, -2.5)
        source: "decals/_crack2.png"
    }

    Pushable {
        body: map.model_26
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_27
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_28
        mins: Qt.vector3d(-0.23, -0.16, -0.23)
        maxs: Qt.vector3d(0.23, 0.16, 0.23)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-2.32, 0.96, 7.81)
        maxs: Qt.vector3d(-2.06, 1, 8.06)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-2.03, 0.96, 7.39)
        maxs: Qt.vector3d(-1.21, 1, 8.21)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-1.96, 0.97, 7.71)
        maxs: Qt.vector3d(-1.8, 1.95, 8.01)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-2.56, 1.12, 7.68)
        maxs: Qt.vector3d(-1.2, 1.96, 7.72)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-2.56, 1.4, 7.6)
        maxs: Qt.vector3d(-1.12, 2.28, 7.64)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-1.6, 0.96, 7.64)
        maxs: Qt.vector3d(-1.44, 2.12, 7.68)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-2.56, 1.12, 7.6)
        maxs: Qt.vector3d(-1.28, 1.92, 7.64)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-2.56, 0.96, 7.64)
        maxs: Qt.vector3d(-1.96, 1.54, 7.68)
    }

    PathTrack {
        targetname: "tracks10"
        target: "tracks11"
        position: Qt.vector3d(17.28, 0, -24.96)
    }

    PathTrack {
        targetname: "tracks11"
        target: "tracks12"
        position: Qt.vector3d(18.56, 0, -25.6)
    }

    PathTrack {
        targetname: "tracks12"
        target: "tracks13"
        position: Qt.vector3d(23.68, 0, -25.6)
    }

    Headcrab {
        targetname: "herdcrab2"
        position: Qt.vector3d(-0.8, -1.12, 12.16)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 128
    }

    Headcrab {
        targetname: "herdcrab3"
        position: Qt.vector3d(0.32, -1.12, 11.04)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 128
    }

    Headcrab {
        targetname: "herdcrab4"
        position: Qt.vector3d(-0.96, -1.12, 11.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 128
    }

    OnceTrigger {
        body: map.model_37
        target: "herdcrabs"
    }

    Barney {
        targetname: "barney_dying"
        position: Qt.vector3d(-0.46, 0.96, 4.72)
        eulerRotation: Qt.vector3d(0, 150, 0)
    }

    InfoDecal {
        position: Qt.vector3d(0.87, 0.96, 5.6)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.58, 0.96, 4.87)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.93, 0.96, 5.37)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.18, 1.34, 4.3)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.42, 0.96, 4.56)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(1.02, 0.96, 5.92)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.79, 0.96, 4.37)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.44, 1.38, 4.48)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.64, 0.96, 4.56)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.08, 1, 4.48)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.96, 0.96, 4.73)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.49, 0.96, 5.4)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.25, 1.58, 3.75)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.24, 1.88, 5.16)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.98, -1.92, -2.91)
        source: "decals/_bigblood2.png"
    }

    ScriptedSequence {
        targetname: "herdcrabs"
        position: Qt.vector3d(-2.08, -1.92, 16.64)
        entity: "herdcrab3"
        moveTo: 2
        radius: 5.12
        angle: 103
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "herdcrabs"
        position: Qt.vector3d(-2.88, -1.92, 17.44)
        entity: "herdcrab2"
        moveTo: 2
        radius: 5.12
        angle: 66
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "herdcrabs"
        position: Qt.vector3d(-2.72, -1.92, 16)
        entity: "herdcrab1"
        moveTo: 2
        radius: 5.12
        angle: 94
        spawnflags: 96
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.68, -1.12, 17.28)
        message: "ambience/drips.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    Friction {
        body: map.model_42
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-2.48, -1.92, 15.6)
        maxs: Qt.vector3d(-1.6, -1.91, 16.8)
    }

    Headcrab {
        position: Qt.vector3d(-7.52, -0.48, 15.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Friction {
        body: map.model_43
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-4.32, -1.92, 16.72)
        maxs: Qt.vector3d(-3.44, -1.91, 17.92)
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.76, -0.96, 14.56)
        message: "ambience/industrial4.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    InfoDecal {
        position: Qt.vector3d(-5.75, -1.44, 14.08)
        source: "decals/_water3.png"
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "herdcrabs"
        position: Qt.vector3d(-4, -1.92, 16.48)
        entity: "herdcrab4"
        moveTo: 2
        radius: 5.12
        angle: 58
        spawnflags: 96
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-8.08, -1.59, 14.08)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.55, -1.53, 15.68)
        source: "decals/_drip2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.43, -1.36, 15.68)
        source: "decals/_drip4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.86, -1.36, 15.68)
        source: "decals/_drip4.png"
    }

    Spark {
        position: Qt.vector3d(-8.96, -0.96, 15.56)
    }

    AmbientGeneric {
        position: Qt.vector3d(-10.4, -1.28, 14.4)
        message: "ambience/drips.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    Friction {
        body: map.model_48
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-8.16, -1.92, 14.32)
        maxs: Qt.vector3d(-7.28, -1.91, 15.52)
    }

    Breakable {
        body: map.model_49
        targetname: "cavein3_sound3"
        target: "ammo3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        mins: Qt.vector3d(-0.32, -1.28, 7.68)
        maxs: Qt.vector3d(0.64, 0, 8.64)
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 18
        spawnflags: 256
        mins: Qt.vector3d(-0.96, -1.28, 7.84)
        maxs: Qt.vector3d(-0.32, -0.16, 8.48)
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 7
        spawnflags: 256
        mins: Qt.vector3d(-1.6, -1.28, 7.84)
        maxs: Qt.vector3d(-0.96, -0.64, 8.48)
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ScriptedSequence {
        position: Qt.vector3d(-0.46, 0.96, 4.72)
        entity: "barney_dying"
        idle: "dying_barneyidle"
        moveTo: 4
        radius: 5.12
        angle: 150
        spawnflags: 40
    }

    OnceTrigger {
        body: map.model_54
        targetname: "dying_trig"
        target: "dying_sent"
        delay: 2
    }

    MultiManager {
        targetname: "battlemm"
        position: Qt.vector3d(-2.76, 1.74, 0)
        targets: [{ name: "pillar2", delay: 2.9 }, { name: "pillar", delay: 2.9 }, { name: "smash", delay: 8.6 }, { name: "throw", delay: 12.6 }, { name: "battle", delay: 0 }]
    }

    MultiManager {
        targetname: "throwgruntmm"
        position: Qt.vector3d(-2.08, 0.68, -0.04)
        targets: [{ name: "pillar3", delay: 0.2 }, { name: "throwgrunt", delay: 0 }]
    }

    Breakable {
        body: map.model_55
        targetname: "hipipecrabs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-13.92, 0.68, 10.48)
        maxs: Qt.vector3d(-13.44, 0.72, 11.92)
    }

    MonsterJumpTrigger {
        body: map.model_56
        movedir: Qt.vector3d(-0.8746, 0, -0.4848)
    }

    OnceTrigger {
        body: map.model_57
        targetname: "cavein1_mm_triga"
        target: "cavein1_mm"
        killtarget: "cavein1_mm_trigb"
    }

    Spark {
        position: Qt.vector3d(-11.32, -0.04, -0.88)
    }

    MonsterJumpTrigger {
        body: map.model_58
        movedir: Qt.vector3d(-0.866, 0, 0.5)
    }

    OnceTrigger {
        body: map.model_59
        target: "hipipecrabs"
    }

    Glow {
        position: Qt.vector3d(-2.48, 2.64, 8)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#a0aac8"
    }

    Glow {
        position: Qt.vector3d(-0.32, 3.04, 7.76)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#a0aac8"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(0.56, 3.04, 9.92)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#a0aac8"
        spawnflags: 1
    }

    Glow {
        position: Qt.vector3d(-0.96, 0.76, 8.6)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-0.28, 0.76, 9.92)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
        spawnflags: 1
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-0.28, 0.76, 11.84)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_60
        target: "slaverush"
    }

    ScriptedSequence {
        targetname: "slaverush"
        position: Qt.vector3d(-8.64, 0, 5.92)
        entity: "slaverush_slave"
        moveTo: 2
        radius: 5.12
        angle: 270
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "slaverush"
        position: Qt.vector3d(-12, 0, 6.4)
        entity: "slaverush_slave_a"
        moveTo: 2
        radius: 5.12
        angle: 270
        spawnflags: 2
    }

    AlienSlave {
        targetname: "slaverush_slave_a"
        position: Qt.vector3d(-8.48, -0.64, 7.84)
        eulerRotation: Qt.vector3d(0, 154, 0)
        spawnflags: 128
    }

    Glow {
        position: Qt.vector3d(-11.32, -0.04, 0.96)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-11.32, -0.04, -2.88)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-14.28, -0.04, -2.88)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-14.28, -0.04, -0.96)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingButton {
        body: map.model_78
        target: "transformer_gr/red"
        position: Qt.vector3d(-24.18, 0.74, 12.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 80
        speed: 50
        wait: -1
        sounds: 21
        spawnflags: 66
        mins: Qt.vector3d(-0.02, -0.02, -0.09)
        maxs: Qt.vector3d(0.26, 0.02, 0.09)
    }

    MultiManager {
        targetname: "transformer_gr/red"
        position: Qt.vector3d(-23.64, 1.2, 12.48)
        targets: [{ name: "quickbeam2_big_mm", delay: 0 }, { name: "track02", delay: 0 }, { name: "poweron", delay: 0 }, { name: "quickbeam_mm", delay: 0 }, { name: "miscbeams", delay: 1 }, { name: "scarebeam3#1", delay: 2.8 }, { name: "scarebeam3", delay: 2.6 }, { name: "scarebeam2#1", delay: 1.2 }, { name: "scarebeam2", delay: 1 }, { name: "scarebeam1#3", delay: 1.8 }, { name: "scarebeam1#2", delay: 1.6 }, { name: "scarebeam1#1", delay: 1.2 }, { name: "scarebeam1", delay: 1 }, { name: "gr/red_button", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.16, 0.48, 9.28)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-22.4, 0.48, 9.28)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    Spark {
        position: Qt.vector3d(-18.48, 0.4, 6.64)
    }

    Spark {
        position: Qt.vector3d(-19.04, 0.24, 7.04)
    }

    Laser {
        targetname: "gargbeams"
        position: Qt.vector3d(-22.56, 1.92, 8.8)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/laserbeam.png"
        endFrames: 1
        laserTarget: "garg"
        damage: 600
        width: 25
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#090282"
        spawnflags: 32
    }

    Laser {
        targetname: "gargbeams"
        position: Qt.vector3d(-20, 1.92, 9.76)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "garg"
        damage: 600
        width: 25
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#090282"
        spawnflags: 32
    }

    Laser {
        targetname: "gargbeams"
        position: Qt.vector3d(-19.8, 2.64, 8.96)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "garg"
        damage: 600
        width: 25
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#090282"
        spawnflags: 32
    }

    Laser {
        targetname: "gargbeams"
        position: Qt.vector3d(-22.76, 2.64, 9.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "garg"
        damage: 600
        width: 25
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#090282"
        spawnflags: 32
    }

    Laser {
        targetname: "scarebeam1"
        position: Qt.vector3d(-23.36, 2.64, 9.98)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "target1"
        damage: 100
        width: 25
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#090282"
        spawnflags: 32
    }

    InfoTarget {
        targetname: "target1"
        position: Qt.vector3d(-24.08, 0.8, 12.96)
        spawnflags: 32
    }

    Laser {
        targetname: "scarebeam2"
        position: Qt.vector3d(-23.28, 2.32, 10.08)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "target2"
        damage: 100
        width: 25
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#090282"
        spawnflags: 32
    }

    InfoTarget {
        targetname: "target2"
        position: Qt.vector3d(-21.76, 0.64, 12.72)
        spawnflags: 32
    }

    Laser {
        targetname: "scarebeam3"
        position: Qt.vector3d(-23.2, 2.32, 10.08)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "target3"
        damage: 100
        width: 25
        noiseAmplitude: 250
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#090282"
        spawnflags: 32
    }

    InfoTarget {
        targetname: "target2"
        position: Qt.vector3d(-19.36, 0.64, 12.72)
        spawnflags: 32
    }

    Glow {
        position: Qt.vector3d(4.8, 2.48, -10.88)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(11.84, 2.48, -10.88)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(16.64, 2.48, -18.24)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(21.44, 2.48, -25.6)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(0, 2.48, -6.08)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(0, 2.96, -3.84)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#8c7878"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-3.84, 2.96, 0)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#8c7878"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-21.2, 3.28, 4.8)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#8c7878"
        renderfx: 14
    }

    RotatingDoor {
        body: map.model_79
        targetname: "crate_barrier"
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 22
        speed: 300
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 2
    }

    RotatingDoor {
        body: map.model_80
        targetname: "crate_barrier"
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 22
        speed: 300
        wait: -1
        movesnd: 1
        stopsnd: 6
    }

    Mp5clipItem {
        position: Qt.vector3d(4.08, 1.44, 5.68)
    }

    ScriptedSequence {
        targetname: "miscbeams"
        target: "gargbeams_mm"
        position: Qt.vector3d(-21.28, -0.32, 9.12)
        entity: "monster_gargantua"
        radius: 2.56
        angle: 0
        spawnflags: 96
    }

    Spark {
        position: Qt.vector3d(-18.4, 1.76, 6.88)
    }

    InfoTarget {
        targetname: "quickbeam2a"
        position: Qt.vector3d(-22.8, 2.64, 8.96)
        spawnflags: 32
    }

    InfoTarget {
        targetname: "quickbeam1b"
        position: Qt.vector3d(-19.52, 0.88, 6.64)
        spawnflags: 32
    }

    InfoTarget {
        targetname: "quickbeam2b"
        position: Qt.vector3d(-18.32, 1.68, 8)
        spawnflags: 32
    }

    HealthCharger {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-12.24, -1.6, 9.28)
        maxs: Qt.vector3d(-11.92, -1.12, 9.36)
    }

    Beam {
        targetname: "quickbeam2"
        position: Qt.vector3d(-21.76, 2.08, 7.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "quickbeam1a"
        lightningEnd: "quickbeam1b"
        life: 0
        strikeTime: 0
        boltWidth: 20
        noiseAmplitude: 200
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#090282"
        spawnflags: 34
    }

    InfoTarget {
        targetname: "quickbeam1a"
        position: Qt.vector3d(-22.8, 2.08, 8.64)
        spawnflags: 32
    }

    Beam {
        targetname: "quickbeam1"
        position: Qt.vector3d(-21.76, 2.08, 8.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "quickbeam2a"
        lightningEnd: "quickbeam2b"
        life: 0
        strikeTime: 0
        boltWidth: 20
        noiseAmplitude: 200
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#090282"
        spawnflags: 34
    }

    AmbientGeneric {
        targetname: "quickbeam1"
        position: Qt.vector3d(-18.4, 1.6, 7.84)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "quickbeam2"
        position: Qt.vector3d(-19.52, 0.8, 6.56)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    MultiManager {
        targetname: "quickbeam_mm"
        position: Qt.vector3d(-21.28, 1.2, 8.16)
        targets: [{ name: "quickbeam2#1", delay: 1.7 }, { name: "quickbeam1#1", delay: 1.1 }, { name: "quickbeam_mm_a", delay: 0 }, { name: "quickbeam2", delay: 1.6 }, { name: "quickbeam1", delay: 1 }]
    }

    MultiManager {
        targetname: "quickbeam_mm_a"
        position: Qt.vector3d(-21.28, 1.2, 7.64)
        targets: [{ name: "quickbeam_mm", delay: 4 }]
    }

    MonsterClip {
        body: map.model_82
    }

    MonsterClip {
        body: map.model_83
    }

    MonsterClip {
        body: map.model_84
    }

    MonsterClip {
        body: map.model_85
    }

    MonsterClip {
        body: map.model_86
    }

    MonsterClip {
        body: map.model_87
    }

    MonsterClip {
        body: map.model_88
    }

    MonsterClip {
        body: map.model_89
    }

    MonsterClip {
        body: map.model_90
    }

    MonsterClip {
        body: map.model_91
    }

    MonsterClip {
        body: map.model_92
    }

    MonsterClip {
        body: map.model_93
    }

    MonsterClip {
        body: map.model_94
    }

    PathTrack {
        targetname: "tracks01"
        target: "tracks02"
        position: Qt.vector3d(0, 0, 0.16)
    }

    PathTrack {
        targetname: "tracks01"
        target: "tracks02"
        position: Qt.vector3d(0, 0, -2.88)
    }

    Breakable {
        body: map.model_95
        targetname: "cavein1_ceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-10.56, 1.12, 9.92)
        maxs: Qt.vector3d(-8.32, 1.28, 10.24)
    }

    Breakable {
        body: map.model_96
        targetname: "cavein1_ceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(-10.56, 1.12, 10.4)
        maxs: Qt.vector3d(-8.48, 1.28, 10.72)
    }

    Door {
        body: map.model_97
        targetname: "cavein1_ceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 3.5
        lip: -1.28
        wait: 4
        dmg: 10000
        stopsnd: 4
        spawnflags: 33
        mins: Qt.vector3d(-11.2, -1.92, 9.23)
        maxs: Qt.vector3d(-8.35, 0.16, 10.87)
    }

    Shake {
        targetname: "cavein1_rumble"
        position: Qt.vector3d(-12.16, 0.32, 7.68)
        amplitude: 12
        frequency: 128
        duration: 1
        radius: 5
        spawnflags: 1
    }

    MultiManager {
        targetname: "cavein1_mm"
        position: Qt.vector3d(-12.8, 0.32, 7.68)
        targets: [{ name: "cavein1_extra2", delay: 8 }, { name: "cavein1_extra1", delay: 5 }, { name: "cavein1_rumble2", delay: 1.6 }, { name: "cavein1_pipes", delay: 0.7 }, { name: "cavein1_sound3", delay: 0.7 }, { name: "cavein1_ceil", delay: 0.7 }, { name: "cavein1_rumble", delay: 0.5 }, { name: "cavein1_sound2", delay: 0.5 }, { name: "cavein1_sound1", delay: 0 }]
    }

    Breakable {
        body: map.model_98
        targetname: "cavein1_ceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.88, 1.28, 9.28)
        maxs: Qt.vector3d(-8, 2.56, 10.88)
    }

    AmbientGeneric {
        targetname: "cavein1_sound1"
        position: Qt.vector3d(-12.48, 0.32, 7.68)
        message: "garg/gar_alert2.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_sound2"
        position: Qt.vector3d(-12.48, 0.32, 8)
        message: "garg/gar_stomp1.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_sound3"
        position: Qt.vector3d(-9.44, 0.96, 9.76)
        message: "debris/bustconcrete2.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_sound3"
        position: Qt.vector3d(-9.44, 0.96, 10.24)
        message: "debris/metal2.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "cavein1_sound3"
        position: Qt.vector3d(-9.76, 0.96, 10.08)
        message: "debris/metal6.wav"
        soundLength: 0.4
        health: 10
        spawnflags: 56
    }

    Wall {
        body: map.model_99
        targetname: "cavein1_pipe1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_100
        targetname: "cavein1_pipe1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Render {
        targetname: "cavein1_pipes"
        target: "cavein1_pipe1"
        position: Qt.vector3d(-9.04, 0.64, 10.32)
        rendermode: 4
        renderamt: 255
        renderfx: 0
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "cavein1_pipes"
        position: Qt.vector3d(-9.12, 0.88, 10.56)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 7
        spawnflags: 18
    }

    Shake {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-8.96, -0.88, 9.76)
        amplitude: 8
        frequency: 64
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-9.2, -0.88, 9.76)
        message: "debris/concrete1.wav"
        soundLength: 0.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-9.2, -0.88, 10)
        message: "debris/concrete2.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-8.96, -0.88, 10)
        message: "debris/concrete3.wav"
        soundLength: 0.5
        health: 10
        spawnflags: 49
    }

    Breakable {
        body: map.model_101
        targetname: "cavein1_extra1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.32, 1.52, 9.44)
        maxs: Qt.vector3d(-8.72, 2.4, 10.56)
    }

    Breakable {
        body: map.model_102
        targetname: "cavein1_extra2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        mins: Qt.vector3d(-9.28, 1.44, 9.28)
        maxs: Qt.vector3d(-8, 1.6, 10.08)
    }

    Breakable {
        body: map.model_103
        targetname: "cavein1_extra2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(-9.44, 1.44, 9.84)
        maxs: Qt.vector3d(-8, 1.6, 10.56)
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-9.2, -0.88, 10.24)
        message: "doors/doorstop1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 49
    }

    Explosion {
        targetname: "cavein1_extra2"
        position: Qt.vector3d(-8.8, 1.6, 9.76)
        magnitude: 40
    }

    MultiManager {
        targetname: "cavein2_mm"
        position: Qt.vector3d(-10, -1.6, 14.48)
        targets: [{ name: "cavein2_sound4#2", delay: 9.5 }, { name: "cavein2_sound3#2", delay: 8 }, { name: "cavein2_sound4#1", delay: 6.5 }, { name: "cavein2_sound3#1", delay: 5 }, { name: "cavein2_sound4", delay: 3.5 }, { name: "cavein2_sound3", delay: 2 }, { name: "cavein2_ceil", delay: 0.7 }, { name: "cavein2_rumble", delay: 0.5 }, { name: "cavein2_sound2", delay: 0.5 }, { name: "cavein2_sound1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "cavein2_sound1"
        position: Qt.vector3d(-9.68, -1.6, 14.48)
        message: "garg/gar_alert2.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein2_sound2"
        position: Qt.vector3d(-9.68, -1.6, 14.8)
        message: "garg/gar_stomp1.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "cavein2_rumble"
        position: Qt.vector3d(-9.36, -1.6, 14.48)
        amplitude: 12
        frequency: 128
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Breakable {
        body: map.model_104
        targetname: "cavein2_ceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.6, -0.16, 14.08)
        maxs: Qt.vector3d(-7.68, 0.16, 15.68)
    }

    OnceTrigger {
        body: map.model_105
        target: "cavein2_mm"
    }

    AmbientGeneric {
        targetname: "cavein2_sound3"
        position: Qt.vector3d(-9.68, -1.6, 14.16)
        message: "garg/gar_step1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein2_sound4"
        position: Qt.vector3d(-10, -1.6, 14.16)
        message: "garg/gar_step2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "cavein2_sound3"
        position: Qt.vector3d(-9.68, -1.6, 14)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "cavein2_sound4"
        position: Qt.vector3d(-10, -1.6, 14)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_106
        target: "cavein3_mm"
        killtarget: "gman"
    }

    Breakable {
        body: map.model_107
        targetname: "cavein3_light"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(0.48, 3.07, 9.6)
        maxs: Qt.vector3d(0.64, 3.12, 10.24)
    }

    Explosion {
        targetname: "cavein3_light"
        position: Qt.vector3d(0.32, 3.2, 9.92)
        magnitude: 50
    }

    MultiManager {
        targetname: "cavein3_mm"
        position: Qt.vector3d(-0.56, 1.28, 12.96)
        targets: [{ name: "cavein3_pain#1", delay: 1.5 }, { name: "cavein3_pain", delay: 1 }, { name: "cavein3_sound7#1", delay: 8 }, { name: "cavein3_sound6#1", delay: 6.5 }, { name: "cavein3_sound7", delay: 5 }, { name: "cavein3_sound6", delay: 3.5 }, { name: "cavein3_sound5", delay: 3.2 }, { name: "cavein3_sound4", delay: 2 }, { name: "cavein3_sound3", delay: 1.6 }, { name: "cavein3_sound2", delay: 0.5 }, { name: "cavein3_light", delay: 0.7 }, { name: "cavein3_rumble", delay: 0.5 }, { name: "cavein3_sound1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "cavein3_sound1"
        position: Qt.vector3d(-0.24, 1.28, 12.64)
        message: "garg/gar_alert2.wav"
        soundLength: 2.5
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein3_sound2"
        position: Qt.vector3d(-0.24, 1.28, 12.96)
        message: "garg/gar_stomp1.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "cavein3_rumble"
        position: Qt.vector3d(0.08, 1.28, 12.64)
        amplitude: 12
        frequency: 128
        duration: 1
        radius: 5
        spawnflags: 1
    }

    LightSpot {
        targetname: "cavein3_light"
        position: Qt.vector3d(0.56, 3, 9.92)
        style: 32
    }

    AmbientGeneric {
        targetname: "cavein3_sound3"
        position: Qt.vector3d(-0.24, 1.68, 12.64)
        message: "scientist/scream14.wav"
        soundLength: 0.5
        health: 6
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein3_sound4"
        position: Qt.vector3d(-0.24, 1.68, 12.96)
        message: "common/bodysplat.wav"
        soundLength: 2
        health: 5
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein3_sound5"
        position: Qt.vector3d(-0.24, 2.08, 12.96)
        message: "garg/gar_attack2.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein3_sound7"
        position: Qt.vector3d(-1.04, 2.32, 12.64)
        message: "garg/gar_step2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "cavein3_sound7"
        position: Qt.vector3d(-1.04, 2.32, 12.48)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "cavein3_sound6"
        position: Qt.vector3d(-0.72, 2.32, 12.48)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "cavein3_sound6"
        position: Qt.vector3d(-0.72, 2.32, 12.64)
        message: "garg/gar_step1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AutoTrigger {
        target: "garg_scares_ms"
        position: Qt.vector3d(35.6, 1.6, -37.04)
        triggerstate: 1
        globalstate: "c2a1_train_power"
        spawnflags: 1
    }

    MultiSource {
        targetname: "garg_scares_ms"
        position: Qt.vector3d(35.28, 1.6, -37.04)
        spawnflags: 1
    }

    MultiManager {
        targetname: "scares2_mm"
        position: Qt.vector3d(-12.4, -1.52, 11.6)
        targets: [{ name: "scares2_bellow2", delay: 6 }, { name: "scares2_bellow", delay: 0 }, { name: "scares2_sound1#2", delay: 7 }, { name: "scares2_sound2#1", delay: 5.5 }, { name: "scares2_sound1#1", delay: 4 }, { name: "scares2_sound2", delay: 2.5 }, { name: "scares2_sound1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "scares2_sound1"
        position: Qt.vector3d(-12.56, -1.52, 11.28)
        message: "garg/gar_step2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "scares2_sound1"
        position: Qt.vector3d(-12.56, -1.52, 11.12)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "scares2_sound2"
        position: Qt.vector3d(-12.24, -1.52, 11.12)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "scares2_sound2"
        position: Qt.vector3d(-12.24, -1.52, 11.28)
        message: "garg/gar_step1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "scares2_bellow"
        position: Qt.vector3d(-12.4, -1.52, 10.8)
        message: "garg/gar_idle2.wav"
        soundLength: 4.4
        health: 10
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_108
        target: "scares2_mm"
        master: "garg_scares_ms"
    }

    AmbientGeneric {
        targetname: "scares2_bellow2"
        position: Qt.vector3d(-12.4, -1.52, 10.48)
        message: "garg/gar_pain3.wav"
        soundLength: 2.2
        health: 10
        spawnflags: 49
    }

    GMan {
        targetname: "gman"
        position: Qt.vector3d(2.56, 1.28, 3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PythonItem {
        position: Qt.vector3d(-0.16, 1.12, 5.12)
    }

    ArmorCharger {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-2.56, 1.28, 5.44)
        maxs: Qt.vector3d(-2.48, 1.76, 5.76)
    }

    OnceTrigger {
        body: map.model_110
        targetname: "cavein1_mm_trigb"
        target: "cavein1_mm"
        killtarget: "cavein1_mm_triga"
    }

    Trigger {
        body: map.model_111
    }

    MonsterMaker {
        position: Qt.vector3d(-12.8, -1.6, 10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 15
        maxLiveChildren: 15
        delay: 5
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(-21.44, 0, 10.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 15
        maxLiveChildren: 15
        delay: 5
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(-1.12, -0.96, 9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 15
        maxLiveChildren: 15
        delay: 5
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(-13.92, -1.6, 3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 10
        maxLiveChildren: 15
        delay: 5
        spawnflags: 1
    }

    Breakable {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 17
        spawnflags: 256
        mins: Qt.vector3d(-24, -0.32, 7.04)
        maxs: Qt.vector3d(-23.36, 0.8, 7.68)
    }

    Breakable {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 17
        spawnflags: 256
        mins: Qt.vector3d(-24, -0.32, 6.4)
        maxs: Qt.vector3d(-23.36, 0.16, 7.04)
    }

    Healthkit {
        position: Qt.vector3d(-22.4, -0.32, 12.32)
    }

    Healthkit {
        position: Qt.vector3d(-22.72, -0.32, 12.48)
    }

    OnceTrigger {
        body: map.model_114
        target: "dying2_sent"
        delay: 2
        master: "dying2_ms"
    }

    MultiSource {
        targetname: "dying2_ms"
        position: Qt.vector3d(34.96, 1.6, -36.72)
    }

    AutoTrigger {
        target: "dying2_relay"
        position: Qt.vector3d(35.6, 1.6, -36.72)
        triggerstate: 1
        globalstate: "c2a1_train_power"
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "dying_sent"
        position: Qt.vector3d(0.32, 0.96, 4.96)
        entity: "barney_dying"
        sentence: "!BA_HUB1A"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 13.5
        spawnflags: 8
    }

    ScriptedSentence {
        targetname: "dying2_sent"
        position: Qt.vector3d(0.32, 0.96, 5.44)
        entity: "barney_dying"
        sentence: "!BA_HUB2A"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 4.1
        spawnflags: 8
    }

    RelayTrigger {
        targetname: "dying2_relay"
        target: "dying2_ms"
        position: Qt.vector3d(35.28, 1.6, -36.72)
        triggerstate: 1
        killtarget: "dying_trig"
        spawnflags: 1
    }

    WallToggle {
        body: map.model_115
        targetname: "cavein3_light"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-0.32, 0.17, 8.48)
        maxs: Qt.vector3d(0.64, 1.36, 12.2)
    }

    Breakable {
        body: map.model_116
        targetname: "cavein3_light"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        spawnflags: 160
        mins: Qt.vector3d(-0.32, 0.8, 9.2)
        maxs: Qt.vector3d(0.64, 0.96, 11.04)
    }

    RotatingDoor {
        body: map.model_117
        targetname: "cavein3_light"
        position: Qt.vector3d(0.16, 0.88, 12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 176
    }

    AutoTrigger {
        target: "restock"
        position: Qt.vector3d(35.6, 1.6, -36.4)
        triggerstate: 1
        globalstate: "c2a1_train_power"
        spawnflags: 1
    }

    MonsterMaker {
        targetname: "restock"
        position: Qt.vector3d(-4.16, -1.28, 15.84)
        eulerRotation: Qt.vector3d(0, 45, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AmbientGeneric {
        targetname: "scarebeam3"
        position: Qt.vector3d(-23.36, 0.8, 10.72)
        message: "debris/beamstart14.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "scarebeam2"
        position: Qt.vector3d(-23.36, 0.8, 11.04)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "scarebeam1"
        position: Qt.vector3d(-23.36, 0.8, 11.36)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "quickbeam1"
        position: Qt.vector3d(-20.96, 0.8, 8.16)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "quickbeam2"
        position: Qt.vector3d(-20.96, 0.8, 7.68)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gargbeams"
        position: Qt.vector3d(-21.92, 0.8, 9.6)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gargbeams"
        position: Qt.vector3d(-21.92, 0.8, 8.96)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gargbeams"
        position: Qt.vector3d(-20.48, 0.8, 8.96)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gargbeams"
        position: Qt.vector3d(-20.48, 0.8, 9.6)
        message: "debris/beamstart15.wav"
        soundLength: 1.7
        health: 10
        spawnflags: 56
    }

    RelayTrigger {
        targetname: "slave_cans"
        target: "slave_cansbreak"
        position: Qt.vector3d(-12.16, -1.6, -2.08)
        triggerstate: 1
        killtarget: "slave_cansbreak_empty"
        delay: 1
    }

    ExplosiveBarrel {
        body: map.model_118
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_119
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_120
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_121
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    AmbientGeneric {
        position: Qt.vector3d(1.12, 2.16, 10.24)
        message: "ambience/squitch.wav"
        looped: true
        health: 7
        spawnflags: 4
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.04, 0.6, 10.04)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.12, 0.64, 10.08)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.2, 0.68, 10.12)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.04, 1.72, 10.32)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.12, 1.68, 10.28)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.2, 1.64, 10.24)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.04, 2.4, 10)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.12, 2.36, 10)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.2, 2.32, 10)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein3_light"
        position: Qt.vector3d(-1.96, 2.44, 10)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 1.25
        framerate: 10
        rendermode: 5
        renderamt: 55
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "cavein3_light"
        position: Qt.vector3d(-2.08, 0.8, 10.16)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 18
    }

    Sprite {
        position: Qt.vector3d(-13.32, 1, 9.72)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-13.24, 0.96, 9.68)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-13.16, 0.92, 9.64)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "cavein3_light"
        position: Qt.vector3d(-13.2, 1.12, 9.76)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    Sprite {
        targetname: "cavein1_pipes"
        position: Qt.vector3d(-9, 0.88, 10.56)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein1_pipes"
        position: Qt.vector3d(-9.08, 0.92, 10.56)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "cavein1_pipes"
        position: Qt.vector3d(-9.16, 0.96, 10.56)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
    }

    HurtTrigger {
        body: map.model_122
        dmg: 10
        spawnflags: 2
    }

    Beam {
        position: Qt.vector3d(-3.4, 0.96, 16.84)
        source: "sprites/fire.png"
        frameCount: 15
        lightningStart: "jet1_start"
        lightningEnd: "jet1_end"
        life: 0
        strikeTime: 1
        boltWidth: 45
        noiseAmplitude: 0
        textureScroll: 55
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#f4b055"
        spawnflags: 257
    }

    InfoTarget {
        targetname: "jet1_end"
        position: Qt.vector3d(-3.4, 1.28, 17.48)
    }

    InfoTarget {
        targetname: "jet1_start"
        position: Qt.vector3d(-3.4, 0.64, 16.52)
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.4, 0.64, 16.64)
        message: "ambience/burning3.wav"
        looped: true
        health: 7
        spawnflags: 258
    }

    AlienSlave {
        position: Qt.vector3d(-0.64, 1.12, 14.4)
        eulerRotation: Qt.vector3d(0, 123, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(0.32, 1.12, 12.64)
        eulerRotation: Qt.vector3d(0, 123, 0)
        spawnflags: 1
    }

    Headcrab {
        position: Qt.vector3d(-1.44, -1.12, 9.76)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Headcrab {
        position: Qt.vector3d(-0.48, -1.12, 8.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(4.08, 1.44, 6.16)
    }

    HurtTrigger {
        body: map.model_123
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_124
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_125
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_126
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_127
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_128
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_129
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_130
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_131
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_132
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_133
        targetname: "poweron"
        dmg: 20
        damagetype: 256
        spawnflags: 2
    }

    Trigger {
        body: map.model_134
    }

    InfoLandmark {
        targetname: "c2a1c2a1b"
        position: Qt.vector3d(-14.24, -1.28, 7.36)
    }

    ChangeLevelTrigger {
        body: map.model_135
        nextMap: "c2a1b"
        landmark: "c2a1c2a1b"
    }

    PathTrack {
        targetname: "track01"
        target: "track02"
        position: Qt.vector3d(7.92, 0, 0)
    }

    MonsterClip {
        body: map.model_136
    }

    MonsterClip {
        body: map.model_137
    }

    MonsterClip {
        body: map.model_138
    }

    MonsterClip {
        body: map.model_139
    }

    MonsterClip {
        body: map.model_140
    }

    MonsterClip {
        body: map.model_141
    }

    MonsterClip {
        body: map.model_142
    }

    MonsterClip {
        body: map.model_143
    }

    MonsterClip {
        body: map.model_144
    }

    MonsterClip {
        body: map.model_145
    }

    MonsterClip {
        body: map.model_146
    }

    MonsterClip {
        body: map.model_147
    }

    MonsterClip {
        body: map.model_148
    }

    HumanGrunt {
        position: Qt.vector3d(-3.2, -0.01, 0.92)
        eulerRotation: Qt.vector3d(0, 109, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-3.01, -0.01, -0.98)
        eulerRotation: Qt.vector3d(0, 109, 0)
    }

    MultipleTrigger {
        body: map.model_149
        target: "poweroff_wav"
        wait: 5
    }

    Button {
        body: map.model_150
        targetname: "poweron"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.05
        lip: 0.1
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-24.32, 1.64, 11.84)
        maxs: Qt.vector3d(-24.3, 1.96, 12.48)
    }

    Wall {
        body: map.model_151
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_152
        targetname: "restock"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.16
        wait: 4
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-8, 0, 0)
        maxs: Qt.vector3d(-7.92, 2.08, 1.92)
    }

    Door {
        body: map.model_153
        targetname: "restock"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.16
        wait: 4
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-8, 0, -1.92)
        maxs: Qt.vector3d(-7.92, 2.08, 0)
    }

    RotatingDoor {
        body: map.model_154
        targetname: "door01"
        position: Qt.vector3d(-18.12, 0.8, 5.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 100
        speed: 100
        wait: -1
        movesnd: 9
        lockedSound: 12
        unlockedSound: 13
    }

    OnceTrigger {
        body: map.model_155
        target: "door01"
    }

    AmbientGeneric {
        targetname: "poweroff_wav"
        position: Qt.vector3d(6.88, 0.64, 1.04)
        message: "!POWER_OFF"
        health: 10
        spawnflags: 49
    }

    MonsterClip {
        body: map.model_156
    }

    MonsterClip {
        body: map.model_157
    }

    MonsterClip {
        body: map.model_158
    }

    Beam {
        targetname: "quickbeam2_biga"
        position: Qt.vector3d(-22.4, 2.08, 9.12)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "quickbeam2_biga"
        life: 1.5
        strikeTime: 2
        boltWidth: 50
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 5.12
        rendercolor: "#958ffc"
        spawnflags: 36
    }

    Beam {
        targetname: "quickbeam2_bigb"
        position: Qt.vector3d(-20.16, 1.6, 9.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "quickbeam2_bigb"
        life: 1.5
        strikeTime: 2
        boltWidth: 50
        noiseAmplitude: 100
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 5.12
        rendercolor: "#958ffc"
        spawnflags: 36
    }

    MultiManager {
        targetname: "quickbeam2_big_mm"
        position: Qt.vector3d(-21.44, 1.2, 7.04)
        targets: [{ name: "electro_hurt", delay: 0 }, { name: "quickbeam2_bigb", delay: 0 }, { name: "quickbeam2_biga", delay: 0 }]
    }

    HurtTrigger {
        body: map.model_159
        targetname: "electro_hurt"
        target: "electro_hurt_mm"
        dmg: 1000
        damagetype: 256
        spawnflags: 2
    }

    MultiManager {
        targetname: "electro_hurt_mm"
        position: Qt.vector3d(-20.8, 0.16, 10.72)
        targets: [{ name: "electro_hurt_shake", delay: 0 }, { name: "electro_hurt_wav", delay: 0 }]
    }

    Shake {
        targetname: "electro_hurt_shake"
        position: Qt.vector3d(-21.12, 0.16, 10.72)
        amplitude: 16
        frequency: 2.5
        duration: 1
        radius: 5.12
    }

    AmbientGeneric {
        targetname: "electro_hurt_wav"
        position: Qt.vector3d(-21.44, 0.16, 10.72)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 56
    }

    RelayTrigger {
        targetname: "poweron"
        position: Qt.vector3d(35.28, 1.6, -36.4)
        triggerstate: 1
        killtarget: "poweroff_wav"
        spawnflags: 1
    }

    Breakable {
        body: map.model_160
        targetname: "crate_barrier"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        mins: Qt.vector3d(7.56, -0.16, -12.48)
        maxs: Qt.vector3d(8, 1.52, -9.36)
    }

    WallToggle {
        body: map.model_161
        targetname: "crate_barrier"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(7.12, -0.16, -12.24)
        maxs: Qt.vector3d(8.76, 1.52, -9.2)
    }

    TrackTrain {
        body: map.model_162
        targetname: "train"
        target: "track01"
        globalname: "zone3train1"
        position: Qt.vector3d(36.66, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.32
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    MultiManager {
        targetname: "gargbeams_mm"
        position: Qt.vector3d(-21.28, 0.8, 9.44)
        targets: [{ name: "gargdeathtrack", delay: 0 }, { name: "gargbeams", delay: 0 }]
        spawnflags: 56
    }

    MusicTarget {
        targetname: "gargdeathtrack"
        position: Qt.vector3d(-21.92, 1.44, 11.04)
        health: 28
    }

    MusicTarget {
        position: Qt.vector3d(4.8, 0.48, -4.16)
        health: 13
        radius: 2.56
    }
}
