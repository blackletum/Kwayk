// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.SpatialAudio

Node {
    id: root

    readonly property int attnNone: 0
    readonly property int attnNorm: 1
    readonly property int attnIdle: 2
    readonly property int attnStatic: 3

    property var ent: null
    property bool autoPlay: false
    property int loops: 1
    property string source: ""
    property real volume: 1.0
    property real length: 1
    property real attenuationType: attnNone
    property int channel: 0
    property vector3d offset: Qt.vector3d(0, 0, 0)
    property bool preload: false

    readonly property bool spatial: ent
    readonly property bool looping: loops < 0
    readonly property bool attenuated: spatial && attenuationType !== attnNone

    property real attenuation: 1.0

    signal stopped

    onAttenuationChanged: {
        if (status.playing && !status.slot && attenuation > 0)
            acquire();
    }

    onSourceChanged: {
        if (status.playing)
            play();
    }

    QtObject {
        id: status

        property var slot: null
        property bool playing: false
    }

    FrameAnimation {
        running: root.attenuated && status.slot && !SoundPool.paused
        onTriggered: root.updateAttenuation()
    }

    Timer {
        interval: 500
        repeat: true
        running: root.attenuated && status.playing && !status.slot && !SoundPool.paused
        onTriggered: root.updateAttenuation()
    }

    Timer {
        id: releaseTimer
        interval: 500
        running: status.playing && status.slot && root.attenuation <= 0 && !SoundPool.paused
        onTriggered: root.release()
    }

    Timer {
        id: oneShotTimer
        interval: root.length * 1000
        running: status.slot && !root.looping && !SoundPool.paused
        onTriggered: root.stop()
    }

    Timer {
        id: retryTimer
        interval: 1000
        repeat: true
        running: status.playing && !status.slot && root.looping && root.attenuation > 0 && !SoundPool.paused
        onTriggered: root.acquire()
    }

    function updateAttenuation() {
        if (!attenuated || ent.classname === "player") {
            attenuation = 1.0;
            return;
        }

        let dist = ent.position.plus(offset).minus(view.camera.position).length() * 100;
        dist *= attenuationType / 1000;
        attenuation = Math.max(0, (1.0 - dist));
    }

    function acquire() {
        if (view?.scene)
            status.slot = SoundPool.acquire(root, view.scene);
    }

    function release() {
        SoundPool.release(status.slot, root);
        status.slot = null;
    }

    function slotRevoked() {
        status.slot = null;
    }

    function play() {
        updateAttenuation();
        status.playing = true;
        release();
        acquire();
    }

    function stop() {
        const playing = status.playing;
        status.playing = false;
        release();
        if (playing)
            stopped();
    }

    Component.onCompleted: {
        if (preload)
            SoundPool.preload(source, spatial, view?.scene);
        if (autoPlay)
            play();
    }

    Component.onDestruction: {
        status.playing = false;
        release();
    }
}
