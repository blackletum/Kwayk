// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

Node {
    id: root

    property alias source: sheet.source
    property alias frameCount: sheet.frameCount
    property alias frameWidth: sheet.frameWidth
    property alias frameHeight: sheet.frameHeight
    property alias frameRate: sheet.frameRate
    property alias interpolate: sheet.interpolate
    property alias loops: sheet.loops
    property bool running: false
    property int currentFrame: 0
    property alias finishBehavior: sheet.finishBehavior

    property bool billboard: true
    property bool upright: false
    property real roll: 0

    property int renderMode: RenderMode.Texture
    property color color: "white"
    property real alphaFactor: 1.0
    property real alphaRef: 0.0

    property real width: 1
    property real height: 1
    property real depthOffset: 0

    signal finished()

    property real animationStartTime: 0

    onRunningChanged: {
        if (running)
            animationStartTime = time
    }

    Component.onCompleted: {
        if (running)
            animationStartTime = time
    }

    Image {
        id: image
        visible: false
        source: sheet.source
    }

    AnimatedSprite {
        id: sheet
        visible: false
        frameCount: 1
        frameWidth: image.implicitWidth / Math.max(1, frameCount)
        frameHeight: image.implicitHeight
        interpolate: true
        running: false
        width: frameWidth > 0 ? frameWidth : (implicitWidth > 0 ? implicitWidth : 1)
        height: frameHeight > 0 ? frameHeight : (implicitHeight > 0 ? implicitHeight : 1)

        property bool animationFinished: false

        onAnimationFinishedChanged: {
            if (animationFinished)
                Qt.callLater(() => root?.finished())
        }

        currentFrame: {
            if (!root.running || frameCount <= 0 || frameRate <= 0)
                return root.currentFrame

            const animationFrame = Math.floor((time - animationStartTime) * frameRate)
            const done = loops !== AnimatedSprite.Infinite
                    && animationFrame >= Math.max(1, loops) * frameCount

            animationFinished = done

            if (done) {
                return finishBehavior === AnimatedSprite.FinishAtInitialFrame
                        ? 0
                        : frameCount - 1
            }

            return animationFrame % frameCount
        }
    }

    Node {
        rotation: {
            if (!root.billboard || !view.camera)
                return Qt.quaternion(1, 0, 0, 0)
            if (!root.upright)
                return root.sceneRotation.inverted().times(view.camera.sceneRotation)
            const look = view.camera.forward
            const level = Quaternion.lookAt(Qt.vector3d(0, 0, 0), Qt.vector3d(look.x, 0, look.z))
            return root.sceneRotation.inverted().times(level)
        }

        Node {
            eulerRotation: Qt.vector3d(0, 0, root.roll)

            Model {
                source: "#Rectangle"
                castsShadows: false
                receivesShadows: false
                eulerRotation: Qt.vector3d(0, 180, 0)
                z: root.depthOffset
                scale: Qt.vector3d(root.width / 100, root.height / 100, 1)
                materials: TranslucentMaterial {
                    flipV: true
                    renderMode: root.renderMode
                    color: root.color
                    alphaFactor: root.alphaFactor
                    alphaRef: root.alphaRef
                    colorMap: Texture {
                        sourceItem: sheet
                        magFilter: Texture.Linear
                        minFilter: Texture.Linear
                    }
                }
            }
        }
    }
}
