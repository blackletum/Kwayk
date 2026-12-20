// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import "Sbar"
import "WeaponWheel"

Item {
    id: root

    anchors.fill: parent

    property real scaleFactor: ui.scaleFactor
    property bool scoreboardVisible: false
    property bool weaponWheelVisible: false

    readonly property alias centerString: centerString
    readonly property alias centerStringIntermission: centerStringIntermission

    Component.onCompleted: {
        cmds.functions["+showscores"] = showScoreboard;
        cmds.functions["-showscores"] = hideScoreboard;
        cmds.functions["+weaponwheel"] = showWeaponWheel;
        cmds.functions["-weaponwheel"] = hideWeaponWheel;
    }

    Crosshair {
        id: crosshair
        visible: currentState === gameState && (world?.intermission_running ?? 0) === 0
        state: !weaponWheelVisible ? "shown" : "hidden"
    }

    CenterString {
        id: centerString
        visible: currentState === gameState && world?.intermission_running === 0
    }

    WeaponWheel {
        id: weaponWheel
        visible: currentState === gameState && world?.intermission_running === 0
    }

    Sbar {
        id: sbar
        visible: currentState === gameState && world?.intermission_running === 0
        state: scoreboardVisible || player?.health <= 0 ? "hidden" : "shown"
    }

    IntermissionOverlay {
        visible: currentState === gameState && world?.intermission_running === 1
    }

    FinaleOverlay {
        visible: currentState === gameState && world?.intermission_running === 2
    }

    CenterString {
        id: centerStringIntermission
        intermission: true
        visible: currentState === gameState && world?.intermission_running === 2
    }

    Scoreboard {
        id: scoreboard
        visible: currentState === gameState
        state: scoreboardVisible || player?.health <= 0 ? "shown" : "hidden"
    }

    function processInput(dm) {
        if (!player)
            return;
        sbar.update();
        weaponWheel.update();
        weaponWheel.processInput(dm);
    }

    function centerprint(text) {
        centerString.text = text;
        centerString.show();
    }

    function centerprintIntermission(text) {
        centerStringIntermission.text = text;
        centerStringIntermission.show();
    }

    function showScoreboard() {
        scoreboardVisible = true;
    }

    function hideScoreboard() {
        scoreboardVisible = false;
    }

    function showWeaponWheel() {
        weaponWheelVisible = true;
        weaponWheel.show();
    }

    function hideWeaponWheel() {
        weaponWheelVisible = false;
        weaponWheel.hide();
    }

    function clear() {
        centerString.clear();
        centerStringIntermission.clear();
    }
}
