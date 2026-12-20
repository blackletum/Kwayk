// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton

import QtQuick

QtObject {
    readonly property var sides: ({
        civilians: {
            allies: ["player", "civilians", "allies"],
            fears: ["military", "alienMilitary", "alienMonsters", "alienPrey", "alienPredators", "alienBioweapons"]
        },
        allies: {
            allies: ["player", "civilians", "allies"],
            attacks: ["military", "alienMilitary", "alienMonsters", "alienPrey", "alienPredators", "machines",
                      "alienBioweapons"]
        },
        military: {
            allies: ["military", "machines"],
            hates: ["player", "allies", "alienMilitary"],
            attacks: ["civilians", "alienMonsters", "alienPrey", "alienPredators", "alienBioweapons"]
        },
        alienMilitary: {
            allies: ["alienMilitary", "alienMonsters", "alienPrey", "alienPredators"],
            hates: ["player", "military"],
            attacks: ["civilians", "allies", "machines"]
        },
        alienMonsters: {
            attacks: ["player", "civilians", "allies", "military", "machines"]
        },
        alienPrey: {
            attacks: ["player", "civilians", "allies", "military"],
            fears: ["alienPredators"]
        },
        alienPredators: {
            hates: ["alienPrey"],
            attacks: ["player", "civilians", "allies", "military", "alienPredators"]
        },
        alienVermin: {
            attacks: ["player"]
        },
        alienTraps: {
            attacks: ["player", "civilians", "allies", "military"]
        },
        alienBioweapons: {
            allies: ["alienMilitary"],
            attacks: ["player", "civilians", "allies", "military", "alienMonsters", "alienPrey"]
        },
        vermin: {
            fears: ["player", "civilians", "allies", "military", "alienMonsters", "alienPrey", "alienPredators", "machines"]
        },
        machines: {
            allies: ["military"],
            attacks: ["player", "civilians", "allies", "alienMilitary", "alienMonsters", "alienPrey", "alienPredators",
                      "alienBioweapons"]
        }
    })

    function of(who, whom) {
        if (who === whom || whom.removed || !(whom.health > 0))
            return "ignore"
        if ((who.spawnflags & 16) || (whom.spawnflags & 16))
            return "ignore"
        if (!who.side || !whom.side)
            return "ignore"

        const row = sides[who.side]
        if (!row)
            return "ignore"
        if (row.allies && row.allies.indexOf(whom.side) >= 0)
            return "ally"
        if (row.hates && row.hates.indexOf(whom.side) >= 0)
            return "hate"
        if (row.attacks && row.attacks.indexOf(whom.side) >= 0)
            return "attack"
        if (row.fears && row.fears.indexOf(whom.side) >= 0)
            return "fear"
        return "ignore"
    }
}
