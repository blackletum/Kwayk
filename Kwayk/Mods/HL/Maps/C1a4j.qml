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
        value: Qt.resolvedUrl("../Assets/maps/c1a4j/maps/lightmap.png")
    }

    Assets.C1a4j_map {
        id: map
    }

    Assets.C1a4j_map_hull0 {
        id: hull
    }

    Assets.C1a4j_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4j/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(8.76, 7.48, -4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_1
        targetname: "rotpipe"
        position: Qt.vector3d(15.08, 6.42, -9.81)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 75
        speed: 65
        wait: 4
        dmg: 5000
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_2
        target: "rotpipemm"
    }

    Breakable {
        body: map.model_3
        targetname: "rotpipe"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(18.87, 6.37, -10.96)
        maxs: Qt.vector3d(19.21, 7.47, -8.67)
    }

    Breakable {
        body: map.model_4
        targetname: "rotpipe"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(15.05, 6.37, -10.96)
        maxs: Qt.vector3d(15.39, 7.47, -8.67)
    }

    AmbientGeneric {
        position: Qt.vector3d(12.8, 8.38, -9.84)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    WallToggle {
        body: map.model_5
        targetname: "rotpipeceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(16.09, 2.4, -10.96)
        maxs: Qt.vector3d(18.48, 2.52, -8.67)
    }

    MultiManager {
        targetname: "rotpipemm"
        position: Qt.vector3d(17.82, 7.45, -9.79)
        targets: [{ name: "rotpipeceil", delay: 0.7 }, { name: "rotpipe", delay: 0 }]
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Spark {
        targetname: "rotpipeceil"
        position: Qt.vector3d(16.01, 2.09, -9.92)
        spawnflags: 32
    }

    ChangeLevelTrigger {
        body: map.model_7
        nextMap: "c1a4g"
        landmark: "c1a4gtoc2a1"
    }

    Breakable {
        body: map.model_8
        targetname: "tiles"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 5
        spawnflags: 256
        mins: Qt.vector3d(17.54, 2.4, -10.94)
        maxs: Qt.vector3d(19.74, 2.52, -8.67)
    }

    OnceTrigger {
        body: map.model_9
        target: "tiles"
    }

    MultiManager {
        targetname: "tablemm"
        position: Qt.vector3d(20.1, 0.57, -8.17)
        targets: [{ name: "die", delay: 0 }, { name: "table", delay: 0 }, { name: "tablelegs", delay: 0 }]
    }

    Breakable {
        body: map.model_10
        targetname: "tablelegs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(18.29, 0, -10.08)
        maxs: Qt.vector3d(18.95, 0.41, -9.56)
    }

    Door {
        body: map.model_11
        targetname: "table"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 2
        lip: 0.43
        wait: -1
        dmg: 1000
        spawnflags: 32
        mins: Qt.vector3d(18.19, 0.39, -10.16)
        maxs: Qt.vector3d(19.07, 0.43, -9.48)
    }

    OnceTrigger {
        body: map.model_12
        target: "tablemm"
    }

    Headcrab {
        position: Qt.vector3d(18.63, 0.03, -9.82)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_13
        dmg: 100
    }

    Breakable {
        body: map.model_14
        targetname: "die"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 1
        spawnflags: 1
        rendermode: 1
        renderamt: 0
        mins: Qt.vector3d(18.46, 0.02, -9.98)
        maxs: Qt.vector3d(18.79, 0.03, -9.66)
    }

    Door {
        body: map.model_15
        targetname: "tablelegs"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 5
        lip: 0.16
        wait: -1
        spawnflags: 32
        mins: Qt.vector3d(17.76, -0.08, -10.38)
        maxs: Qt.vector3d(19.47, 0, -9.18)
    }

    ChangeLevelTrigger {
        body: map.model_16
        nextMap: "c2a1"
        landmark: "c1a4-c2a1"
    }

    Breakable {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(13.44, 0, -10.72)
        maxs: Qt.vector3d(14.4, 1.28, -9.76)
    }

    Pushable {
        body: map.model_18
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(13.6, 0, -8.96)
        maxs: Qt.vector3d(14.56, 1.28, -8)
    }

    Breakable {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(16.64, 0, -11.68)
        maxs: Qt.vector3d(17.6, 1.28, -10.72)
    }

    Pushable {
        body: map.model_21
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_22
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_23
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_24
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_25
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(17.28, 0, -8.32)
        maxs: Qt.vector3d(18.24, 1.28, -7.36)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 18
        spawnflags: 256
        mins: Qt.vector3d(18.56, 0, -8)
        maxs: Qt.vector3d(19.84, 1.12, -7.36)
    }

    InfoLandmark {
        targetname: "c1a4gtoc2a1"
        position: Qt.vector3d(8.76, 7, -5.2)
    }

    PythonAmmoItem {
        position: Qt.vector3d(18.87, 0.59, -9.67)
    }

    PythonAmmoItem {
        position: Qt.vector3d(18.84, 0.59, -10.03)
        eulerRotation: Qt.vector3d(0, 49, 0)
    }

    InfoLandmark {
        targetname: "c1a4-c2a1"
        position: Qt.vector3d(12.64, 0.64, -1.12)
    }

    Healthkit {
        position: Qt.vector3d(18.52, 0.59, -9.63)
    }

    Healthkit {
        position: Qt.vector3d(18.52, 0.59, -9.98)
    }

    Trigger {
        body: map.model_28
    }
}
