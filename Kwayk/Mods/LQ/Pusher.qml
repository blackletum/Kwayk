// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
import QtQuick3D.JoltPhysics

import Kwayk.Mods.LQ
import Kwayk.Core

Entity {
    id: root

    property real t_length: 0
    property real t_width: 0
    property vector3d dest: Qt.vector3d(0, 0, 0)
    property vector3d dest1: Qt.vector3d(0, 0, 0)
    property vector3d dest2: Qt.vector3d(0, 0, 0)
    property real delay: 0
    property real lip: 0
    property string __state: ""
    property vector3d pos1: Qt.vector3d(0, 0, 0)
    property vector3d pos2: Qt.vector3d(0, 0, 0)
    property real height: 0
    property var blocked: null
    property real touch_finished: 0

    readonly property alias combat: combat
    readonly property alias mover: mover
    readonly property alias ltime: mover.ltime

    movetype: "push"

    Component.onCompleted: mover.start();

    Mover {
        id: mover
        target: root
        body: root.body
        th: root.th
        solid: root.solid
        enabled: !root.removed
        onBlocked: (other) => root.blocked?.(other)
        onTouched: (other) => root.touch?.(other)
    }

    Combat { id: combat; ent: root }
}
