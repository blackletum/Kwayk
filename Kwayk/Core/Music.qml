// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton

import QtQuick
import QtMultimedia

QtObject {
    id: root

    property var records: []
    property real fadeTime: 0
    property real volume: 1
    property bool muted: false
    property bool paused: false

    property var tracks: []
    readonly property var current: tracks.length ? tracks[tracks.length - 1] : null

    onPausedChanged: {
        for (const track of tracks) {
            if (paused)
                track.pause()
            else
                track.play()
        }
    }

    readonly property Component trackComponent: Component {
        MediaPlayer {
            id: track

            property int number: 0
            property bool looped: false
            property bool fading: false
            property real level: 1

            loops: looped ? MediaPlayer.Infinite : 1
            audioOutput: AudioOutput {
                volume: track.level * root.volume
                muted: root.muted
            }

            onMediaStatusChanged: {
                if (mediaStatus === MediaPlayer.EndOfMedia)
                    root.remove(track)
            }
        }
    }

    readonly property FrameAnimation fadeAnimation: FrameAnimation {
        running: root.tracks.length > 0 && !root.paused
        onTriggered: {
            for (const track of root.tracks) {
                if (!track.fading)
                    continue
                track.level = Math.max(0, track.level - frameTime / root.fadeTime)
                if (track.level <= 0)
                    root.remove(track)
            }
        }
    }

    function play(number, looped) {
        if (!number)
            return
        const source = records[number]
        if (!source) {
            fade()
            return
        }
        if (looped && current && !current.fading && current.looped && current.number === number)
            return

        fade()
        const track = trackComponent.createObject(root, { number, looped, source })
        if (!paused)
            track.play()
        tracks = tracks.concat([track])
    }

    function fade() {
        if (!current)
            return
        if (fadeTime <= 0) {
            remove(current)
            return
        }
        current.fading = true
    }

    function remove(track) {
        if (!tracks.includes(track))
            return
        track.stop()
        tracks = tracks.filter(other => other !== track)
        track.destroy()
    }
}
