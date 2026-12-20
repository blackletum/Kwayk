// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

World {
    id: root

    property int worldtype: 0

    property var damage_attacker: null // set by T_Damage
    property var damage_inflictor: null // set by T_Damage
    property var sight_entity: null
    property real sight_entity_time: 0

    property int total_secrets: 0
    property int total_monsters: 0

    property int found_secrets: 0
    property int killed_monsters: 0

    property real completed_time: 0

    property int intermission_running: 0
    property real intermission_exittime: 0

    property var monsters: []

    readonly property alias decals: marks
    readonly property alias particles: particleSystem

    Marks { id: marks }
    
    Particles { id: particleSystem }
    
    Probe { targets: monsters }

    onIntermission_runningChanged: {
        if (intermission_running === 1)
            completed_time = time;
    }
}
