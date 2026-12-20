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
        value: Qt.resolvedUrl("../Assets/maps/c1a2c/maps/lightmap.png")
    }

    Assets.C1a2c_map {
        id: map
    }

    Assets.C1a2c_map_hull0 {
        id: hull
    }

    Assets.C1a2c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a2c/meshes/solid_0_hull0_mesh.mesh")
    }

    RotatingDoor {
        body: map.model_1
        target: "freezdor"
        position: Qt.vector3d(8.78, -1.81, 16.55)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: -90
        speed: 100
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 360
    }

    Headcrab {
        position: Qt.vector3d(7.8, -1.52, 22.04)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Door {
        body: map.model_2
        targetname: "freezdor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.01
        wait: 5
        stopsnd: 6
        rendermode: 2
        renderamt: 110
        mins: Qt.vector3d(7.48, -1.74, 16.62)
        maxs: Qt.vector3d(8.44, -1.42, 16.7)
    }

    Door {
        body: map.model_3
        targetname: "freezdor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.01
        wait: 5
        movesnd: 6
        stopsnd: 6
        mins: Qt.vector3d(7.48, -2.32, 16.6)
        maxs: Qt.vector3d(8.44, -1.2, 16.72)
    }

    AmbientGeneric {
        position: Qt.vector3d(9.6, -2.18, 20.7)
        message: "ambience/boomer.wav"
        looped: true
        health: 2
        spawnflags: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(15.36, -2.1, 22.24)
        message: "ambience/boomer.wav"
        looped: true
        health: 2
        spawnflags: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(16.74, -2.16, 17.42)
        message: "ambience/boomer.wav"
        looped: true
        health: 2
        spawnflags: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(12.2, -2.16, 23.52)
        message: "ambience/boomer.wav"
        looped: true
        health: 2
        spawnflags: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(10.88, -2.16, 23.56)
        message: "ambience/boomer.wav"
        looped: true
        health: 2
        spawnflags: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(3.86, -2.16, 28.9)
        message: "ambience/boomer.wav"
        looped: true
        health: 2
        spawnflags: 6
    }

    AmbientGeneric {
        position: Qt.vector3d(3.88, -2.16, 26.66)
        message: "ambience/boomer.wav"
        looped: true
        health: 2
        spawnflags: 6
    }

    Breakable {
        body: map.model_4
        targetname: "freezer_box1"
        target: "freezer_box2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 128
        mins: Qt.vector3d(17.95, -2.08, 18.41)
        maxs: Qt.vector3d(18.35, -1.84, 18.81)
    }

    AmbientGeneric {
        position: Qt.vector3d(16.74, -1.12, 17.54)
        message: "ambience/wind1.wav"
        looped: true
        health: 10
    }

    Breakable {
        body: map.model_5
        targetname: "boxes"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        mins: Qt.vector3d(14.96, -2.32, 28.7)
        maxs: Qt.vector3d(15.6, -1.68, 29.34)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Friction {
        body: map.model_7
        modifier: 100
        rendermode: 1
        renderamt: 30
        rendercolor: "#0000ff"
        mins: Qt.vector3d(7.17, -2.32, 15.78)
        maxs: Qt.vector3d(8.7, -2.3, 16.72)
    }

    Friction {
        body: map.model_8
        modifier: 5
        rendermode: 1
        renderamt: 50
        rendercolor: "#0000ff"
        mins: Qt.vector3d(7.17, -2.31, 16.72)
        maxs: Qt.vector3d(8.7, -2.3, 17.54)
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    BarneyDead {
        position: Qt.vector3d(17.56, -2.32, 24.28)
        eulerRotation: Qt.vector3d(0, -70, 0)
    }

    ScientistDead {
        position: Qt.vector3d(17.12, -2.32, 24.5)
        eulerRotation: Qt.vector3d(0, 31, 0)
        pose: 1
        modelBody: -1
    }

    InfoDecal {
        position: Qt.vector3d(17.61, -2.32, 24.09)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.26, -2.32, 23.93)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.96, -2.32, 24.23)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.84, -2.32, 24.54)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.1, -2.32, 24.74)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.75, -2.32, 24.37)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.28, -2.32, 24.19)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.42, -2.32, 24.75)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.68, -2.32, 24.62)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.85, -2.32, 23.59)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.58, -2.3, 23.26)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.26, -2.3, 22.65)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.98, -2.3, 22.06)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.9, -2.3, 21.44)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.42, -2.32, 20.56)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.73, -2.32, 20.09)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.82, -2.32, 19.65)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.24, -2.32, 19.72)
        source: "decals/_blood1.png"
    }

    ChangeLevelTrigger {
        body: map.model_10
        nextMap: "c1a2b"
        landmark: "freezer"
    }

    InfoDecal {
        position: Qt.vector3d(16.63, -1.32, 8.53)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.89, -1.32, 9.16)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.64, -1.32, 9.24)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.81, -1.32, 10.5)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.61, -1.32, 11.49)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.71, -1.32, 11.71)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.74, -1.32, 12.12)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.62, -1.32, 13.42)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.68, -1.32, 13.6)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.77, -1.32, 14.5)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.79, -1.32, 15.48)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.84, -1.32, 15.13)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.75, -1.32, 16.04)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.6, -1.32, 16.48)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.5, -1.38, 17.34)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.91, -1.35, 17.34)
        source: "decals/_blood5.png"
    }

    OnceTrigger {
        body: map.model_11
        target: "wav"
    }

    AmbientGeneric {
        targetname: "wav"
        position: Qt.vector3d(8.48, -1.8, 18.12)
        message: "ambience/squitch2.wav"
        soundLength: 7.3
        health: 3
        preset: 4
        spawnflags: 52
    }

    Bullsquid {
        position: Qt.vector3d(15.7, -2.04, 27.78)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Breakable {
        body: map.model_12
        targetname: "boxes"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        mins: Qt.vector3d(14.88, -2.32, 26.48)
        maxs: Qt.vector3d(15.52, -1.68, 27.12)
    }

    BarneyDead {
        position: Qt.vector3d(16.37, -2.32, 28.43)
        eulerRotation: Qt.vector3d(0, -70, 0)
    }

    InfoDecal {
        position: Qt.vector3d(16.56, -2.32, 28.52)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.49, -2.32, 28.77)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.42, -2.32, 28.24)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.09, -2.32, 28.34)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.07, -2.32, 28.08)
        source: "decals/_blood2.png"
    }

    OnceTrigger {
        body: map.model_13
        target: "boxes"
    }

    OnceTrigger {
        body: map.model_14
        target: "boxes"
    }

    Player {
        id: player
        position: Qt.vector3d(8.96, -1.64, 8.96)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    EnvSound {
        position: Qt.vector3d(7.96, -1.24, 17.52)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(7.96, -1.24, 16.12)
        radius: 1.28
        roomtype: 1
    }

    EnvSound {
        position: Qt.vector3d(16.72, -1.24, 17.6)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(16.72, -1.04, 16.36)
        radius: 1.28
        roomtype: 27
    }

    Headcrab {
        position: Qt.vector3d(15.5, -1.1, 15.26)
        eulerRotation: Qt.vector3d(0, 168, 0)
    }

    BarneyDead {
        position: Qt.vector3d(16.74, -1.08, 17.02)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 2
    }

    Headcrab {
        position: Qt.vector3d(6.04, -0.8, 24.4)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

    Trigger {
        body: map.model_15
    }

    OnceTrigger {
        body: map.model_16
        target: "boxes"
    }

    Breakable {
        body: map.model_17
        targetname: "boxes"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        material: 1
        mins: Qt.vector3d(14.24, -2.32, 27.6)
        maxs: Qt.vector3d(14.88, -1.68, 28.24)
    }

    Breakable {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(5.68, -0.96, 23.3)
        maxs: Qt.vector3d(6.48, -0.28, 23.32)
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(6.5, -0.96, 20.3)
        maxs: Qt.vector3d(6.52, -0.28, 21.14)
    }

    RotatingDoor {
        body: map.model_20
        target: "crushdoor2"
        position: Qt.vector3d(12.27, -1.69, 17.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 426
    }

    RotatingDoor {
        body: map.model_21
        target: "crushdoor2"
        position: Qt.vector3d(12.77, -1.69, 17.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 424
    }

    InfoLandmark {
        targetname: "freezer"
        position: Qt.vector3d(8.1, -1.16, 9.28)
    }

    Headcrab {
        position: Qt.vector3d(5.44, -1.52, 25.68)
        eulerRotation: Qt.vector3d(0, 33, 0)
    }

    Headcrab {
        position: Qt.vector3d(9.68, -1.52, 27.76)
        eulerRotation: Qt.vector3d(0, -84, 0)
    }

    Headcrab {
        position: Qt.vector3d(14, -1.52, 22.64)
        eulerRotation: Qt.vector3d(0, 11, 0)
    }

    Door {
        body: map.model_22
        targetname: "crushdoor2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 3
        lip: 0.14
        dmg: 50
        movesnd: 6
        stopsnd: 8
        spawnflags: 33
        mins: Qt.vector3d(12.44, -2.32, 17.66)
        maxs: Qt.vector3d(12.6, -1.03, 18.77)
    }

    Door {
        body: map.model_23
        targetname: "crushdoor2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 3
        lip: 0.14
        wait: 4
        dmg: 50
        movesnd: 8
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(12.44, -2.32, 18.61)
        maxs: Qt.vector3d(12.6, -1.03, 19.72)
    }

    OnceTrigger {
        body: map.model_24
        target: "bulljump"
    }

    Train {
        body: map.model_25
        targetname: "platform"
        target: "freezer_train_1"
        position: Qt.vector3d(0, 0, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        movesnd: 8
        mins: Qt.vector3d(12.92, -1.01, 17.32)
        maxs: Qt.vector3d(14.28, -0.15, 18.2)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_29
        target: "platform"
        position: Qt.vector3d(14.47, -1.86, 24.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 75
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 392
    }

    Pushable {
        body: map.model_30
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_31
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_32
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_34
        mins: Qt.vector3d(7.18, -2.32, 17.82)
        maxs: Qt.vector3d(7.2, -1.42, 18.14)
    }

    RotatingDoor {
        body: map.model_35
        target: "crushdoor1"
        position: Qt.vector3d(3.38, -1.69, 23.65)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 362
    }

    RotatingDoor {
        body: map.model_36
        target: "crushdoor1"
        position: Qt.vector3d(5.96, -1.69, 23.15)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: -90
        speed: 100
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 362
    }

    Door {
        body: map.model_37
        targetname: "crushdoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 3
        lip: 0.14
        wait: 4
        dmg: 50
        movesnd: 8
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(4.53, -2.32, 23.32)
        maxs: Qt.vector3d(5.64, -1.03, 23.48)
    }

    Door {
        body: map.model_38
        targetname: "crushdoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3
        lip: 0.14
        wait: 4
        dmg: 50
        movesnd: 6
        stopsnd: 8
        spawnflags: 33
        mins: Qt.vector3d(3.58, -2.32, 23.32)
        maxs: Qt.vector3d(4.69, -1.03, 23.48)
    }

    RotatingDoor {
        body: map.model_39
        target: "crushdoor1"
        position: Qt.vector3d(8.45, -1.69, 26.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 424
    }

    RotatingDoor {
        body: map.model_40
        target: "crushdoor1"
        position: Qt.vector3d(7.95, -1.69, 29.3)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: -90
        speed: 100
        wait: 3
        movesnd: 1
        stopsnd: 6
        spawnflags: 424
    }

    Door {
        body: map.model_41
        targetname: "crushdoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 3
        lip: 0.14
        wait: 4
        dmg: 50
        movesnd: 8
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(8.12, -2.32, 27.87)
        maxs: Qt.vector3d(8.28, -1.03, 28.98)
    }

    Door {
        body: map.model_42
        targetname: "crushdoor1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 3
        lip: 0.14
        dmg: 50
        movesnd: 6
        stopsnd: 8
        spawnflags: 33
        mins: Qt.vector3d(8.12, -2.32, 26.92)
        maxs: Qt.vector3d(8.28, -1.03, 28.03)
    }

    AmbientGeneric {
        position: Qt.vector3d(13.2, -0.88, 9)
        message: "ambience/wind1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(14.32, -0.88, 10.6)
        message: "ambience/wind1.wav"
        looped: true
        health: 1
        volstart: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(13.68, 0.32, 11.24)
        message: "ambience/wind1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(16.26, -1.32, 6.6)
        maxs: Qt.vector3d(16.28, -0.88, 7.4)
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(12.74, 0.08, 11.94)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Battery {
        position: Qt.vector3d(12.9, -2.05, 12)
    }

    Cockroach {
        position: Qt.vector3d(12.61, -0.8, 9.43)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.7, -0.8, 9.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.62, -0.8, 9.29)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.06, -1.03, 12.03)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.15, -1.03, 11.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.07, -1.03, 11.89)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(15.74, -1.03, 9.81)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(15.83, -1.03, 9.74)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(15.75, -1.03, 9.67)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(13.36, -1.03, 8.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(12.55, 0.64, 6.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(12.8, -1.92, 6.51)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.54, -1.92, 6.81)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.36, -1.92, 6.44)
        source: "decals/_blood3.png"
    }

    Barnacle {
        position: Qt.vector3d(15.07, -0.48, 10.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(13.78, 0.64, 8.85)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(13.75, -1.28, 8.66)
        source: "decals/_bigblood1.png"
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_46
        mins: Qt.vector3d(13.07, -2.08, 8.5)
        maxs: Qt.vector3d(13.09, 0.64, 8.82)
    }

    GlockclipItem {
        position: Qt.vector3d(14.99, -2.05, 10.59)
    }

    GlockclipItem {
        position: Qt.vector3d(15.29, -2.05, 10.44)
        eulerRotation: Qt.vector3d(0, 82, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(15.06, -1.83, 10.03)
        eulerRotation: Qt.vector3d(0, 82, 0)
    }

    Headcrab {
        position: Qt.vector3d(18.08, 0.14, 6.18)
        eulerRotation: Qt.vector3d(0, 174, 0)
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "vents"
        position: Qt.vector3d(16.21, 0.3, 4.02)
    }

    ChangeLevelTrigger {
        body: map.model_47
        nextMap: "c1a2b"
        landmark: "vents"
    }

    GlockclipItem {
        position: Qt.vector3d(16.63, -1.29, 16.49)
    }

    Battery {
        position: Qt.vector3d(16.92, -1.3, 16.92)
    }

    Breakable {
        body: map.model_48
        targetname: "freezer_box2"
        target: "freezer_box1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(18.02, -2.32, 18.46)
        maxs: Qt.vector3d(18.34, -2.08, 18.78)
    }

    Breakable {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(17.7, -2.32, 18.82)
        maxs: Qt.vector3d(18.02, -2.08, 19.14)
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(15.35, -2.32, 24.56)
        maxs: Qt.vector3d(15.67, -2.08, 24.88)
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(15.91, -2.32, 25.5)
        maxs: Qt.vector3d(16.35, -1.84, 25.88)
    }

    Breakable {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(15.63, -2.32, 25.36)
        maxs: Qt.vector3d(15.95, -2.08, 25.68)
    }

    Breakable {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        mins: Qt.vector3d(17.71, -2.32, 25.77)
        maxs: Qt.vector3d(18.11, -2.08, 26.17)
    }

    Breakable {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(18.15, -2.32, 25.56)
        maxs: Qt.vector3d(18.47, -2.08, 25.88)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(18.87, -2.32, 24.26)
        maxs: Qt.vector3d(19.19, -2.08, 24.58)
    }

    Pushable {
        body: map.model_56
        mins: Qt.vector3d(-0.16, -0.12, -0.16)
        maxs: Qt.vector3d(0.16, 0.12, 0.16)
    }

    Pushable {
        body: map.model_57
        mins: Qt.vector3d(-0.16, -0.12, -0.16)
        maxs: Qt.vector3d(0.16, 0.12, 0.16)
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.91, -2.32, 25.56)
        maxs: Qt.vector3d(6.23, -2.08, 25.88)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.91, -1.92, 25.57)
        maxs: Qt.vector3d(6.23, -1.68, 25.89)
    }

    Breakable {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.91, -1.92, 24.17)
        maxs: Qt.vector3d(6.23, -1.68, 24.49)
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(18.04, -2.32, 19.08)
        maxs: Qt.vector3d(18.36, -2.08, 19.4)
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(11.8, -2.32, 20.76)
        maxs: Qt.vector3d(12.12, -2.08, 21.08)
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(11.8, -2.32, 21.92)
        maxs: Qt.vector3d(12.12, -2.08, 22.24)
    }

    Breakable {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(11.84, -1.92, 21.92)
        maxs: Qt.vector3d(12.16, -1.68, 22.24)
    }

    Breakable {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.12, -2.32, 22.76)
        maxs: Qt.vector3d(7.44, -2.08, 23.08)
    }

    Breakable {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(7.16, -1.92, 22.76)
        maxs: Qt.vector3d(7.48, -1.68, 23.08)
    }

    Breakable {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(7.79, -1.92, 22.74)
        maxs: Qt.vector3d(8.11, -1.68, 23.06)
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_69
        targetname: "lower_chunk_1"
        target: "beef_shooter_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(9.14, -1.86, 26.52)
        maxs: Qt.vector3d(9.4, -1.13, 27.16)
    }

    Breakable {
        body: map.model_70
        target: "beef_lower_chunk_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(9.14, -1.63, 26.52)
        maxs: Qt.vector3d(9.4, -0.76, 27.14)
    }

    GibShooter {
        targetname: "beef_shooter_1"
        position: Qt.vector3d(9.24, -1.7, 26.8)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    RelayTrigger {
        targetname: "beef_lower_chunk_1"
        target: "lower_chunk_1"
        position: Qt.vector3d(9.51, -1.42, 26.92)
    }

    GibShooter {
        targetname: "beef_lower_chunk_1"
        position: Qt.vector3d(9.27, -1.1, 26.8)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_72
        targetname: "lower_chunk_2"
        target: "beef_shooter_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(7.34, -1.86, 28.12)
        maxs: Qt.vector3d(7.6, -1.13, 28.76)
    }

    Breakable {
        body: map.model_73
        target: "beef_lower_chunk_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(7.34, -1.63, 28.12)
        maxs: Qt.vector3d(7.6, -0.76, 28.74)
    }

    GibShooter {
        targetname: "beef_shooter_2"
        position: Qt.vector3d(7.44, -1.7, 28.4)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    RelayTrigger {
        targetname: "beef_lower_chunk_2"
        target: "lower_chunk_2"
        position: Qt.vector3d(7.71, -1.42, 28.52)
    }

    GibShooter {
        targetname: "beef_lower_chunk_2"
        position: Qt.vector3d(7.47, -1.1, 28.4)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_75
        targetname: "lower_chunk_3"
        target: "beef_shooter_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(4.74, -1.86, 28.72)
        maxs: Qt.vector3d(5, -1.13, 29.36)
    }

    Breakable {
        body: map.model_76
        target: "beef_lower_chunk_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(4.74, -1.63, 28.72)
        maxs: Qt.vector3d(5, -0.76, 29.34)
    }

    GibShooter {
        targetname: "beef_shooter_3"
        position: Qt.vector3d(4.84, -1.7, 29)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    RelayTrigger {
        targetname: "beef_lower_chunk_3"
        target: "lower_chunk_3"
        position: Qt.vector3d(5.11, -1.42, 29.12)
    }

    GibShooter {
        targetname: "beef_lower_chunk_3"
        position: Qt.vector3d(4.87, -1.1, 29)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_78
        targetname: "lower_chunk_4"
        target: "beef_shooter_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(4.74, -1.86, 26.96)
        maxs: Qt.vector3d(5, -1.13, 27.6)
    }

    Breakable {
        body: map.model_79
        target: "beef_lower_chunk_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(4.74, -1.63, 26.96)
        maxs: Qt.vector3d(5, -0.76, 27.58)
    }

    GibShooter {
        targetname: "beef_shooter_4"
        position: Qt.vector3d(4.84, -1.7, 27.24)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    RelayTrigger {
        targetname: "beef_lower_chunk_4"
        target: "lower_chunk_4"
        position: Qt.vector3d(5.11, -1.42, 27.36)
    }

    GibShooter {
        targetname: "beef_lower_chunk_4"
        position: Qt.vector3d(4.87, -1.1, 27.24)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    PathCorner {
        targetname: "freezer_train_1"
        target: "freezer_train_2"
        position: Qt.vector3d(13.6, -0.56, 17.76)
    }

    PathCorner {
        targetname: "freezer_train_2"
        target: "freezer_train_1"
        position: Qt.vector3d(13.6, -0.56, 28.44)
    }

    GlockclipItem {
        position: Qt.vector3d(17.13, -2.13, 24.99)
    }

    GlockclipItem {
        position: Qt.vector3d(16.95, -2.13, 23.97)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(17.89, -2.13, 24.59)
    }

    Scientist {
        targetname: "freezer_sci"
        position: Qt.vector3d(15.94, -2, 23.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: -1
    }

    ScriptedSequence {
        targetname: "freezer_bullsquid_script"
        position: Qt.vector3d(7.75, -2.32, 20.49)
        entity: "freezer_sci"
        play: "panic1"
        moveTo: 2
        radius: 5.12
        angle: 0
    }

    OnceTrigger {
        body: map.model_80
        target: "freezer_bullsquid_script"
    }

    RelayTrigger {
        targetname: "freezer_bullsquid_script"
        target: "freezer_bullsquid_spawner"
        position: Qt.vector3d(15.72, -1.73, 23.96)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    Breakable {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.04, -2.32, 19.6)
        maxs: Qt.vector3d(7.36, -2.08, 19.92)
    }

    Breakable {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.02, -2.32, 20)
        maxs: Qt.vector3d(7.34, -2.08, 20.32)
    }

    Breakable {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(8.22, -2.32, 19.85)
        maxs: Qt.vector3d(8.54, -2.08, 20.17)
    }

    OnceTrigger {
        body: map.model_84
        target: "freezer_bullsquid_script"
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_86
        targetname: "lower_chunk_5"
        target: "beef_shooter_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(8.85, -1.86, 21.72)
        maxs: Qt.vector3d(9.11, -1.13, 22.36)
    }

    Breakable {
        body: map.model_87
        target: "beef_lower_chunk_5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 3
        spawnflags: 256
        mins: Qt.vector3d(8.85, -1.63, 21.72)
        maxs: Qt.vector3d(9.11, -0.76, 22.34)
    }

    GibShooter {
        targetname: "beef_shooter_5"
        position: Qt.vector3d(8.95, -1.7, 22)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    RelayTrigger {
        targetname: "beef_lower_chunk_5"
        target: "lower_chunk_5"
        position: Qt.vector3d(9.24, -1.42, 22.19)
    }

    GibShooter {
        targetname: "beef_lower_chunk_5"
        position: Qt.vector3d(8.98, -1.1, 22)
        movedir: Qt.vector3d(0, -1, 0)
        count: 3
        speed: 2
        variance: 0.15
    }

    Bullsquid {
        targetname: "freezer_squid"
        position: Qt.vector3d(16.16, -2.22, 24.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "freezer_bullsquid_spawner"
        position: Qt.vector3d(16.14, -2.32, 24.61)
        entity: "freezer_squid"
        idle: "idle"
        moveTo: 4
        angle: 0
    }

    HealthCharger {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(6.84, -2, 13.62)
        maxs: Qt.vector3d(6.92, -1.52, 13.94)
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        targetname: "hungry1"
        position: Qt.vector3d(7.71, -2.32, 13.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 2
        triggerTarget: "table_eating"
    }

    ScientistDead {
        position: Qt.vector3d(7.73, -2.32, 13.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 6
        modelBody: -1
    }

    ScriptedSequence {
        targetname: "table_eating"
        position: Qt.vector3d(7.71, -2.32, 13.91)
        entity: "hungry1"
        idle: "eatbodytable"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    InfoDecal {
        position: Qt.vector3d(7.84, -2, 13.35)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.13, -2.32, 13.88)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.65, -2.32, 14.39)
        source: "decals/_blood6.png"
    }

    OnceTrigger {
        body: map.model_90
        target: "table_eating"
    }

    InfoDecal {
        position: Qt.vector3d(7.49, -2.32, 14.9)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.57, -2.32, 15.17)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.2, -2, 14.7)
        source: "decals/_bigblood1.png"
    }

    ScriptedSequence {
        targetname: "table_eating2"
        position: Qt.vector3d(7.77, -2.32, 14.65)
        entity: "hungry2"
        idle: "eatbody"
        radius: 5.12
        angle: 171
    }

    Zombie {
        targetname: "hungry2"
        position: Qt.vector3d(7.77, -2.32, 14.65)
        eulerRotation: Qt.vector3d(0, 86, 0)
    }

    ScientistDead {
        position: Qt.vector3d(7.33, -2.32, 14.75)
        eulerRotation: Qt.vector3d(0, 135, 0)
        pose: 5
        modelBody: -1
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_92
        target: "table_eating2"
    }

    MusicTrigger {
        body: map.model_93
        health: 9
    }

    Pushable {
        body: map.model_94
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 3
        mins: Qt.vector3d(8.23, -2.32, 19.36)
        maxs: Qt.vector3d(8.63, -1.6, 19.82)
    }
}
