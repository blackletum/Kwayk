import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Unforeseen Consequences"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a1d/maps/lightmap.png")
    }

    Assets.C1a1d_map {
        id: map
    }

    Assets.C1a1d_map_hull0 {
    }

    Assets.C1a1d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a1d/meshes/solid_0_hull0_mesh.mesh")
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(1.76, -2.16, -10.4)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.6, 1.86, -14.77)
        source: "decals/_large%23s5.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.6, 1.86, -14.29)
        source: "decals/_large%23s1.png"
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_6
        mins: Qt.vector3d(3.28, -2.24, -11.64)
        maxs: Qt.vector3d(3.32, 0.16, -11.4)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_12
        targetname: "gear3"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_13
        targetname: "gear4"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_14
        mins: Qt.vector3d(4.4, 0.16, -15.08)
        maxs: Qt.vector3d(4.44, 3.52, -14.84)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.44, 0.2, -14.6)
        message: "/Ambience/wind1.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    Illusionary {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Illusionary {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    InfoLandmark {
        targetname: "c1a1c/d"
        position: Qt.vector3d(5.32, -0.4, -6.08)
    }

    ChangeLevelTrigger {
        body: map.model_18
        nextMap: "c1a1c"
        landmark: "c1a1c/d"
    }

    EnvSound {
        position: Qt.vector3d(0.48, -1.08, -8.96)
        radius: 2.56
        roomtype: 17
    }

    AmbientGeneric {
        position: Qt.vector3d(7.52, -1.6, -6.56)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 8
    }

    EnvSound {
        position: Qt.vector3d(0.02, -1.08, -8.96)
        radius: 2.56
        roomtype: 19
    }

    RotatingDoor {
        body: map.model_19
        position: Qt.vector3d(-9.25, -1.76, -11.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        movesnd: 10
    }

    Ladder {
        brush: map.model_20
        mins: Qt.vector3d(-10.16, -1.88, -10.08)
        maxs: Qt.vector3d(-10.12, 0.86, -9.68)
    }

    RotatingDoor {
        body: map.model_21
        position: Qt.vector3d(-12.78, 1.28, -9.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: -1
        movesnd: 9
        lockedSound: 12
        unlockedSound: 13
    }

    ChangeLevelTrigger {
        body: map.model_22
        nextMap: "c1a1c"
        landmark: "c1a1dtoc1a1c"
    }

    InfoLandmark {
        targetname: "c1a1dtoc1a1c"
        position: Qt.vector3d(-14.25, 2.12, -6.96)
    }

    Player {
        id: player
        position: Qt.vector3d(4.08, -1.6, -6.05)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Trigger {
        body: map.model_23
    }

    Trigger {
        body: map.model_24
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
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
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
