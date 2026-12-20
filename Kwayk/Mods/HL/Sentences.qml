// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton

import QtQuick

import Kwayk.Core

QtObject {
    id: root

    property var records: ({})

    readonly property var phrases: ({
        "scientist/excellentteam": 3.6,
        "scientist/fellowscientist": 2.0,
        "scientist/fine": 1.9,
        "scientist/hopeyouknow": 2.1,
        "scientist/leadtheway": 1.2,
        "scientist/letsgo": 0.7,
        "scientist/yesletsgo": 1.2,
        "scientist/yes3": 0.6,
        "scientist/alright": 0.9,
        "scientist/beenaburden": 2.1,
        "scientist/slowingyou": 1.8,
        "scientist/reconsider": 1.9,
        "scientist/whyleavehere": 1.6,
        "scientist/illwaithere": 1.0,
        "scientist/istay": 0.8,
        "scientist/illwait": 0.6,
        "holo/tr_ba_use": 1.2,           // BA_HAZ_OK
        "holo/tr_ba_unuse": 1.1,         // BA_HAZ_WAIT
        "holo/tr_sci_use": 2.4,          // SC_HAZ_OK
        "holo/tr_sci_unuse": 1.8,        // SC_HAZ_WAIT
        "barney/teamup2": 0.9,          // BA_OK
        "barney/dobettertogether": 2.3,
        "barney/imwithyou": 1.4,
        "barney/teamup1": 2.3,
        "barney/gladtolendhand": 3.0,
        "barney/letsgo": 1.0,
        "barney/letsmoveit": 2.0,
        "barney/helpothers": 2.5,       // BA_WAIT
        "barney/iwaithere": 1.1,
        "barney/slowingyoudown": 1.5,
        "barney/illwait": 1.2,
        "barney/seeya": 0.7,
        "barney/standguard": 1.7,
        "barney/ba_gotone": 0.9,        // BA_KILL
        "barney/ba_another": 1.6,
        "barney/ba_buttugly": 2.1,
        "barney/ba_seethat": 1.9,
        "barney/ba_close": 1.7,
        "barney/ba_firepl": 2.3,
        "barney/ba_bring": 1.0,
        "barney/ba_whoathere": 1.4,      // BA_SHOT
        "barney/ba_dotoyou": 1.6,
        "barney/ba_watchit": 1.4,
        "barney/ba_whatyou": 1.3,
        "barney/ba_friends": 2.8,
        "barney/ba_pissme": 1.8,
        "barney/ba_stepoff": 1.4,        // BA_MAD
        "barney/ba_iwish": 1.5,
        "barney/ba_uwish": 2.8,
        "barney/ba_somuch": 2.7,
        "barney/ba_endline": 1.6,
        "barney/ba_dontmake": 1.8,
        "barney/ba_tomb": 1.7
    })

    readonly property Cmd sentencesFile: Cmd {
        source: Qt.resolvedUrl("Assets/sounds/sentences.txt")
    }

    Component.onCompleted: {
        const found = {}
        for (const line of sentencesFile.text.split("\n")) {
            const words = line.split("//")[0].trim().split(/\s+/)
            if (words.length === 2 && !words[1].includes("("))
                found[words[0].toUpperCase()] = words[1].toLowerCase()
        }
        records = found
    }

    function randomPhrase(group) {
        const names = Object.keys(records).filter(name => name.replace(/\d+$/, "") === group)
        const known = names.map(name => records[name]).filter(path => phrases[path])
        if (!known.length)
            return null
        const path = known[Math.floor(Math.random() * known.length)]
        return { source: Qt.resolvedUrl("Assets/sounds/" + path + ".wav"), length: phrases[path] }
    }

    function record(phrase) {
        const name = phrase.replace(/^!/, "").toUpperCase()
        const path = records[name]
        return path ? Qt.resolvedUrl("Assets/sounds/" + path + ".wav") : ""
    }
}
