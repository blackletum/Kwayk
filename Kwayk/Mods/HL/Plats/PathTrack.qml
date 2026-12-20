// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int trackDisabled: 1
    readonly property int trackFireOnce: 2
    readonly property int trackAltBack: 4
    readonly property int trackSetSpeed: 8
    readonly property int trackAltRoute: 32768

    property string altpath: ""
    property string message: ""
    property string netname: ""
    property real speed: 0

    property var nextTrack: null
    property var prevTrack: null
    property var altTrack: null

    classname: "path_track"
    solid: false

    use: pathTrackUse

    Component.onCompleted: Qt.callLater(findTracks)

    function pathTrackUse(activator, caller, useType, value) {
        const flag = altpath ? trackAltRoute : trackDisabled
        const set = altpath ? useType !== useOff : useType === useOff
        if (useType === useToggle)
            spawnflags ^= flag
        else if (set)
            spawnflags |= flag
        else
            spawnflags &= ~flag
    }

    function findTracks() {
        if (target) {
            const targets = world.find("targetname", target)
            if (targets.length > 0) {
                nextTrack = targets[0]
                nextTrack.prevTrack = root
            }
        }

        if (altpath) {
            const targets = world.find("targetname", altpath)
            if (targets.length > 0)
                altTrack = targets[0]
        }
    }

    function nearest(pos) {
        let best = null
        let bestDist = Infinity
        const seen = []
        for (let point = root; point && seen.indexOf(point) < 0; point = point.nextTrack) {
            seen.push(point)
            const dist = Math.hypot(point.position.x - pos.x, point.position.z - pos.z)
            if (dist < bestDist) {
                best = point
                bestDist = dist
            }
        }
        return best
    }
}
