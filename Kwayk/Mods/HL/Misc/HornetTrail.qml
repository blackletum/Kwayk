// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

TrailFollow {
    sprite: Qt.resolvedUrl("../Assets/sprites/laserbeam.png")
    frameWidth: 32
    frameHeight: 64
    beamWidth: 0.02
    brightness: 128 / 255
    life: 1
    spacing: 0.32
}
