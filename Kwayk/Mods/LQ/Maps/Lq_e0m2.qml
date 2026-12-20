// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Cruel Cave Conundrum"
    worldtype: 0

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m2/maps/lightmap.png")
    }

    Lq_e0m2_map {
        id: map
    }

    Lq_e0m2_map_hull0 {
    }

    Lq_e0m2_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(35.2, 2.44, 23.04)
        eulerRotation: Qt.vector3d(0, 75, 0)
    }

    Plat {
        position: Qt.vector3d(-8, -0.6, 0.72)
        body: map.model_1
        mins: Qt.vector3d(-0.96, -1.16, -0.56)
        maxs: Qt.vector3d(0.96, 1.16, 0.56)
        targetname: "plat1"
        speed: 1
        height: 2.16
    }

    OnceTrigger {
        position: Qt.vector3d(-6.48, 1.28, 2.56)
        body: map.model_4
        mins: Qt.vector3d(-0.32, -0.64, -0.64)
        maxs: Qt.vector3d(0.32, 0.64, 0.64)
        target: "door_locked1"
        spawnflags: 2048
    }

    OnceTrigger {
        position: Qt.vector3d(-28.8, -2.88, -5.44)
        body: map.model_12
        mins: Qt.vector3d(-1.92, -0.96, -0.24)
        maxs: Qt.vector3d(1.92, 0.96, 0.24)
        target: "ogre_surprise"
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(3.2, -0.76, -24)
        body: map.model_13
        mins: Qt.vector3d(-0.48, -0.6, -0.16)
        maxs: Qt.vector3d(0.48, 0.6, 0.16)
        spawnflags: 0
        map: "lq_e0m3"
    }

    OnceTrigger {
        position: Qt.vector3d(-24.64, -1.32, -5.72)
        body: map.model_15
        mins: Qt.vector3d(-0.96, -0.44, -0.6)
        maxs: Qt.vector3d(0.96, 0.44, 0.6)
        target: "bridge1"
        spawnflags: 0
    }

    TeleportTrigger {
        position: Qt.vector3d(-39.52, 5.44, 23.2)
        body: map.model_16
        mins: Qt.vector3d(-0.48, -0.16, -0.4)
        maxs: Qt.vector3d(0.48, 0.16, 0.4)
        target: "goldkeydoor_tele1"
        targetname: "goldkeydoor_teles"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-39.52, 5.44, 22.24)
        body: map.model_17
        mins: Qt.vector3d(-0.48, -0.16, -0.4)
        maxs: Qt.vector3d(0.48, 0.16, 0.4)
        target: "goldkeydoor_tele2"
        targetname: "goldkeydoor_teles"
        spawnflags: 2
    }

    MultipleTrigger {
        position: Qt.vector3d(-11.24, -0.72, 15.04)
        body: map.model_18
        mins: Qt.vector3d(-0.52, -0.56, -3.04)
        maxs: Qt.vector3d(0.52, 0.56, 3.04)
        target: "goldkeydoor_surpise"
    }

    Button {
        position: Qt.vector3d(-40.4, 5.72, 20.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        body: map.model_19
        mins: Qt.vector3d(-0.08, -0.28, -0.2)
        maxs: Qt.vector3d(0.08, 0.28, 0.2)
        target: "goldkeydoor_teles"
        wait: -1
        speed: 5
        health: 1
    }

    Wall {
        position: Qt.vector3d(-40.16, 5.68, 20.8)
        body: map.model_20
        mins: Qt.vector3d(-0.08, -0.4, -0.32)
        maxs: Qt.vector3d(0.08, 0.4, 0.32)
        targetname: "goldkeydoor_kill"
    }

    TeleportTrigger {
        position: Qt.vector3d(-38.04, 5.56, 23.6)
        body: map.model_21
        mins: Qt.vector3d(-0.28, -0.28, -0.24)
        maxs: Qt.vector3d(0.28, 0.28, 0.24)
        target: "gold_repop_tele1"
        targetname: "gold_repop"
        spawnflags: 2
    }

    Door {
        position: Qt.vector3d(-6.08, 1.28, 2.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_2"
        body: map.model_2
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        targetname: "door_locked1"
        spawnflags: 2048
        wait: -1
        sounds: 3
        message: "opens on the other side"
        ownerName: "door_2"
        enemyName: "door_3"
    }

    Door {
        position: Qt.vector3d(-6.08, 1.28, 2.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_3"
        body: map.model_3
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        targetname: "door_locked1"
        spawnflags: 2048
        wait: -1
        sounds: 3
        message: "opens on the other side"
        ownerName: "door_2"
        enemyName: "door_2"
    }

    Door {
        position: Qt.vector3d(-10.16, -0.96, -1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_5"
        body: map.model_5
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_5"
        enemyName: "door_6"
    }

    Door {
        position: Qt.vector3d(-10.16, -0.96, -0.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_6"
        body: map.model_6
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_5"
        enemyName: "door_5"
    }

    Door {
        position: Qt.vector3d(-15.12, -0.96, -1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_7"
        body: map.model_7
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_7"
        enemyName: "door_8"
    }

    Door {
        position: Qt.vector3d(-15.12, -0.96, -0.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_8"
        body: map.model_8
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_7"
        enemyName: "door_7"
    }

    Door {
        position: Qt.vector3d(-26.48, -0.96, -3.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_9"
        body: map.model_9
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_9"
        enemyName: "door_10"
    }

    Door {
        position: Qt.vector3d(-26.48, -0.96, -4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_10"
        body: map.model_10
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_9"
        enemyName: "door_9"
    }

    Door {
        position: Qt.vector3d(-28.76, -7.12, -6.72)
        objectName: "door_11"
        body: map.model_11
        mins: Qt.vector3d(-0.84, -1.12, -0.8)
        maxs: Qt.vector3d(0.84, 1.12, 0.8)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "ogre_surprise"
        spawnflags: 32
        wait: -1
        speed: 4
        sounds: 4
        ownerName: "door_11"
        enemyName: "door_11"
    }

    Door {
        position: Qt.vector3d(-24.64, -1.86, -7.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_14"
        body: map.model_14
        mins: Qt.vector3d(-0.8, -0.06, -1.24)
        maxs: Qt.vector3d(0.8, 0.06, 1.24)
        targetname: "bridge1"
        spawnflags: 33
        wait: -1
        sounds: 4
        lip: 0.32
        ownerName: "door_14"
        enemyName: "door_14"
    }

    TeleportDestination {
        position: Qt.vector3d(-10.32, -1.12, 12.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "goldkeydoor_tele1"
    }

    TeleportDestination {
        position: Qt.vector3d(-10.32, -1.12, 17.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "goldkeydoor_tele2"
    }

    TrapSpikeShooter {
        position: Qt.vector3d(-39.92, 5.68, 20.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "goldkeydoor_surpise"
        spawnflags: 1
    }

    RelayTrigger {
        position: Qt.vector3d(-15.92, 0.24, 15.04)
        targetname: "goldkeydoor"
        killtarget: "goldkeydoor_kill"
    }

    TeleportDestination {
        position: Qt.vector3d(-4.87, 0.08, 11.48)
        eulerRotation: Qt.vector3d(0, -165, 0)
        targetname: "gold_repop_tele1"
    }

    TeleportDestination {
        position: Qt.vector3d(-4.04, 0.4, 11.51)
        eulerRotation: Qt.vector3d(0, 135, 0)
        targetname: "gold_repop_tele2"
    }

    TeleportDestination {
        position: Qt.vector3d(-4.04, 0.08, 12.32)
        eulerRotation: Qt.vector3d(0, 120, 0)
        targetname: "gold_repop_tele3"
    }

    TeleportTrigger {
        position: Qt.vector3d(-38.04, 5.56, 23.04)
        body: map.model_22
        mins: Qt.vector3d(-0.28, -0.28, -0.24)
        maxs: Qt.vector3d(0.28, 0.28, 0.24)
        target: "gold_repop_tele2"
        targetname: "gold_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-38.04, 5.56, 22.48)
        body: map.model_23
        mins: Qt.vector3d(-0.28, -0.28, -0.24)
        maxs: Qt.vector3d(0.28, 0.28, 0.24)
        target: "gold_repop_tele3"
        targetname: "gold_repop"
        spawnflags: 2
    }

    OnceTrigger {
        position: Qt.vector3d(-12.32, -0.32, 18.4)
        body: map.model_24
        mins: Qt.vector3d(-1.44, -0.96, -0.16)
        maxs: Qt.vector3d(1.44, 0.96, 0.16)
        target: "gold_repop"
    }

    OnceTrigger {
        position: Qt.vector3d(-9.92, -1.08, -1.28)
        body: map.model_29
        mins: Qt.vector3d(-0.08, -0.52, -0.64)
        maxs: Qt.vector3d(0.08, 0.52, 0.64)
        target: "plat1"
    }

    OnceTrigger {
        position: Qt.vector3d(-31.04, -2.16, 0.96)
        body: map.model_30
        mins: Qt.vector3d(-0.32, -0.88, -0.64)
        maxs: Qt.vector3d(0.32, 0.88, 0.64)
        target: "waterhall_repop"
    }

    TeleportTrigger {
        position: Qt.vector3d(-36.84, 5.56, 19.76)
        body: map.model_31
        mins: Qt.vector3d(-0.28, -0.28, -0.24)
        maxs: Qt.vector3d(0.28, 0.28, 0.24)
        target: "waterhall_tele6"
        targetname: "waterhall_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-37.48, 5.56, 19.76)
        body: map.model_32
        mins: Qt.vector3d(-0.28, -0.28, -0.24)
        maxs: Qt.vector3d(0.28, 0.28, 0.24)
        target: "waterhall_tele5"
        targetname: "waterhall_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-36.96, 5.56, 20.56)
        body: map.model_33
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "waterhall_tele4"
        targetname: "waterhall_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-36.96, 5.56, 21.44)
        body: map.model_34
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "waterhall_tele3"
        targetname: "waterhall_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-36.96, 5.56, 22.4)
        body: map.model_35
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "waterhall_tele2"
        targetname: "waterhall_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-36.96, 5.56, 23.36)
        body: map.model_36
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "waterhall_tele1"
        targetname: "waterhall_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-35.92, 5.56, 23.36)
        body: map.model_37
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "hub_tele1"
        targetname: "hub_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-35.92, 5.56, 22.48)
        body: map.model_38
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "hub_tele2"
        targetname: "hub_repop"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-35.92, 5.56, 21.6)
        body: map.model_39
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "hub_tele3"
        targetname: "hub_repop"
        spawnflags: 2
    }

    OnceTrigger {
        position: Qt.vector3d(0.28, -1.96, 15.88)
        body: map.model_40
        mins: Qt.vector3d(-0.12, -0.6, -0.44)
        maxs: Qt.vector3d(0.12, 0.6, 0.44)
        target: "hub_repop"
    }

    Door {
        position: Qt.vector3d(-6.48, -0.64, 15.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_25"
        body: map.model_25
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_25"
        enemyName: "door_26"
    }

    Door {
        position: Qt.vector3d(-6.48, -0.64, 14.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_26"
        body: map.model_26
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 3
        ownerName: "door_25"
        enemyName: "door_25"
    }

    Door {
        position: Qt.vector3d(-1.28, -1.6, 18.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_27"
        body: map.model_27
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 3
        ownerName: "door_27"
        enemyName: "door_28"
    }

    Door {
        position: Qt.vector3d(-1.92, -1.6, 18.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_28"
        body: map.model_28
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 3
        ownerName: "door_27"
        enemyName: "door_27"
    }

    Door {
        position: Qt.vector3d(3.2, -0.64, -22.56)
        objectName: "door_41"
        body: map.model_41
        mins: Qt.vector3d(-1.12, -0.96, -0.08)
        maxs: Qt.vector3d(1.12, 0.96, 0.08)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_door"
        wait: -1
        speed: 0.4
        sounds: 4
        ownerName: "door_41"
        enemyName: "door_41"
    }

    TeleportDestination {
        position: Qt.vector3d(-24.8, -1.52, -9.44)
        eulerRotation: Qt.vector3d(0, 180, 0)
        targetname: "waterhall_tele2"
    }

    TeleportDestination {
        position: Qt.vector3d(-24.72, -1.52, -3.92)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "waterhall_tele1"
    }

    TeleportDestination {
        position: Qt.vector3d(-17.84, -1.52, -8.64)
        eulerRotation: Qt.vector3d(0, 120, 0)
        targetname: "waterhall_tele3"
    }

    TeleportDestination {
        position: Qt.vector3d(-16.88, -1.52, -5.28)
        eulerRotation: Qt.vector3d(0, 120, 0)
        targetname: "waterhall_tele4"
    }

    TeleportDestination {
        position: Qt.vector3d(-19.68, -0.32, -5.28)
        eulerRotation: Qt.vector3d(0, 105, 0)
        targetname: "waterhall_tele5"
    }

    TeleportDestination {
        position: Qt.vector3d(-19.68, -0.56, -4.16)
        eulerRotation: Qt.vector3d(0, 60, 0)
        targetname: "waterhall_tele6"
    }

    TeleportDestination {
        position: Qt.vector3d(-4.72, 0.8, 2.4)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "hub_tele1"
    }

    TeleportDestination {
        position: Qt.vector3d(-2.08, 0.8, 2.24)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "hub_tele2"
    }

    TeleportDestination {
        position: Qt.vector3d(-2.08, 0.8, -0.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "hub_tele3"
    }

    TeleportDestination {
        position: Qt.vector3d(-14.16, -1.2, -1.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "waterhall_tele7"
    }

    Button {
        position: Qt.vector3d(-0.6, -1.44, -19.84)
        eulerRotation: Qt.vector3d(0, 90, 0)
        body: map.model_42
        mins: Qt.vector3d(-0.04, -0.16, -0.16)
        maxs: Qt.vector3d(0.04, 0.16, 0.16)
        target: "exit_counter"
        wait: -1
    }

    Button {
        position: Qt.vector3d(7, -1.44, -19.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
        body: map.model_43
        mins: Qt.vector3d(-0.04, -0.16, -0.16)
        maxs: Qt.vector3d(0.04, 0.16, 0.16)
        target: "exit_counter"
        wait: -1
    }

    Button {
        position: Qt.vector3d(-8.56, -1.88, 0.64)
        body: map.model_45
        mins: Qt.vector3d(-0.16, -0.04, -0.16)
        maxs: Qt.vector3d(0.16, 0.04, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        target: "quadsecret_door"
        wait: -1
    }

    SecretTrigger {
        position: Qt.vector3d(-8, 1.08, -4.48)
        body: map.model_46
        mins: Qt.vector3d(-0.64, -0.44, -0.64)
        maxs: Qt.vector3d(0.64, 0.44, 0.64)
    }

    Button {
        position: Qt.vector3d(-26.92, -3.04, -5.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
        body: map.model_47
        mins: Qt.vector3d(-0.04, -0.16, -0.32)
        maxs: Qt.vector3d(0.04, 0.16, 0.32)
        target: "ogre_surprise"
        wait: 3
    }

    SecretTrigger {
        position: Qt.vector3d(-27.76, -5.66, -6.72)
        body: map.model_48
        mins: Qt.vector3d(-0.08, -0.42, -0.32)
        maxs: Qt.vector3d(0.08, 0.42, 0.32)
    }

    SecretDoor {
        position: Qt.vector3d(-8, 1.28, -3.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_44"
        body: map.model_44
        mins: Qt.vector3d(-0.64, -0.64, -0.08)
        maxs: Qt.vector3d(0.64, 0.64, 0.08)
        targetname: "quadsecret_door"
        spawnflags: 9
        sounds: 1
    }

    Door {
        position: Qt.vector3d(3.2, -0.96, -9.92)
        objectName: "door_49"
        body: map.model_49
        mins: Qt.vector3d(-0.96, -0.96, -0.32)
        maxs: Qt.vector3d(0.96, 0.96, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_50"
    }

    Door {
        position: Qt.vector3d(3.2, -0.88, -9.28)
        objectName: "door_50"
        body: map.model_50
        mins: Qt.vector3d(-0.96, -0.88, -0.32)
        maxs: Qt.vector3d(0.96, 0.88, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_51"
    }

    Door {
        position: Qt.vector3d(3.2, -0.8, -8.64)
        objectName: "door_51"
        body: map.model_51
        mins: Qt.vector3d(-0.96, -0.8, -0.32)
        maxs: Qt.vector3d(0.96, 0.8, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_52"
    }

    Door {
        position: Qt.vector3d(3.2, -0.72, -8)
        objectName: "door_52"
        body: map.model_52
        mins: Qt.vector3d(-0.96, -0.72, -0.32)
        maxs: Qt.vector3d(0.96, 0.72, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_53"
    }

    Door {
        position: Qt.vector3d(3.2, -0.64, -7.36)
        objectName: "door_53"
        body: map.model_53
        mins: Qt.vector3d(-0.96, -0.64, -0.32)
        maxs: Qt.vector3d(0.96, 0.64, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_54"
    }

    Door {
        position: Qt.vector3d(3.2, -0.56, -6.72)
        objectName: "door_54"
        body: map.model_54
        mins: Qt.vector3d(-0.96, -0.56, -0.32)
        maxs: Qt.vector3d(0.96, 0.56, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_55"
    }

    Door {
        position: Qt.vector3d(3.2, -0.48, -6.08)
        objectName: "door_55"
        body: map.model_55
        mins: Qt.vector3d(-0.96, -0.48, -0.32)
        maxs: Qt.vector3d(0.96, 0.48, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_56"
    }

    Door {
        position: Qt.vector3d(3.2, -0.4, -5.44)
        objectName: "door_56"
        body: map.model_56
        mins: Qt.vector3d(-0.96, -0.4, -0.32)
        maxs: Qt.vector3d(0.96, 0.4, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_57"
    }

    Door {
        position: Qt.vector3d(3.2, -0.32, -4.8)
        objectName: "door_57"
        body: map.model_57
        mins: Qt.vector3d(-0.96, -0.32, -0.32)
        maxs: Qt.vector3d(0.96, 0.32, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_58"
    }

    Door {
        position: Qt.vector3d(3.2, -0.24, -4.16)
        objectName: "door_58"
        body: map.model_58
        mins: Qt.vector3d(-0.96, -0.24, -0.32)
        maxs: Qt.vector3d(0.96, 0.24, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_59"
    }

    Door {
        position: Qt.vector3d(3.2, -0.16, -3.52)
        objectName: "door_59"
        body: map.model_59
        mins: Qt.vector3d(-0.96, -0.16, -0.32)
        maxs: Qt.vector3d(0.96, 0.16, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "exit_showdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.16
        ownerName: "door_49"
        enemyName: "door_49"
    }

    Door {
        position: Qt.vector3d(4.64, 0.8, -8.32)
        objectName: "door_60"
        body: map.model_60
        mins: Qt.vector3d(-0.16, -0.8, -0.64)
        maxs: Qt.vector3d(0.16, 0.8, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "exit_surprise_door"
        wait: -1
        sounds: 3
        lip: 0.04
        ownerName: "door_60"
        enemyName: "door_61"
    }

    Door {
        position: Qt.vector3d(4.64, 0.8, -6.4)
        objectName: "door_61"
        body: map.model_61
        mins: Qt.vector3d(-0.16, -0.8, -0.64)
        maxs: Qt.vector3d(0.16, 0.8, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "exit_surprise_door"
        wait: -1
        sounds: 3
        lip: 0.04
        ownerName: "door_60"
        enemyName: "door_62"
    }

    CounterTrigger {
        position: Qt.vector3d(3.2, 1.04, -22.16)
        target: "exit_door"
        targetname: "exit_counter"
        count: 2
    }

    CounterTrigger {
        position: Qt.vector3d(3.2, 1.52, -9.84)
        target: "exit_showdoor"
        targetname: "exit_showdoor_counter"
        count: 2
        delay: 2
    }

    PathCorner {
        position: Qt.vector3d(4.4, 0.72, -24.72)
        targetname: "pblink.1"
        target: "pblink.2"
    }

    PathCorner {
        position: Qt.vector3d(4.4, -2.32, -24.72)
        targetname: "pblink.2"
        target: "pblink.1"
    }

    // patrol paths

    PathCorner {
        position: Qt.vector3d(0.16, 0.32, -0.64)
        targetname: "p1.1"
        target: "p1.2"
    }

    PathCorner {
        position: Qt.vector3d(-2, 0.32, -0.64)
        targetname: "p1.2"
        target: "p1.3"
    }

    PathCorner {
        position: Qt.vector3d(-2, 0.32, 4.88)
        targetname: "p1.3"
        target: "p1.4"
    }

    PathCorner {
        position: Qt.vector3d(0.08, 0.32, 4.96)
        targetname: "p1.4"
        target: "p1.1"
    }

    PathCorner {
        position: Qt.vector3d(29.68, 0.72, 14)
        targetname: "p2.1"
        target: "p2.2"
    }

    PathCorner {
        position: Qt.vector3d(23.28, 0.16, 14)
        targetname: "p2.2"
        target: "p2.3"
    }

    PathCorner {
        position: Qt.vector3d(20.72, 0.4, 14.96)
        targetname: "p2.3"
        target: "p2.4"
    }

    PathCorner {
        position: Qt.vector3d(20.24, 1.36, 9.04)
        targetname: "p2.4"
        target: "p2.5"
    }

    PathCorner {
        position: Qt.vector3d(20.24, 1.36, 6.96)
        targetname: "p2.5"
        target: "p2.6"
    }

    PathCorner {
        position: Qt.vector3d(23.44, 1.04, 6.8)
        targetname: "p2.6"
        target: "p2.7"
    }

    PathCorner {
        position: Qt.vector3d(22.96, 0.72, 3.6)
        targetname: "p2.7"
        target: "p2.8"
    }

    PathCorner {
        position: Qt.vector3d(19.44, 0.72, 3.76)
        targetname: "p2.8"
        target: "p2.7"
    }

    PathCorner {
        position: Qt.vector3d(7.44, 0.72, 0.72)
        targetname: "p3.1"
        target: "p3.2"
    }

    PathCorner {
        position: Qt.vector3d(10.16, 0.72, 0.4)
        targetname: "p3.2"
        target: "p3.3"
    }

    PathCorner {
        position: Qt.vector3d(10.32, 0.72, -2)
        targetname: "p3.3"
        target: "p3.4"
    }

    PathCorner {
        position: Qt.vector3d(10.64, 0.72, 0.72)
        targetname: "p3.4"
        target: "p3.1"
    }

    Button {
        position: Qt.vector3d(3.2, 0.48, -10.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        body: map.model_66
        mins: Qt.vector3d(-0.16, -0.16, -0.04)
        maxs: Qt.vector3d(0.16, 0.16, 0.04)
        target: "exit_surprise_door"
        wait: -1
    }

    Button {
        position: Qt.vector3d(0.96, 0.48, -2.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
        body: map.model_67
        mins: Qt.vector3d(-0.16, -0.16, -0.04)
        maxs: Qt.vector3d(0.16, 0.16, 0.04)
        target: "exit_showdoor_counter"
        wait: -1
    }

    Button {
        position: Qt.vector3d(5.44, 0.48, -2.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
        body: map.model_68
        mins: Qt.vector3d(-0.16, -0.16, -0.04)
        maxs: Qt.vector3d(0.16, 0.16, 0.04)
        target: "exit_showdoor_counter"
        wait: -1
    }

    Train {
        position: Qt.vector3d(3.2, 0.76, -25.68)
        body: map.model_69
        mins: Qt.vector3d(-1.28, -0.04, -0.08)
        maxs: Qt.vector3d(1.28, 0.04, 0.08)
        target: "pblink.1"
        spawnflags: 2048
        speed: 1.5
        sounds: 0
    }

    Train {
        position: Qt.vector3d(3.2, 0.44, -25.68)
        body: map.model_70
        mins: Qt.vector3d(-1.28, -0.04, -0.08)
        maxs: Qt.vector3d(1.28, 0.04, 0.08)
        target: "pblink.1"
        spawnflags: 2048
        speed: 1.7
        sounds: 0
    }

    Train {
        position: Qt.vector3d(3.2, 0.12, -25.68)
        body: map.model_71
        mins: Qt.vector3d(-1.28, -0.04, -0.08)
        maxs: Qt.vector3d(1.28, 0.04, 0.08)
        target: "pblink.1"
        spawnflags: 2048
        speed: 2
        sounds: 0
    }

    Train {
        position: Qt.vector3d(3.2, -0.2, -25.68)
        body: map.model_72
        mins: Qt.vector3d(-1.28, -0.04, -0.08)
        maxs: Qt.vector3d(1.28, 0.04, 0.08)
        target: "pblink.1"
        spawnflags: 2048
        speed: 2.4
        sounds: 0
    }

    TeleportTrigger {
        position: Qt.vector3d(-37.76, 5.56, 20.56)
        body: map.model_73
        mins: Qt.vector3d(-0.4, -0.28, -0.4)
        maxs: Qt.vector3d(0.4, 0.28, 0.4)
        target: "waterhall_tele7"
        targetname: "waterhall_repop"
        spawnflags: 2
    }

    MultipleTrigger {
        position: Qt.vector3d(14.08, 0.88, -7.04)
        body: map.model_75
        mins: Qt.vector3d(-0.48, -0.88, -0.96)
        maxs: Qt.vector3d(0.48, 0.88, 0.96)
        target: "the_wesley_crusher"
        wait: 5
    }

    Button {
        position: Qt.vector3d(9.88, 0.48, -5.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
        body: map.model_76
        mins: Qt.vector3d(-0.04, -0.16, -0.16)
        maxs: Qt.vector3d(0.04, 0.16, 0.16)
        target: "the_wesley_crusher"
        wait: 5
    }

    Door {
        position: Qt.vector3d(4.64, 0.8, -4.48)
        objectName: "door_62"
        body: map.model_62
        mins: Qt.vector3d(-0.16, -0.8, -0.64)
        maxs: Qt.vector3d(0.16, 0.8, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "exit_surprise_door"
        wait: -1
        sounds: 3
        lip: 0.04
        ownerName: "door_60"
        enemyName: "door_63"
    }

    Door {
        position: Qt.vector3d(1.76, 0.8, -4.48)
        objectName: "door_63"
        body: map.model_63
        mins: Qt.vector3d(-0.16, -0.8, -0.64)
        maxs: Qt.vector3d(0.16, 0.8, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "exit_surprise_door"
        wait: -1
        sounds: 3
        lip: 0.04
        ownerName: "door_60"
        enemyName: "door_64"
    }

    Door {
        position: Qt.vector3d(1.76, 0.8, -6.4)
        objectName: "door_64"
        body: map.model_64
        mins: Qt.vector3d(-0.16, -0.8, -0.64)
        maxs: Qt.vector3d(0.16, 0.8, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "exit_surprise_door"
        wait: -1
        sounds: 3
        lip: 0.04
        ownerName: "door_60"
        enemyName: "door_65"
    }

    Door {
        position: Qt.vector3d(1.76, 0.8, -8.32)
        objectName: "door_65"
        body: map.model_65
        mins: Qt.vector3d(-0.16, -0.8, -0.64)
        maxs: Qt.vector3d(0.16, 0.8, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "exit_surprise_door"
        wait: -1
        sounds: 3
        lip: 0.04
        ownerName: "door_60"
        enemyName: "door_60"
    }

    Door {
        position: Qt.vector3d(14.08, 0.64, -8.98)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_74"
        body: map.model_74
        mins: Qt.vector3d(-3.52, -0.64, -1.02)
        maxs: Qt.vector3d(3.52, 0.64, 1.02)
        targetname: "the_wesley_crusher_door"
        dmg: 500
        spawnflags: 32
        wait: -1
        speed: 0.68
        sounds: 4
        lip: 0
        ownerName: "door_74"
        enemyName: "door_74"
    }

    RelayTrigger {
        position: Qt.vector3d(18.24, 0.96, -7.92)
        targetname: "the_wesley_crusher"
        target: "the_wesley_crusher_door"
    }

    RelayTrigger {
        position: Qt.vector3d(18.48, 0.96, -7.92)
        targetname: "the_wesley_crusher"
        target: "the_wesley_crusher_door"
        delay: 3.5
    }

    Door {
        position: Qt.vector3d(19.84, 1.92, 8.48)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_77"
        body: map.model_77
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 3
        ownerName: "door_77"
        enemyName: "door_78"
    }

    Door {
        position: Qt.vector3d(20.48, 1.92, 8.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_78"
        body: map.model_78
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 3
        ownerName: "door_77"
        enemyName: "door_77"
    }

    Door {
        position: Qt.vector3d(8.64, 0.64, -3.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_79"
        body: map.model_79
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        spawnflags: 0
        sounds: 3
        ownerName: "door_79"
        enemyName: "door_80"
    }

    Door {
        position: Qt.vector3d(9.28, 0.64, -3.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_80"
        body: map.model_80
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        spawnflags: 0
        sounds: 3
        ownerName: "door_79"
        enemyName: "door_79"
    }

    Door {
        position: Qt.vector3d(6.08, 0.64, -0.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_81"
        body: map.model_81
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        spawnflags: 0
        sounds: 3
        ownerName: "door_81"
        enemyName: "door_82"
    }

    TeleportDestination {
        position: Qt.vector3d(-0.52, -2, 20.8)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "tele_dmshortcut1"
    }

    Plat {
        position: Qt.vector3d(12.88, 2.08, -0.64)
        body: map.model_83
        mins: Qt.vector3d(-0.24, -1.44, -0.32)
        maxs: Qt.vector3d(0.24, 1.44, 0.32)
    }

    SecretTrigger {
        position: Qt.vector3d(11.68, 3.92, -0.64)
        body: map.model_84
        mins: Qt.vector3d(-0.16, -0.4, -0.32)
        maxs: Qt.vector3d(0.16, 0.4, 0.32)
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(3.2, 0.04, -24)
        body: map.model_85
        mins: Qt.vector3d(-0.48, -0.12, -0.16)
        maxs: Qt.vector3d(0.48, 0.12, 0.16)
        spawnflags: 0
        map: "e0-level-trans"
    }

    OnceTrigger {
        position: Qt.vector3d(20.16, 0.64, -6)
        body: map.model_86
        mins: Qt.vector3d(-0.96, -0.64, -0.08)
        maxs: Qt.vector3d(0.96, 0.64, 0.08)
        target: "entry_surprise_knights"
    }

    Door {
        position: Qt.vector3d(6.08, 0.64, -0.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_82"
        body: map.model_82
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        spawnflags: 0
        sounds: 3
        ownerName: "door_81"
        enemyName: "door_81"
    }

    Wall {
        position: Qt.vector3d(3.2, 0.64, -2.04)
        body: map.model_87
        mins: Qt.vector3d(-0.64, -0.64, -0.12)
        maxs: Qt.vector3d(0.64, 0.64, 0.12)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(18.71, 1.76, 14.96)
        body: map.model_88
        mins: Qt.vector3d(-0.48, -0.64, -0.2)
        maxs: Qt.vector3d(0.48, 0.64, 0.2)
        spawnflags: 1792
    }

    TeleportTrigger {
        position: Qt.vector3d(18.74, 1.76, 14.84)
        body: map.model_89
        mins: Qt.vector3d(-0.32, -0.48, -0.12)
        maxs: Qt.vector3d(0.32, 0.48, 0.12)
        target: "tele_dmshortcut1"
        spawnflags: 1792
    }

    Plat {
        position: Qt.vector3d(-8.96, -1.44, 22.24)
        body: map.model_90
        mins: Qt.vector3d(-0.48, -0.8, -0.16)
        maxs: Qt.vector3d(0.48, 0.8, 0.16)
        spawnflags: 1792
        height: 1.44
    }

    Flame {
        position: Qt.vector3d(-22.84, -1.16, -3.84)
    }
    Armor {
        position: Qt.vector3d(-8, 0.64, -3.2)
        skin: 0
    }
    GrenadeLauncherItem {
        position: Qt.vector3d(-7.28, -0.64, 21.12)
    }
    SuperShotgunItem {
        position: Qt.vector3d(-3.36, 0.64, 2.4)
    }
    NailgunItem {
        position: Qt.vector3d(-28.8, -3.52, -8.64)
    }
    AmbientDrip {
        position: Qt.vector3d(-21.6, -0.56, -4.32)
    }
    InfoIntermission {
        position: Qt.vector3d(-18.15, -0.06, 0.71)
        eulerRotation: Qt.vector3d(-12, 52, 0)
    }
    Shells {
        position: Qt.vector3d(-13.92, -2.24, 6.56)
        spawnflags: 1
    }
    Rockets {
        position: Qt.vector3d(-13.84, -2.24, 8.24)
        spawnflags: 1
    }
    Shells {
        position: Qt.vector3d(-5.2, 0.64, 3.68)
        spawnflags: 1
    }
    Armor {
        position: Qt.vector3d(4.88, -2.48, 17.92)
        skin: 0
    }
    Health {
        position: Qt.vector3d(-4.64, -2.24, 17.76)
    }
    Health {
        position: Qt.vector3d(7.52, -0.48, 9.44)
    }
    Shells {
        position: Qt.vector3d(-10.64, -0.64, 11.44)
        spawnflags: 1
    }
    Rockets {
        position: Qt.vector3d(-7.68, -0.64, 22.88)
        spawnflags: 1
    }
    Shells {
        position: Qt.vector3d(4.32, -2.56, 18)
    }
    Spikes {
        position: Qt.vector3d(-21.6, -3.84, -3.76)
        spawnflags: 1
    }
    Spikes {
        position: Qt.vector3d(-34, -1.6, -0.4)
    }
    Health {
        position: Qt.vector3d(-7.68, -1.6, -3.28)
    }
    Health {
        position: Qt.vector3d(-30.24, -3.84, -3.68)
    }
    Health {
        position: Qt.vector3d(-25.04, -4.96, -7.04)
    }
    Health {
        position: Qt.vector3d(-8.56, -1.28, 15.12)
    }
    Shells {
        position: Qt.vector3d(-8.24, -1.6, -3.28)
        spawnflags: 1
    }
    Shells {
        position: Qt.vector3d(-30.24, -3.84, -0.48)
        spawnflags: 1
    }
    Spikes {
        position: Qt.vector3d(-25.6, -1.76, -9.2)
    }
    Rockets {
        position: Qt.vector3d(4, -1.44, -13.52)
        spawnflags: 1
    }
    Shells {
        position: Qt.vector3d(3.36, -1.44, -13.52)
        spawnflags: 1
    }
    Spikes {
        position: Qt.vector3d(2.72, -1.44, -13.52)
        spawnflags: 1
    }
    SuperDamage {
        position: Qt.vector3d(-8, 0.88, -4.48)
    }
    SuperDamage {
        position: Qt.vector3d(-27.44, -5.84, -6.72)
    }
    Health {
        position: Qt.vector3d(5.68, 0, -9.6)
        spawnflags: 0
    }
    Shells {
        position: Qt.vector3d(1.04, 0, -9.76)
        spawnflags: 1
    }
    Spikes {
        position: Qt.vector3d(-28.4, -3.04, 2.64)
    }
    Shells {
        position: Qt.vector3d(-33.36, -1.6, -2.48)
    }
    Spikes {
        position: Qt.vector3d(-7.2, -1.6, -3.28)
    }
    Shells {
        position: Qt.vector3d(19.76, 0, -8.48)
    }
    AmbientDrip {
        position: Qt.vector3d(24.72, 0.64, 13.44)
    }
    Shells {
        position: Qt.vector3d(17.68, 1.92, -1.28)
    }
    Invisibility {
        position: Qt.vector3d(8.96, 3.76, -0.64)
    }
    Health {
        position: Qt.vector3d(-25.04, -4.96, -8)
        spawnflags: 1536
    }
    Shells {
        position: Qt.vector3d(23.36, 0.64, 3.04)
        spawnflags: 1
    }
    LightningItem {
        position: Qt.vector3d(18.6, 0.96, 13.88)
        spawnflags: 1792
    }
    Cells {
        position: Qt.vector3d(19.44, 0.96, 14.2)
        spawnflags: 1793
    }
    Cells {
        position: Qt.vector3d(18.08, 0.96, 14.08)
        spawnflags: 1793
    }
    SuperShotgunItem {
        position: Qt.vector3d(28.4, 2.24, 23.52)
        spawnflags: 1792
    }
    Shells {
        position: Qt.vector3d(25.44, 2.24, 23.84)
        spawnflags: 1793
    }
    Armor {
        position: Qt.vector3d(28.24, 2.56, 22.56)
        spawnflags: 1792
        skin: 0
    }
    Health {
        position: Qt.vector3d(-4.8, -1.28, 15.2)
        spawnflags: 1794
    }
    Health {
        position: Qt.vector3d(0.32, 0, 6.24)
        spawnflags: 1792
    }
    NailgunItem {
        position: Qt.vector3d(8.96, 0.64, 1.44)
        spawnflags: 1792
    }
    Spikes {
        position: Qt.vector3d(8.48, 0.64, 1.76)
        spawnflags: 1793
    }
    Spikes {
        position: Qt.vector3d(9.76, 0.64, 1.76)
        spawnflags: 1793
    }
    Health {
        position: Qt.vector3d(10.72, 0.64, -1.76)
        spawnflags: 1792
    }
    Armor {
        position: Qt.vector3d(20.16, 2.48, 0.8)
        spawnflags: 1792
        skin: 0
    }
    RocketLauncherItem {
        position: Qt.vector3d(-24.08, -1.76, -3.76)
        spawnflags: 1792
    }
    Rockets {
        position: Qt.vector3d(-25.84, -1.76, -1.36)
        spawnflags: 1793
    }
    Health {
        position: Qt.vector3d(16.48, 1.92, 4.16)
        spawnflags: 1792
    }
    Cells {
        position: Qt.vector3d(22.72, 0.64, 3.04)
        spawnflags: 1793
    }
    Spikes {
        position: Qt.vector3d(20.88, 0, -8.48)
        spawnflags: 1793
    }
    Health {
        position: Qt.vector3d(20.32, 0, -8.48)
        spawnflags: 1792
    }
    Wall {
        position: Qt.vector3d(35.2, 2, 23.04)
        body: map.model_102
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        spawnflags: 2048
    }
    Key2 {
        position: Qt.vector3d(-5.44, -1.04, 15.04)
        spawnflags: 2048
    }
    Button {
        position: Qt.vector3d(-16.28, -0.16, 15.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
        body: map.model_105
        mins: Qt.vector3d(-0.04, -0.16, -0.16)
        maxs: Qt.vector3d(0.04, 0.16, 0.16)
        target: "goldkeydoor"
        spawnflags: 2048
        wait: -1
    }
    Button {
        position: Qt.vector3d(18.24, 2.4, -2.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        body: map.model_107
        mins: Qt.vector3d(-0.16, -0.16, -0.04)
        maxs: Qt.vector3d(0.16, 0.16, 0.04)
        target: "entry_surprise"
        spawnflags: 2048
        wait: -1
    }
    Door {
        position: Qt.vector3d(-9.6, -0.76, 17.44)
        objectName: "door_103"
        body: map.model_103
        mins: Qt.vector3d(-0.08, -0.52, -0.16)
        maxs: Qt.vector3d(0.08, 0.52, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "goldkeydoor"
        spawnflags: 2048
        wait: -1
        speed: 0.4
        sounds: 4
        ownerName: "door_103"
        enemyName: "door_104"
    }
    Door {
        position: Qt.vector3d(-9.6, -0.76, 12.64)
        objectName: "door_104"
        body: map.model_104
        mins: Qt.vector3d(-0.08, -0.52, -0.16)
        maxs: Qt.vector3d(0.08, 0.52, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "goldkeydoor"
        spawnflags: 2048
        wait: -1
        speed: 0.4
        sounds: 4
        ownerName: "door_103"
        enemyName: "door_103"
    }
    Door {
        position: Qt.vector3d(-3.84, -2.04, 10.08)
        objectName: "door_106"
        body: map.model_106
        mins: Qt.vector3d(-0.16, -0.52, -0.08)
        maxs: Qt.vector3d(0.16, 0.52, 0.08)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "goldkeydoor"
        spawnflags: 2048
        wait: -1
        speed: 0.4
        sounds: 4
        ownerName: "door_106"
        enemyName: "door_106"
    }
    Door {
        position: Qt.vector3d(21.92, 1.28, -1.12)
        objectName: "door_108"
        body: map.model_108
        mins: Qt.vector3d(-0.08, -0.64, -1.12)
        maxs: Qt.vector3d(0.08, 0.64, 1.12)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "entry_surprise_knights"
        spawnflags: 2048
        wait: -1
        sounds: 1
        ownerName: "door_108"
        enemyName: "door_108"
    }
    Door {
        position: Qt.vector3d(20.16, 0.56, -5.6)
        objectName: "door_109"
        body: map.model_109
        mins: Qt.vector3d(-0.8, -0.56, -0.08)
        maxs: Qt.vector3d(0.8, 0.56, 0.08)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "entry_surprise"
        spawnflags: 2048
        wait: -1
        speed: 0.4
        sounds: 4
        ownerName: "door_109"
        enemyName: "door_109"
    }
    DoorTrigger {
        ownerName: "door_5"
    }
    DoorTrigger {
        ownerName: "door_7"
    }
    DoorTrigger {
        ownerName: "door_9"
    }
    DoorTrigger {
        ownerName: "door_25"
    }
    DoorTrigger {
        ownerName: "door_27"
    }
    DoorTrigger {
        ownerName: "door_77"
    }
    DoorTrigger {
        ownerName: "door_79"
    }
    DoorTrigger {
        ownerName: "door_81"
    }
    Wall {
        position: Qt.vector3d(-17.52, -3.84, -2.16)
        body: map.model_92
        mins: Qt.vector3d(-0.24, -1.92, -0.88)
        maxs: Qt.vector3d(0.24, 1.92, 0.88)
        spawnflags: 1792
    }
    Wall {
        position: Qt.vector3d(-17.52, -3.84, -5.52)
        body: map.model_93
        mins: Qt.vector3d(-0.24, -1.92, -0.88)
        maxs: Qt.vector3d(0.24, 1.92, 0.88)
        spawnflags: 1792
    }
    Wall {
        position: Qt.vector3d(-21.68, -3.84, -8.72)
        body: map.model_94
        mins: Qt.vector3d(-0.88, -1.92, -0.24)
        maxs: Qt.vector3d(0.88, 1.92, 0.24)
        spawnflags: 1792
    }
    Wall {
        position: Qt.vector3d(-19.2, -1.84, -3.84)
        body: map.model_95
        mins: Qt.vector3d(-1.92, -0.08, -0.64)
        maxs: Qt.vector3d(1.92, 0.08, 0.64)
        spawnflags: 1792
    }
    Wall {
        position: Qt.vector3d(3.2, 0.8, -1.9)
        body: map.model_96
        mins: Qt.vector3d(-1.12, -0.16, -0.02)
        maxs: Qt.vector3d(1.12, 0.16, 0.02)
        spawnflags: 2048
    }
    Wall {
        position: Qt.vector3d(12.16, 1.28, -0.16)
        body: map.model_100
        mins: Qt.vector3d(-0.32, -0.64, -0.16)
        maxs: Qt.vector3d(0.32, 0.64, 0.16)
        spawnflags: 2048
    }
    Wall {
        position: Qt.vector3d(17.12, 2.4, -0.96)
        body: map.model_101
        mins: Qt.vector3d(-0.16, -0.48, -0.32)
        maxs: Qt.vector3d(0.16, 0.48, 0.32)
        spawnflags: 2048
    }
    Door {
        position: Qt.vector3d(3.52, 0.64, -2.24)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_97"
        body: map.model_97
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        spawnflags: 2056
        sounds: 3
        ownerName: "door_97"
        enemyName: "door_98"
    }
    Door {
        position: Qt.vector3d(2.88, 0.64, -2.24)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_98"
        body: map.model_98
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        spawnflags: 2056
        sounds: 3
        ownerName: "door_97"
        enemyName: "door_97"
    }
    SecretDoor {
        position: Qt.vector3d(11.64, 1.12, -0.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_99"
        body: map.model_99
        mins: Qt.vector3d(-0.08, -0.48, -0.32)
        maxs: Qt.vector3d(0.08, 0.48, 0.32)
        spawnflags: 2048
        sounds: 1
    }
    Plat {
        position: Qt.vector3d(4.8, -1.68, 14.48)
        body: map.model_91
        mins: Qt.vector3d(-0.32, -0.88, -0.24)
        maxs: Qt.vector3d(0.32, 0.88, 0.24)
        spawnflags: 1792
        height: 1.52
    }


    Flame {
        position: Qt.vector3d(3.4, 1.08, 0.6)
    }

    Flame {
        position: Qt.vector3d(-1.32, 1.08, 0.32)
    }

    Flame {
        position: Qt.vector3d(-1.32, 1.08, 4.16)
    }

    Flame {
        position: Qt.vector3d(-0.6, 1.08, 0.32)
    }

    Flame {
        position: Qt.vector3d(-0.6, 1.08, 4.16)
    }

    Flame {
        position: Qt.vector3d(-5.72, 1.08, 0)
    }

    Flame {
        position: Qt.vector3d(-4.6, 1.56, 3.8)
    }

    Flame {
        position: Qt.vector3d(2.12, 1.08, 3.24)
    }

    Flame {
        position: Qt.vector3d(-8.92, -0.32, 15)
    }

    Flame {
        position: Qt.vector3d(-10.28, -0.32, 15)
    }

    Flame {
        position: Qt.vector3d(-15, 0.08, 12.76)
    }

    Flame {
        position: Qt.vector3d(-15, 0.08, 17.28)
    }

    Flame {
        position: Qt.vector3d(-13.5, 0.08, 20.12)
    }

    Flame {
        position: Qt.vector3d(-12.18, 0.08, 22.28)
    }

    Flame {
        position: Qt.vector3d(-9.98, 0.08, 23)
    }

    Flame {
        position: Qt.vector3d(-8.94, -1.28, 19.88)
    }

    Flame {
        position: Qt.vector3d(-4.86, -1.28, 19.72)
    }

    Flame {
        position: Qt.vector3d(-0.06, -1.28, 21.08)
    }

    Flame {
        position: Qt.vector3d(-28.12, -0.64, -3.84)
    }

    Flame {
        position: Qt.vector3d(-29.48, -0.64, -3.84)
    }

    Flame {
        position: Qt.vector3d(-34.52, -0.64, -2.56)
    }

    Flame {
        position: Qt.vector3d(-32, -2.24, 1.56)
    }

    Flame {
        position: Qt.vector3d(-28.48, -2.24, 1.56)
    }

    Flame {
        position: Qt.vector3d(-30.68, -2.76, -3.84)
    }

    Flame {
        position: Qt.vector3d(-26.92, -2.76, -1.68)
    }

    Flame {
        position: Qt.vector3d(-24.28, -3.04, -1.64)
    }

    Flame {
        position: Qt.vector3d(-24.28, -3.04, -6.04)
    }

    Flame {
        position: Qt.vector3d(-13.48, -0.64, -1.28)
    }

    Flame {
        position: Qt.vector3d(-12.12, -0.64, -1.28)
    }

    Flame {
        position: Qt.vector3d(-8.04, -0.64, -3.8)
    }

    Flame {
        position: Qt.vector3d(-6.44, -0.64, -1.56)
    }

    Flame {
        position: Qt.vector3d(-8, 1.52, 3.79)
    }

    Flame {
        position: Qt.vector3d(-28.76, -2.76, -8.92)
    }

    Flame {
        position: Qt.vector3d(-25.88, -1.08, -2.88)
    }

    Flame {
        position: Qt.vector3d(-25.88, -1.08, -4.8)
    }

    Flame {
        position: Qt.vector3d(-15.72, -1.12, -2.88)
    }

    Flame {
        position: Qt.vector3d(-15.72, -1.12, 0.32)
    }

    Flame {
        position: Qt.vector3d(3.2, -0.84, -12.76)
    }

    Flame {
        position: Qt.vector3d(3.2, -0.84, -13.48)
    }

    Flame {
        position: Qt.vector3d(1.24, -0.84, -14.12)
    }

    Flame {
        position: Qt.vector3d(5.16, -0.84, -14.12)
    }

    Flame {
        position: Qt.vector3d(-11.88, 0.08, 10.92)
    }

    Flame {
        position: Qt.vector3d(7, -0.84, -19.84)
    }

    Flame {
        position: Qt.vector3d(-0.6, -0.84, -19.84)
    }

    Flame {
        position: Qt.vector3d(2.28, 0.76, -5.44)
    }

    Flame {
        position: Qt.vector3d(6.04, 0.76, -4.48)
    }

    Flame {
        position: Qt.vector3d(2.28, 0.76, -7.36)
    }

    Flame {
        position: Qt.vector3d(0.36, 0.76, -4.48)
    }

    Flame {
        position: Qt.vector3d(4.12, 0.76, -5.44)
    }

    Flame {
        position: Qt.vector3d(4.12, 0.76, -7.36)
    }

    Flame {
        position: Qt.vector3d(0.36, 0.76, -8.32)
    }

    Flame {
        position: Qt.vector3d(6.04, 0.76, -8.32)
    }

    Flame {
        position: Qt.vector3d(-28.48, -2.24, 2.28)
    }

    Flame {
        position: Qt.vector3d(-31.4, -1.2, -1.36)
    }

    Flame {
        position: Qt.vector3d(8.92, 1.56, 1.88)
    }

    Flame {
        position: Qt.vector3d(9.88, 1.08, -4.92)
    }

    Flame {
        position: Qt.vector3d(20.12, 1.08, -8.92)
    }

    Flame {
        position: Qt.vector3d(20.16, 1.92, -5.4)
    }

    Flame {
        position: Qt.vector3d(20.16, 3.52, 1.88)
    }

    Flame {
        position: Qt.vector3d(17.32, 2.4, -0.28)
    }

    Flame {
        position: Qt.vector3d(17.88, 2.4, 5.48)
    }

    Flame {
        position: Qt.vector3d(22.44, 1.92, 5.48)
    }

    Flame {
        position: Qt.vector3d(20.16, 2.2, 6.12)
    }

    Flame {
        position: Qt.vector3d(18.88, 2.08, 9)
    }

    Flame {
        position: Qt.vector3d(21.44, 2.08, 9)
    }

    Flame {
        position: Qt.vector3d(20.16, 1.72, 4.76)
    }

    Flame {
        position: Qt.vector3d(21.72, 1.28, -2.52)
    }

    Flame {
        position: Qt.vector3d(7.24, 1.56, -2.36)
    }

    Flame {
        position: Qt.vector3d(14.6, 2.08, 1)
    }

    // monsters

    Ogre {
        position: Qt.vector3d(-28.8, -5.76, -6.8)
        eulerRotation: Qt.vector3d(0, -165, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-39.52, 6, 23.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        targetname: "goldkeydoor"
    }

    Ogre {
        position: Qt.vector3d(-39.52, 6, 22.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        targetname: "goldkeydoor"
    }

    Ogre {
        position: Qt.vector3d(-10.1, -0.88, 21.22)
        eulerRotation: Qt.vector3d(0, -75, 0)
    }

    HellKnight {
        position: Qt.vector3d(-7.52, -0.4, 20.48)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    Wizard {
        position: Qt.vector3d(-38, 5.84, 23.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(-38, 5.84, 23.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(-38, 5.84, 22.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(-12.48, -1.04, 17.68)
        eulerRotation: Qt.vector3d(0, -150, 0)
    }

    Knight {
        position: Qt.vector3d(-11.76, -0.32, 11.68)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-12.32, -0.32, 11.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-12.88, -0.32, 11.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-14.24, -1.9, 7.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Zombie {
        position: Qt.vector3d(-10.32, -2.16, 8.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(-10.08, -2.16, 8.08)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(-10.08, -2.16, 7.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(-9.6, -2.16, 7.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(-16.64, -2.16, 7.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(-17.04, -2.16, 6.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(0.88, 0.24, -0.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "p1.1"
    }

    Knight {
        position: Qt.vector3d(0.16, 0.24, 3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "p1.1"
    }

    Ogre {
        position: Qt.vector3d(-4, 0.88, 3.04)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Knight {
        position: Qt.vector3d(2.96, -0.56, 12.08)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Zombie {
        position: Qt.vector3d(-0.16, -2.32, 14.96)
        eulerRotation: Qt.vector3d(0, -165, 0)
        spawnflags: 2
    }

    Zombie {
        position: Qt.vector3d(-20.08, -5.52, -4.48)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Zombie {
        position: Qt.vector3d(-19.44, -5.52, -4.48)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Zombie {
        position: Qt.vector3d(-19.68, -5.52, -3.92)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Ogre {
        position: Qt.vector3d(-16.8, -1.36, -1.12)
        eulerRotation: Qt.vector3d(0, 135, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-20.64, -1.52, -9.52)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    HellKnight {
        position: Qt.vector3d(-22.72, -1.52, -2.4)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Ogre {
        position: Qt.vector3d(-32.24, -1.36, -4.16)
        eulerRotation: Qt.vector3d(0, -150, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-22.08, -3.6, -4.96)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

    Knight {
        position: Qt.vector3d(-22.08, -3.6, -3.2)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

    Wizard {
        position: Qt.vector3d(-19.2, 0, -1.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(-18.32, -0.64, -1.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-8, 0.88, 0.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(-27.44, -1.36, -4.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(-27.44, -1.36, -3.76)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Knight {
        position: Qt.vector3d(-6.72, -1.28, -1.68)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Knight {
        position: Qt.vector3d(3.36, -0.56, 12.48)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Knight {
        position: Qt.vector3d(-2.16, 0.24, 3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "p1.3"
    }

    Wizard {
        position: Qt.vector3d(-36.8, 5.84, 19.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(-37.44, 5.84, 19.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-36.96, 5.76, 20.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-36.96, 5.76, 21.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(-36.96, 5.76, 22.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(-36.96, 5.76, 23.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(-36, 5.76, 22.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(-36, 5.76, 21.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-35.92, 5.76, 23.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-12.88, -0.32, 13.68)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 0
    }

    HellKnight {
        position: Qt.vector3d(-0.24, -1.68, -19.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(6.72, -1.68, -20)
        eulerRotation: Qt.vector3d(0, 105, 0)
        spawnflags: 1
    }

    Demon {
        position: Qt.vector3d(3.2, -1.12, -22)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1536
    }

    Knight {
        position: Qt.vector3d(3.6, -1.52, -12.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(2.48, -1.52, -12.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    HellKnight {
        position: Qt.vector3d(3.04, -1.52, -11.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(5.28, 0.24, -4.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(5.68, 0.24, -4.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(1.28, 0.24, -4.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(0.88, 0.24, -3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(5.28, 0.24, -3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(0.88, 0.24, -4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HellKnight {
        position: Qt.vector3d(-27.28, -2.8, 1.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HellKnight {
        position: Qt.vector3d(-34, -1.36, -1.04)
        eulerRotation: Qt.vector3d(0, -60, 0)
    }

    Ogre {
        position: Qt.vector3d(-37.84, 5.76, 20.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(20.16, 2.88, 0.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(22.56, 1.04, -1.68)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "entry_surprise_knights"
    }

    Knight {
        position: Qt.vector3d(23.04, 1.04, -1.68)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "entry_surprise_knights"
    }

    Knight {
        position: Qt.vector3d(23.04, 1.04, -1.12)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "entry_surprise_knights"
    }

    Knight {
        position: Qt.vector3d(22.56, 1.04, -1.12)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "entry_surprise_knights"
    }

    Knight {
        position: Qt.vector3d(22.56, 1.04, -0.64)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "entry_surprise_knights"
    }

    Knight {
        position: Qt.vector3d(23.04, 1.04, -0.64)
        eulerRotation: Qt.vector3d(0, 75, 0)
        targetname: "entry_surprise_knights"
    }

    Knight {
        position: Qt.vector3d(29.6, 2.18, 20.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "p2.1"
    }

    Ogre {
        position: Qt.vector3d(18.32, 2.24, 4)
        eulerRotation: Qt.vector3d(0, -75, 0)
    }

    Ogre {
        position: Qt.vector3d(9.76, 0.88, 0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        target: "p3.1"
    }

    Shambler {
        position: Qt.vector3d(3.2, -0.12, -22)
        eulerRotation: Qt.vector3d(0, -165, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(2.08, -1.6, -18.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(2.72, -1.6, -18.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(4.4, -1.6, -18.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 256
    }

    Demon {
        position: Qt.vector3d(3.52, -2.28, 14.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(-0.48, -2.16, 16)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

}
