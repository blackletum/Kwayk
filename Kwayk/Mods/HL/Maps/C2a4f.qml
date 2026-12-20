import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Questionable Ethics"
    skyname: "desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a4f/maps/lightmap.png")
    }

    Assets.C2a4f_map {
        id: map
    }

    Assets.C2a4f_map_hull0 {
        id: hull
    }

    Assets.C2a4f_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4f/meshes/solid_0_hull0_mesh.mesh")
    }

    Breakable {
        body: map.model_1
        targetname: "crabglass"
        target: "crabglass_mm"
        globalname: "c2a4e_crabglass"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(3.2, 0.4, -11.94)
        maxs: Qt.vector3d(3.28, 1.4, -11.1)
    }

    Breakable {
        body: map.model_2
        targetname: "crabglass"
        target: "crabglass_mm"
        globalname: "c2a4e_crabglass"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(3.2, 0.4, -8.1)
        maxs: Qt.vector3d(3.28, 1.4, -7.26)
    }

    Breakable {
        body: map.model_3
        targetname: "crabglass"
        target: "crabglass_mm"
        globalname: "c2a4e_crabglass"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(1.2, 0.4, -8.1)
        maxs: Qt.vector3d(1.28, 1.4, -7.26)
    }

    Breakable {
        body: map.model_4
        targetname: "crabglass"
        target: "crabglass_mm"
        globalname: "c2a4e_crabglass"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(1.2, 0.4, -11.94)
        maxs: Qt.vector3d(1.28, 1.4, -11.1)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_6
        nextMap: "c2a4e"
        landmark: "lm2"
    }

    InfoLandmark {
        targetname: "lm2"
        position: Qt.vector3d(-3.52, 2.72, -11.68)
    }

    Player {
        id: player
        position: Qt.vector3d(2.56, 5.12, -14.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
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
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_14
        nextMap: "c2a4e"
        landmark: "lm4"
    }

    InfoLandmark {
        targetname: "lm4"
        position: Qt.vector3d(-5.76, 1.92, 0)
    }

    EnvSound {
        position: Qt.vector3d(-3.52, 3.36, -14.08)
        radius: 1.28
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(2.56, 5.28, 11.2)
        radius: 2.56
        roomtype: 11
    }

    Breakable {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(0.04, 5.44, 5.08)
        maxs: Qt.vector3d(0.64, 5.92, 5.12)
    }

    Breakable {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-1.92, 5.44, 5.08)
        maxs: Qt.vector3d(-1.32, 5.92, 5.12)
    }

    Breakable {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-1.28, 5.44, 5.08)
        maxs: Qt.vector3d(-0.68, 5.92, 5.12)
    }

    Breakable {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-0.64, 5.44, 5.08)
        maxs: Qt.vector3d(0, 5.92, 5.12)
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-1.92, 5.4, 4.64)
        maxs: Qt.vector3d(0.64, 5.44, 5.08)
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "lab1lasera"
        position: Qt.vector3d(-0.96, 5.09, 9.3)
    }

    InfoTarget {
        targetname: "lab1laserb"
        position: Qt.vector3d(-0.96, 5.13, 6.72)
    }

    Beam {
        targetname: "lab1beam1"
        position: Qt.vector3d(-0.96, 5.08, 8.8)
        source: "sprites/laserbeam.png"
        lightningStart: "lab1lasera"
        lightningEnd: "lab1laserb"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    Button {
        body: map.model_22
        target: "lab1beam"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.05
        lip: 0.18
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-1.68, 4.96, 8.72)
        maxs: Qt.vector3d(-1.52, 5.12, 8.88)
    }

    Beam {
        targetname: "lab1beam1"
        position: Qt.vector3d(-0.96, 6.08, 6.72)
        source: "sprites/laserbeam.png"
        lightningStart: "lab1laserb"
        lightningEnd: "lab1laserc"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    Beam {
        targetname: "lab1beam1"
        position: Qt.vector3d(2.12, 6.08, 6.72)
        source: "sprites/laserbeam.png"
        lightningStart: "lab1laserc"
        lightningEnd: "lab1laserd"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
    }

    Breakable {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(0.04, 5.44, -5.12)
        maxs: Qt.vector3d(0.64, 5.92, -5.08)
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-1.92, 5.44, -5.12)
        maxs: Qt.vector3d(-1.32, 5.92, -5.08)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-1.28, 5.44, -5.12)
        maxs: Qt.vector3d(-0.68, 5.92, -5.08)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-0.64, 5.44, -5.12)
        maxs: Qt.vector3d(0, 5.92, -5.08)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 2
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-1.92, 5.4, -5.08)
        maxs: Qt.vector3d(0.64, 5.44, -4.8)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "lab2lasera"
        position: Qt.vector3d(-0.96, 5.09, -9.3)
    }

    InfoTarget {
        targetname: "lab2laserb"
        position: Qt.vector3d(-0.96, 5.13, -6.72)
    }

    Beam {
        targetname: "lab2beam1"
        position: Qt.vector3d(-0.96, 5.08, -8.8)
        source: "sprites/laserbeam.png"
        lightningStart: "lab2lasera"
        lightningEnd: "lab2laserb"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    Button {
        body: map.model_30
        target: "lab2beam"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.05
        lip: 0.18
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-1.68, 4.96, -8.88)
        maxs: Qt.vector3d(-1.52, 5.12, -8.72)
    }

    Beam {
        targetname: "lab2beam1"
        position: Qt.vector3d(-0.96, 6.08, -6.72)
        source: "sprites/laserbeam.png"
        lightningStart: "lab2laserb"
        lightningEnd: "lab2laserc"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab2laserc"
        position: Qt.vector3d(-0.96, 6.48, -6.72)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(9.64, 4.64, 4.6)
        maxs: Qt.vector3d(10.24, 5, 4.96)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(6.4, 4.64, 0.16)
        maxs: Qt.vector3d(9.6, 5.6, 0.64)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(9, 4.64, 4.6)
        maxs: Qt.vector3d(9.6, 5, 4.96)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(8.36, 4.64, 4.6)
        maxs: Qt.vector3d(8.96, 5, 4.96)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(7.68, 4.64, 4.6)
        maxs: Qt.vector3d(8.32, 5, 4.96)
    }

    Button {
        body: map.model_38
        target: "lab3beam"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.05
        lip: 0.18
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(7.12, 4.96, 2.32)
        maxs: Qt.vector3d(7.28, 5.12, 2.48)
    }

    InfoTarget {
        targetname: "lab3lasera"
        position: Qt.vector3d(6.68, 5.09, 1.76)
    }

    InfoTarget {
        targetname: "lab3laserb"
        position: Qt.vector3d(12.24, 5.09, 1.76)
    }

    Beam {
        targetname: "lab3beam1"
        position: Qt.vector3d(7.04, 5.08, 1.76)
        source: "sprites/laserbeam.png"
        lightningStart: "lab3lasera"
        lightningEnd: "lab3laserb"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab3laserc"
        position: Qt.vector3d(12.32, 5.17, 1.76)
    }

    InfoTarget {
        targetname: "lab3laserd"
        position: Qt.vector3d(12.32, 6.48, 1.76)
    }

    Beam {
        targetname: "lab3beam1"
        position: Qt.vector3d(12.32, 6, 1.76)
        source: "sprites/laserbeam.png"
        lightningStart: "lab3laserc"
        lightningEnd: "lab3laserd"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab3lasere"
        position: Qt.vector3d(12.32, 6.48, 6.4)
    }

    Beam {
        targetname: "lab3beam1"
        position: Qt.vector3d(12.32, 6.48, 4.8)
        source: "sprites/laserbeam.png"
        lightningStart: "lab3laserd"
        lightningEnd: "lab3lasere"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab3laserf"
        position: Qt.vector3d(6.88, 6.48, 6.4)
    }

    Beam {
        targetname: "lab3beam1"
        position: Qt.vector3d(7.52, 6.48, 6.4)
        source: "sprites/laserbeam.png"
        lightningStart: "lab3lasere"
        lightningEnd: "lab3laserf"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    Button {
        body: map.model_39
        target: "lab4beam"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.05
        lip: 0.18
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(7.12, 4.96, -2.48)
        maxs: Qt.vector3d(7.28, 5.12, -2.32)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "lab4lasera"
        position: Qt.vector3d(6.68, 5.09, -1.76)
    }

    Beam {
        targetname: "lab4beam1"
        position: Qt.vector3d(7.04, 5.08, -1.76)
        source: "sprites/laserbeam.png"
        lightningStart: "lab4lasera"
        lightningEnd: "lab4laserb"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab4laserb"
        position: Qt.vector3d(12.24, 5.09, -1.76)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 80
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(6.4, 4.64, -0.64)
        maxs: Qt.vector3d(9.6, 5.6, -0.16)
    }

    InfoTarget {
        targetname: "lab4laserc"
        position: Qt.vector3d(12.32, 5.17, -1.76)
    }

    InfoTarget {
        targetname: "lab4laserd"
        position: Qt.vector3d(12.32, 6.48, -1.76)
    }

    InfoTarget {
        targetname: "lab4lasere"
        position: Qt.vector3d(12.32, 6.56, -6.4)
    }

    Beam {
        targetname: "lab4beam1"
        position: Qt.vector3d(12.32, 6.16, -1.76)
        source: "sprites/laserbeam.png"
        lightningStart: "lab4laserc"
        lightningEnd: "lab4laserd"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    Beam {
        targetname: "lab4beam1"
        position: Qt.vector3d(12.32, 6.48, -5.92)
        source: "sprites/laserbeam.png"
        lightningStart: "lab4laserd"
        lightningEnd: "lab4lasere"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    Beam {
        targetname: "lab4beam1"
        position: Qt.vector3d(7.52, 6.48, -6.4)
        source: "sprites/laserbeam.png"
        lightningStart: "lab4lasere"
        lightningEnd: "lab4laserf"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab4laserf"
        position: Qt.vector3d(6.88, 6.56, -6.4)
    }

    Beam {
        targetname: "lab4beam1"
        position: Qt.vector3d(4.64, 6.48, -4.16)
        source: "sprites/laserbeam.png"
        lightningStart: "lab4laserf"
        lightningEnd: "lab4laserg"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab4laserg"
        position: Qt.vector3d(4.24, 6.56, -3.84)
    }

    InfoTarget {
        targetname: "lab3laserg"
        position: Qt.vector3d(4.24, 6.48, 3.78)
    }

    Beam {
        targetname: "lab3beam1"
        position: Qt.vector3d(4.64, 6.48, 4.16)
        source: "sprites/laserbeam.png"
        lightningStart: "lab3laserf"
        lightningEnd: "lab3laserg"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab1laserc"
        position: Qt.vector3d(-0.96, 6.48, 6.72)
    }

    InfoTarget {
        targetname: "lab1laserd"
        position: Qt.vector3d(2.56, 6.48, 6.72)
    }

    InfoTarget {
        targetname: "lab2laserd"
        position: Qt.vector3d(2.56, 6.48, -6.72)
    }

    Beam {
        targetname: "lab2beam1"
        position: Qt.vector3d(2.08, 6.48, -6.72)
        source: "sprites/laserbeam.png"
        lightningStart: "lab2laserc"
        lightningEnd: "lab2laserd"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoTarget {
        targetname: "lab2lasere"
        position: Qt.vector3d(2.56, 6.48, -5.2)
    }

    Beam {
        targetname: "lab2beam1"
        position: Qt.vector3d(2.56, 6.48, -5.6)
        source: "sprites/laserbeam.png"
        lightningStart: "lab2laserd"
        lightningEnd: "lab2lasere"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "lab1lasere"
        position: Qt.vector3d(2.56, 6.48, 5.2)
    }

    Beam {
        targetname: "lab1beam1"
        position: Qt.vector3d(2.56, 6.08, 5.6)
        source: "sprites/laserbeam.png"
        lightningStart: "lab1laserd"
        lightningEnd: "lab1lasere"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
    }

    InfoTarget {
        targetname: "lab1laserf"
        position: Qt.vector3d(3.04, 6.48, 2.32)
    }

    InfoTarget {
        targetname: "lab1laserg"
        position: Qt.vector3d(3.04, 6.48, 0.16)
    }

    Beam {
        targetname: "lab1beam1"
        position: Qt.vector3d(3.04, 6.08, 2.08)
        source: "sprites/laserbeam.png"
        lightningStart: "lab1laserf"
        lightningEnd: "lab1laserg"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
    }

    InfoTarget {
        targetname: "lab2laserf"
        position: Qt.vector3d(3.04, 6.48, -2.32)
    }

    Beam {
        targetname: "lab2beam1"
        position: Qt.vector3d(3.04, 6.08, -2.08)
        source: "sprites/laserbeam.png"
        lightningStart: "lab2laserf"
        lightningEnd: "lab2laserg"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
    }

    InfoTarget {
        targetname: "lab2laserg"
        position: Qt.vector3d(3.04, 6.48, -0.16)
    }

    InfoTarget {
        targetname: "lab4laserh"
        position: Qt.vector3d(3.36, 6.48, -2.32)
    }

    Beam {
        targetname: "lab4beam1"
        position: Qt.vector3d(3.36, 6.08, -2.08)
        source: "sprites/laserbeam.png"
        lightningStart: "lab4laserh"
        lightningEnd: "lab4laseri"
        life: 0
        strikeTime: 10
        boltWidth: 5
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        radius: 2.56
        rendercolor: "#78c8fa"
    }

    InfoTarget {
        targetname: "lab4laseri"
        position: Qt.vector3d(3.36, 6.48, -0.32)
    }

    InfoTarget {
        targetname: "lab3laserh"
        position: Qt.vector3d(3.36, 6.48, 2.32)
    }

    Beam {
        targetname: "lab3beam1"
        position: Qt.vector3d(3.36, 6.08, 2.08)
        source: "sprites/laserbeam.png"
        lightningStart: "lab3laserh"
        lightningEnd: "lab3laseri"
        life: 0
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8fa"
    }

    InfoTarget {
        targetname: "lab3laseri"
        position: Qt.vector3d(3.36, 6.48, 0.32)
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-3.16, 4.96, -2.24)
        maxs: Qt.vector3d(-3.08, 5.92, -1.6)
    }

    Illusionary {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_49
        target: "explode"
        globalname: "c2a4laserwall"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5000
        material: 4
        mins: Qt.vector3d(-3.2, 4.8, -1.28)
        maxs: Qt.vector3d(-3.04, 6.24, 1.12)
    }

    Illusionary {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-3.16, 4.96, 1.6)
        maxs: Qt.vector3d(-3.08, 5.92, 2.24)
    }

    Door {
        body: map.model_52
        targetname: "blastscreen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.24
        wait: 9
        dmg: 300
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-3, 4.72, -1.2)
        maxs: Qt.vector3d(-2.92, 6.56, 1.2)
    }

    Button {
        body: map.model_53
        target: "mainbeam_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.05
        lip: 0.18
        wait: 10
        sounds: 9
        master: "mainbeam_ms"
        spawnflags: 1
        mins: Qt.vector3d(-0.08, 4.96, -1.6)
        maxs: Qt.vector3d(0.08, 5.12, -1.44)
    }

    MultiManager {
        targetname: "mainbeam_mm"
        position: Qt.vector3d(-0.64, 5.36, -1.52)
        targets: [{ name: "lasergundoors#1", delay: 15 }, { name: "gunbeams#1", delay: 14.5 }, { name: "gunbeams", delay: 2.5 }, { name: "lasergundoors", delay: 1 }, { name: "biglaser#1", delay: 14.5 }, { name: "biglaser", delay: 3 }, { name: "blastscreen#1", delay: 16 }, { name: "blastscreen", delay: 0.5 }]
    }

    MultiSource {
        targetname: "mainbeam_ms"
        position: Qt.vector3d(-0.64, 5.36, -1.84)
    }

    MultiManager {
        targetname: "lab1beam"
        position: Qt.vector3d(-2, 5.04, 9.2)
        targets: [{ name: "lab1trig", delay: 0 }, { name: "lab1beam1", delay: 0 }]
    }

    MultiManager {
        targetname: "lab3beam"
        position: Qt.vector3d(6.8, 5.04, 2.72)
        targets: [{ name: "lab3trig", delay: 0 }, { name: "lab3beam1", delay: 0 }]
    }

    MultiManager {
        targetname: "lab4beam"
        position: Qt.vector3d(6.64, 5.04, -2.8)
        targets: [{ name: "lab4trig", delay: 0 }, { name: "lab4beam1", delay: 0 }]
    }

    MultiManager {
        targetname: "lab2beam"
        position: Qt.vector3d(-2.16, 5.04, -8.48)
        targets: [{ name: "lab2trig", delay: 0 }, { name: "lab2beam1", delay: 0 }]
    }

    RelayTrigger {
        targetname: "lab4trig"
        target: "mainbeam_ms"
        position: Qt.vector3d(6.64, 5.04, -3.2)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "lab3trig"
        target: "mainbeam_ms"
        position: Qt.vector3d(6.8, 5.04, 3.12)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "lab1trig"
        target: "mainbeam_ms"
        position: Qt.vector3d(-2, 5.04, 9.6)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "lab2trig"
        target: "mainbeam_ms"
        position: Qt.vector3d(-2.16, 5.04, -8.08)
        triggerstate: 1
    }

    Beam {
        targetname: "bigbeam2"
        position: Qt.vector3d(2.72, 6.08, -0.16)
        source: "sprites/laserbeam.png"
        lightningStart: "lab2laserg"
        lightningEnd: "bigbeam1b"
        life: 0
        strikeTime: 10
        boltWidth: 40
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8c8"
    }

    Beam {
        targetname: "bigbeam1"
        position: Qt.vector3d(2.72, 6.08, 0.16)
        source: "sprites/laserbeam.png"
        lightningStart: "lab1laserg"
        lightningEnd: "bigbeam1a"
        life: 0
        strikeTime: 10
        boltWidth: 40
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8c8"
    }

    InfoTarget {
        targetname: "bigbeam1b"
        position: Qt.vector3d(0.32, 6.56, -0.08)
    }

    InfoTarget {
        targetname: "bigbeam1a"
        position: Qt.vector3d(0.32, 6.56, 0.08)
    }

    MultiSource {
        targetname: "bigbeam1_ms"
        target: "bigbeam1"
        position: Qt.vector3d(2.72, 6.08, 0.64)
    }

    MultiSource {
        targetname: "bigbeam2_ms"
        target: "bigbeam2"
        position: Qt.vector3d(2.72, 6.08, -0.64)
    }

    RelayTrigger {
        targetname: "lab1trig"
        target: "bigbeam1_ms"
        position: Qt.vector3d(-2.24, 5.04, 9.6)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "lab3trig"
        target: "bigbeam1_ms"
        position: Qt.vector3d(6.56, 5.04, 3.12)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "lab4trig"
        target: "bigbeam2_ms"
        position: Qt.vector3d(6.88, 5.04, -3.2)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "lab2trig"
        target: "bigbeam2_ms"
        position: Qt.vector3d(-1.92, 5.04, -8.08)
        triggerstate: 1
    }

    Beam {
        targetname: "bigbeam2"
        position: Qt.vector3d(0, 6.08, -0.16)
        source: "sprites/laserbeam.png"
        lightningStart: "bigbeam1b"
        lightningEnd: "bigbeam1d"
        life: 0
        strikeTime: 10
        boltWidth: 40
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8c8"
    }

    Beam {
        targetname: "bigbeam1"
        position: Qt.vector3d(0, 6.08, 0.16)
        source: "sprites/laserbeam.png"
        lightningStart: "bigbeam1a"
        lightningEnd: "bigbeam1c"
        life: 0
        strikeTime: 10
        boltWidth: 40
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#78c8c8"
    }

    InfoTarget {
        targetname: "bigbeam1d"
        position: Qt.vector3d(-0.26, 5.4, -0.08)
    }

    InfoTarget {
        targetname: "bigbeam1c"
        position: Qt.vector3d(-0.26, 5.4, 0.08)
    }

    Pushable {
        body: map.model_54
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    InfoTarget {
        targetname: "lasertarget"
        position: Qt.vector3d(-8.24, 5.04, 0)
    }

    Laser {
        targetname: "biglaser"
        position: Qt.vector3d(-1.68, 5, 0)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/flare3.png"
        endFrames: 1
        laserTarget: "lasertarget"
        damage: 1000
        width: 40
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 200
        rendercolor: "#ff0000"
        spawnflags: 96
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(1.44, 4.64, 9.6)
        maxs: Qt.vector3d(2.08, 5.6, 10.24)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnobject: 7
        spawnflags: 256
        mins: Qt.vector3d(1.44, 4.64, 8.96)
        maxs: Qt.vector3d(2.08, 5.12, 9.6)
    }

    HumanGrunt {
        netname: "c2a4fsquad"
        position: Qt.vector3d(2.56, 4.64, 9.28)
        eulerRotation: Qt.vector3d(0, -11, 0)
        spawnflags: 4
    }

    Breakable {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnobject: 11
        spawnflags: 256
        mins: Qt.vector3d(2.88, 4.64, 5.44)
        maxs: Qt.vector3d(3.52, 5.6, 6.08)
    }

    HumanGrunt {
        netname: "c2a4fsquad"
        position: Qt.vector3d(0, 4.64, 6.72)
        eulerRotation: Qt.vector3d(0, -94, 0)
        weapons: 8
        spawnflags: 36
    }

    HealthCharger {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-2.56, 4.96, 8.64)
        maxs: Qt.vector3d(-2.48, 5.44, 8.96)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnobject: 7
        spawnflags: 256
        mins: Qt.vector3d(1.6, 4.64, 5.36)
        maxs: Qt.vector3d(2.24, 5.12, 6)
    }

    Bullsquid {
        position: Qt.vector3d(0, 4.64, -8.16)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Sprite {
        targetname: "lab2beam1"
        position: Qt.vector3d(-0.96, 5.13, -6.73)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab2beam1"
        position: Qt.vector3d(-0.95, 6.47, -6.72)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab2beam1"
        position: Qt.vector3d(2.55, 6.47, -6.71)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab1beam1"
        position: Qt.vector3d(-0.96, 6.48, 6.72)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab1beam1"
        position: Qt.vector3d(-0.93, 5.12, 6.72)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab1beam1"
        position: Qt.vector3d(2.56, 6.47, 6.72)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "lab4beam1"
        position: Qt.vector3d(12.32, 6.48, -1.76)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab4beam1"
        position: Qt.vector3d(12.31, 5.13, -1.75)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab4beam1"
        position: Qt.vector3d(12.32, 6.47, -6.4)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab3beam1"
        position: Qt.vector3d(12.32, 6.47, 6.4)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab3beam1"
        position: Qt.vector3d(12.32, 6.48, 1.76)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Sprite {
        targetname: "lab3beam1"
        position: Qt.vector3d(12.32, 5.12, 1.76)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8fa"
        renderfx: 14
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 48
    }

    OnceTrigger {
        body: map.model_75
        target: "c2a4tau_mm"
    }

    Breakable {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, -2.24)
        maxs: Qt.vector3d(14.08, 5.92, -1.76)
    }

    Breakable {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, -1.6)
        maxs: Qt.vector3d(14.08, 5.92, -1.12)
    }

    Breakable {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, -0.96)
        maxs: Qt.vector3d(14.08, 5.92, -0.48)
    }

    Breakable {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(12.96, 4.64, -0.32)
        maxs: Qt.vector3d(13.6, 5.92, -0.16)
    }

    Breakable {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(12.16, 4.64, -0.32)
        maxs: Qt.vector3d(12.8, 5.92, -0.16)
    }

    WallToggle {
        body: map.model_81
        targetname: "tau_blast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(12.3, 4.64, -5.6)
        maxs: Qt.vector3d(12.96, 5.92, -4.94)
    }

    WallToggle {
        body: map.model_82
        targetname: "tau_blast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(11.84, 4.64, -5.44)
        maxs: Qt.vector3d(12.32, 5.92, -4.96)
    }

    Breakable {
        body: map.model_83
        targetname: "tau_blast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(11.26, 4.64, -5.86)
        maxs: Qt.vector3d(11.94, 5.92, -5.18)
    }

    Breakable {
        body: map.model_84
        targetname: "tau_blast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(11.92, 4.64, -5.92)
        maxs: Qt.vector3d(12.4, 5.92, -5.44)
    }

    Breakable {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(12.16, 4.64, 0.16)
        maxs: Qt.vector3d(12.8, 5.92, 0.32)
    }

    Breakable {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(12.96, 4.64, 0.16)
        maxs: Qt.vector3d(13.6, 5.92, 0.32)
    }

    Breakable {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(11.36, 4.64, 0.16)
        maxs: Qt.vector3d(12, 5.92, 0.32)
    }

    Breakable {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, 0.64)
        maxs: Qt.vector3d(14.08, 5.92, 1.12)
    }

    Breakable {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, 1.28)
        maxs: Qt.vector3d(14.08, 5.92, 1.76)
    }

    Breakable {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, 1.92)
        maxs: Qt.vector3d(14.08, 5.92, 2.4)
    }

    Breakable {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, 2.56)
        maxs: Qt.vector3d(14.08, 5.92, 3.04)
    }

    Breakable {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, 3.2)
        maxs: Qt.vector3d(14.08, 5.92, 3.68)
    }

    Breakable {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(13.76, 4.64, 3.84)
        maxs: Qt.vector3d(14.08, 5.92, 4.32)
    }

    Houndeye {
        position: Qt.vector3d(7.36, 4.64, 3.68)
        eulerRotation: Qt.vector3d(0, -100, 0)
        spawnflags: 1
    }

    Houndeye {
        position: Qt.vector3d(7.04, 4.64, 0.96)
        eulerRotation: Qt.vector3d(0, -100, 0)
        spawnflags: 1
    }

    Houndeye {
        position: Qt.vector3d(9.92, 4.64, 2.24)
        eulerRotation: Qt.vector3d(0, -100, 0)
        spawnflags: 1
    }

    Beam {
        targetname: "gunbeams"
        position: Qt.vector3d(-0.72, 5.64, -0.96)
        source: "sprites/laserbeam.png"
        lightningStart: "gunbeam1a"
        lightningEnd: "gunbeam1b"
        life: 0
        strikeTime: 10
        boltWidth: 3
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#dd0000"
    }

    InfoTarget {
        targetname: "gunbeam1b"
        position: Qt.vector3d(-0.94, 5.08, -0.42)
    }

    InfoTarget {
        targetname: "gunbeam1a"
        position: Qt.vector3d(-0.5, 5.08, -0.42)
    }

    InfoTarget {
        targetname: "gunbeam2a"
        position: Qt.vector3d(-0.5, 5.08, 0.42)
    }

    InfoTarget {
        targetname: "gunbeam2b"
        position: Qt.vector3d(-0.94, 5.08, 0.42)
    }

    Beam {
        targetname: "gunbeams"
        position: Qt.vector3d(-0.72, 5.64, 0.96)
        source: "sprites/laserbeam.png"
        lightningStart: "gunbeam2a"
        lightningEnd: "gunbeam2b"
        life: 0
        strikeTime: 10
        boltWidth: 3
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 200
        rendercolor: "#dd0000"
    }

    Sprite {
        targetname: "bigbeam1"
        position: Qt.vector3d(0.32, 6.55, 0.08)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8c8"
        renderfx: 14
    }

    Sprite {
        targetname: "bigbeam2"
        position: Qt.vector3d(0.32, 6.55, -0.08)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#78c8c8"
        renderfx: 14
    }

    AmbientGeneric {
        targetname: "biglaser"
        position: Qt.vector3d(-0.8, 5.36, 0)
        message: "ambience/screammachine.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    Sprite {
        targetname: "biglaser"
        position: Qt.vector3d(-1.68, 5, 0)
        source: "sprites/flare3.png"
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#ff0000"
        renderfx: 14
    }

    Bullsquid {
        targetname: "bs_chase"
        position: Qt.vector3d(2.56, 4.64, -11.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "chase"
        target: "chase_bs"
        position: Qt.vector3d(2.56, 4.64, -11.84)
        entity: "bs_chase"
        idle: "idle"
        radius: 5.12
        angle: 180
        spawnflags: 64
    }

    HumanGrunt {
        targetname: "chase_grunt"
        position: Qt.vector3d(2.56, 4.64, -8.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    ScriptedSequence {
        targetname: "chase"
        target: "chase_gr"
        position: Qt.vector3d(2.56, 4.64, -8.96)
        entity: "chase_grunt"
        idle: "idle1"
        radius: 5.12
        angle: 180
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_94
        target: "chase"
    }

    ScriptedSequence {
        targetname: "chase_gr"
        target: "chase_bs_b"
        position: Qt.vector3d(2.72, 4.64, -3.84)
        entity: "chase_grunt"
        moveTo: 2
        radius: 5.12
        angle: 338
        spawnflags: 66
    }

    Bullsquid {
        targetname: "bs_b"
        position: Qt.vector3d(6.08, 4.64, -5.6)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    ScriptedSequence {
        targetname: "chase_bs"
        position: Qt.vector3d(2.56, 4.64, -7.2)
        entity: "bs_chase"
        moveTo: 2
        radius: 5.12
        angle: 180
        spawnflags: 64
    }

    ScriptedSequence {
        targetname: "chase_bs_b"
        position: Qt.vector3d(3.84, 4.64, -3.68)
        entity: "bs_b"
        moveTo: 2
        radius: 5.12
        angle: 90
        spawnflags: 66
    }

    HumanGrunt {
        netname: "c2a4fsquad"
        position: Qt.vector3d(0.48, 4.64, 9.6)
        eulerRotation: Qt.vector3d(0, -6, 0)
        weapons: 5
        spawnflags: 6
    }

    Houndeye {
        position: Qt.vector3d(9.6, 4.64, 3.36)
        eulerRotation: Qt.vector3d(0, -100, 0)
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "lab3beam1"
        position: Qt.vector3d(7.52, 5.12, 1.76)
        message: "debris/beamstart14.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "lab4beam1"
        position: Qt.vector3d(7.36, 5.12, -1.76)
        message: "debris/beamstart14.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "lab2beam1"
        position: Qt.vector3d(-0.96, 5.12, -8.48)
        message: "debris/beamstart14.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "lab1beam1"
        position: Qt.vector3d(-0.96, 5.12, 8.32)
        message: "debris/beamstart14.wav"
        soundLength: 1.6
        health: 10
        spawnflags: 50
    }

    Door {
        body: map.model_95
        targetname: "lasergundoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.1
        lip: 0.04
        wait: 4
        movesnd: 2
        stopsnd: 7
        spawnflags: 33
        rendermode: 5
        renderamt: 32
        mins: Qt.vector3d(-0.96, 5.17, 0.32)
        maxs: Qt.vector3d(-0.48, 5.19, 0.53)
    }

    Door {
        body: map.model_96
        targetname: "lasergundoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.1
        lip: 0.04
        wait: 4
        movesnd: 2
        stopsnd: 7
        spawnflags: 33
        rendermode: 5
        renderamt: 32
        mins: Qt.vector3d(-0.96, 4.96, 0.53)
        maxs: Qt.vector3d(-0.48, 5.17, 0.55)
    }

    Door {
        body: map.model_97
        targetname: "lasergundoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.1
        lip: 0.04
        wait: 4
        movesnd: 2
        stopsnd: 7
        spawnflags: 33
        rendermode: 5
        renderamt: 32
        mins: Qt.vector3d(-0.96, 4.96, -0.55)
        maxs: Qt.vector3d(-0.48, 5.17, -0.53)
    }

    Door {
        body: map.model_98
        targetname: "lasergundoors"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.1
        lip: 0.04
        wait: 4
        movesnd: 2
        stopsnd: 7
        spawnflags: 33
        rendermode: 5
        renderamt: 32
        mins: Qt.vector3d(-0.96, 5.17, -0.53)
        maxs: Qt.vector3d(-0.48, 5.19, -0.32)
    }

    AmbientGeneric {
        targetname: "lab1beam1"
        position: Qt.vector3d(-0.96, 5.12, 8)
        message: "ambience/screammachine.wav"
        looped: true
        health: 4
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "lab3beam1"
        position: Qt.vector3d(7.84, 5.12, 1.76)
        message: "ambience/screammachine.wav"
        looped: true
        health: 4
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "lab4beam1"
        position: Qt.vector3d(7.68, 5.12, -1.76)
        message: "ambience/screammachine.wav"
        looped: true
        health: 4
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "lab2beam1"
        position: Qt.vector3d(-0.96, 5.12, -8.16)
        message: "ambience/screammachine.wav"
        looped: true
        health: 4
        spawnflags: 18
    }

    MultiSource {
        targetname: "biglaser_sound_ms"
        target: "biglaser_sound"
        position: Qt.vector3d(-1.12, 5.76, 0)
        spawnflags: 20
    }

    RelayTrigger {
        targetname: "bigbeam2"
        target: "biglaser_sound_ms"
        position: Qt.vector3d(-1.36, 5.76, -0.24)
        triggerstate: 1
        spawnflags: 20
    }

    RelayTrigger {
        targetname: "bigbeam1"
        target: "biglaser_sound_ms"
        position: Qt.vector3d(-1.36, 5.76, 0.24)
        triggerstate: 1
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "biglaser_sound"
        position: Qt.vector3d(-1.36, 5.76, 0)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "explode"
        position: Qt.vector3d(-2.72, 5.36, -0.56)
        message: "weapons/explode3.wav"
        soundLength: 1.4
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "explode"
        position: Qt.vector3d(-2.72, 5.36, 0.88)
        message: "weapons/explode4.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 52
    }

    Sprite {
        targetname: "explode"
        position: Qt.vector3d(-3.12, 5.28, -0.64)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "explode"
        position: Qt.vector3d(-3.12, 6.08, -0.32)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "explode"
        position: Qt.vector3d(-3.12, 5.54, 0.3)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "explode"
        position: Qt.vector3d(-3.12, 5.84, 0.88)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "taublast1_wav"
        position: Qt.vector3d(10.88, 5.44, -2.88)
        message: "weapons/gauss2.wav"
        soundLength: 1.5
        health: 5
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "taublast2_wav"
        position: Qt.vector3d(10.72, 5.44, -2.88)
        message: "weapons/gauss2.wav"
        soundLength: 1.5
        health: 10
        spawnflags: 49
    }

    MultiManager {
        targetname: "c2a4tau_mm"
        position: Qt.vector3d(10.24, 5.44, -4.16)
        targets: [{ name: "taublast2_mm", delay: 12 }, { name: "taublast1_mm", delay: 5 }, { name: "no!", delay: 11.8 }, { name: "tauhum#3", delay: 12 }, { name: "tauhum#2", delay: 7 }, { name: "tauhum#1", delay: 5 }, { name: "tauhum", delay: 1 }, { name: "tau4", delay: 7.8 }, { name: "tau5", delay: 11 }, { name: "tau2", delay: 1.9 }, { name: "tau3", delay: 5.8 }, { name: "tau1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "tau1"
        position: Qt.vector3d(9.92, 5.28, -3.52)
        message: "barney/c2a4_ba_1tau.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "tau2"
        position: Qt.vector3d(9.92, 5.28, -3.84)
        message: "scientist/c2a4_sci_2tau.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "tau3"
        position: Qt.vector3d(9.92, 5.28, -4.16)
        message: "barney/c2a4_ba_3tau.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "tau5"
        position: Qt.vector3d(9.92, 5.28, -4.8)
        message: "barney/c2a4_ba_5tau.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "tau4"
        position: Qt.vector3d(9.92, 5.28, -4.48)
        message: "scientist/c2a4_sci_4tau.wav"
        soundLength: 3.5
        health: 10
        spawnflags: 56
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    AmbientGeneric {
        targetname: "tauhum"
        position: Qt.vector3d(11.04, 5.44, -2.88)
        message: "ambience/pulsemachine.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "no!"
        position: Qt.vector3d(11.2, 5.44, -2.88)
        message: "scientist/sci_pain2.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 52
    }

    Breakable {
        body: map.model_105
        targetname: "tau_blast1"
        target: "crateexpl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(9.28, 4.64, -7.52)
        maxs: Qt.vector3d(9.92, 5.28, -6.88)
    }

    Explosion {
        targetname: "crateexpl2"
        position: Qt.vector3d(10.24, 5.6, -7.2)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl1"
        position: Qt.vector3d(9.6, 4.96, -7.2)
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
        body: map.model_106
        targetname: "tau_blast1"
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(9.92, 4.64, -7.52)
        maxs: Qt.vector3d(10.56, 5.92, -6.88)
    }

    Breakable {
        body: map.model_107
        targetname: "tau_blast1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        spawnflags: 257
        mins: Qt.vector3d(8.48, 4.64, -7.52)
        maxs: Qt.vector3d(9.12, 5.12, -6.88)
    }

    GaussItem {
        position: Qt.vector3d(11.04, 4.64, -3.52)
    }

    Sprite {
        targetname: "tau_blast1_sprite"
        position: Qt.vector3d(10.24, 5.12, -5.36)
        source: "sprites/hotglow.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#000000"
        renderfx: 5
    }

    Laser {
        targetname: "tau_blast1_beam"
        position: Qt.vector3d(10.24, 5.12, -5.29)
        source: "sprites/laserbeam.png"
        frameCount: 1
        endSprite: "sprites/hotglow.png"
        endFrames: 1
        laserTarget: "tau_blast1_targ"
        damage: 10000
        width: 10
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        renderamt: 100
        rendercolor: "#ffffff"
        spawnflags: 16
    }

    InfoTarget {
        targetname: "tau_blast1_targ"
        position: Qt.vector3d(9.6, 4.96, -7.04)
    }

    MultiManager {
        targetname: "taublast1_mm"
        position: Qt.vector3d(10.56, 5.44, -4.16)
        targets: [{ name: "tau_blast1_sprite_relay", delay: 4 }, { name: "tau_blast1_sprite", delay: 0 }, { name: "tau_blast1_beam#1", delay: 0.2 }, { name: "tau_blast1_beam", delay: 0 }, { name: "tau_blast1", delay: 0 }, { name: "taublast1_wav", delay: 0 }]
    }

    Shooter {
        targetname: "tau_blast1"
        position: Qt.vector3d(10.24, 5.28, -5.32)
        movedir: Qt.vector3d(0, 0, -1)
        count: 4
        speed: 0.5
        variance: 0.45
        life: 2
        shot: Drip {
            source: "sprites/hotglow.png"
            spriteScale: 0.25
            rendermode: 5
            renderamt: 100
        }
    }

    MultiManager {
        targetname: "taublast2_mm"
        position: Qt.vector3d(10.88, 5.44, -4.16)
        targets: [{ name: "clipkill_relay", delay: 0 }, { name: "tau_blast2_gibs", delay: 0 }, { name: "tau_blast2", delay: 0 }, { name: "taublast2_wav", delay: 0 }]
    }

    Shooter {
        targetname: "tau_blast2_gibs"
        position: Qt.vector3d(12.32, 5.68, -4.8)
        movedir: Qt.vector3d(0.5592, 0, -0.829)
        count: 15
        speed: 7
        variance: 0.65
        life: 5
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Fleshgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "tau_blast2_gibs"
        position: Qt.vector3d(12, 5.68, -4.8)
        movedir: Qt.vector3d(0.5592, 0, -0.829)
        count: 15
        speed: 7
        variance: 0.65
        life: 5
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Metalplategibs {}
            }
            part: Math.floor(Math.random() * 13)
            hitSoundChance: 1 / 3
        }
    }

    Sprite {
        targetname: "tau_blast2"
        position: Qt.vector3d(11.92, 5.52, -5.36)
        source: "sprites/zerogxplode.png"
        frameCount: 15
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 250
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "tau_blast2"
        position: Qt.vector3d(12.32, 5.52, -5.52)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 250
        rendercolor: "#000000"
        spawnflags: 2
    }

    Shooter {
        targetname: "tau_blast2_gibs"
        position: Qt.vector3d(11.6, 4.88, -3.28)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 0.5
        variance: 0.15
        life: 20
        shot: Debris {
            model: Component {
                Assets.Bleachbones {}
            }
            part: Math.floor(Math.random() * 5)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "tau_blast2_gibs"
        position: Qt.vector3d(10.56, 4.88, -3.76)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 0.5
        variance: 0.15
        life: 20
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Bonegibs {}
            }
            part: Math.floor(Math.random() * 5)
            hitSoundChance: 1 / 3
        }
    }

    InfoDecal {
        position: Qt.vector3d(11.85, 4.64, -4.16)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.58, 4.64, -4.23)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.36, 4.64, -2.77)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.92, 4.64, -3.52)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.5, 4.64, -2.64)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.68, 5.07, -4.96)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.38, 4.73, -4.96)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.14, 4.64, -4.57)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.46, 4.64, -3.56)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.06, 4.64, -3.77)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.01, 4.64, -3.27)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.52, 4.64, -3.27)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.48, 4.64, -3.86)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.69, 4.64, -3.87)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.08, 5.14, -3.73)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.58, 5.44, -4.5)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.45, 5.22, -4.96)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.01, 4.64, -4.03)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.57, 5.27, -4.96)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.88, 4.64, -3.63)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.58, 4.64, -4.36)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.29, 4.64, -4.21)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(11.48, 4.64, -2.12)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.43, 4.64, -3.36)
        source: "decals/_blood5.png"
    }

    RelayTrigger {
        targetname: "tau_blast1_sprite_relay"
        position: Qt.vector3d(9.92, 5.44, -5.6)
        triggerstate: 1
        killtarget: "tau_blast1_sprite"
    }

    RelayTrigger {
        targetname: "explode"
        target: "blastscreen_toggle"
        position: Qt.vector3d(-2.56, 5.36, 0)
        triggerstate: 1
        killtarget: "blastscreen"
        spawnflags: 52
    }

    WallToggle {
        body: map.model_108
        targetname: "blastscreen_toggle"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-3, 6.32, -1.2)
        maxs: Qt.vector3d(-2.92, 6.56, 1.2)
    }

    GaussclipItem {
        position: Qt.vector3d(-1.6, 5.04, 5.04)
    }

    Breakable {
        body: map.model_109
        globalname: "c2a4e_crate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(-7.04, -0.64, 2.08)
        maxs: Qt.vector3d(-6.08, 0.64, 3.04)
    }

    Breakable {
        body: map.model_110
        globalname: "c2a4e_crate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-7.68, -0.64, 1.76)
        maxs: Qt.vector3d(-7.04, 0, 2.4)
    }

    MusicTrigger {
        body: map.model_111
        health: 15
    }

    GaussclipItem {
        position: Qt.vector3d(-0.32, 5.04, 5.04)
    }

    Battery {
        position: Qt.vector3d(-1.68, 5.04, -4.96)
    }

    Battery {
        position: Qt.vector3d(-0.4, 5.04, -4.96)
    }

    MonsterClip {
        body: map.model_112
        targetname: "clipkill"
    }

    RelayTrigger {
        targetname: "clipkill_relay"
        position: Qt.vector3d(3.68, 5.12, -4.16)
        killtarget: "clipkill"
        spawnflags: 66
    }

    AmbientGeneric {
        targetname: "crabglass_sound"
        position: Qt.vector3d(1.44, 0.24, -9.6)
        message: "ambience/siren.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    RelayTrigger {
        targetname: "crabglass_lights_relay"
        target: "crabglass_lights"
        position: Qt.vector3d(1.76, 0.24, -9.28)
        triggerstate: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "crabglass_mm"
        position: Qt.vector3d(1.76, 0.24, -9.6)
        targets: [{ name: "crabglass_global", delay: 0 }, { name: "crabglass", delay: 0 }, { name: "crabglass_sound_relay", delay: 0 }, { name: "crabglass_lights_relay", delay: 0 }]
    }

    RelayTrigger {
        targetname: "crabglass_sound_relay"
        target: "crabglass_sound"
        position: Qt.vector3d(1.76, 0.24, -9.92)
        triggerstate: 1
        spawnflags: 1
    }

    Light {
        targetname: "crabglass_lights"
        position: Qt.vector3d(2.24, 1.92, -11.52)
        style: 32
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    Light {
        targetname: "crabglass_lights"
        position: Qt.vector3d(2.24, 1.92, -7.68)
        style: 32
        pattern: "adgjmoruxuromjgda"
        spawnflags: 1
    }

    EnvGlobal {
        targetname: "crabglass_global"
        position: Qt.vector3d(2.08, 0.24, -9.6)
        globalstate: "c2a4e_alarms"
        triggermode: 1
    }

    AutoTrigger {
        target: "crabglass_mm"
        position: Qt.vector3d(2.08, 0.24, -9.92)
        triggerstate: 1
        globalstate: "c2a4e_alarms"
    }

    InfoTarget {
        targetname: "crabzapper3b"
        position: Qt.vector3d(3.76, 1.05, -11.2)
    }

    InfoTarget {
        targetname: "crabzapper3a"
        position: Qt.vector3d(3.76, 1.05, -11.84)
    }

    Beam {
        position: Qt.vector3d(3.76, 1.05, -11.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper3a"
        lightningEnd: "crabzapper3b"
        life: 0.7
        strikeTime: 6
        boltWidth: 10
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#a6befd"
        spawnflags: 385
    }

    Beam {
        position: Qt.vector3d(4.08, 1.05, -11.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper3a"
        lightningEnd: "crabzapper3b"
        life: 0.7
        strikeTime: 6
        boltWidth: 5
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0432ac"
        spawnflags: 49
    }

    InfoTarget {
        targetname: "crabzapper4b"
        position: Qt.vector3d(3.76, 1.05, -7.36)
    }

    InfoTarget {
        targetname: "crabzapper4a"
        position: Qt.vector3d(3.76, 1.05, -8)
    }

    Beam {
        position: Qt.vector3d(3.76, 1.05, -7.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper4a"
        lightningEnd: "crabzapper4b"
        life: 0.7
        strikeTime: 5
        boltWidth: 10
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#a6befd"
        spawnflags: 385
    }

    Beam {
        position: Qt.vector3d(4.08, 1.05, -7.68)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "crabzapper4a"
        lightningEnd: "crabzapper4b"
        life: 0.7
        strikeTime: 5
        boltWidth: 5
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0432ac"
        spawnflags: 49
    }
}
