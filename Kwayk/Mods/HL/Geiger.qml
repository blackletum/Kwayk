// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    property real told: Infinity
    property real range: Infinity
    property real countFinished: 0

    readonly property var bands: [
        { range: 1, rate: 55, loudest: 0.75, records: [1, 2] },         
        { range: 2, rate: 35, loudest: 0.7, records: [1, 2, 2, 3] },    
        { range: 3, rate: 20, loudest: 0.65, records: [1, 2, 2, 3] },   
        { range: 5, rate: 7, loudest: 0.6, records: [1, 2, 2, 3] },     
        { range: 6, rate: 4, loudest: 0.5, records: [1, 2] },           
        { range: 8, rate: 2, loudest: 0.45, records: [1, 2] }           
    ]

    Sound {
        id: clickSound
        length: 0.3
    }

    function report(distance) {
        told = Math.min(told, distance)
    }

    function update() {
        if (time >= countFinished) {
            countFinished = time + 0.25
            range = told
            told = Infinity
        }
        const band = bands.find(row => range < row.range)
        if (!band || Math.random() >= band.rate * frameTime)
            return

        const record = band.records[Math.floor(Math.random() * band.records.length)]
        clickSound.stop()
        clickSound.source = Qt.resolvedUrl("Assets/sounds/player/geiger" + record + ".wav")
        clickSound.volume = 0.25 + Math.random() * (band.loudest - 0.25)
        clickSound.play()
    }
}
