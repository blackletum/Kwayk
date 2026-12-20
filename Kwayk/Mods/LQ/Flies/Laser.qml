// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

Fly {
    id: root

    Combat { id: combat; ent: root }

    Sound {
        id: enfstopSound
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("../Assets/sounds/enforcer/enfstop.wav")
        length: 1.9
    }

    bodyComponent: Component {
        Body {
            shape: SphereShape {
                diameter: 0.01
            }

            objectLayer: Layers.Toss
            motionQuality: Body.LinearCast
            motionType: Body.Dynamic

            gravityFactor: 0

            Alias {
                id: mis
                mdl.source: Qt.resolvedUrl("../Assets/progs/laser.mdl")
                skin.source: Qt.resolvedUrl("../Assets/progs/skins/laser.png")
            }

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const other = body.userData;

                enfstopSound.play();

                if (other.health) {
                    const org = position.minus(velocity.normalized().times(0.08));
                    combat.spawnBlood(org, velocity.times(0.2), 15);
                    combat.t_damage(other, root, owner, 15);
                }

                root.subRemove();
            }
        }
    }

    Component.onCompleted: {
        initFly();
        removeTimer.nextthink = time + 5;
    }
}
