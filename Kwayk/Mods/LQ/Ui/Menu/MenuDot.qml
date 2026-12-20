// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

SpriteSequence {
    id: root

    width: 256
    height: 32
    smooth: false

    running: true

    sprites: [
        Sprite {
            name: "menudot1"
            source: Qt.resolvedUrl("../../Assets/images/menudot1.png")
            frameDuration: 100
            frameCount: 1
            to: { "menudot2" : 1 }
        },
        Sprite {
            name: "menudot2"
            source: Qt.resolvedUrl("../../Assets/images/menudot2.png")
            frameDuration: 100
            frameCount: 1
            to: { "menudot3" : 1 }
        },
        Sprite {
            name: "menudot3"
            source: Qt.resolvedUrl("../../Assets/images/menudot3.png")
            frameDuration: 100
            frameCount: 1
            to: { "menudot4" : 1 }
        },
        Sprite {
            name: "menudot4"
            source: Qt.resolvedUrl("../../Assets/images/menudot4.png")
            frameDuration: 100
            frameCount: 1
            to: { "menudot5" : 1 }
        },
        Sprite {
            name: "menudot5"
            source: Qt.resolvedUrl("../../Assets/images/menudot5.png")
            frameDuration: 100
            frameCount: 1
            to: { "menudot6" : 1 }
        },
        Sprite {
            name: "menudot6"
            source: Qt.resolvedUrl("../../Assets/images/menudot6.png")
            frameDuration: 100
            frameCount: 1
            to: { "menudot1" : 1 }
        }
    ]
}
