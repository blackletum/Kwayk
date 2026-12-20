// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef WEBAUDIOROOM_H
#define WEBAUDIOROOM_H

#include <QObject>
#include <QQmlEngine>
#include <QVector3D>
#include <private/qquick3dnode_p.h>

// TODO: echo and reverb
class WebAudioRoom : public QQuick3DNode
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(QVector3D dimensions MEMBER m_dimensions NOTIFY dimensionsChanged)
    Q_PROPERTY(float reflectionGain MEMBER m_reflectionGain NOTIFY reflectionGainChanged)
    Q_PROPERTY(float reverbGain MEMBER m_reverbGain NOTIFY reverbGainChanged)
    Q_PROPERTY(float reverbTime MEMBER m_reverbTime NOTIFY reverbTimeChanged)
    Q_PROPERTY(float reverbBrightness MEMBER m_reverbBrightness NOTIFY reverbBrightnessChanged)

public:
    explicit WebAudioRoom(QQuick3DNode *parent = nullptr) : QQuick3DNode(parent) {}

Q_SIGNALS:
    void dimensionsChanged();
    void reflectionGainChanged();
    void reverbGainChanged();
    void reverbTimeChanged();
    void reverbBrightnessChanged();

protected:
    QSSGRenderGraphObject *updateSpatialNode(QSSGRenderGraphObject *) override { return nullptr; }

private:
    QVector3D m_dimensions;
    float m_reflectionGain = 1;
    float m_reverbGain = 1;
    float m_reverbTime = 1;
    float m_reverbBrightness = 0;
};

#endif // WEBAUDIOROOM_H
