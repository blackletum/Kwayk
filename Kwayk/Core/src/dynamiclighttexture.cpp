// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

#include "dynamiclighttexture.h"

#include <QByteArray>
#include <QSize>
#include <cstring>

DynamicLight::DynamicLight(DynamicLightTexture *texture)
    : QObject(texture)
    , m_texture(texture)
{
}

QVector3D DynamicLight::origin() const
{
    return m_origin;
}

void DynamicLight::setOrigin(const QVector3D &origin)
{
    if (m_origin == origin)
        return;
    m_origin = origin;
    emit originChanged();
    m_texture->updateTexture();
}

QColor DynamicLight::color() const
{
    return m_color;
}

void DynamicLight::setColor(const QColor &color)
{
    if (m_color == color)
        return;
    m_color = color;
    emit colorChanged();
    m_texture->updateTexture();
}

float DynamicLight::brightness() const
{
    return m_brightness;
}

void DynamicLight::setBrightness(float brightness)
{
    if (qFuzzyCompare(m_brightness, brightness))
        return;
    m_brightness = brightness;
    emit brightnessChanged();
    m_texture->updateTexture();
}

float DynamicLight::radius() const
{
    return m_radius;
}

void DynamicLight::setRadius(float radius)
{
    if (qFuzzyCompare(m_radius, radius))
        return;
    m_radius = radius;
    emit radiusChanged();
    m_texture->updateTexture();
}

float DynamicLight::minLight() const
{
    return m_minLight;
}

void DynamicLight::setMinLight(float minLight)
{
    if (qFuzzyCompare(m_minLight, minLight))
        return;
    m_minLight = minLight;
    emit minLightChanged();
    m_texture->updateTexture();
}

int DynamicLight::key() const
{
    return m_key;
}

void DynamicLight::setKey(int key)
{
    m_key = key;
}

void DynamicLight::reset()
{
    m_origin = QVector3D();
    m_color = QColor::fromRgbF(0, 0, 0);
    m_brightness = 0;
    m_radius = 0;
    m_minLight = 0;
    emit originChanged();
    emit colorChanged();
    emit brightnessChanged();
    emit radiusChanged();
    emit minLightChanged();
}

DynamicLightTexture::DynamicLightTexture()
{
    setFormat(QQuick3DTextureData::RGBA32F);
    setHasTransparency(false);
    rebuild();
}

int DynamicLightTexture::maxNumDynamicLights() const
{
    return m_maxNumDynamicLights;
}

void DynamicLightTexture::setMaxNumDynamicLights(int count)
{
    if (count < 1)
        count = 1;
    if (m_maxNumDynamicLights == count)
        return;
    m_maxNumDynamicLights = count;
    rebuild();
    emit maxNumDynamicLightsChanged();
}

void DynamicLightTexture::rebuild()
{
    while (m_lights.size() > m_maxNumDynamicLights)
        delete m_lights.takeLast();
    while (m_lights.size() < m_maxNumDynamicLights)
        m_lights.append(new DynamicLight(this));

    setSize(QSize(m_maxNumDynamicLights * texelsPerLight, 1));
    updateTexture();
}

// CL_AllocDlight (xash3d-fwgs engine/client/cl_tent.c)
DynamicLight *DynamicLightTexture::alloc(int key)
{
    if (key) {
        for (int i = 0; i < m_maxNumDynamicLights; ++i) {
            if (m_lights[i]->key() == key) {
                m_lights[i]->reset();
                updateTexture();
                return m_lights[i];
            }
        }
    }

    for (int i = 0; i < m_maxNumDynamicLights; ++i) {
        if (m_lights[i]->key() == 0 && m_lights[i]->radius() == 0) {
            m_lights[i]->reset();
            m_lights[i]->setKey(key);
            updateTexture();
            return m_lights[i];
        }
    }

    m_lights[0]->reset();
    m_lights[0]->setKey(key);
    updateTexture();
    return m_lights[0];
}

void DynamicLightTexture::updateTexture()
{
    QByteArray imageData;
    imageData.resize(m_maxNumDynamicLights * texelsPerLight * 4 * int(sizeof(float)));
    auto *texels = reinterpret_cast<float *>(imageData.data());
    std::memset(texels, 0, size_t(imageData.size()));

    for (int i = 0; i < m_maxNumDynamicLights; ++i) {
        const auto *slot = m_lights[i];
        float *origin = texels + (i * texelsPerLight) * 4;
        float *color = texels + (i * texelsPerLight + 1) * 4;
        float *falloff = texels + (i * texelsPerLight + 2) * 4;
        const float brightness = slot->brightness();

        origin[0] = slot->origin().x();
        origin[1] = slot->origin().y();
        origin[2] = slot->origin().z();
        origin[3] = 0;
        color[0] = float(slot->color().redF()) * brightness;
        color[1] = float(slot->color().greenF()) * brightness;
        color[2] = float(slot->color().blueF()) * brightness;
        color[3] = 0;
        falloff[0] = slot->radius();
        falloff[1] = slot->minLight();
        falloff[2] = 0;
        falloff[3] = 0;
    }

    setTextureData(imageData);
}
