// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    id: control

    property string text: ""
    property bool light: false
    property bool wrap: false

    property real charOpacity: 1.0

    readonly property alias charItems: chars

    readonly property var layout: computeLayout(text, wrap, wrap ? width : 0)

    implicitWidth: layout.width
    implicitHeight: layout.height

    function computeLayout(text, wrap, maxWidth) {
        const size = 8
        const maxChars = wrap ? Math.max(1, Math.floor(maxWidth / size)) : Infinity
        const lines = []

        for (const paragraph of text.split("\n")) {
            let line = ""

            for (const word of paragraph.split(" ")) {
                if (!word)
                    continue

                if (line && line.length + word.length + 1 > maxChars) {
                    lines.push(line)
                    line = ""
                }

                line += (line ? " " : "") + word
            }

            lines.push(line)
        }

        const glyphs = []
        let width = 0

        for (let row = 0; row < lines.length; ++row) {
            const line = lines[row]
            width = Math.max(width, line.length * size)

            for (let col = 0; col < line.length; ++col) {
                if (line[col] !== " ")
                    glyphs.push({ char: line[col], x: col * size, y: row * size })
            }
        }

        return { glyphs, width, height: Math.max(1, lines.length) * size }
    }

    Repeater {
        id: chars
        model: control.layout.glyphs

        Image {
            required property var modelData

            x: modelData.x
            y: modelData.y
            source: Qt.resolvedUrl("../../Assets/images/CONCHARS_" + (modelData.char.charCodeAt(0) + (control.light ? 0 : 128)) + ".png")
            opacity: control.charOpacity
        }
    }
}
