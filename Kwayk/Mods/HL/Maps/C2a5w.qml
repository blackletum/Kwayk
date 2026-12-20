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
        value: Qt.resolvedUrl("../Assets/maps/c2a5w/maps/lightmap.png")
    }

    Assets.C2a5w_map {
        id: map
    }

    Assets.C2a5w_map_hull0 {
        id: hull
    }

    Assets.C2a5w_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5w/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(2.56, 9.42, 7.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c2a5x"
        landmark: "wtoxa"
    }

    InfoLandmark {
        targetname: "wtoxa"
        target: "A"
        position: Qt.vector3d(-4.48, 10.08, 8.96)
    }

    ChangeLevelTrigger {
        body: map.model_2
        nextMap: "c2a5"
        landmark: "c2a5-c2a5w"
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_4
        mins: Qt.vector3d(11.7, 2.64, 9.15)
        maxs: Qt.vector3d(11.72, 5.36, 9.47)
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(-1.76, 5.36, 14.46)
        maxs: Qt.vector3d(-1.44, 7.36, 14.48)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(7.2, 9.36, 7.85)
        maxs: Qt.vector3d(7.67, 9.8, 8.32)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(6.19, 8.96, 11.05)
        maxs: Qt.vector3d(6.58, 9.54, 11.54)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(7.44, 8.96, 8.48)
        maxs: Qt.vector3d(7.81, 9.54, 8.89)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(5.5, 8.96, 10.98)
        maxs: Qt.vector3d(5.86, 9.54, 11.5)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(1.76, 8.96, 10.06)
        maxs: Qt.vector3d(2.12, 9.54, 10.58)
    }

    Breakable {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(2.56, 8.18, 19.51)
        maxs: Qt.vector3d(2.68, 8.8, 19.84)
    }

    PathCorner {
        targetname: "ap1"
        target: "ap2"
        position: Qt.vector3d(21.68, 19.12, 23.44)
        eulerRotation: Qt.vector3d(0, 62, 0)
    }

    PathCorner {
        targetname: "ap2"
        target: "ap3"
        position: Qt.vector3d(-16.72, 19.12, 1.04)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    PathCorner {
        targetname: "ap3"
        target: "ap4"
        position: Qt.vector3d(26.8, 19.12, -2.8)
        eulerRotation: Qt.vector3d(0, 108, 0)
    }

    PathCorner {
        targetname: "ap4"
        target: "ap5"
        position: Qt.vector3d(-14.8, 19.12, 22.8)
        eulerRotation: Qt.vector3d(0, -35, 0)
    }

    PathCorner {
        targetname: "ap5"
        target: "ap6"
        position: Qt.vector3d(-8.4, 19.12, -10.48)
        eulerRotation: Qt.vector3d(0, -146, 0)
    }

    PathCorner {
        targetname: "ap6"
        target: "ap7"
        position: Qt.vector3d(2.48, 19.12, 26.64)
        eulerRotation: Qt.vector3d(0, -6, 0)
    }

    PathCorner {
        targetname: "ap7"
        target: "ap1"
        position: Qt.vector3d(12.72, 19.12, -14.96)
        eulerRotation: Qt.vector3d(0, -154, 0)
    }

    Apache {
        target: "ap1"
        globalname: "apache1"
        position: Qt.vector3d(24.24, 14.8, 29.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
    }

    EnvSound {
        position: Qt.vector3d(6.68, 3.12, 25.52)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(6.68, 3.12, 23.92)
        radius: 1.28
        roomtype: 5
    }

    Breakable {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(16.72, 6.06, 9.52)
        maxs: Qt.vector3d(16.92, 7.24, 9.72)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(5.96, 8.96, 10.57)
        maxs: Qt.vector3d(6.36, 10.16, 10.96)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, -44, 0)
    }

    ChangeLevelTrigger {
        body: map.model_16
        nextMap: "c2a5x"
        landmark: "wtoxb"
    }

    HurtTrigger {
        body: map.model_17
        targetname: "shockfence"
        dmg: 5
    }

    EnvSound {
        position: Qt.vector3d(2.08, 13.44, -4.8)
        radius: 8
        roomtype: 20
        spawnflags: 4
    }

    InfoLandmark {
        targetname: "wtoxb"
        position: Qt.vector3d(-4.48, 10.08, -6.4)
    }

    HumanGrunt {
        targetname: "squad1_leader"
        netname: "squad1"
        position: Qt.vector3d(5.68, 9.22, -15.36)
        eulerRotation: Qt.vector3d(0, -156, 0)
        spawnflags: 32
    }

    Breakable {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(3.14, 8.98, -7.53)
        maxs: Qt.vector3d(3.48, 9.56, -7.04)
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(3.8, 8.96, -7.13)
        maxs: Qt.vector3d(4.21, 9.54, -6.76)
    }

    Breakable {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(3.63, 8.97, -8.11)
        maxs: Qt.vector3d(4.03, 10.17, -7.72)
    }

    Breakable {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(0.5, 8.96, -9.52)
        maxs: Qt.vector3d(1.02, 9.54, -9.22)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Healthkit {
        position: Qt.vector3d(3.16, 9, -15.4)
    }

    Healthkit {
        position: Qt.vector3d(3.36, 8.98, -15)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(4.04, 8.96, -15.29)
    }

    TripmineMine {
        targetname: "tripmine"
        position: Qt.vector3d(4.28, 9.12, -13.73)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoLandmark {
        targetname: "c2a5-c2a5w"
        position: Qt.vector3d(7.84, 2.96, 20.8)
    }

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Healthkit {
        position: Qt.vector3d(3.68, 9.12, -15.52)
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingButton {
        body: map.model_28
        target: "stormdrain_global"
        position: Qt.vector3d(4.8, 9.55, -14.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        sounds: 21
        spawnflags: 128
        mins: Qt.vector3d(0, -0.11, -0.11)
        maxs: Qt.vector3d(0.02, 0.11, 0.11)
    }

    Healthkit {
        position: Qt.vector3d(16.32, 6.08, 10.72)
    }

    Healthkit {
        position: Qt.vector3d(15.84, 6.08, 8.16)
    }

    Battery {
        position: Qt.vector3d(15.2, 6.08, 9.6)
    }

    Mp5clipItem {
        position: Qt.vector3d(15.2, 6.08, 10.72)
    }

    Battery {
        position: Qt.vector3d(16.32, 6.08, 8.8)
    }

    Battery {
        position: Qt.vector3d(14.4, 5.92, 8.48)
    }

    HumanGruntDead {
        position: Qt.vector3d(15.36, 5.92, 8.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 1
        modelBody: 2
    }

    HumanGrunt {
        netname: "squad1"
        position: Qt.vector3d(8.08, 8.98, -8.32)
        eulerRotation: Qt.vector3d(0, 166, 0)
    }

    HumanGrunt {
        netname: "squad1"
        position: Qt.vector3d(8.32, 8.98, -11.68)
        eulerRotation: Qt.vector3d(0, 166, 0)
    }

    HumanGrunt {
        netname: "squad1"
        position: Qt.vector3d(-1.52, 9.22, -10.08)
        eulerRotation: Qt.vector3d(0, -81, 0)
    }

    ScriptedSequence {
        targetname: "seq1"
        position: Qt.vector3d(6.72, 8.98, -12.96)
        entity: "squad1_leader"
        moveTo: 2
        radius: 5.12
        angle: 132
        spawnflags: 66
    }

    OnceTrigger {
        body: map.model_29
        target: "seq1"
    }

    EnvGlobal {
        targetname: "stormdrain_global"
        position: Qt.vector3d(5.12, 10.08, -14.88)
        globalstate: "stormdrain_ms"
        triggermode: 1
    }

    Headcrab {
        position: Qt.vector3d(-4.48, 2.72, 16.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Headcrab {
        position: Qt.vector3d(-3.04, 2.72, 16)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Headcrab {
        position: Qt.vector3d(-1.6, 2.72, 16.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 16
        spawnflags: 256
        mins: Qt.vector3d(12.48, 2.56, 7.36)
        maxs: Qt.vector3d(13.12, 3.68, 8)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(12.48, 2.56, 8)
        maxs: Qt.vector3d(13.12, 3.04, 8.64)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 6
        spawnflags: 256
        mins: Qt.vector3d(11.84, 2.56, 8.16)
        maxs: Qt.vector3d(12.48, 3.04, 9.44)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-2.24, 8.96, -15.68)
    }

    BuckshotItem {
        position: Qt.vector3d(-1.76, 8.96, -15.2)
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGruntDead {
        position: Qt.vector3d(-4.96, 2.56, 16.16)
        eulerRotation: Qt.vector3d(0, -73, 0)
        modelBody: 2
    }

    InfoDecal {
        position: Qt.vector3d(-4.72, 2.56, 16.15)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.71, 2.56, 16.62)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.13, 2.56, 16.17)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.16, 2.56, 16.35)
        source: "decals/_blood2.png"
    }

    Healthkit {
        position: Qt.vector3d(-5.44, 2.72, 16.8)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(5.28, 9.22, -15.36)
        eulerRotation: Qt.vector3d(0, -156, 0)
        spawnflags: 32
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(5.44, 9.22, -14.08)
        eulerRotation: Qt.vector3d(0, -156, 0)
        spawnflags: 32
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-0.4, 8.96, 9.44)
        maxs: Qt.vector3d(-0.04, 9.54, 9.96)
    }

    Houndeye {
        position: Qt.vector3d(-1.76, 9.12, 4.96)
        eulerRotation: Qt.vector3d(0, -113, 0)
        spawnflags: 1
    }
}
