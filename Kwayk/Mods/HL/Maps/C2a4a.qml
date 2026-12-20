import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Residue Processing"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a4a/maps/lightmap.png")
    }

    Assets.C2a4a_map {
        id: map
    }

    Assets.C2a4a_map_hull0 {
        id: hull
    }

    Assets.C2a4a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4a/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c2a4"
        landmark: "lm1"
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(15.68, 1.28, -0.08)
    }

    Player {
        id: player
        position: Qt.vector3d(12.8, 0.64, 1.44)
        eulerRotation: Qt.vector3d(0, 58, 0)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(13.44, 1.96, 2.28)
        maxs: Qt.vector3d(13.48, 2.68, 2.84)
    }

    Ladder {
        brush: map.model_3
        mins: Qt.vector3d(12.68, 0.16, -2.68)
        maxs: Qt.vector3d(12.7, 0.8, -2.12)
    }

    Train {
        body: map.model_4
        target: "vat4a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.22
        dmg: 1000
        mins: Qt.vector3d(-7.68, -2.4, -0.16)
        maxs: Qt.vector3d(-5.76, 1.28, 1.76)
    }

    PathCorner {
        targetname: "vat4a"
        target: "vat4b"
        position: Qt.vector3d(-6.72, 1.92, 0.8)
        speed: 0.22
    }

    PathCorner {
        targetname: "vat4b"
        target: "vat4a"
        position: Qt.vector3d(-6.72, -0.16, 0.8)
        speed: 0.22
    }

    Train {
        body: map.model_5
        target: "vat1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.25
        dmg: 1000
        mins: Qt.vector3d(-10.88, -2.4, -0.16)
        maxs: Qt.vector3d(-8.96, 1.28, 1.76)
    }

    Train {
        body: map.model_6
        target: "vat7a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.25
        dmg: 1000
        mins: Qt.vector3d(-4.48, -2.4, -0.16)
        maxs: Qt.vector3d(-2.56, 1.28, 1.76)
    }

    Train {
        body: map.model_7
        target: "vat5a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.35
        dmg: 1000
        mins: Qt.vector3d(-7.68, -2.4, -3.36)
        maxs: Qt.vector3d(-5.76, 1.28, -1.44)
    }

    Train {
        body: map.model_8
        target: "vat2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.22
        dmg: 1000
        mins: Qt.vector3d(-10.88, -2.4, -3.36)
        maxs: Qt.vector3d(-8.96, 1.28, -1.44)
    }

    Train {
        body: map.model_9
        target: "vat3a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.2
        dmg: 1000
        mins: Qt.vector3d(-10.88, -2.4, -6.56)
        maxs: Qt.vector3d(-8.96, 1.28, -4.64)
    }

    Train {
        body: map.model_10
        target: "vat6a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.25
        dmg: 1000
        mins: Qt.vector3d(-7.68, -2.4, -6.56)
        maxs: Qt.vector3d(-5.76, 1.28, -4.64)
    }

    Train {
        body: map.model_11
        target: "vat9a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.22
        dmg: 1000
        mins: Qt.vector3d(-4.48, -2.4, -6.56)
        maxs: Qt.vector3d(-2.56, 1.28, -4.64)
    }

    PathCorner {
        targetname: "vat1b"
        target: "vat1a"
        position: Qt.vector3d(-9.92, -0.16, 0.8)
        speed: 0.25
    }

    PathCorner {
        targetname: "vat1a"
        target: "vat1b"
        position: Qt.vector3d(-9.92, 1.92, 0.8)
        speed: 0.25
    }

    PathCorner {
        targetname: "vat2b"
        target: "vat2a"
        position: Qt.vector3d(-9.92, -0.16, -2.4)
        speed: 0.22
    }

    PathCorner {
        targetname: "vat2a"
        target: "vat2b"
        position: Qt.vector3d(-9.92, 1.92, -2.4)
        speed: 0.22
    }

    PathCorner {
        targetname: "vat5b"
        target: "vat5a"
        position: Qt.vector3d(-6.72, -0.8, -2.4)
        speed: 0.35
    }

    PathCorner {
        targetname: "vat5a"
        target: "vat5b"
        position: Qt.vector3d(-6.72, 1.92, -2.4)
        speed: 0.35
    }

    PathCorner {
        targetname: "vat7b"
        target: "vat7a"
        position: Qt.vector3d(-3.52, -0.16, 0.8)
        speed: 0.25
    }

    PathCorner {
        targetname: "vat7a"
        target: "vat7b"
        position: Qt.vector3d(-3.52, 1.92, 0.8)
        speed: 0.25
    }

    PathCorner {
        targetname: "vat9b"
        target: "vat9a"
        position: Qt.vector3d(-3.52, -0.16, -5.6)
        speed: 0.22
    }

    PathCorner {
        targetname: "vat9a"
        target: "vat9b"
        position: Qt.vector3d(-3.52, 1.92, -5.6)
        speed: 0.22
    }

    PathCorner {
        targetname: "vat6b"
        target: "vat6a"
        position: Qt.vector3d(-6.72, -0.16, -5.6)
        speed: 0.25
    }

    PathCorner {
        targetname: "vat6a"
        target: "vat6b"
        position: Qt.vector3d(-6.72, 1.92, -5.6)
        speed: 0.25
    }

    PathCorner {
        targetname: "vat3b"
        target: "vat3a"
        position: Qt.vector3d(-9.92, -0.32, -5.6)
        speed: 0.2
    }

    PathCorner {
        targetname: "vat3a"
        target: "vat3b"
        position: Qt.vector3d(-9.92, 1.92, -5.6)
        speed: 0.2
    }

    Rotating {
        body: map.model_12
        targetname: "stirrods"
        position: Qt.vector3d(-6.08, -1.12, 10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        message: "ambience/boomer.wav"
        looped: true
        volume: 10
        spawnflags: 1
    }

    Rotating {
        body: map.model_13
        targetname: "stirrods"
        position: Qt.vector3d(-2.24, -1.12, 10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        message: "ambience/boomer.wav"
        looped: true
        volume: 7
        spawnflags: 3
    }

    Bubbles {
        body: map.model_14
        density: 3
        frequency: 4
        mins: Qt.vector3d(8.48, -0.48, -1.76)
        maxs: Qt.vector3d(8.96, 0.76, -1.28)
    }

    Bubbles {
        body: map.model_15
        density: 5
        frequency: 6
        mins: Qt.vector3d(9.76, 0, -4)
        maxs: Qt.vector3d(10.4, 0.64, -3.84)
    }

    Bubbles {
        body: map.model_16
        density: 2
        frequency: 5
        mins: Qt.vector3d(11.2, -0.48, -3.04)
        maxs: Qt.vector3d(11.68, 0.8, -2.56)
    }

    Bubbles {
        body: map.model_17
        density: 4
        frequency: 4
        mins: Qt.vector3d(10.24, -0.48, -1.6)
        maxs: Qt.vector3d(10.88, 0.8, -1.12)
    }

    Bubbles {
        body: map.model_18
        density: 2
        frequency: 2
        mins: Qt.vector3d(-2.56, -2.56, 8.96)
        maxs: Qt.vector3d(-2.08, -1.28, 9.44)
    }

    Bubbles {
        body: map.model_19
        density: 2
        frequency: 2
        mins: Qt.vector3d(-4.16, -2.56, 11.04)
        maxs: Qt.vector3d(-3.68, -1.28, 11.52)
    }

    Bubbles {
        body: map.model_20
        density: 2
        frequency: 2
        mins: Qt.vector3d(-4.8, -2.56, 9.28)
        maxs: Qt.vector3d(-3.84, -1.28, 9.76)
    }

    Bubbles {
        body: map.model_21
        density: 2
        frequency: 2
        mins: Qt.vector3d(-7.2, -2.56, 10.56)
        maxs: Qt.vector3d(-6.72, -1.28, 11.68)
    }

    Bubbles {
        body: map.model_22
        density: 2
        frequency: 2
        mins: Qt.vector3d(-2.72, -2.56, 11.84)
        maxs: Qt.vector3d(-2.24, -1.28, 12.16)
    }

    AmbientGeneric {
        position: Qt.vector3d(10.08, 2.08, 0.64)
        message: "ambience/boomer.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.8, 0.96, -1.6)
        message: "ambience/drips.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.8, 0.96, 1.6)
        message: "ambience/drips.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(3.84, 0, -2.4)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(6.4, 0.96, -2.4)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(1.28, -0.04, -2.4)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.28, -0.32, -2.4)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.52, -1.6, -2.4)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.76, -1.6, -1.92)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.44, -1.6, 0.64)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-12.96, -1.6, 3.2)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.52, -0.96, 10.56)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-8.96, -0.96, 10.56)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.04, -0.96, 1.28)
        message: "ambience/industrial2.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-4, -0.96, -5.12)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-10.4, -0.96, -5.12)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-10.4, -0.96, 1.28)
        message: "ambience/industrial2.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    Ladder {
        brush: map.model_23
        mins: Qt.vector3d(-14.44, -2.56, 0.04)
        maxs: Qt.vector3d(-14.2, -1.44, 0.08)
    }

    RotatingDoor {
        body: map.model_24
        targetname: "9tanksdoor"
        position: Qt.vector3d(-5, -2.26, 3.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 70
        wait: -1
        movesnd: 8
        stopsnd: 6
        lockedSound: 12
        unlockedSound: 13
        spawnflags: 32
    }

    EnvSound {
        position: Qt.vector3d(12.32, 0.16, 2.24)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(6.56, 2.08, 1.2)
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-4.96, 0.96, 3.52)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-4.64, -1.6, 2.4)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-8.64, -0.96, 4.16)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-8.8, -0.64, 9.04)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-9.28, -0.64, 9.12)
        radius: 2.56
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-9.44, -0.64, 4.16)
        radius: 2.56
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-4.64, -1.6, 8)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-9.76, 0.48, 10.56)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-13.28, 0, -2.4)
        radius: 2.56
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(6.72, 0.96, -2.4)
        radius: 0.64
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(-3.04, 0.16, -2.4)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-11.84, -1.6, -2.4)
        radius: 0.64
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(-8.48, -0.96, 10.56)
        radius: 2.56
        roomtype: 27
    }

    ChangeLevelTrigger {
        body: map.model_25
        nextMap: "c2a4b"
        landmark: "lm2"
    }

    InfoLandmark {
        targetname: "lm2"
        position: Qt.vector3d(3.04, -1.6, 13.12)
    }

    Friction {
        body: map.model_26
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-11.12, -0.8, 1.36)
        maxs: Qt.vector3d(-10.48, -0.78, 2)
    }

    Friction {
        body: map.model_27
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-11.12, -0.8, -0.4)
        maxs: Qt.vector3d(-10.48, -0.78, 0.24)
    }

    Friction {
        body: map.model_28
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.36, -0.8, -0.4)
        maxs: Qt.vector3d(-8.72, -0.78, 0.24)
    }

    Friction {
        body: map.model_29
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.36, -0.8, 1.36)
        maxs: Qt.vector3d(-8.72, -0.78, 2)
    }

    Friction {
        body: map.model_30
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.8, -0.8, 0.24)
        maxs: Qt.vector3d(-8.72, -0.78, 1.36)
    }

    Friction {
        body: map.model_31
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-11.12, -0.8, 0.24)
        maxs: Qt.vector3d(-11.04, -0.78, 1.36)
    }

    Friction {
        body: map.model_32
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.48, -0.8, -0.4)
        maxs: Qt.vector3d(-9.36, -0.78, -0.32)
    }

    Friction {
        body: map.model_33
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.48, -0.8, 1.92)
        maxs: Qt.vector3d(-9.36, -0.78, 2)
    }

    Friction {
        body: map.model_34
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.28, -0.8, -0.4)
        maxs: Qt.vector3d(-6.16, -0.78, -0.32)
    }

    Friction {
        body: map.model_35
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.28, -0.8, 1.92)
        maxs: Qt.vector3d(-6.16, -0.78, 2)
    }

    Friction {
        body: map.model_36
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.16, -0.8, 1.36)
        maxs: Qt.vector3d(-5.52, -0.78, 2)
    }

    Friction {
        body: map.model_37
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.6, -0.8, 0.24)
        maxs: Qt.vector3d(-5.52, -0.78, 1.36)
    }

    Friction {
        body: map.model_38
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.16, -0.8, -0.4)
        maxs: Qt.vector3d(-5.52, -0.78, 0.24)
    }

    Friction {
        body: map.model_39
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, 1.36)
        maxs: Qt.vector3d(-7.28, -0.78, 2)
    }

    Friction {
        body: map.model_40
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, 0.24)
        maxs: Qt.vector3d(-7.84, -0.78, 1.36)
    }

    Friction {
        body: map.model_41
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, -0.4)
        maxs: Qt.vector3d(-7.28, -0.78, 0.24)
    }

    Friction {
        body: map.model_42
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.08, -0.8, -0.4)
        maxs: Qt.vector3d(-2.96, -0.78, -0.32)
    }

    Friction {
        body: map.model_43
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.08, -0.8, 1.92)
        maxs: Qt.vector3d(-2.96, -0.78, 2)
    }

    Friction {
        body: map.model_44
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.96, -0.8, 1.36)
        maxs: Qt.vector3d(-2.32, -0.78, 2)
    }

    Friction {
        body: map.model_45
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.4, -0.8, 0.24)
        maxs: Qt.vector3d(-2.32, -0.78, 1.36)
    }

    Friction {
        body: map.model_46
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.96, -0.8, -0.4)
        maxs: Qt.vector3d(-2.32, -0.78, 0.24)
    }

    Friction {
        body: map.model_47
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.72, -0.8, 1.36)
        maxs: Qt.vector3d(-4.08, -0.78, 2)
    }

    Friction {
        body: map.model_48
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.72, -0.8, 0.24)
        maxs: Qt.vector3d(-4.64, -0.78, 1.36)
    }

    Friction {
        body: map.model_49
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.72, -0.8, -0.4)
        maxs: Qt.vector3d(-4.08, -0.78, 0.24)
    }

    Friction {
        body: map.model_50
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.28, -0.8, -3.6)
        maxs: Qt.vector3d(-6.16, -0.78, -3.52)
    }

    Friction {
        body: map.model_51
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.28, -0.8, -1.28)
        maxs: Qt.vector3d(-6.16, -0.78, -1.2)
    }

    Friction {
        body: map.model_52
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.16, -0.8, -1.84)
        maxs: Qt.vector3d(-5.52, -0.78, -1.2)
    }

    Friction {
        body: map.model_53
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.6, -0.8, -2.96)
        maxs: Qt.vector3d(-5.52, -0.78, -1.84)
    }

    Friction {
        body: map.model_54
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.16, -0.8, -3.6)
        maxs: Qt.vector3d(-5.52, -0.78, -2.96)
    }

    Friction {
        body: map.model_55
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, -1.84)
        maxs: Qt.vector3d(-7.28, -0.78, -1.2)
    }

    Friction {
        body: map.model_56
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, -2.96)
        maxs: Qt.vector3d(-7.84, -0.78, -1.84)
    }

    Friction {
        body: map.model_57
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, -3.6)
        maxs: Qt.vector3d(-7.28, -0.78, -2.96)
    }

    Friction {
        body: map.model_58
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.48, -0.8, -6.8)
        maxs: Qt.vector3d(-9.36, -0.78, -6.72)
    }

    Friction {
        body: map.model_59
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-10.48, -0.8, -4.48)
        maxs: Qt.vector3d(-9.36, -0.78, -4.4)
    }

    Friction {
        body: map.model_60
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.36, -0.8, -5.04)
        maxs: Qt.vector3d(-8.72, -0.78, -4.4)
    }

    Friction {
        body: map.model_61
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8.8, -0.8, -6.16)
        maxs: Qt.vector3d(-8.72, -0.78, -5.04)
    }

    Friction {
        body: map.model_62
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.36, -0.8, -6.8)
        maxs: Qt.vector3d(-8.72, -0.78, -6.16)
    }

    Friction {
        body: map.model_63
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-11.12, -0.8, -5.04)
        maxs: Qt.vector3d(-10.48, -0.78, -4.4)
    }

    Friction {
        body: map.model_64
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-11.12, -0.8, -6.16)
        maxs: Qt.vector3d(-11.04, -0.78, -5.04)
    }

    Friction {
        body: map.model_65
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-11.12, -0.8, -6.8)
        maxs: Qt.vector3d(-10.48, -0.78, -6.16)
    }

    Friction {
        body: map.model_66
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.28, -0.8, -6.8)
        maxs: Qt.vector3d(-6.16, -0.78, -6.72)
    }

    Friction {
        body: map.model_67
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.28, -0.8, -4.48)
        maxs: Qt.vector3d(-6.16, -0.78, -4.4)
    }

    Friction {
        body: map.model_68
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.16, -0.8, -5.04)
        maxs: Qt.vector3d(-5.52, -0.78, -4.4)
    }

    Friction {
        body: map.model_69
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.6, -0.8, -6.16)
        maxs: Qt.vector3d(-5.52, -0.78, -5.04)
    }

    Friction {
        body: map.model_70
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.16, -0.8, -6.8)
        maxs: Qt.vector3d(-5.52, -0.78, -6.16)
    }

    Friction {
        body: map.model_71
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, -5.04)
        maxs: Qt.vector3d(-7.28, -0.78, -4.4)
    }

    Friction {
        body: map.model_72
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, -6.16)
        maxs: Qt.vector3d(-7.84, -0.78, -5.04)
    }

    Friction {
        body: map.model_73
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.92, -0.8, -6.8)
        maxs: Qt.vector3d(-7.28, -0.78, -6.16)
    }

    Friction {
        body: map.model_74
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.08, -0.8, -6.8)
        maxs: Qt.vector3d(-2.96, -0.78, -6.72)
    }

    Friction {
        body: map.model_75
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.08, -0.8, -4.48)
        maxs: Qt.vector3d(-2.96, -0.78, -4.4)
    }

    Friction {
        body: map.model_76
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.96, -0.8, -5.04)
        maxs: Qt.vector3d(-2.32, -0.78, -4.4)
    }

    Friction {
        body: map.model_77
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.4, -0.8, -6.16)
        maxs: Qt.vector3d(-2.32, -0.78, -5.04)
    }

    Friction {
        body: map.model_78
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.96, -0.8, -6.8)
        maxs: Qt.vector3d(-2.32, -0.78, -6.16)
    }

    Friction {
        body: map.model_79
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.72, -0.8, -5.04)
        maxs: Qt.vector3d(-4.08, -0.78, -4.4)
    }

    Friction {
        body: map.model_80
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.72, -0.8, -6.16)
        maxs: Qt.vector3d(-4.64, -0.78, -5.04)
    }

    Friction {
        body: map.model_81
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.72, -0.8, -6.8)
        maxs: Qt.vector3d(-4.08, -0.78, -6.16)
    }

    Friction {
        body: map.model_82
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.96, -0.8, 8.96)
        maxs: Qt.vector3d(-3.36, -0.78, 9.12)
    }

    Friction {
        body: map.model_83
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.96, -0.8, 12)
        maxs: Qt.vector3d(-3.36, -0.78, 12.16)
    }

    Friction {
        body: map.model_84
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.72, -0.8, 12.32)
        maxs: Qt.vector3d(-1.76, -0.78, 12.48)
    }

    Friction {
        body: map.model_85
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.72, -0.8, 8.64)
        maxs: Qt.vector3d(-1.76, -0.78, 8.8)
    }

    Friction {
        body: map.model_86
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.56, -0.8, 8.64)
        maxs: Qt.vector3d(-5.6, -0.78, 8.8)
    }

    Friction {
        body: map.model_87
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-6.56, -0.8, 12.32)
        maxs: Qt.vector3d(-5.6, -0.78, 12.48)
    }

    Friction {
        body: map.model_88
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.6, -0.8, 12)
        maxs: Qt.vector3d(-4.96, -0.78, 12.48)
    }

    Friction {
        body: map.model_89
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.36, -0.8, 12)
        maxs: Qt.vector3d(-2.72, -0.78, 12.48)
    }

    Friction {
        body: map.model_90
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-5.6, -0.8, 8.64)
        maxs: Qt.vector3d(-4.96, -0.78, 9.12)
    }

    Friction {
        body: map.model_91
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.36, -0.8, 8.64)
        maxs: Qt.vector3d(-2.72, -0.78, 9.12)
    }

    Friction {
        body: map.model_92
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.76, -0.8, 12.04)
        maxs: Qt.vector3d(-1.12, -0.78, 12.48)
    }

    Friction {
        body: map.model_93
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.76, -0.8, 8.64)
        maxs: Qt.vector3d(-1.12, -0.78, 9.08)
    }

    Friction {
        body: map.model_94
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.2, -0.8, 8.64)
        maxs: Qt.vector3d(-6.56, -0.78, 9.08)
    }

    Friction {
        body: map.model_95
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.2, -0.8, 12.04)
        maxs: Qt.vector3d(-6.56, -0.78, 12.48)
    }

    Friction {
        body: map.model_96
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.2, -0.8, 11.6)
        maxs: Qt.vector3d(-0.64, -0.78, 12.16)
    }

    Friction {
        body: map.model_97
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.2, -0.8, 8.96)
        maxs: Qt.vector3d(-0.64, -0.78, 9.52)
    }

    Friction {
        body: map.model_98
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.76, -0.8, 11.04)
        maxs: Qt.vector3d(-0.32, -0.78, 11.68)
    }

    Friction {
        body: map.model_99
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.76, -0.8, 9.44)
        maxs: Qt.vector3d(-0.32, -0.78, 10.08)
    }

    Friction {
        body: map.model_100
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.84, -0.8, 9.44)
        maxs: Qt.vector3d(-7.56, -0.78, 9.76)
    }

    Friction {
        body: map.model_101
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-8, -0.8, 11.04)
        maxs: Qt.vector3d(-7.56, -0.78, 11.68)
    }

    Friction {
        body: map.model_102
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.68, -0.8, 11.6)
        maxs: Qt.vector3d(-7.12, -0.78, 12.16)
    }

    Friction {
        body: map.model_103
        modifier: 5
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-7.68, -0.8, 8.96)
        maxs: Qt.vector3d(-7.12, -0.78, 9.52)
    }

    Cockroach {
        position: Qt.vector3d(10.72, 0, 1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(8.8, 0, 1.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(9.28, 0, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.16, 0, 0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(10.72, 0, 0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12, 0, 1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(9.44, 0, 0.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(10.88, 0, 0.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(11.52, 0, 0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(9.63, 0, 2.75)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(7.71, 0, 2.91)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(8.19, 0, 2.43)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(11.52, 0, 2.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(10.91, 0, 2.75)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(8.35, 0, 2.11)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(9.44, 0, 1.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(10.43, 0, 1.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(9.79, 0, 0.83)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.67, 0, 2.43)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.51, 0, 2.43)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(11.39, 0, 0.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(12.03, 0, 1.63)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.72, 0.16, -4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(3.68, 0.16, -4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.4, 0.16, -4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-0.8, -2.72, 7.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-2.08, -2.72, 7.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-1.6, -2.72, 6.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-0.16, -2.72, 8.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-3.52, -2.72, 8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-7.04, -2.72, 8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-8, -2.72, 8.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-10.08, -2.72, 9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-11.2, -2.72, 8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-11.84, -2.72, 6.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-11.52, -2.72, 5.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-11.52, -2.72, 6.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-7.68, -2.72, 8.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-7.04, -2.72, 8.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-0.16, -2.72, 6.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-0.48, -2.72, 8.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(0.8, -2.72, 7.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-8.32, -2.72, 3.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-7.84, -2.72, 4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-7.68, -2.72, 3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-8.32, -2.72, 4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Water {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        rendermode: 2
        renderamt: 200
        renderfx: 1
        mins: Qt.vector3d(6.56, -0.32, 3.68)
        maxs: Qt.vector3d(13.92, -0.16, 4.32)
    }

    Water {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        rendermode: 2
        renderamt: 200
        renderfx: 1
        mins: Qt.vector3d(13.28, -0.32, -5.6)
        maxs: Qt.vector3d(13.92, -0.16, 4.32)
    }

    Wall {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(0.16, -0.96, 10.56)
        radius: 0.64
        roomtype: 3
    }

    AmbientGeneric {
        position: Qt.vector3d(0, -0.96, 10.56)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(2.56, -0.96, 10.56)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(3.04, -1.52, 12.16)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(3.84, -1.6, 14.08)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    Wall {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(-1.28, -0.96, 10.56)
        radius: 2.56
        roomtype: 27
    }

    Wall {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_112
        mins: Qt.vector3d(-4.56, -2.52, -1.58)
        maxs: Qt.vector3d(-4.34, -0.93, -1.36)
    }

    Wall {
        body: map.model_113
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_114
        targetname: "1tankdoor"
        position: Qt.vector3d(-5, -2.26, 7.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 70
        wait: -1
        movesnd: 8
        stopsnd: 6
        lockedSound: 12
        unlockedSound: 13
        spawnflags: 32
    }

    Ladder {
        brush: map.model_115
        mins: Qt.vector3d(-8.44, -2.56, 9.68)
        maxs: Qt.vector3d(-8.2, -0.64, 9.72)
    }

    Wall {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_117
        mins: Qt.vector3d(-7.64, -2.56, 9.88)
        maxs: Qt.vector3d(-7.6, -0.64, 10.12)
    }

    Wall {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_120
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_121
        target: "9tanksdoor"
    }

    GibShooter {
        targetname: "gibs"
        position: Qt.vector3d(10.24, 6.4, -2.4)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 1.2
        count: 10
        speed: 2
        variance: 0.15
        life: 2
    }

    OnceTrigger {
        body: map.model_122
        target: "gibs"
    }

    OnceTrigger {
        body: map.model_123
        target: "1tankdoor"
    }

    Water {
        body: map.model_124
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        rendermode: 2
        renderamt: 200
        renderfx: 1
        mins: Qt.vector3d(6.56, -0.32, -5.6)
        maxs: Qt.vector3d(7.2, -0.16, 4.32)
    }

    AmbientGeneric {
        position: Qt.vector3d(-4, -0.96, 10.56)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_125
        target: "1tankdoorb"
    }

    EnvSound {
        position: Qt.vector3d(15.68, 1.28, 0.08)
        radius: 2.56
        roomtype: 6
    }

    Sprite {
        position: Qt.vector3d(3.88, 1.92, 1)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(0.28, 1.92, -3.96)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(3, 1.92, -4.44)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(-0.84, 1.92, -0.12)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(-1.24, 1.92, 3.4)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(-10.52, -0.92, 4.44)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(-11.76, -0.92, 6.64)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(-10.52, -0.92, 8.76)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
    }

    Sprite {
        position: Qt.vector3d(6.88, 2.6, 1.2)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(10.04, 3.08, -0.2)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(10.04, 3.08, -4.6)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(12.76, 3.08, -2.4)
        source: "sprites/glow03.png"
        framerate: 10
        rendermode: 3
        renderamt: 250
        rendercolor: "#fabe50"
        renderfx: 14
    }

    Water {
        body: map.model_126
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        rendermode: 2
        renderamt: 200
        renderfx: 1
        mins: Qt.vector3d(6.56, -0.32, -5.6)
        maxs: Qt.vector3d(13.92, -0.16, -4.96)
    }

    RotatingDoor {
        body: map.model_127
        targetname: "1tankdoorb"
        position: Qt.vector3d(-9.08, -2.26, 9.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 70
        wait: -1
        movesnd: 8
        stopsnd: 6
        lockedSound: 12
        unlockedSound: 13
        spawnflags: 32
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.6, -0.8, 5.44)
        message: "ambience/drips.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    InfoDecal {
        position: Qt.vector3d(-5.45, 0.16, 3.57)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.92, 0.16, 3.74)
        source: "decals/_blood3.png"
    }

    Wall {
        body: map.model_128
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barney {
        targetname: "barn_run_barn"
        position: Qt.vector3d(10.08, 0, 2.32)
        eulerRotation: Qt.vector3d(0, 38, 0)
    }

    Headcrab {
        targetname: "crab_hold_crab2"
        position: Qt.vector3d(7.52, 0, -1.04)
        eulerRotation: Qt.vector3d(0, -139, 0)
        triggerCondition: 4
        triggerTarget: "barn_run_ms"
    }

    Headcrab {
        targetname: "crab_hold_crab1"
        position: Qt.vector3d(7.76, 0, 0)
        eulerRotation: Qt.vector3d(0, -139, 0)
        triggerCondition: 4
        triggerTarget: "barn_run_ms"
    }

    Pushable {
        body: map.model_129
        grabbable: false
        mins: Qt.vector3d(-0.53, -0.32, -0.39)
        maxs: Qt.vector3d(0.53, 0.32, 0.39)
    }

    Pushable {
        body: map.model_130
        grabbable: false
        mins: Qt.vector3d(-0.47, -0.32, -0.5)
        maxs: Qt.vector3d(0.47, 0.32, 0.5)
    }

    Pushable {
        body: map.model_131
        grabbable: false
        mins: Qt.vector3d(-0.2, -0.16, -0.2)
        maxs: Qt.vector3d(0.2, 0.16, 0.2)
    }

    Pushable {
        body: map.model_132
        grabbable: false
        mins: Qt.vector3d(-0.2, -0.16, -0.23)
        maxs: Qt.vector3d(0.2, 0.16, 0.23)
    }

    Bubbles {
        body: map.model_133
        density: 4
        frequency: 4
        mins: Qt.vector3d(8.64, -0.48, -3.44)
        maxs: Qt.vector3d(9.28, 0.72, -2.96)
    }

    Bubbles {
        body: map.model_134
        density: 4
        frequency: 4
        mins: Qt.vector3d(9.28, -0.48, -2.72)
        maxs: Qt.vector3d(9.92, 0.8, -2.24)
    }

    HealthCharger {
        body: map.model_135
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(2.72, 0.48, -4.96)
        maxs: Qt.vector3d(3.04, 0.96, -4.88)
    }

    Pushable {
        body: map.model_136
        grabbable: false
        mins: Qt.vector3d(-0.62, -0.31, -0.33)
        maxs: Qt.vector3d(0.62, 0.31, 0.33)
    }

    Pushable {
        body: map.model_137
        grabbable: false
        mins: Qt.vector3d(-0.37, -0.32, -0.35)
        maxs: Qt.vector3d(0.37, 0.32, 0.35)
    }

    HurtTrigger {
        body: map.model_138
        dmg: 5
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_139
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_140
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_141
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_142
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_143
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_144
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_145
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_146
        dmg: 3
        damagetype: 131072
    }

    HealthCharger {
        body: map.model_147
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(0.72, -2.4, 5.92)
        maxs: Qt.vector3d(1.04, -1.92, 6)
    }

    HurtTrigger {
        body: map.model_148
        dmg: 3
        damagetype: 131072
    }

    Wall {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Sprite {
        position: Qt.vector3d(-1, 1.27, 0.28)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-0.92, 1.3, 0.28)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-0.84, 1.33, 0.28)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Wall {
        body: map.model_150
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Barnacle {
        position: Qt.vector3d(2.4, 3.04, -1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(3.04, 3.04, -3.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Shooter {
        targetname: "slimeshoot"
        position: Qt.vector3d(10, 0.8, -0.96)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 3
        variance: 0.15
        life: 1
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    MultiManager {
        targetname: "slimeshoot_mma"
        position: Qt.vector3d(9.68, 0.16, -1.28)
        targets: [{ name: "slimeshoot_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "slimeshoot_mm"
        position: Qt.vector3d(10, 0.16, -1.28)
        triggerstate: 1
    }

    MultiManager {
        targetname: "slimeshoot_mm"
        position: Qt.vector3d(10.32, 0.16, -1.28)
        targets: [{ name: "slimeshoot", delay: 0 }, { name: "slimeshoot_mma", delay: 6 }]
    }

    Shooter {
        targetname: "slimeshoot2"
        position: Qt.vector3d(9.52, 0.8, -3.68)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 5
        variance: 0.15
        life: 1
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    MultiManager {
        targetname: "slimeshoot2_mma"
        position: Qt.vector3d(9.2, 0.16, -4)
        targets: [{ name: "slimeshoot2_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "slimeshoot2_mm"
        position: Qt.vector3d(9.52, 0.16, -4)
        triggerstate: 1
        delay: 1.5
    }

    MultiManager {
        targetname: "slimeshoot2_mm"
        position: Qt.vector3d(9.84, 0.16, -4)
        targets: [{ name: "slimeshoot2", delay: 0 }, { name: "slimeshoot2_mma", delay: 5 }]
    }

    MultiManager {
        targetname: "slimeshoot3_mma"
        position: Qt.vector3d(10, 0.16, -3.04)
        targets: [{ name: "slimeshoot3_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "slimeshoot3_mm"
        position: Qt.vector3d(10.32, 0.16, -3.04)
        triggerstate: 1
        delay: 2
    }

    Shooter {
        targetname: "slimeshoot3"
        position: Qt.vector3d(10.32, 0.8, -2.72)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 4.5
        variance: 0.15
        life: 1
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    MultiManager {
        targetname: "slimeshoot3_mm"
        position: Qt.vector3d(10.64, 0.16, -3.04)
        targets: [{ name: "slimeshoot3", delay: 0 }, { name: "slimeshoot3_mma", delay: 7 }]
    }

    Shooter {
        targetname: "slimeshoot4"
        position: Qt.vector3d(11.6, 0.8, -1.6)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 6
        variance: 0.15
        life: 1
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    AutoTrigger {
        target: "slimeshoot4_mm"
        position: Qt.vector3d(11.6, 0.16, -1.92)
        triggerstate: 1
        delay: 2
    }

    MultiManager {
        targetname: "slimeshoot4_mma"
        position: Qt.vector3d(11.28, 0.16, -1.92)
        targets: [{ name: "slimeshoot4_mm", delay: 0 }]
    }

    MultiManager {
        targetname: "slimeshoot4_mm"
        position: Qt.vector3d(11.92, 0.16, -1.92)
        targets: [{ name: "slimeshoot4", delay: 0 }, { name: "slimeshoot4_mma", delay: 5 }]
    }

    AutoTrigger {
        target: "slimeshoot11_mm"
        position: Qt.vector3d(-5.36, -1.28, 11.2)
        triggerstate: 1
        delay: 2
    }

    MultiManager {
        targetname: "slimeshoot11_mma"
        position: Qt.vector3d(-5.68, -1.28, 11.2)
        targets: [{ name: "slimeshoot11_mm", delay: 0 }]
    }

    MultiManager {
        targetname: "slimeshoot11_mm"
        position: Qt.vector3d(-5.04, -1.28, 11.2)
        targets: [{ name: "slimeshoot11", delay: 0 }, { name: "slimeshoot11_mma", delay: 5 }]
    }

    Shooter {
        targetname: "slimeshoot11"
        position: Qt.vector3d(-5.36, -1.28, 11.52)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 4.5
        variance: 0.15
        life: 1
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    Shooter {
        targetname: "slimeshoot12"
        position: Qt.vector3d(-6.32, -1.28, 9.76)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 3
        variance: 0.15
        life: 1
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    MultiManager {
        targetname: "slimeshoot12_mma"
        position: Qt.vector3d(-6.64, -1.28, 9.44)
        targets: [{ name: "slimeshoot12_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "slimeshoot12_mm"
        position: Qt.vector3d(-6.32, -1.28, 9.44)
        triggerstate: 1
        delay: 1
    }

    MultiManager {
        targetname: "slimeshoot12_mm"
        position: Qt.vector3d(-6, -1.28, 9.44)
        targets: [{ name: "slimeshoot12", delay: 0 }, { name: "slimeshoot12_mma", delay: 6 }]
    }

    MultiManager {
        targetname: "slimeshoot13_mma"
        position: Qt.vector3d(-4.4, -1.28, 9.76)
        targets: [{ name: "slimeshoot13_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "slimeshoot13_mm"
        position: Qt.vector3d(-4.08, -1.28, 9.76)
        triggerstate: 1
        delay: 2.5
    }

    Shooter {
        targetname: "slimeshoot13"
        position: Qt.vector3d(-4.08, -1.28, 10.08)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 3.5
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    MultiManager {
        targetname: "slimeshoot13_mm"
        position: Qt.vector3d(-3.76, -1.28, 9.76)
        targets: [{ name: "slimeshoot13", delay: 0 }, { name: "slimeshoot13_mma", delay: 6 }]
    }

    MultiManager {
        targetname: "slimeshoot14_mma"
        position: Qt.vector3d(-2.96, -1.28, 11.04)
        targets: [{ name: "slimeshoot14_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "slimeshoot14_mm"
        position: Qt.vector3d(-2.64, -1.28, 11.04)
        triggerstate: 1
        delay: 1.5
    }

    Shooter {
        targetname: "slimeshoot14"
        position: Qt.vector3d(-2.64, -1.28, 11.36)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 4
        variance: 0.15
        life: 1
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    MultiManager {
        targetname: "slimeshoot14_mm"
        position: Qt.vector3d(-2.32, -1.28, 11.04)
        targets: [{ name: "slimeshoot14", delay: 0 }, { name: "slimeshoot14_mma", delay: 6 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.96, 1.33, 0.16)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Barnacle {
        position: Qt.vector3d(-4.16, 3.04, 4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "crab_hold"
        position: Qt.vector3d(7.76, 0, 0)
        entity: "crab_hold_crab1"
        idle: "idle1"
        radius: 5.12
        angle: 221
    }

    ScriptedSequence {
        targetname: "crab_hold"
        position: Qt.vector3d(7.52, 0, -1.04)
        entity: "crab_hold_crab2"
        idle: "idle1"
        radius: 5.12
        angle: 221
    }

    ScriptedSequence {
        targetname: "crab_hold"
        position: Qt.vector3d(10.08, 0, 2.32)
        entity: "barn_run_barn"
        idle: "idle1"
        radius: 5.12
        angle: 45
    }

    OnceTrigger {
        body: map.model_151
        target: "crab_hold"
    }

    ArmorCharger {
        body: map.model_152
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-7.04, -2.4, 5.6)
        maxs: Qt.vector3d(-6.96, -1.92, 5.92)
    }

    Headcrab {
        targetname: "barn_talk"
        position: Qt.vector3d(-4.8, -2.72, 4.64)
        eulerRotation: Qt.vector3d(0, 122, 0)
    }

    Headcrab {
        targetname: "barn_talk"
        position: Qt.vector3d(-5.28, -2.72, 4.48)
        eulerRotation: Qt.vector3d(0, 122, 0)
    }

    Trigger {
        body: map.model_153
    }

    Trigger {
        body: map.model_154
    }

    Breakable {
        body: map.model_155
        target: "pipebreak"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 4
        mins: Qt.vector3d(-14.88, -1.92, 1.12)
        maxs: Qt.vector3d(-14.24, -1.28, 6.4)
    }

    AmbientGeneric {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.16, -1.39, 4.8)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.2, -1.45, 4.92)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.12, -1.42, 4.92)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.04, -1.39, 4.92)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.16, -1.81, 2.76)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.2, -1.75, 2.88)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.12, -1.78, 2.84)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.04, -1.81, 2.8)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "pipebreak"
        position: Qt.vector3d(-13.96, -1.84, 2.76)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 1.25
        framerate: 10
        rendermode: 5
        renderamt: 64
        rendercolor: "#000000"
        spawnflags: 1
    }

    WallToggle {
        body: map.model_156
        targetname: "pipebreak"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-14.66, -2.71, 1.78)
        maxs: Qt.vector3d(-13.64, -2.55, 5.31)
    }

    Shooter {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.56, -1.6, 1.44)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 1
        count: 15
        speed: 3
        variance: 0.35
        life: 5
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.5
            rendermode: 5
            renderamt: 200
            rendercolor: "#05aa1e"
        }
    }

    Shooter {
        targetname: "pipebreak"
        position: Qt.vector3d(-14.56, -1.6, 6.16)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 15
        speed: 3
        variance: 0.35
        life: 5
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.5
            rendermode: 5
            renderamt: 200
            rendercolor: "#05aa1e"
        }
    }

    Trigger {
        body: map.model_157
    }

    ScriptedSequence {
        targetname: "barn_run"
        position: Qt.vector3d(2.4, 0.16, -1.44)
        entity: "barn_run_barn"
        moveTo: 2
        radius: 5.12
        angle: 352
        delay: 1
    }

    MultiSource {
        targetname: "barn_run_ms"
        target: "barn_run"
        position: Qt.vector3d(8, 0.16, 0.48)
    }

    HurtTrigger {
        body: map.model_158
        dmg: 10
        damagetype: 2097152
    }

    HurtTrigger {
        body: map.model_159
        targetname: "pipebreak"
        dmg: 5
        damagetype: 2097152
    }

    HurtTrigger {
        body: map.model_160
        targetname: "pipebreak"
        dmg: 5
        damagetype: 2097152
    }

    GlockclipItem {
        position: Qt.vector3d(7.84, 0.16, 1.6)
        eulerRotation: Qt.vector3d(0, 38, 0)
    }

    HurtTrigger {
        body: map.model_161
        dmg: 3
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_162
        dmg: 3
        damagetype: 131072
    }

    Trigger {
        body: map.model_163
    }

    Barnacle {
        position: Qt.vector3d(2.56, 3.04, -1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_164
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    MusicTarget {
        position: Qt.vector3d(15.68, 1.28, 0.32)
        health: 22
        radius: 1.28
    }

    HurtTrigger {
        body: map.model_165
        dmg: 2
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_166
        dmg: 2
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_167
        dmg: 2
        damagetype: 131072
    }

    HurtTrigger {
        body: map.model_168
        dmg: 2
        damagetype: 131072
    }
}
