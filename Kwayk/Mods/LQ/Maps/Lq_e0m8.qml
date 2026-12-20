// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Satan's Smelly Spawn"
    worldtype: 0

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m8/maps/lightmap.png")
    }

    Lq_e0m8_map {
        id: map
    }

    Lq_e0m8_map_hull0 {
    }

    Lq_e0m8_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(13.76, -14.16, 0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        position: Qt.vector3d(22.08, -23.76, -33.24)
        body: map.model_1
        mins: Qt.vector3d(-0.24, -0.24, -0.04)
        maxs: Qt.vector3d(0.24, 0.24, 0.04)
        movedir: Qt.vector3d(0, 0, -1)
        target: "lift1"
        spawnflags: 2048
        wait: -1
        message: "elevator active"
    }

    Spikes {
        position: Qt.vector3d(12.32, -16, -24.48)
    }

    Spikes {
        position: Qt.vector3d(18.4, -16, -29.12)
    }

    Button {
        position: Qt.vector3d(20.52, -24.36, -23.04)
        body: map.model_3
        mins: Qt.vector3d(-0.04, -0.24, -0.24)
        maxs: Qt.vector3d(0.04, 0.24, 0.24)
        movedir: Qt.vector3d(-1, 0, 0)
        target: "bars_elevator_button"
        spawnflags: 2048
        wait: -1
        message: "bars raised nearby"
    }

    Spikes {
        position: Qt.vector3d(13.12, -16, -23.52)
    }

    Spikes {
        position: Qt.vector3d(18.56, -16, -24.48)
    }

    Health {
        position: Qt.vector3d(10.72, -25.6, -27.04)
        spawnflags: 2048
    }

    Spikes {
        position: Qt.vector3d(15.52, -16, -21.92)
    }

    Armor {
        position: Qt.vector3d(9.6, -14.08, -33.6)
        skin: 1
    }

    Health {
        position: Qt.vector3d(12.64, -16.16, -29.44)
    }

    Spikes {
        position: Qt.vector3d(10.72, -25.6, -26.4)
        spawnflags: 2048
    }

    Health {
        position: Qt.vector3d(11.36, -14.08, -30.24)
    }

    Spikes {
        position: Qt.vector3d(11.36, -14.08, -30.88)
    }

    Shells {
        position: Qt.vector3d(22.08, -24.96, -22.08)
        spawnflags: 2048
    }

    Shells {
        position: Qt.vector3d(20.96, -24.32, -30.08)
        spawnflags: 2048
    }

    Spikes {
        position: Qt.vector3d(25.44, -24.96, -21.92)
        spawnflags: 2048
    }

    Spikes {
        position: Qt.vector3d(12.64, -14.72, -34.56)
    }

    Spikes {
        position: Qt.vector3d(16.64, -14.72, -32.8)
    }

    Shells {
        position: Qt.vector3d(13.92, -14.72, -32.64)
    }

    Spikes {
        position: Qt.vector3d(20.96, -25.6, -26.72)
        spawnflags: 2048
    }

    Spikes {
        position: Qt.vector3d(29.12, -24.96, -22.4)
        spawnflags: 2048
    }

    Spikes {
        position: Qt.vector3d(25.44, -24.32, -30.88)
        spawnflags: 2048
    }

    Shells {
        position: Qt.vector3d(30.08, -24.32, -30.72)
        spawnflags: 2048
    }

    Spikes {
        position: Qt.vector3d(21.28, -25.6, -26.72)
        spawnflags: 2048
    }

    Health {
        position: Qt.vector3d(21.12, -24.96, -23.84)
    }

    Health {
        position: Qt.vector3d(31.68, -24.32, -23.36)
        spawnflags: 2048
    }

    Health {
        position: Qt.vector3d(27.36, -24.32, -29.76)
        spawnflags: 2048
    }

    Health {
        position: Qt.vector3d(20.96, -24.32, -28.48)
        spawnflags: 2048
    }

    Shells {
        position: Qt.vector3d(8.8, -14.56, -0.16)
    }

    Shells {
        position: Qt.vector3d(15.84, -14.72, -0.16)
    }

    Shells {
        position: Qt.vector3d(18.24, -16, -23.84)
    }

    Shells {
        position: Qt.vector3d(12.16, -16, -25.12)
    }

    GrenadeLauncherItem {
        position: Qt.vector3d(2.56, -15.52, -24.96)
    }

    Rockets {
        position: Qt.vector3d(1.76, -15.68, -22.24)
    }

    Shells {
        position: Qt.vector3d(1.92, -15.68, -26.56)
    }

    Spikes {
        position: Qt.vector3d(8.8, -15.36, -28.32)
    }

    Health {
        position: Qt.vector3d(9.44, -15.36, -28.32)
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(-26, -13.76, -9.6)
        body: map.model_18
        mins: Qt.vector3d(-0.08, -0.96, -0.64)
        maxs: Qt.vector3d(0.08, 0.96, 0.64)
        map: "lq_e0m6"
    }

    RelayTrigger {
        position: Qt.vector3d(-6.64, -13.84, -9.68)
        targetname: "wave1"
    }

    CounterTrigger {
        position: Qt.vector3d(-7.92, -13.84, -9.68)
        target: "wave2"
        targetname: "wave1_counter"
        spawnflags: 1
        count: 4
    }

    RelayTrigger {
        position: Qt.vector3d(-6.64, -13.84, -10)
        targetname: "wave2"
    }

    CounterTrigger {
        position: Qt.vector3d(-7.92, -13.84, -10)
        target: "wave3"
        targetname: "wave2_counter"
        spawnflags: 1
        count: 4
    }

    Spikes {
        position: Qt.vector3d(1.76, -16, -10.56)
    }

    Spikes {
        position: Qt.vector3d(1.76, -16, -8.48)
    }

    Spikes {
        position: Qt.vector3d(-0.32, -16, -13.6)
    }

    Spikes {
        position: Qt.vector3d(-9.28, -14.72, -16.96)
    }

    Spikes {
        position: Qt.vector3d(-9.76, -14.72, -2.24)
    }

    Spikes {
        position: Qt.vector3d(-16.16, -15.36, -14.72)
    }

    Health {
        position: Qt.vector3d(-3.28, -15.36, -17.44)
    }

    Health {
        position: Qt.vector3d(-0.16, -16, -10.24)
    }

    Health {
        position: Qt.vector3d(-15.84, -15.36, -4.48)
    }

    Health {
        position: Qt.vector3d(-9.76, -14.72, -16.16)
    }

    RelayTrigger {
        position: Qt.vector3d(-6.64, -13.84, -10.32)
        targetname: "wave3"
    }

    CounterTrigger {
        position: Qt.vector3d(-7.92, -13.84, -10.32)
        target: "goldkey"
        targetname: "wave3_counter"
        spawnflags: 0
        count: 2
    }

    Rockets {
        position: Qt.vector3d(-9.76, -14.72, -16.64)
    }

    Rockets {
        position: Qt.vector3d(-0.16, -16, -7.84)
    }

    TeleportTrigger {
        position: Qt.vector3d(-3.52, -15.2, 3.52)
        body: map.model_21
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop1_1"
        targetname: "repop1"
    }

    TeleportTrigger {
        position: Qt.vector3d(-3.52, -15.2, 4.16)
        body: map.model_22
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop1_2"
        targetname: "repop1"
    }

    TeleportTrigger {
        position: Qt.vector3d(-3.52, -15.2, 4.8)
        body: map.model_23
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop1_3"
        targetname: "repop1"
    }

    TeleportTrigger {
        position: Qt.vector3d(-3.52, -15.2, 5.44)
        body: map.model_24
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop1_4"
        targetname: "repop1"
    }

    TeleportTrigger {
        position: Qt.vector3d(-3.52, -15.2, 6.08)
        body: map.model_25
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop1_5"
        targetname: "repop1"
    }

    TeleportDestination {
        position: Qt.vector3d(7.04, -14.56, -9.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop1_1"
    }

    TeleportDestination {
        position: Qt.vector3d(5.92, -14.56, -9.12)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop1_3"
    }

    TeleportDestination {
        position: Qt.vector3d(5.92, -14.56, -8.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop1_2"
    }

    TeleportDestination {
        position: Qt.vector3d(5.92, -14.56, -10.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop1_5"
    }

    OnceTrigger {
        position: Qt.vector3d(7.36, -15.04, -29.28)
        body: map.model_26
        mins: Qt.vector3d(-0.96, -0.96, -0.16)
        maxs: Qt.vector3d(0.96, 0.96, 0.16)
        target: "repop1"
    }

    TeleportTrigger {
        position: Qt.vector3d(-4.16, -15.2, 3.52)
        body: map.model_27
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop1_6"
        targetname: "repop1"
    }

    TeleportDestination {
        position: Qt.vector3d(10.24, -14.56, -13.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "repop1_6"
    }

    Rockets {
        position: Qt.vector3d(1.84, -15.52, -20.48)
    }

    Health {
        position: Qt.vector3d(2, -15.52, -18.72)
    }

    Spikes {
        position: Qt.vector3d(-2.96, -15.36, -1.76)
    }

    Shells {
        position: Qt.vector3d(13.6, -16, -10.72)
    }

    Shells {
        position: Qt.vector3d(13.52, -16, -8.16)
    }

    TeleportDestination {
        position: Qt.vector3d(5.92, -14.56, -9.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop1_4"
    }

    Shells {
        position: Qt.vector3d(14.96, -16, -14.8)
    }

    Shells {
        position: Qt.vector3d(9.44, -16, -13.04)
    }

    Flame {
        position: Qt.vector3d(12.16, -15.32, -9.6)
    }

    Shells {
        position: Qt.vector3d(12.64, -14.72, -34.08)
    }

    Wall {
        position: Qt.vector3d(8.32, -16.04, -9.6)
        body: map.model_28
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        targetname: "secret1_kill"
    }

    RelayTrigger {
        position: Qt.vector3d(8.32, -15.52, -9.6)
        targetname: "secret1"
        killtarget: "secret1_kill"
    }

    SecretTrigger {
        position: Qt.vector3d(12.16, -15.38, -9.6)
        body: map.model_29
        mins: Qt.vector3d(-0.08, -0.1, -0.08)
        maxs: Qt.vector3d(0.08, 0.1, 0.08)
        target: "secret1"
        spawnflags: 2048
        message: "Your sacrifice is rewarded"
    }

    PathCorner {
        position: Qt.vector3d(5.84, -15.92, -4.4)
        targetname: "path1_1"
        target: "path1_2"
    }

    PathCorner {
        position: Qt.vector3d(15.28, -15.92, -4.4)
        targetname: "path1_2"
        target: "path1_1"
    }

    RelayTrigger {
        position: Qt.vector3d(-0.08, -13.04, -10.32)
        targetname: "secret2"
        killtarget: "secret2_kill"
    }

    Wall {
        position: Qt.vector3d(-0.32, -16.04, -9.6)
        body: map.model_31
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        targetname: "secret2_kill"
    }

    SuperNailgunItem {
        position: Qt.vector3d(-0.32, -16.8, -9.6)
        spawnflags: 2048
    }

    TeleportTrigger {
        position: Qt.vector3d(-5.12, -15.2, 3.52)
        body: map.model_32
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "secret2_dest"
        targetname: "secret2"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(-5.12, -15.2, 4.16)
        body: map.model_33
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "secret2_dest"
        targetname: "secret2"
        spawnflags: 2
    }

    TeleportDestination {
        position: Qt.vector3d(-0.16, -13.44, -9.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "secret2_dest"
    }

    InfoIntermission {
        position: Qt.vector3d(9.41, -14.7, -8.2)
        eulerRotation: Qt.vector3d(-13, -54, 0)
    }

    Shells {
        position: Qt.vector3d(-3.76, -15.36, -1.44)
    }

    Shells {
        position: Qt.vector3d(-15.2, -15.36, -3.52)
    }

    Shells {
        position: Qt.vector3d(29.28, -24.96, -22.88)
        spawnflags: 2048
    }

    TeleportDestination {
        position: Qt.vector3d(13.6, -20.88, -28.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop2_1"
    }

    TeleportDestination {
        position: Qt.vector3d(13.6, -20.4, -27.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop2_2"
    }

    TeleportDestination {
        position: Qt.vector3d(12.8, -19.92, -28.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "repop2_3"
    }

    TeleportTrigger {
        position: Qt.vector3d(-4.8, -15.2, 6.08)
        body: map.model_34
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop2_1"
        targetname: "repop2"
    }

    TeleportTrigger {
        position: Qt.vector3d(-5.44, -15.2, 6.08)
        body: map.model_35
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop2_2"
        targetname: "repop2"
    }

    TeleportTrigger {
        position: Qt.vector3d(-6.08, -15.2, 6.08)
        body: map.model_36
        mins: Qt.vector3d(-0.24, -0.16, -0.24)
        maxs: Qt.vector3d(0.24, 0.16, 0.24)
        target: "repop2_3"
        targetname: "repop2"
    }

    RelayTrigger {
        position: Qt.vector3d(22.64, -23.92, -33.2)
        target: "repop2"
        targetname: "lift1"
    }

    RelayTrigger {
        position: Qt.vector3d(-0.16, -13.76, -12.56)
        target: "final_bars"
        targetname: "goldkey"
    }

    CounterTrigger {
        position: Qt.vector3d(-22.24, -13.12, -9.6)
        target: "smelly_door"
        targetname: "smelly_counter"
    }

    SecretTrigger {
        position: Qt.vector3d(34.24, -23.04, -28.32)
        body: map.model_38
        mins: Qt.vector3d(-0.32, -1.28, -0.16)
        maxs: Qt.vector3d(0.32, 1.28, 0.16)
        spawnflags: 2048
        message: "A gift of the dark"
    }

    Health {
        position: Qt.vector3d(24.8, -26.72, -26.72)
        spawnflags: 2050
    }

    SecretTrigger {
        position: Qt.vector3d(24.64, -26.56, -26.88)
        body: map.model_39
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
        spawnflags: 2048
        message: "A gift of thermodynamics"
    }

    Wall {
        position: Qt.vector3d(4.5, -15.2, -9.6)
        body: map.model_40
        mins: Qt.vector3d(-0.02, -0.16, -1.12)
        maxs: Qt.vector3d(0.02, 0.16, 1.12)
        spawnflags: 2048
    }

    Wall {
        position: Qt.vector3d(32.08, -23.36, -26.88)
        body: map.model_41
        mins: Qt.vector3d(-0.08, -0.96, -0.64)
        maxs: Qt.vector3d(0.08, 0.96, 0.64)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(16.64, -18.6, -22.4)
        body: map.model_42
        mins: Qt.vector3d(-0.16, -0.04, -0.16)
        maxs: Qt.vector3d(0.16, 0.04, 0.16)
        spawnflags: 2048
    }

    Wall {
        position: Qt.vector3d(14.08, -21.16, -22.4)
        body: map.model_43
        mins: Qt.vector3d(-0.16, -0.04, -0.16)
        maxs: Qt.vector3d(0.16, 0.04, 0.16)
        spawnflags: 2048
    }

    Wall {
        position: Qt.vector3d(10.88, -19.88, -26.88)
        body: map.model_44
        mins: Qt.vector3d(-0.16, -0.04, -0.16)
        maxs: Qt.vector3d(0.16, 0.04, 0.16)
        spawnflags: 2048
    }

    Wall {
        position: Qt.vector3d(10.88, -24.36, -26.88)
        body: map.model_45
        mins: Qt.vector3d(-0.16, -0.04, -0.16)
        maxs: Qt.vector3d(0.16, 0.04, 0.16)
        spawnflags: 2048
    }

    Wall {
        position: Qt.vector3d(19.84, -19.88, -26.88)
        body: map.model_46
        mins: Qt.vector3d(-0.16, -0.04, -0.16)
        maxs: Qt.vector3d(0.16, 0.04, 0.16)
        spawnflags: 2048
    }

    Cells {
        position: Qt.vector3d(15.84, -16, -6.56)
        spawnflags: 1793
    }

    Rockets {
        position: Qt.vector3d(-9.04, -15.12, -6.24)
        spawnflags: 0
    }

    Spikes {
        position: Qt.vector3d(-3.2, -15.2, -8)
        spawnflags: 0
    }

    Shells {
        position: Qt.vector3d(-3.2, -15.2, -10.72)
        spawnflags: 0
    }

    Spikes {
        position: Qt.vector3d(-9.12, -15.28, -12.72)
        spawnflags: 0
    }

    Shells {
        position: Qt.vector3d(-3.92, -15.28, -17.44)
        spawnflags: 0
    }

    TeleportDestination {
        position: Qt.vector3d(-6.08, -15.28, -4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave1.t1"
    }

    TeleportDestination {
        position: Qt.vector3d(-8.64, -15.28, -6.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "wave1.t2"
    }

    TeleportDestination {
        position: Qt.vector3d(-8.64, -15.28, -12.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "wave1.t3"
    }

    TeleportDestination {
        position: Qt.vector3d(-6.08, -15.28, -15.04)
        eulerRotation: Qt.vector3d(0, -165, 0)
        targetname: "wave1.t4"
    }

    TeleportTrigger {
        position: Qt.vector3d(-8, -15.2, 6.24)
        body: map.model_47
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave1.t1"
        targetname: "wave1"
        spawnflags: 2050
    }

    TeleportTrigger {
        position: Qt.vector3d(-8, -15.2, 5.44)
        body: map.model_48
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave1.t2"
        targetname: "wave1"
        spawnflags: 2050
    }

    TeleportTrigger {
        position: Qt.vector3d(-8, -15.2, 4.64)
        body: map.model_49
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave1.t3"
        targetname: "wave1"
        spawnflags: 2050
    }

    TeleportTrigger {
        position: Qt.vector3d(-8, -15.2, 3.84)
        body: map.model_50
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave1.t4"
        targetname: "wave1"
        spawnflags: 2050
    }

    TeleportTrigger {
        position: Qt.vector3d(-9.28, -15.2, 6.08)
        body: map.model_51
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave2.t1"
        targetname: "wave2"
        spawnflags: 2050
    }

    TeleportTrigger {
        position: Qt.vector3d(-9.28, -15.2, 4.8)
        body: map.model_52
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave2.t2"
        targetname: "wave2"
        spawnflags: 2050
    }

    TeleportDestination {
        position: Qt.vector3d(-10.48, -15.28, -4.24)
        eulerRotation: Qt.vector3d(0, -45, 0)
        targetname: "wave2.t1"
    }

    TeleportDestination {
        position: Qt.vector3d(-10.48, -15.28, -14.96)
        eulerRotation: Qt.vector3d(0, 135, 0)
        targetname: "wave2.t2"
    }

    TeleportTrigger {
        position: Qt.vector3d(-10.56, -15.2, 6.08)
        body: map.model_53
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave3.t1"
        targetname: "wave3"
        spawnflags: 2050
    }

    TeleportTrigger {
        position: Qt.vector3d(-10.56, -15.2, 4.8)
        body: map.model_54
        mins: Qt.vector3d(-0.32, -0.16, -0.32)
        maxs: Qt.vector3d(0.32, 0.16, 0.32)
        target: "wave3.t2"
        targetname: "wave3"
        spawnflags: 2050
    }

    TeleportDestination {
        position: Qt.vector3d(-14.32, -15.28, -4.16)
        eulerRotation: Qt.vector3d(0, -45, 0)
        targetname: "wave3.t1"
    }

    TeleportDestination {
        position: Qt.vector3d(-14.32, -15.28, -15.04)
        eulerRotation: Qt.vector3d(0, -135, 0)
        targetname: "wave3.t2"
    }

    TeleportDestination {
        position: Qt.vector3d(-0.48, -14.24, -9.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "shortcut_teleporter_dest"
    }

    TeleportTrigger {
        position: Qt.vector3d(0.88, -15.36, -9.6)
        body: map.model_57
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        target: "shortcut_teleporter_dest"
        spawnflags: 2
    }

    RelayTrigger {
        position: Qt.vector3d(-22.24, -13.36, -9.6)
        targetname: "smelly_door"
        killtarget: "smelly_air"
        delay: 4
    }

    Plat {
        position: Qt.vector3d(15.36, -15.44, -30.44)
        body: map.model_59
        mins: Qt.vector3d(-1.52, -0.72, -0.44)
        maxs: Qt.vector3d(1.52, 0.72, 0.44)
        spawnflags: 1792
        speed: 2.5
        height: 1.28
    }

    Wall {
        position: Qt.vector3d(15.36, -16.96, -26.88)
        body: map.model_60
        mins: Qt.vector3d(-3.84, -0.8, -3.84)
        maxs: Qt.vector3d(3.84, 0.8, 3.84)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(-16.32, -13.44, -9.6)
        body: map.model_61
        mins: Qt.vector3d(-0.32, -1.28, -1.28)
        maxs: Qt.vector3d(0.32, 1.28, 1.28)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(-4.16, -14.96, -9.6)
        body: map.model_62
        mins: Qt.vector3d(-0.72, -0.24, -0.72)
        maxs: Qt.vector3d(0.72, 0.24, 0.72)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(-6.56, -15.12, -9.6)
        body: map.model_63
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        spawnflags: 1792
    }

    Armor {
        position: Qt.vector3d(-4.16, -14.72, -9.6)
        spawnflags: 1792
        skin: 2
    }

    SuperNailgunItem {
        position: Qt.vector3d(15.36, -13.84, -31.68)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(17.28, -16.32, -10.08)
        body: map.model_70
        mins: Qt.vector3d(-0.64, -0.32, -0.64)
        maxs: Qt.vector3d(0.64, 0.32, 0.64)
        spawnflags: 1792
    }

    RocketLauncherItem {
        position: Qt.vector3d(-14.72, -14.4, -9.6)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(-14.72, -14.68, -9.6)
        body: map.model_71
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        spawnflags: 1792
    }

    LightningItem {
        position: Qt.vector3d(17.28, -15.2, -10.08)
        spawnflags: 1792
    }

    Cells {
        position: Qt.vector3d(19.68, -16, -6.56)
        spawnflags: 1793
    }

    Cells {
        position: Qt.vector3d(8.8, -14.72, 1.12)
        spawnflags: 1793
    }

    Cells {
        position: Qt.vector3d(19.68, -16, -2.08)
        spawnflags: 1793
    }

    Wall {
        position: Qt.vector3d(10.24, -15.96, -9.6)
        body: map.model_72
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        spawnflags: 1792
    }

    SuperShotgunItem {
        position: Qt.vector3d(10.24, -15.68, -9.6)
        spawnflags: 1792
    }

    SuperDamage {
        position: Qt.vector3d(1.38, -15.04, -33.6)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(9.6, -14.56, -33.76)
        body: map.model_73
        mins: Qt.vector3d(-1.28, -0.16, -0.48)
        maxs: Qt.vector3d(1.28, 0.16, 0.48)
        spawnflags: 1792
    }

    Health {
        position: Qt.vector3d(15.52, -15.36, -26.72)
        spawnflags: 1794
    }

    Plat {
        position: Qt.vector3d(15.36, -20.2, -30.36)
        body: map.model_74
        mins: Qt.vector3d(-1.44, -5.48, -0.68)
        maxs: Qt.vector3d(1.44, 5.48, 0.68)
        targetname: "lift1"
        spawnflags: 2048
        sounds: 2
    }

    Button {
        position: Qt.vector3d(17.2, -15.6, -30.68)
        body: map.model_75
        mins: Qt.vector3d(-0.24, -0.24, -0.04)
        maxs: Qt.vector3d(0.24, 0.24, 0.04)
        movedir: Qt.vector3d(0, 0, -1)
        target: "romero"
        spawnflags: 2048
        wait: -1
        delay: 2
    }

    Wall {
        position: Qt.vector3d(-16.62, -13.92, -9.6)
        body: map.model_79
        mins: Qt.vector3d(-0.02, -0.16, -1.12)
        maxs: Qt.vector3d(0.02, 0.16, 1.12)
        spawnflags: 2048
    }

    Button {
        position: Qt.vector3d(-22.08, -14.08, -7.08)
        body: map.model_81
        mins: Qt.vector3d(-0.24, -0.24, -0.04)
        maxs: Qt.vector3d(0.24, 0.24, 0.04)
        movedir: Qt.vector3d(0, 0, 1)
        target: "smelly_counter"
        spawnflags: 2048
        wait: -1
    }

    Button {
        position: Qt.vector3d(-22.08, -14.08, -12.12)
        body: map.model_82
        mins: Qt.vector3d(-0.24, -0.24, -0.04)
        maxs: Qt.vector3d(0.24, 0.24, 0.04)
        movedir: Qt.vector3d(0, 0, -1)
        target: "smelly_counter"
        spawnflags: 2048
        wait: -1
    }

    Button {
        position: Qt.vector3d(-6.56, -14.8, -9.6)
        body: map.model_83
        mins: Qt.vector3d(-0.16, -0.4, -0.16)
        maxs: Qt.vector3d(0.16, 0.4, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        target: "wave1"
        spawnflags: 2048
        wait: -1
        speed: 0.1
        sounds: 1
        lip: 0.16
    }

    Key2 {
        position: Qt.vector3d(-4.16, -13.52, -9.6)
        spawnflags: 2048
    }

    Key1 {
        position: Qt.vector3d(15.36, -14.32, -31.68)
        spawnflags: 2048
    }

    SuperDamage {
        position: Qt.vector3d(17.92, -14.48, -39.2)
        spawnflags: 2048
    }

    OnceTrigger {
        position: Qt.vector3d(12.16, -15.04, -18.24)
        body: map.model_91
        mins: Qt.vector3d(-0.64, -0.96, -0.32)
        maxs: Qt.vector3d(0.64, 0.96, 0.32)
        target: "onewaydoors1"
        spawnflags: 2048
    }

    SecretTrigger {
        position: Qt.vector3d(-0.08, -13.36, -10)
        body: map.model_92
        mins: Qt.vector3d(-0.08, -0.32, -0.08)
        maxs: Qt.vector3d(0.08, 0.32, 0.08)
        target: "secret2"
        targetname: "secret2_trigger"
        spawnflags: 2049
        message: "A gift of mercy"
    }

    // model *93 missing from BSP export — no solid_93 in Lq_e0m8_map.qml
    // Button { body: map.model_93 ... }

    OnceTrigger {
        position: Qt.vector3d(17.28, -16.28, -9.28)
        body: map.model_94
        mins: Qt.vector3d(-1.92, -0.2, -2.88)
        maxs: Qt.vector3d(1.92, 0.2, 2.88)
        target: "entry"
        spawnflags: 2048
        message: "You have been cleansed"
    }

    Wall {
        position: Qt.vector3d(13.76, -14.64, 0.32)
        body: map.model_95
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        spawnflags: 2048
    }

    Health {
        position: Qt.vector3d(8.48, -16.88, -9.44)
        spawnflags: 2050
    }

    Armor {
        position: Qt.vector3d(-13.44, -14.72, -9.6)
        spawnflags: 2048
        skin: 2
    }

    SuperShotgunItem {
        position: Qt.vector3d(17.28, -15.84, -10.08)
        spawnflags: 2048
    }

    NailgunItem {
        position: Qt.vector3d(15.36, -16, -25.44)
        spawnflags: 2048
    }

    Armor {
        position: Qt.vector3d(15.36, -16, -26.88)
        spawnflags: 2048
        skin: 0
    }

    OnceTrigger {
        position: Qt.vector3d(-6.56, -14.8, -9.68)
        body: map.model_97
        mins: Qt.vector3d(-0.8, -0.56, -0.8)
        maxs: Qt.vector3d(0.8, 0.56, 0.8)
        target: "final_bars"
        spawnflags: 2048
    }

    // doors
    Door {
        position: Qt.vector3d(22.08, -23.68, -31.68)
        objectName: "door_2"
        body: map.model_2
        mins: Qt.vector3d(-0.8, -0.64, -0.08)
        maxs: Qt.vector3d(0.8, 0.64, 0.08)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "bars_elevator_button"
        spawnflags: 2048
        wait: -1
        sounds: 3
        message: "opens nearby"
        ownerName: "door_2"
        enemyName: "door_2"
    }

    Door {
        position: Qt.vector3d(25.28, -24, -21.52)
        objectName: "door_4"
        body: map.model_4
        mins: Qt.vector3d(-1.6, -0.96, -0.08)
        maxs: Qt.vector3d(1.6, 0.96, 0.08)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "bars_elevator_button"
        spawnflags: 2048
        wait: -1
        sounds: 3
        ownerName: "door_4"
        enemyName: "door_4"
    }

    Door {
        position: Qt.vector3d(32.32, -23.36, -26.88)
        objectName: "door_5"
        body: map.model_5
        mins: Qt.vector3d(-0.16, -0.96, -0.64)
        maxs: Qt.vector3d(0.16, 0.96, 0.64)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "bars_elevator_button"
        wait: -1
        sounds: 3
        ownerName: "door_5"
        enemyName: "door_5"
    }

    Door {
        position: Qt.vector3d(9.92, -15.04, -12.48)
        objectName: "door_6"
        body: map.model_6
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(-1, 0, 0)
        sounds: 3
        ownerName: "door_6"
        enemyName: "door_7"
    }

    Door {
        position: Qt.vector3d(10.56, -15.04, -12.48)
        objectName: "door_7"
        body: map.model_7
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(1, 0, 0)
        sounds: 3
        ownerName: "door_6"
        enemyName: "door_6"
    }

    Door {
        position: Qt.vector3d(20.16, -24.64, -27.2)
        objectName: "door_8"
        body: map.model_8
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 2080
        sounds: 3
        ownerName: "door_8"
        enemyName: "door_9"
    }

    Door {
        position: Qt.vector3d(20.16, -24.64, -26.56)
        objectName: "door_9"
        body: map.model_9
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 2080
        sounds: 3
        ownerName: "door_8"
        enemyName: "door_8"
    }

    Door {
        position: Qt.vector3d(15.68, -13.76, -33.92)
        objectName: "door_14"
        body: map.model_14
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(1, 0, 0)
        spawnflags: 0
        sounds: 3
        ownerName: "door_14"
        enemyName: "door_15"
    }

    Door {
        position: Qt.vector3d(15.04, -13.76, -33.92)
        objectName: "door_15"
        body: map.model_15
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 0
        sounds: 3
        ownerName: "door_14"
        enemyName: "door_14"
    }

    Door {
        position: Qt.vector3d(-0.96, -15.04, -14.4)
        objectName: "door_16"
        body: map.model_16
        mins: Qt.vector3d(-0.56, -0.96, -0.08)
        maxs: Qt.vector3d(0.56, 0.96, 0.08)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "final_bars"
        spawnflags: 2081
        wait: -1
        sounds: 3
        lip: 0.16
        ownerName: "door_16"
        enemyName: "door_16"
    }

    Door {
        position: Qt.vector3d(-0.96, -15.04, -4.8)
        objectName: "door_17"
        body: map.model_17
        mins: Qt.vector3d(-0.56, -0.96, -0.08)
        maxs: Qt.vector3d(0.56, 0.96, 0.08)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "final_bars"
        spawnflags: 2081
        wait: -1
        sounds: 3
        lip: 0.16
        ownerName: "door_17"
        enemyName: "door_17"
    }

    Door {
        position: Qt.vector3d(-7.68, -13.76, -18.16)
        objectName: "door_19"
        body: map.model_19
        mins: Qt.vector3d(-0.64, -0.96, -0.08)
        maxs: Qt.vector3d(0.64, 0.96, 0.08)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "wave2"
        wait: -1
        speed: 2
        sounds: 1
        ownerName: "door_19"
        enemyName: "door_19"
    }

    Door {
        position: Qt.vector3d(-7.68, -13.76, -1.04)
        objectName: "door_20"
        body: map.model_20
        mins: Qt.vector3d(-0.64, -0.96, -0.08)
        maxs: Qt.vector3d(0.64, 0.96, 0.08)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "wave2"
        wait: -1
        speed: 2
        sounds: 1
        ownerName: "door_20"
        enemyName: "door_20"
    }

    Door {
        position: Qt.vector3d(-0.32, -16.44, -9.6)
        objectName: "door_30"
        body: map.model_30
        mins: Qt.vector3d(-0.32, -0.52, -0.32)
        maxs: Qt.vector3d(0.32, 0.52, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "secret2"
        spawnflags: 1
        wait: -1
        sounds: 4
        lip: 0.01
        ownerName: "door_30"
        enemyName: "door_30"
    }

    Door {
        position: Qt.vector3d(-25.28, -13.68, -9.6)
        objectName: "door_37"
        body: map.model_37
        mins: Qt.vector3d(-0.16, -1.04, -1.12)
        maxs: Qt.vector3d(0.16, 1.04, 1.12)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "door_exit"
        spawnflags: 2080
        wait: -1
        speed: 0.4
        sounds: 1
        message: "Destroy Satan's Smelly Spawn!"
        ownerName: "door_37"
        enemyName: "door_37"
    }

    Door {
        position: Qt.vector3d(15.68, -15.04, -21.44)
        objectName: "door_55"
        body: map.model_55
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(1, 0, 0)
        sounds: 3
        ownerName: "door_55"
        enemyName: "door_56"
    }

    Door {
        position: Qt.vector3d(15.04, -15.04, -21.44)
        objectName: "door_56"
        body: map.model_56
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(-1, 0, 0)
        sounds: 3
        ownerName: "door_55"
        enemyName: "door_55"
    }

    Door {
        position: Qt.vector3d(1.2, -15.36, -9.6)
        objectName: "door_58"
        body: map.model_58
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "final_bars"
        spawnflags: 32
        ownerName: "door_58"
        enemyName: "door_58"
    }

    Door {
        position: Qt.vector3d(4.16, -15.04, -9.28)
        objectName: "door_64"
        body: map.model_64
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 1792
        sounds: 3
        ownerName: "door_64"
        enemyName: "door_65"
    }

    Door {
        position: Qt.vector3d(4.16, -15.04, -9.92)
        objectName: "door_65"
        body: map.model_65
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1792
        sounds: 3
        ownerName: "door_64"
        enemyName: "door_64"
    }

    Door {
        position: Qt.vector3d(8.64, -15.04, -6.72)
        objectName: "door_66"
        body: map.model_66
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(1, 0, 0)
        spawnflags: 1792
        sounds: 3
        ownerName: "door_66"
        enemyName: "door_67"
    }

    Door {
        position: Qt.vector3d(8, -15.04, -6.72)
        objectName: "door_67"
        body: map.model_67
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1792
        sounds: 3
        ownerName: "door_66"
        enemyName: "door_66"
    }

    Door {
        position: Qt.vector3d(11.84, -15.04, -17.6)
        objectName: "door_68"
        body: map.model_68
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1792
        sounds: 3
        ownerName: "door_68"
        enemyName: "door_69"
    }

    Door {
        position: Qt.vector3d(12.48, -15.04, -17.6)
        objectName: "door_69"
        body: map.model_69
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(1, 0, 0)
        spawnflags: 1792
        sounds: 3
        ownerName: "door_68"
        enemyName: "door_68"
    }

    Door {
        position: Qt.vector3d(15.36, -21.04, -26.88)
        objectName: "door_76"
        body: map.model_76
        mins: Qt.vector3d(-3.84, -4.88, -3.84)
        maxs: Qt.vector3d(3.84, 4.88, 3.84)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "romero"
        spawnflags: 2080
        wait: -1
        speed: 0.35
        sounds: 1
        lip: 0.32
        dmg: 0
        ownerName: "door_76"
        enemyName: "door_76"
    }

    Door {
        position: Qt.vector3d(-16.96, -13.76, -9.92)
        objectName: "door_77"
        body: map.model_77
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 2056
        sounds: 3
        ownerName: "door_77"
        enemyName: "door_78"
    }

    Door {
        position: Qt.vector3d(-16.96, -13.76, -9.28)
        objectName: "door_78"
        body: map.model_78
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 2056
        sounds: 3
        ownerName: "door_77"
        enemyName: "door_77"
    }

    Door {
        position: Qt.vector3d(-21.76, -13.92, -9.6)
        objectName: "door_80"
        body: map.model_80
        mins: Qt.vector3d(-0.16, -0.64, -0.64)
        maxs: Qt.vector3d(0.16, 0.64, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "smelly_door"
        spawnflags: 2080
        wait: -1
        speed: 0.2
        sounds: 1
        ownerName: "door_80"
        enemyName: "door_80"
    }

    Door {
        position: Qt.vector3d(-4.16, -14.48, -9.6)
        objectName: "door_84"
        body: map.model_84
        mins: Qt.vector3d(-0.64, -0.72, -0.64)
        maxs: Qt.vector3d(0.64, 0.72, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "goldkey"
        spawnflags: 2048
        wait: -1
        speed: 0.2
        sounds: 1
        lip: 0.48
        ownerName: "door_84"
        enemyName: "door_84"
    }

    Door {
        position: Qt.vector3d(4.16, -15.04, -9.28)
        objectName: "door_85"
        body: map.model_85
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, 1)
        spawnflags: 2064
        sounds: 3
        ownerName: "door_85"
        enemyName: "door_86"
    }

    Door {
        position: Qt.vector3d(4.16, -15.04, -9.92)
        objectName: "door_86"
        body: map.model_86
        mins: Qt.vector3d(-0.08, -0.96, -0.32)
        maxs: Qt.vector3d(0.08, 0.96, 0.32)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 2064
        sounds: 3
        ownerName: "door_85"
        enemyName: "door_85"
    }

    Door {
        position: Qt.vector3d(8.64, -15.04, -6.72)
        objectName: "door_87"
        body: map.model_87
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(1, 0, 0)
        targetname: "entry"
        spawnflags: 2048
        wait: -1
        sounds: 3
        message: "Cleanse thyself"
        ownerName: "door_87"
        enemyName: "door_88"
    }

    Door {
        position: Qt.vector3d(8, -15.04, -6.72)
        objectName: "door_88"
        body: map.model_88
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(-1, 0, 0)
        targetname: "entry"
        spawnflags: 2048
        wait: -1
        sounds: 3
        message: "Cleanse thyself"
        ownerName: "door_87"
        enemyName: "door_87"
    }

    Door {
        position: Qt.vector3d(12.48, -15.04, -17.6)
        objectName: "door_89"
        body: map.model_89
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(1, 0, 0)
        targetname: "onewaydoors1"
        spawnflags: 2048
        wait: -1
        sounds: 3
        message: "opens from the other side"
        ownerName: "door_89"
        enemyName: "door_90"
    }

    Door {
        position: Qt.vector3d(11.84, -15.04, -17.6)
        objectName: "door_90"
        body: map.model_90
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        movedir: Qt.vector3d(-1, 0, 0)
        targetname: "onewaydoors1"
        spawnflags: 2048
        wait: -1
        sounds: 3
        message: "opens from the other side"
        ownerName: "door_89"
        enemyName: "door_89"
    }

    Door {
        position: Qt.vector3d(8.32, -16.44, -9.6)
        objectName: "door_96"
        body: map.model_96
        mins: Qt.vector3d(-0.32, -0.52, -0.32)
        maxs: Qt.vector3d(0.32, 0.52, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "secret1"
        spawnflags: 2049
        wait: -1
        sounds: 4
        lip: 0.01
        ownerName: "door_96"
        enemyName: "door_96"
    }

    DoorTrigger {
        ownerName: "door_6"
    }

    DoorTrigger {
        ownerName: "door_8"
    }

    DoorTrigger {
        ownerName: "door_14"
    }

    DoorTrigger {
        ownerName: "door_55"
    }

    DoorTrigger {
        ownerName: "door_64"
    }

    DoorTrigger {
        ownerName: "door_66"
    }

    DoorTrigger {
        ownerName: "door_68"
    }

    // monsters

    Shambler {
        position: Qt.vector3d(32.96, -23.92, -26.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Ogre {
        position: Qt.vector3d(26.24, -24.56, -20.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(16.64, -19.44, -22.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(10.88, -20.88, -26.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Ogre {
        position: Qt.vector3d(11.12, -25.12, -26.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Ogre {
        position: Qt.vector3d(14, -22.08, -22.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(19.84, -20.72, -26.88)
        eulerRotation: Qt.vector3d(0, 105, 0)
    }

    Ogre {
        position: Qt.vector3d(9.6, -13.68, -32.16)
        eulerRotation: Qt.vector3d(0, 15, 0)
    }

    Shambler {
        position: Qt.vector3d(2.08, -15.44, -28.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Ogre {
        position: Qt.vector3d(10.56, -13.68, -30.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(24.48, -24.56, -20.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(30.24, -24.08, -26.56)
        eulerRotation: Qt.vector3d(0, 105, 0)
    }

    Ogre {
        position: Qt.vector3d(26.4, -24.08, -30.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    HellKnight {
        position: Qt.vector3d(28.16, -24.72, -27.68)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    HellKnight {
        position: Qt.vector3d(28.16, -24.72, -24.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    HellKnight {
        position: Qt.vector3d(22.08, -24.72, -23.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(14.42, -14.48, -39.85)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(14.29, -14.48, -39.4)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(14.18, -14.48, -38.97)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(15.2, -15.76, -8)
        eulerRotation: Qt.vector3d(0, -165, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(15.2, -15.76, -9.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(5.44, -15.76, -4.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        target: "path1_1"
    }

    Knight {
        position: Qt.vector3d(4.96, -15.76, -4.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(10.88, -15.6, -26.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(19.2, -15.6, -26.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    HellKnight {
        position: Qt.vector3d(15.04, -15.92, -28.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(7.04, -15.12, -36.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(6.88, -15.12, -36.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    HellKnight {
        position: Qt.vector3d(5.28, -15.12, -37.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    HellKnight {
        position: Qt.vector3d(5.28, -15.12, -34.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Ogre {
        position: Qt.vector3d(2.08, -15.12, -30.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(9.12, -15.12, -26.08)
        eulerRotation: Qt.vector3d(0, 45, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(7.2, -15.76, -23.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(6.4, -15.76, -23.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Demon {
        position: Qt.vector3d(11.84, -15.76, -19.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-8, -15.04, 6.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave1"
        target: "wave1_counter"
    }

    Ogre {
        position: Qt.vector3d(-8, -15.04, 3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave1"
        target: "wave1_counter"
    }

    Ogre {
        position: Qt.vector3d(-8, -15.04, 4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave1"
        target: "wave1_counter"
    }

    Ogre {
        position: Qt.vector3d(-8, -15.04, 5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave1"
        target: "wave1_counter"
    }

    Shalrath {
        position: Qt.vector3d(-7.52, -14.48, -18.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
        targetname: "wave2"
        target: "wave2_counter"
    }

    Shalrath {
        position: Qt.vector3d(-7.68, -14.48, -0.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave2"
        target: "wave2_counter"
    }

    Tarbaby {
        position: Qt.vector3d(-22.12, -14.28, -9.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
        target: "door_exit"
    }

    Demon {
        position: Qt.vector3d(-9.28, -15.04, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave2"
        target: "wave2_counter"
    }

    Shambler {
        position: Qt.vector3d(-10.56, -15.04, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave3"
        target: "wave3_counter"
    }

    Shambler {
        position: Qt.vector3d(-10.56, -15.04, 4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave3"
        target: "wave3_counter"
    }

    Knight {
        position: Qt.vector3d(1.92, -15.76, -6.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(2.72, -15.76, -6.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HellKnight {
        position: Qt.vector3d(2.56, -15.76, -12.16)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(-3.52, -15.12, 4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(-3.52, -15.12, 4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(-3.52, -15.12, 5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(-3.52, -15.12, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HellKnight {
        position: Qt.vector3d(-3.52, -15.12, 3.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HellKnight {
        position: Qt.vector3d(-4.16, -15.12, 3.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(12.8, -15.76, -20)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(12.8, -15.76, -19.36)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(14.39, -14.48, -38.54)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(6.72, -15.12, -35.04)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(6.88, -15.12, -35.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(2.08, -15.12, -36.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(2.24, -15.12, -36.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(2.08, -15.12, -35.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(2.24, -15.12, -35.04)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(6.4, -15.76, -23.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(7.84, -15.76, -23.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HellKnight {
        position: Qt.vector3d(8.4, -15.76, -8.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(7.76, -15.76, -10.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(8.4, -15.76, -10.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(8.96, -15.76, -10.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Demon {
        position: Qt.vector3d(15.44, -15.76, -19.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    HellKnight {
        position: Qt.vector3d(10.32, -15.76, -15.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(4.96, -15.76, -5.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Crucified {
        position: Qt.vector3d(0, -13.36, -9.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
        targetname: "secret2_kill"
    }

    Zombie {
        position: Qt.vector3d(-5.12, -14.96, 3.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 0
    }

    Zombie {
        position: Qt.vector3d(-5.12, -14.96, 4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 0
    }

    Knight {
        position: Qt.vector3d(19.04, -15.76, -2.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(-4.8, -15.04, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(-5.44, -15.04, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(-6.08, -15.04, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Demon {
        position: Qt.vector3d(-9.28, -15.04, 4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "wave2"
        target: "wave2_counter"
    }

    Knight {
        position: Qt.vector3d(18.56, -14.48, -36)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 257
    }

}
