// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

StackLayout {
    id: root

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/help0.png")
    }

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/help1.png")
    }

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/help2.png")
    }

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/help3.png")
    }

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/help4.png")
    }

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/help5.png")
    }

    function processInput() {
        if (currentKey === Qt.Key_Left) {
            currentIndex = (currentIndex - 1 + 6) % 6;
            return;
        }

        if (currentKey === Qt.Key_Right) {
            currentIndex = (currentIndex + 1 + 6) % 6;
            return;
        }

        if (currentKey === Qt.Key_Escape) {
            stackView.pop();
            return;
        }
    }
}
