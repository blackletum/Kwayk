import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Questionable Ethics"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a4g/maps/lightmap.png")
    }

    Assets.C2a4g_map {
        id: map
    }

    Assets.C2a4g_map_hull0 {
        id: hull
    }

    Assets.C2a4g_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4g/meshes/solid_0_hull0_mesh.mesh")
    }

    Breakable {
        body: map.model_1
        globalname: "c2a4glass5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(5.48, 5.76, 0.96)
        maxs: Qt.vector3d(6.2, 6.4, 1.92)
    }

    Breakable {
        body: map.model_2
        globalname: "c2a4glass6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(5.48, 5.76, -0.8)
        maxs: Qt.vector3d(6.2, 6.4, 0.8)
    }

    Breakable {
        body: map.model_3
        globalname: "c2a4glass7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(5.48, 5.76, -1.92)
        maxs: Qt.vector3d(6.2, 6.4, -0.96)
    }

    Breakable {
        body: map.model_4
        globalname: "c2a4glass4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(6.6, 4.48, -2.56)
        maxs: Qt.vector3d(7, 5.12, -1.28)
    }

    Breakable {
        body: map.model_5
        globalname: "c2a4glass3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(6.6, 4.48, -0.8)
        maxs: Qt.vector3d(7, 5.12, 0.8)
    }

    Breakable {
        body: map.model_6
        globalname: "c2a4glass2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(6.6, 4.48, 1.28)
        maxs: Qt.vector3d(7, 5.12, 2.56)
    }

    Breakable {
        body: map.model_7
        globalname: "c2a4glass1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(7.36, 2.96, -0.8)
        maxs: Qt.vector3d(8.8, 3.96, 0.8)
    }

    Breakable {
        body: map.model_8
        globalname: "c2a4glass8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(1.28, 6.72, 0.96)
        maxs: Qt.vector3d(5.28, 6.88, 1.92)
    }

    Breakable {
        body: map.model_9
        globalname: "c2a4glass10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(1.28, 6.72, -1.92)
        maxs: Qt.vector3d(5.28, 6.88, -0.96)
    }

    Breakable {
        body: map.model_10
        globalname: "c2a4glass9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(1.28, 6.72, -0.48)
        maxs: Qt.vector3d(5.28, 6.88, 0.48)
    }

    Door {
        body: map.model_11
        targetname: "entrancedoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.4
        lip: 0.08
        wait: 3
        dmg: 50
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(12.72, 1.28, -0.64)
        maxs: Qt.vector3d(12.88, 2.56, 0)
    }

    Door {
        body: map.model_12
        targetname: "entrancedoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.4
        lip: 0.08
        wait: 3
        dmg: 50
        movesnd: 2
        stopsnd: 4
        mins: Qt.vector3d(12.72, 1.28, 0)
        maxs: Qt.vector3d(12.88, 2.56, 0.64)
    }

    RotatingDoor {
        body: map.model_13
        targetname: "rotdoor"
        globalname: "c2a4e_rotdoor"
        position: Qt.vector3d(10.88, 1.68, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 40
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 48
    }

    MultipleTrigger {
        body: map.model_14
        targetname: "entrancedoorstrig"
        target: "rotdoor"
        wait: 4
    }

    ChangeLevelTrigger {
        body: map.model_15
        nextMap: "c2a4e"
        landmark: "c2a4e-c2a4g"
    }

    InfoLandmark {
        targetname: "c2a4e-c2a4g"
        position: Qt.vector3d(11.28, 2.08, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(12, 1.64, -2.88)
        eulerRotation: Qt.vector3d(0, -87, 0)
    }

    MultipleTrigger {
        body: map.model_16
        targetname: "entrancedoorstrig"
        target: "entrancedoors"
        wait: 4
    }

    RotatingDoor {
        body: map.model_17
        targetname: "rotdoor"
        globalname: "c2a4e_rotdoorglass"
        position: Qt.vector3d(10.88, 1.98, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 180
        speed: 40
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 48
        rendermode: 2
        renderamt: 110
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
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        rendermode: 2
        renderamt: 70
        mins: Qt.vector3d(5.12, 4.32, 4.48)
        maxs: Qt.vector3d(6.56, 5.12, 6.4)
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
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(11.76, 2.52, 1.64)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.82, 2.58, 1.44)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.97, 2.56, 1.32)
        source: "decals/_lime001.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.76, 1.29, 2)
        source: "decals/_oil1.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.65, 1.29, -4.8)
        source: "decals/_oil1.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.92, 1.29, 0.24)
        source: "decals/_oil2.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.97, 2.58, -1.36)
        source: "decals/_lime001.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.97, 2.74, -0.73)
        source: "decals/_lime004.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.97, 2.82, 0.32)
        source: "decals/_lime001.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.8, 2.58, -1.53)
        source: "decals/_lime001.png"
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(11.92, 3.28, 10.32)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(13.92, 3.28, 13.36)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(17.52, 3.28, 14.28)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(21.28, 3.28, 14.28)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 70
        rendercolor: "#000000"
    }

    ChangeLevelTrigger {
        body: map.model_26
        nextMap: "c2a5"
        landmark: "c2a4gc2a5"
    }

    InfoLandmark {
        targetname: "c2a4gc2a5"
        position: Qt.vector3d(22.96, 2.8, 12.8)
    }

    Door {
        body: map.model_27
        targetname: "g_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        lip: 0.16
        wait: 1
        movesnd: 6
        stopsnd: 7
        spawnflags: 4
        mins: Qt.vector3d(22.32, 0.64, 11.92)
        maxs: Qt.vector3d(22.56, 2.4, 12.8)
    }

    Door {
        body: map.model_28
        targetname: "g_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        lip: 0.16
        wait: 1
        movesnd: 6
        stopsnd: 7
        spawnflags: 4
        mins: Qt.vector3d(22.32, 0.64, 12.8)
        maxs: Qt.vector3d(22.56, 2.4, 13.68)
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

    ScientistDead {
        position: Qt.vector3d(11.2, 1.28, 2)
        eulerRotation: Qt.vector3d(0, 176, 0)
        pose: 2
        modelBody: 1
    }

    ScientistDead {
        position: Qt.vector3d(11.76, 1.28, 2.4)
        eulerRotation: Qt.vector3d(0, -15, 0)
        pose: 1
        modelBody: 3
    }

    ScientistDead {
        position: Qt.vector3d(12.32, 1.28, 1.92)
        eulerRotation: Qt.vector3d(0, 49, 0)
        modelBody: -1
    }

    InfoDecal {
        position: Qt.vector3d(11.24, 1.48, 1.84)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.68, 1.57, 1.68)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.34, 1.58, 1.44)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.34, 1.28, 1.96)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.13, 1.28, 2.37)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.44, 1.56, 1.8)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.31, 2.01, 1.84)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.97, 2.05, 1.54)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.3, 2.04, 1.44)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.49, 1.28, 2.44)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.47, 1.28, 1.47)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.85, 1.66, 1.44)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.58, 1.98, 1.73)
        source: "decals/_blood5.png"
    }

    HumanGrunt {
        position: Qt.vector3d(12.64, 1.44, 2.8)
        eulerRotation: Qt.vector3d(0, 42, 0)
        spawnflags: 3
    }

    Sentry {
        position: Qt.vector3d(11.2, 3.04, 1.76)
        eulerRotation: Qt.vector3d(0, -133, 0)
        spawnflags: 32
    }

    Sentry {
        position: Qt.vector3d(12.96, 3.04, 1.44)
        eulerRotation: Qt.vector3d(0, -133, 0)
        spawnflags: 32
    }

    Breakable {
        body: map.model_32
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(12, 1.28, 8.8)
        maxs: Qt.vector3d(12.64, 2.56, 9.44)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(12.32, 2.72, 9.12)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(12.32, 1.6, 9.12)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_33
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(12, 1.28, 8.16)
        maxs: Qt.vector3d(12.64, 1.92, 8.8)
    }

    Breakable {
        body: map.model_34
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(13.76, 1.28, 8.16)
        maxs: Qt.vector3d(14.4, 1.92, 8.8)
    }

    Explosion {
        targetname: "crateexpl2"
        position: Qt.vector3d(13.6, 2.72, 9.12)
        magnitude: 150
    }

    Breakable {
        body: map.model_35
        targetname: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(11.68, 3.52, 8)
        maxs: Qt.vector3d(14.72, 4, 11.36)
    }

    Breakable {
        body: map.model_36
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(13.28, 1.28, 8.8)
        maxs: Qt.vector3d(13.92, 2.56, 9.44)
    }

    Breakable {
        body: map.model_37
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(12.8, 1.28, 8.16)
        maxs: Qt.vector3d(13.44, 1.92, 8.8)
    }

    Explosion {
        targetname: "crateexpl2"
        position: Qt.vector3d(14.08, 2.08, 8.48)
        magnitude: 150
    }

    Breakable {
        body: map.model_38
        globalname: "c2a4g_crate4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 13
        spawnflags: 256
        mins: Qt.vector3d(18.56, 0.64, 13.2)
        maxs: Qt.vector3d(19.2, 1.12, 13.84)
    }

    Breakable {
        body: map.model_39
        globalname: "c2a4g_crate3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(17.92, 0.64, 13.36)
        maxs: Qt.vector3d(18.56, 1.6, 14)
    }

    Breakable {
        body: map.model_40
        globalname: "c2a4g_crate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(17.28, 0.64, 13.2)
        maxs: Qt.vector3d(17.92, 1.6, 13.84)
    }

    Breakable {
        body: map.model_41
        globalname: "c2a4g_crate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(16.64, 0.64, 13.36)
        maxs: Qt.vector3d(17.28, 1.12, 14)
    }

    Button {
        body: map.model_42
        target: "g_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 2
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(22.04, 0.96, 13.76)
        maxs: Qt.vector3d(22.08, 1.2, 13.92)
    }
}
