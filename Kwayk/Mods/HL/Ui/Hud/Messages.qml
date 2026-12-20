// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core

Item {
    id: root

    readonly property int maxMessages: 16

    readonly property real scaleTo: Math.min(width / 640, height / 480) * scaleFactor
    property var titles: ({})
    property var messages: []
    property real now: 0

    anchors.fill: parent

    Cmd {
        id: titlesFile
        source: Qt.resolvedUrl("../../Assets/titles.txt")
    }

    Component.onCompleted: titles = parse(titlesFile.text)

    Repeater {
        model: root.messages

        // white: the layer gives the shape
        Text {
            id: message

            required property var modelData

            readonly property bool centered: modelData.x < 0

            x: centered ? 0 : Math.max(0, Math.min(modelData.x * root.width, root.width - width))
            y: modelData.y < 0 ? (root.height - height) / 2
                               : Math.max(0, Math.min(modelData.y * root.height, root.height - height))
            width: centered ? root.width : implicitWidth
            horizontalAlignment: centered ? Text.AlignHCenter : Text.AlignLeft

            textFormat: Text.StyledText
            text: root.styled(modelData, root.now)
            font.family: "Trebuchet MS"
            font.bold: true
            font.pixelSize: 16 * root.scaleTo

            layer.enabled: true
            layer.effect: ShaderEffect {
                readonly property color color: "white"
                readonly property real brightness: 255
                fragmentShader: Qt.resolvedUrl("shaders/hudsprite.frag.qsb")
            }
        }
    }

    function show(name) {
        const title = titles[name.toUpperCase()] ?? Object.assign(defaultTitle(), { text: name })
        if (messages.some(next => next.text === title.text))
            return

        const kept = messages.filter(next => next.x !== title.x || next.y !== title.y)
        while (kept.length >= maxMessages)
            kept.shift()
        kept.push(Object.assign({ start: time, end: time + duration(title) }, title))
        messages = kept
    }

    function duration(title) {
        const coming = title.effect === 2 ? title.text.length * title.fadein : title.fadein
        return coming + title.holdtime + title.fadeout
    }

    function styled(title, now) {
        const elapsed = now - title.start
        const fading = Math.min(1, (title.end - now) / title.fadeout)
        if (title.effect !== 2) {
            const brightness = Math.min(title.fadein > 0 ? elapsed / title.fadein : 1, fading)
            const flash = title.effect === 1 && Math.random() < 0.1
            const color = flash ? title.color.map((value, i) => value + title.color2[i]) : title.color
            return colored(title.text, color, brightness)
        }

        let result = ""
        for (let i = 0; i < title.text.length; ++i) {
            const since = elapsed - i * title.fadein
            const blend = since < 0 ? 0 : title.fxtime > 0 ? Math.min(1, since / title.fxtime) : 1
            const color = title.color2.map((value, j) => value + (title.color[j] - value) * blend)
            result += colored(title.text[i], color, since < 0 ? 0 : fading)
        }
        return result
    }

    function colored(text, color, brightness) {
        const rgb = color.map(value => Math.round(Math.max(0, Math.min(255, value * brightness))))
        const hex = "#" + rgb.map(value => value.toString(16).padStart(2, "0")).join("")
        const escaped = text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")
        return `<font color="${hex}">${escaped.replace(/\n/g, "<br>")}</font>`
    }

    function parse(text) {
        const result = {}
        const settings = defaultTitle()
        let name = ""
        let lines = null

        for (const raw of text.split(/\r?\n/)) {
            const line = raw.trim()
            if (lines) {
                if (line === "}") {
                    result[name.toUpperCase()] = Object.assign({}, settings, { text: lines.join("\n") })
                    lines = null
                } else {
                    lines.push(line)
                }
                continue
            }

            if (!line || line.startsWith("//"))
                continue
            if (line === "{")
                lines = []
            else if (line.startsWith("$"))
                applySetting(settings, line.split(/\s+/))
            else
                name = line
        }
        return result
    }

    function applySetting(settings, words) {
        const numbers = words.slice(1).map(Number)
        switch (words[0]) {
        case "$position":
            settings.x = numbers[0]
            settings.y = numbers[1]
            break
        case "$effect":
            settings.effect = numbers[0]
            break
        case "$color":
            settings.color = numbers.slice(0, 3)
            break
        case "$color2":
            settings.color2 = numbers.slice(0, 3)
            break
        case "$fadein":
            settings.fadein = numbers[0]
            break
        case "$fxtime":
            settings.fxtime = numbers[0]
            break
        case "$holdtime":
            settings.holdtime = numbers[0]
            break
        case "$fadeout":
            settings.fadeout = numbers[0]
            break
        }
    }

    function defaultTitle() {
        return {
            x: -1,
            y: 0.7,
            effect: 2,
            color: [100, 100, 100],
            color2: [240, 110, 0],
            fadein: 0.01,
            fxtime: 0.25,
            holdtime: 5,
            fadeout: 1.5,
            text: ""
        }
    }

    function update() {
        now = time
        if (messages.some(next => next.end <= time))
            messages = messages.filter(next => next.end > time)
    }

    function clear() {
        if (messages.length)
            messages = []
    }
}
