// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef DYNAMICLIGHTTEXTURE_H
#define DYNAMICLIGHTTEXTURE_H

#include <QColor>
#include <QObject>
#include <QQuick3DTextureData>
#include <QVector>
#include <QVector3D>
#include <QtQml/qqmlregistration.h>

class DynamicLightTexture;

class DynamicLight : public QObject
{
    Q_OBJECT
    QML_ANONYMOUS
    Q_PROPERTY(QVector3D origin READ origin WRITE setOrigin NOTIFY originChanged)
    Q_PROPERTY(QColor color READ color WRITE setColor NOTIFY colorChanged)
    Q_PROPERTY(float brightness READ brightness WRITE setBrightness NOTIFY brightnessChanged)
    Q_PROPERTY(float radius READ radius WRITE setRadius NOTIFY radiusChanged)
    Q_PROPERTY(float minLight READ minLight WRITE setMinLight NOTIFY minLightChanged)
    Q_PROPERTY(int key READ key CONSTANT)

public:
    explicit DynamicLight(DynamicLightTexture *texture);

    QVector3D origin() const;
    void setOrigin(const QVector3D &origin);

    QColor color() const;
    void setColor(const QColor &color);

    float brightness() const;
    void setBrightness(float brightness);

    float radius() const;
    void setRadius(float radius);

    float minLight() const;
    void setMinLight(float minLight);

    int key() const;
    void setKey(int key);

    void reset();

signals:
    void originChanged();
    void colorChanged();
    void brightnessChanged();
    void radiusChanged();
    void minLightChanged();

private:
    DynamicLightTexture *m_texture = nullptr;
    QVector3D m_origin;
    QColor m_color = QColor::fromRgbF(0, 0, 0);
    float m_brightness = 0;
    float m_radius = 0;
    float m_minLight = 0;
    int m_key = 0;
};

class DynamicLightTexture : public QQuick3DTextureData
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(int maxNumDynamicLights READ maxNumDynamicLights WRITE setMaxNumDynamicLights NOTIFY maxNumDynamicLightsChanged)

public:
    static constexpr int texelsPerLight = 3;

    DynamicLightTexture();

    int maxNumDynamicLights() const;
    void setMaxNumDynamicLights(int count);

    // CL_AllocDlight (xash3d-fwgs engine/client/cl_tent.c)
    Q_INVOKABLE DynamicLight *alloc(int key);

    void updateTexture();

signals:
    void maxNumDynamicLightsChanged();

private:
    void rebuild();

    int m_maxNumDynamicLights = 32;
    QVector<DynamicLight *> m_lights;
};

#endif // DYNAMICLIGHTTEXTURE_H
