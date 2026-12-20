// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int maxSources: 32

    property string globalstate: ""

    property var sources: null

    classname: "multisource"

    caps: capMaster

    open: sourceOpen
    use: sourceUse

    Component.onCompleted: {
        th.think = collect
        th.nextthink = time + 0.1
    }

    function collect() {
        if (sources)
            return

        const next = []

        if (targetname) {
            const ents = world.find("target", targetname)
            for (let i = 0; i < ents.length && next.length < maxSources; ++i)
                next.push(ents[i])

            const managers = world.find("classname", "multi_manager")
            for (let i = 0; i < managers.length && next.length < maxSources; ++i) {
                if (managers[i].hasTarget(targetname))
                    next.push(managers[i])
            }
        }

        sources = next.map(entity => ({ entity: entity, on: false }))
    }

    function sourceOpen() {
        if (!sources)
            return false

        if (!sources.every(source => source.on))
            return false

        if (globalstate)
            return game.globalStates[globalstate] === 1

        return true
    }

    function sourceUse(activator, caller, useType, value) {
        collect()

        let i = sources.findIndex(source => source.entity === caller)
        if (i === -1)
            i = sources.length - 1

        sources = sources.map((source, j) =>
            j === i ? { entity: source.entity, on: !source.on } : source)

        if (!sourceOpen())
            return

        root.activator = null
        useTargets(globalstate ? useOn : useToggle)
    }
}
