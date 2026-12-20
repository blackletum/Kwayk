// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.LQ

Trigger {
    id: root

    touch: trigger_skill_touch

    function trigger_skill_touch(other) {
        if (other.classname !== "player")
            return;

        vars.val = { name: "skill", value: parseInt(message) };
    }
}
