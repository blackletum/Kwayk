// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    id: root

    property bool consoleVisible: false
    readonly property alias log: consoleLog

    property var history: []
    property int historyIndex: -1

    signal submitted()

    readonly property var messageTypeColors: ({
        "text": "#ffffff",
        "command": "#b0b0b0",
        "info": "#00f000",
        "warning": "#ffff00",
        "system": "#ff00ff",
    })

    ListModel {
        id: consoleLog
        property bool append: false
    }

    function registerCommands() {
        cmds.functions["toggleconsole"] = toggleConsole;
        cmds.functions["clear"] = clear;
        cmds.functions["version"] = printVersion;
        cmds.functions["viewpos"] = viewpos;
    }

    function viewpos() {
        const camera = view.camera
        if (!camera) {
            conPrint("viewpos: no view\n")
            return
        }

        const eye = camera.position
        const ang = camera.eulerRotation
        conPrint("org ( " + eye.x.toFixed(2) + " " + eye.y.toFixed(2) + " " + eye.z.toFixed(2) + " )\n")
        conPrint("ang ( " + ang.x.toFixed(1) + " " + ang.y.toFixed(1) + " " + ang.z.toFixed(1) + " )\n")
    }

    function toggleConsole() {
        consoleVisible = !consoleVisible;
    }

    function submit(text) {
        const line = String(text).trim();
        if (!line)
            return;
        history.push(line);
        historyIndex = -1;
        conPrint(line + "\n", "command");
        cmds.command = line + "\n";
        submitted();
    }

    function historyUp() {
        if (history.length === 0)
            return "";
        historyIndex = Math.min(historyIndex + 1, history.length - 1);
        return history[history.length - 1 - historyIndex];
    }

    function historyDown() {
        if (history.length === 0)
            return "";
        historyIndex = Math.max(historyIndex - 1, -1);
        if (historyIndex === -1)
            return "";
        return history[history.length - 1 - historyIndex];
    }

    function conPrint(message, type = "text") {
        if (!message)
            return;

        const color = messageTypeColors[type] || messageTypeColors["text"];
        let append = consoleLog.append;
        let i = 0;

        while (i < message.length) {
            const c = message[i++];
            if (c === '\n') {
                append = false;
                continue;
            }
            if (append && consoleLog.count > 0) {
                consoleLog.setProperty(0, "text", consoleLog.get(0).text + c);
            } else {
                consoleLog.insert(0, { text: c, textColor: color });
                append = true;
            }
        }
        consoleLog.append = append;
    }

    function clear() {
        consoleLog.clear();
    }

    function printVersion() {
        conPrint(`Kwayk Version ${version}\n`);
        conPrint(`Exe: ${BUILD_TIME} ${BUILD_DATE}\n`);
    }
}
