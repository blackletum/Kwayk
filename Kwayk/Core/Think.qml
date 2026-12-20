// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

Node {
    id: root

    property int frame: 0
    property var think: null
    property real nextthink: 0

    property bool running: true

    Connections {
        id: conn
        target: world
        enabled: root.running && root.nextthink > 0
        function onPhysics() {
            root.runThink()
        }
    }

    function runThink() {
        if (nextthink <= 0.0 || nextthink > time + frameTime)
            return

        nextthink = 0.0
        if (think !== null)
            think()
    }

    function next(think, interval = 0.1) {
        root.think = think
        nextthink = time + interval
    }

    function nextFrame(frame, think, interval = 0.1) {
        root.frame = frame
        next(think, interval)
    }
}
