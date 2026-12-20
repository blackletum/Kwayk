// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ

MultipleTrigger {
    id: root

    classname: "trigger_secret"

    wait: -1

    sounds: 1
    message: "You found a secret area!"

    Component.onCompleted: {
        total_secrets++;
    }
}
