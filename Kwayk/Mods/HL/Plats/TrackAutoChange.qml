// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

TrackChange {
    id: root

    property bool goalBottom: !(spawnflags & changeStartBottom)

    classname: "func_trackautochange"

    use: trackAutoChangeUse

    function saveOwnState() {
        return Object.assign(pusherState(), { goalBottom })
    }

    function resume(state) {
        goalBottom = state.goalBottom ?? goalBottom
        th.think = find
        th.nextthink = ltime + 0.1
    }

    function trackAutoChangeUse(other, caller, useType, value) {
        if (moving)
            return

        if (other && other.targetname === train) {
            if (carries(other) && (__state === "TOP") === goalBottom)
                ride(other)
            return
        }

        const left = world.find("targetname", train)[0]
        if (left && left.track && left.track === ownTrack?.nextTrack)
            return

        goalBottom = useType === useOn ? true : useType === useOff ? false : !goalBottom
        updateSwitch()
    }

    function updateSwitch() {
        setOpen((goalBottom ? bottom : top)?.nextTrack ?? null, true)
        setOpen((goalBottom ? top : bottom)?.nextTrack ?? null, false)
    }

    function carries(other) {
        return byOwnTrack(other) && !other.currentSpeed && trainDistance(other) < other.wheels
    }

    function trainArrived(other) {
        if (!other.currentSpeed)
            other.start()
        else
            other.next()
    }
}
