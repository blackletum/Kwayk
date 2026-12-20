// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Trait {
    id: root

    property var enemy: null
    property bool enemyVisible: false
    property real enemySeenSince: 0
    property vector3d enemySeenAt
    property real enemySeenTime: 0
    property real forgetTime: Infinity
    property real attackFinished: 0
    property real chaseFinished: 0
    property real attackPause: 0.5

    onEnemyChanged: {
        enemyVisible = false
        enemySeenTime = time
        const sight = sense("sight")
        if (sight)
            sight.enemy = enemy
    }

    Connections {
        target: root.monster

        function onHurt(attacker) {
            if (attacker && attacker !== root.enemy && attacker.health > 0 && root.isEnemy(attacker))
                root.enemy = attacker
        }

        function onScriptChanged() {
            if (root.monster.script?.classname === "scripted_sequence")
                root.enemy = null
        }
    }

    Connections {
        target: root.sense("sight")

        function onSeenChanged() {
            if (root.enemy === player && root.sense("sight").seen.includes(player))
                root.monster.triggerUse(root.monster.triggerSeePlayerAngry)
        }
    }

    function pain(attacker, damage) {
        if (!enemy || damage >= 20)
            monster.flinch()
        monster.hurt(attacker)
    }

    function saveState() {
        return { enemy: game.entityRef(enemy), enemySeenAt: enemySeenAt.times(1) }
    }

    function restoreState(state) {
        enemy = game.entityOf(state.enemy)
        if (enemy)
            enemySeenAt = state.enemySeenAt
    }

    function isEnemy(ent) {
        const relation = Relations.of(monster, ent)
        return relation === "hate" || relation === "attack"
    }

    function isAttack(action) {
        return action instanceof Attack
    }

    function actionFinished(action) {
        if (!isAttack(action) || attackPause <= 0)
            return
        if (enemy)
            face(enemy.position)
        attackFinished = time + Math.random() * attackPause
    }

    function actionFailed(action, reason) {
        if (action.name !== "chase")
            return
        if (enemy)
            face(enemy.position)
        chaseFinished = time + 2
    }

    function face(pos) {
        monster.startAction(action("moveTo"), { yaw: monster.yawTo(pos) })
    }

    function faces(pos, angle) {
        const delta = monster.yawTo(pos) - monster.eulerRotation.y
        return Math.cos(delta * Math.PI / 180) >= Math.cos(angle * Math.PI / 180)
    }

    function listen(pos) {
        if (enemy || monster.dead || monster.script || monster.busy || monster.waitsForScript)
            return
        if (action("moveTo").running && !monster.walksRoute)
            return
        if (faces(pos, 5))
            return
        face(pos)
    }

    function findTarget() {
        if (monster.waitsForScript)
            return
        for (const ent of sense("sight").seen) {
            if (isEnemy(ent)) {
                enemy = ent
                return
            }
        }
    }

    function decide() {
        if (!track())
            return

        if (!monster.isBodyFree && monster.channelOwners.body !== action("chase") && !monster.walksRoute)
            return
        if (time < attackFinished)
            return
        fight()
    }

    function track() {
        if (enemy && !(enemy.health > 0))
            enemy = null
        if (enemy && enemy !== player && !isEnemy(enemy))
            enemy = null
        const seen = sense("sight").seen
        if (enemy && !seen.includes(enemy) && seen.some(ent => isEnemy(ent)))
            enemy = null
        if (!enemy) {
            // a flyer has no chase
            const chase = action("chase")
            if (chase)
                monster.stopAction(chase)
            findTarget()
        }
        if (!enemy)
            return false

        const visible = sense("sight").isVisible(enemy)
        if (!visible && time - enemySeenTime > forgetTime) {
            enemy = null
            return false
        }
        if (visible && !enemyVisible)
            enemySeenSince = time
        enemyVisible = visible
        if (enemyVisible) {
            enemySeenAt = enemy.position
            enemySeenTime = time
        }
        return true
    }

    function fight() {
        if (enemyVisible) {
            for (const attack of actions) {
                if (!isAttack(attack) || !attack.ready(enemy))
                    continue
                if (attack.urgent(enemy) || faces(enemy.position, 5))
                    monster.startAction(attack, { target: enemy })
                else
                    face(enemy.position)
                return
            }
        }

        const chase = action("chase")
        if (chase.running || time < chaseFinished)
            return

        if (enemyVisible && !faces(enemy.position, 5)) {
            const dist = enemy.position.minus(monster.position).length()
            for (const attack of actions) {
                if (isAttack(attack) && dist < attack.range) {
                    face(enemy.position)
                    return
                }
            }
        }
        monster.startAction(chase, { target: enemy })
    }
}
