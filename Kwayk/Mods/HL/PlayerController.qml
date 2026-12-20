// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core

Item {
    id: root

    property int button0: 0
    property int button1: 0
    property int button2: 0
    property int reload: 0
    property int duck: 0
    property int use: 0

    property real forwardMove: 0
    property real sideMove: 0
    property real upMove: 0

    property vector3d playerRotation: Qt.vector3d(0, 0, 0)

    Component.onCompleted: {
        cmds.addCommand("+moveup", upDown)
        cmds.addCommand("-moveup", upUp)
        cmds.addCommand("+movedown", downDown)
        cmds.addCommand("-movedown", downUp)
        cmds.addCommand("+left", leftDown)
        cmds.addCommand("-left", leftUp)
        cmds.addCommand("+right", rightDown)
        cmds.addCommand("-right", rightUp)
        cmds.addCommand("+forward", forwardDown)
        cmds.addCommand("-forward", forwardUp)
        cmds.addCommand("+back", backDown)
        cmds.addCommand("-back", backUp)
        cmds.addCommand("+lookup", lookupDown)
        cmds.addCommand("-lookup", lookupUp)
        cmds.addCommand("+lookdown", lookdownDown)
        cmds.addCommand("-lookdown", lookdownUp)
        cmds.addCommand("+strafe", strafeDown)
        cmds.addCommand("-strafe", strafeUp)
        cmds.addCommand("+moveleft", moveleftDown)
        cmds.addCommand("-moveleft", moveleftUp)
        cmds.addCommand("+moveright", moverightDown)
        cmds.addCommand("-moveright", moverightUp)
        cmds.addCommand("+speed", speedDown)
        cmds.addCommand("-speed", speedUp)
        cmds.addCommand("+jump", jumpDown)
        cmds.addCommand("-jump", jumpUp)
        cmds.addCommand("+duck", duckDown)
        cmds.addCommand("-duck", duckUp)
        cmds.addCommand("+attack", attackDown)
        cmds.addCommand("-attack", attackUp)
        cmds.addCommand("+attack2", attack2Down)
        cmds.addCommand("-attack2", attack2Up)
        cmds.addCommand("+use", useDown)
        cmds.addCommand("-use", useUp)
        cmds.addCommand("+reload", reloadDown)
        cmds.addCommand("-reload", reloadUp)
    }

    function ignore(argv) {
    }

    function upDown(argv) { status.keyDown(status.inUp, argv[1]) }
    function upUp(argv) { status.keyUp(status.inUp, argv[1]) }
    function downDown(argv) { status.keyDown(status.inDown, argv[1]) }
    function downUp(argv) { status.keyUp(status.inDown, argv[1]) }
    function leftDown(argv) { status.keyDown(status.inLeft, argv[1]) }
    function leftUp(argv) { status.keyUp(status.inLeft, argv[1]) }
    function rightDown(argv) { status.keyDown(status.inRight, argv[1]) }
    function rightUp(argv) { status.keyUp(status.inRight, argv[1]) }
    function forwardDown(argv) { status.keyDown(status.inForward, argv[1]) }
    function forwardUp(argv) { status.keyUp(status.inForward, argv[1]) }
    function backDown(argv) { status.keyDown(status.inBack, argv[1]) }
    function backUp(argv) { status.keyUp(status.inBack, argv[1]) }
    function lookupDown(argv) { status.keyDown(status.inLookup, argv[1]) }
    function lookupUp(argv) { status.keyUp(status.inLookup, argv[1]) }
    function lookdownDown(argv) { status.keyDown(status.inLookdown, argv[1]) }
    function lookdownUp(argv) { status.keyUp(status.inLookdown, argv[1]) }
    function strafeDown(argv) { status.keyDown(status.inStrafe, argv[1]) }
    function strafeUp(argv) { status.keyUp(status.inStrafe, argv[1]) }
    function moveleftDown(argv) { status.keyDown(status.inMoveleft, argv[1]) }
    function moveleftUp(argv) { status.keyUp(status.inMoveleft, argv[1]) }
    function moverightDown(argv) { status.keyDown(status.inMoveright, argv[1]) }
    function moverightUp(argv) { status.keyUp(status.inMoveright, argv[1]) }
    function speedDown(argv) { status.keyDown(status.inSpeed, argv[1]) }
    function speedUp(argv) { status.keyUp(status.inSpeed, argv[1]) }
    function jumpDown(argv) { status.keyDown(status.inJump, argv[1]) }
    function jumpUp(argv) { status.keyUp(status.inJump, argv[1]) }
    function duckDown(argv) { status.keyDown(status.inDuck, argv[1]) }
    function duckUp(argv) { status.keyUp(status.inDuck, argv[1]) }
    function attackDown(argv) { status.keyDown(status.inAttack, argv[1]) }
    function attackUp(argv) { status.keyUp(status.inAttack, argv[1]) }
    function attack2Down(argv) { status.keyDown(status.inAttack2, argv[1]) }
    function attack2Up(argv) { status.keyUp(status.inAttack2, argv[1]) }
    function reloadDown(argv) { status.keyDown(status.inReload, argv[1]) }
    function reloadUp(argv) { status.keyUp(status.inReload, argv[1]) }
    function useDown(argv) { status.keyDown(status.inUse, argv[1]) }
    function useUp(argv) { status.keyUp(status.inUse, argv[1]) }

    function reset() {
        const keys = [status.inJump, status.inUse, status.inAttack, status.inAttack2, status.inReload]
        for (let i = 0; i < keys.length; ++i) {
            keys[i].down = [0, 0]
            keys[i].state = 0
        }
        button0 = 0
        button1 = 0
        button2 = 0
        reload = 0
        use = 0
    }

    function releaseAttack() {
        status.inAttack.state &= ~7
        button0 = 0
    }

    function processInput(dm) {
        if (player?.cameraAcquired) {
            forwardMove = 0
            sideMove = 0
            upMove = 0
            button0 = 0
            button1 = 0
            button2 = 0
            reload = 0
            duck = 0
            use = 0
            return
        }
        status.baseMove()
        status.mouseMove()
        button0 = status.inAttack.state & 1
        button1 = status.inAttack2.state & 1
        button2 = status.inJump.state & 1
        reload = status.inReload.state & 1
        duck = status.inDuck.state & 1
        use = status.inUse.state & 1
    }

    QtObject {
        id: status

        property var inForward: ({ down: [0, 0], state: 0 })
        property var inBack: ({ down: [0, 0], state: 0 })
        property var inLeft: ({ down: [0, 0], state: 0 })
        property var inRight: ({ down: [0, 0], state: 0 })
        property var inUp: ({ down: [0, 0], state: 0 })
        property var inDown: ({ down: [0, 0], state: 0 })
        property var inLookup: ({ down: [0, 0], state: 0 })
        property var inLookdown: ({ down: [0, 0], state: 0 })
        property var inStrafe: ({ down: [0, 0], state: 0 })
        property var inMoveleft: ({ down: [0, 0], state: 0 })
        property var inMoveright: ({ down: [0, 0], state: 0 })
        property var inSpeed: ({ down: [0, 0], state: 0 })
        property var inJump: ({ down: [0, 0], state: 0 })
        property var inDuck: ({ down: [0, 0], state: 0 })
        property var inUse: ({ down: [0, 0], state: 0 })
        property var inAttack: ({ down: [0, 0], state: 0 })
        property var inAttack2: ({ down: [0, 0], state: 0 })
        property var inReload: ({ down: [0, 0], state: 0 })

        function adjustAngles() {
            const speed = (inSpeed.state & 1)
                ? frameTime * game.cl_anglespeedkey.value
                : frameTime
            let rot = playerRotation

            if (!(inStrafe.state & 1)) {
                rot.y -= speed * game.cl_yawspeed.value * keyState(inRight)
                rot.y += speed * game.cl_yawspeed.value * keyState(inLeft)
            }

            rot.x += speed * game.cl_pitchspeed.value * keyState(inLookup)
            rot.x -= speed * game.cl_pitchspeed.value * keyState(inLookdown)

            if (rot.x > game.cl_maxpitch.value)
                rot.x = game.cl_maxpitch.value
            if (rot.x < game.cl_minpitch.value)
                rot.x = game.cl_minpitch.value

            playerRotation = rot
        }

        function baseMove() {
            adjustAngles()

            forwardMove = 0
            sideMove = 0
            upMove = 0

            if (inStrafe.state & 1) {
                sideMove += game.cl_sidespeed.value / 100 * keyState(inRight)
                sideMove -= game.cl_sidespeed.value / 100 * keyState(inLeft)
            }

            sideMove += game.cl_sidespeed.value / 100 * keyState(inMoveright)
            sideMove -= game.cl_sidespeed.value / 100 * keyState(inMoveleft)

            upMove += game.cl_upspeed.value / 100 * keyState(inUp)
            upMove -= game.cl_upspeed.value / 100 * keyState(inDown)

            forwardMove += game.cl_forwardspeed.value / 100 * keyState(inForward)
            forwardMove -= game.cl_backspeed.value / 100 * keyState(inBack)

            if (inSpeed.state & 1) {
                forwardMove *= game.cl_movespeedkey.value
                sideMove *= game.cl_movespeedkey.value
                upMove *= game.cl_movespeedkey.value
            }
        }

        function mouseMove() {
            let sens = game.sensitivity.value
            if (player?.fov)
                sens *= player.fov / vars.r_fov.value * 1.2
            const dm = mouseController.delta
            let rot = playerRotation
            rot.y += game.m_yaw.value * dm.x * sens
            rot.x += game.m_pitch.value * dm.y * sens
            if (rot.x > game.cl_maxpitch.value)
                rot.x = game.cl_maxpitch.value
            if (rot.x < game.cl_minpitch.value)
                rot.x = game.cl_minpitch.value
            playerRotation = rot
        }

        function keyState(key) {
            const impulseDown = (key.state & 2) !== 0
            const impulseUp = (key.state & 4) !== 0
            const down = (key.state & 1) !== 0
            let val = 0

            if (impulseDown && !impulseUp)
                val = down ? 0.5 : 0
            if (impulseUp && !impulseDown)
                val = 0
            if (!impulseDown && !impulseUp)
                val = down ? 1.0 : 0
            if (impulseDown && impulseUp)
                val = down ? 0.75 : 0.25

            key.state &= 1
            return val
        }

        function keyDown(b, c) {
            const k = c ? parseInt(c) : -1
            if (k === b.down[0] || k === b.down[1])
                return
            if (!b.down[0])
                b.down[0] = k
            else if (!b.down[1])
                b.down[1] = k
            else
                return
            if (b.state & 1)
                return
            b.state |= 1 + 2
        }

        function keyUp(b, c) {
            if (!c) {
                b.down[0] = b.down[1] = 0
                b.state = 4
                return
            }
            const k = parseInt(c)
            if (b.down[0] === k)
                b.down[0] = 0
            else if (b.down[1] === k)
                b.down[1] = 0
            else
                return
            if (b.down[0] || b.down[1])
                return
            if (!(b.state & 1))
                return
            b.state &= ~1
            b.state |= 4
        }
    }
}
