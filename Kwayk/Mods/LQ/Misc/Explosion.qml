// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

SpriteModel {
    source: Qt.resolvedUrl("../Assets/images/s_explod.png")
    frameCount: 6
    frameWidth: 64
    frameHeight: 64
    frameRate: 10
    interpolate: true
    loops: 1
    running: true
    finishBehavior: AnimatedSprite.FinishAtFinalFrame
    width: 0.64
    height: 0.64
}
