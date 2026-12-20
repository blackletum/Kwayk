// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Connections {
    id: root

    enabled: flags && !velocity.fuzzyEquals(Qt.vector3d(0, 0, 0))
    property var accumulator: ({ value: 0 })
    property vector3d oldorg: Qt.vector3d(0, 0, 0)
    property int pass: 0
    function onPositionChanged() {
        if (pass > 1) {
            if (flags & rocket)
                particles.rocketTrail(oldorg, position, accumulator, 0);
            else if (flags & grenade)
                particles.rocketTrail(oldorg, position, accumulator, 1);
            else if (flags & gib)
                particles.rocketTrail(oldorg, position, accumulator, 2);
            else if (flags & tracer)
                particles.rocketTrail(oldorg, position, accumulator, 3);
            else if (flags & zomgib)
                particles.rocketTrail(oldorg, position, accumulator, 4);
            else if (flags & tracer2)
                particles.rocketTrail(oldorg, position, accumulator, 5);
            else if (flags & tracer3)
                particles.rocketTrail(oldorg, position, accumulator, 6);
        }
        pass++;
        oldorg = Qt.vector3d(position.x, position.y, position.z);
    }
}
