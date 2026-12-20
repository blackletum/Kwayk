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
        value: Qt.resolvedUrl("../Assets/maps/c1a2d/maps/lightmap.png")
    }

    Assets.C1a2d_map {
        id: map
    }

    Assets.C1a2d_map_hull0 {
        id: hull
    }

    Assets.C1a2d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a2d/meshes/solid_0_hull0_mesh.mesh")
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(19.02, -7.2, -4.2)
        maxs: Qt.vector3d(19.66, -6.56, -3.56)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(20.48, -7.2, -4.94)
        maxs: Qt.vector3d(21.12, -6.56, -4.3)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(19.64, -7.2, -10.32)
        maxs: Qt.vector3d(20.28, -6.56, -9.68)
    }

    Headcrab {
        position: Qt.vector3d(21.24, -4.28, -2.14)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 2
    }

    InfoDecal {
        position: Qt.vector3d(23.58, -5.76, -1.75)
        source: "decals/_yblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.77, -5.76, -2.07)
        source: "decals/_yblood5.png"
    }

    AmbientGeneric {
        position: Qt.vector3d(22.74, -4.24, -3.46)
        message: "ambience/pounder.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    RotatingDoor {
        body: map.model_4
        targetname: "barney_door"
        position: Qt.vector3d(18.63, -5.19, -4.19)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 120
        speed: 100
        wait: -1
        movesnd: 10
        spawnflags: 30
        rendermode: 4
        renderamt: 255
    }

    Barney {
        targetname: "dueling_barney"
        position: Qt.vector3d(20.31, -5.76, -3.5)
        eulerRotation: Qt.vector3d(0, -66, 0)
    }

    Zombie {
        targetname: "dueling_zombie"
        position: Qt.vector3d(19.76, -5.76, -2.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
        triggerCondition: 4
        triggerTarget: "barney_door_open"
    }

    OnceTrigger {
        body: map.model_5
        target: "zombie_walk"
    }

    ScriptedSequence {
        targetname: "barney_door_open"
        position: Qt.vector3d(19.47, -5.76, -3.97)
        entity: "dueling_barney"
        play: "unlatch"
        moveTo: 1
        radius: 5.12
        angle: 0
    }

    RotatingDoor {
        body: map.model_6
        targetname: "barney_door_lock"
        target: "barney_door"
        position: Qt.vector3d(19.46, -5.36, -4.17)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: -1
        stopsnd: 7
        spawnflags: 74
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_8
        mins: Qt.vector3d(21.21, -7.24, -10.01)
        maxs: Qt.vector3d(21.23, -5.64, -9.41)
    }

    Ladder {
        brush: map.model_9
        mins: Qt.vector3d(21.15, -7.24, -10.01)
        maxs: Qt.vector3d(21.17, -5.64, -9.41)
    }

    OnceTrigger {
        body: map.model_10
        target: "crab_vent_ambush"
    }

    Breakable {
        body: map.model_11
        targetname: "crab_vent_ambush"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(21.42, -4.34, -2.44)
        maxs: Qt.vector3d(21.44, -3.86, -1.82)
    }

    Healthkit {
        position: Qt.vector3d(23.32, -5.37, -2.62)
    }

    GlockclipItem {
        position: Qt.vector3d(23.5, -5.33, -0.95)
        eulerRotation: Qt.vector3d(0, -33, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(23.18, -5.33, -0.95)
        eulerRotation: Qt.vector3d(0, 103, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(22.21, -5.25, -1.13)
    }

    BuckshotItem {
        position: Qt.vector3d(22.53, -5.25, -1.13)
    }

    BuckshotItem {
        position: Qt.vector3d(22.33, -5.25, -1.1)
        eulerRotation: Qt.vector3d(0, 130, 0)
    }

    ShotgunItem {
        position: Qt.vector3d(18.75, -5.34, -8.97)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(18.68, -5.19, -9.31)
        eulerRotation: Qt.vector3d(0, -38, 0)
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ScriptedSequence {
        targetname: "zombie_walk"
        position: Qt.vector3d(19.76, -5.76, -3.49)
        entity: "dueling_zombie"
        moveTo: 1
        radius: 5.12
        angle: 270
    }

    Illusionary {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_14
        targetname: "barney_door"
        position: Qt.vector3d(18.63, -5.19, -4.19)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 120
        speed: 100
        wait: -1
        dmg: 500
        movesnd: 10
        spawnflags: 22
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    BuckshotItem {
        position: Qt.vector3d(20.78, -5.25, -3.54)
    }

    InfoLandmark {
        targetname: "c1a2toc1a2d"
        position: Qt.vector3d(14.3, -5.14, -13.23)
    }

    ChangeLevelTrigger {
        body: map.model_16
        nextMap: "c1a2"
        landmark: "c1a2toc1a2d"
    }

    Player {
        id: player
        position: Qt.vector3d(15.86, -5.18, -13.22)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_17
        globalname: "c1a2_hall_box2"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_18
        globalname: "c1a2_hall_box1"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_19
        globalname: "c1a2_hall_box4"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_20
        globalname: "c1a2_hall_box5"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_21
        globalname: "c1a2_hall_box6"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_22
        globalname: "c1a2_hall_box8"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_23
        globalname: "c1a2_hall_box7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(15.69, -5.76, -14.04)
        maxs: Qt.vector3d(16.34, -4.48, -13.33)
    }

    Breakable {
        body: map.model_24
        globalname: "c1a2_hall_box9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(16.35, -5.76, -13.94)
        maxs: Qt.vector3d(17.31, -4.48, -12.98)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Pushable {
        body: map.model_27
        globalname: "c1a2_hall_box3"
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
