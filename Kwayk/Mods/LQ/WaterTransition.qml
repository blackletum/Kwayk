// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.LQ

import "js/contents.js" as Contents

Node {
    id: root

    required property var ent

    property bool running: true

    Sound {
        id: h20hit1Sound
        ent: root.ent
        source: Qt.resolvedUrl("Assets/sounds/misc/h2ohit1.wav")
        length: 1.1
        attenuationType: attnNorm
    }

    Connections {
        target: world
        enabled: root.running && !ent.removed
        function onPhysics() {
            const trace = Contents.pointContents(ent.position);

            if (ent.watertype === 0) {
                ent.watertype = trace.contents;
                return;
            }

            if (trace.inWater) {
                if (ent.watertype === Defs.contentsEmpty)
                    h20hit1Sound.play();
                ent.watertype = trace.contents;
                return;
            }

            if (ent.watertype !== Defs.contentsEmpty)
                h20hit1Sound.play();

            ent.watertype = Defs.contentsEmpty;
        }
    }
}
