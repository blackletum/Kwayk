// SPDX-License-Identifier: GPL-3.0-or-later

#include "lightmaptexture.h"

#include <QQmlContext>
#include <QDebug>
#include <cmath>
#include <cstring>

#include <QtQml/QQmlFile>

LightmapTexture::LightmapTexture()
{
    setFormat(QQuick3DTextureData::RGBA8);
    setHasTransparency(false);
}

QUrl LightmapTexture::source() const
{
    return m_source;
}

void LightmapTexture::setSource(const QUrl &source)
{
    if (m_source == source)
        return;

    m_source = source;
    emit sourceChanged();

    if (isComponentComplete())
        load();
}

void LightmapTexture::componentComplete()
{
    QQuick3DTextureData::componentComplete();
    load();
}

void LightmapTexture::load()
{
    if (m_source.isEmpty())
        return;

    const QQmlContext *context = qmlContext(this);
    const QString path = QQmlFile::urlToLocalFileOrQrc(context ? context->resolvedUrl(m_source) : m_source);

    QImage image(path);
    if (image.isNull()) {
        qWarning() << "LightmapTexture: could not load" << m_source.toString();
        return;
    }

    image = image.convertToFormat(QImage::Format_RGBA8888).mirrored(false, true);
    m_image = image;

    const int stride = image.width() * 4;
    QByteArray data;
    data.resize(qsizetype(stride) * image.height());
    for (int y = 0; y < image.height(); ++y)
        memcpy(data.data() + qsizetype(stride) * y, image.constScanLine(y), stride);

    setSize(image.size());
    setTextureData(data);
}

QColor LightmapTexture::sample(const QVector2D &uv, int style) const
{
    if (m_image.isNull())
        return QColor();

    const float u = (uv.x() + float(qBound(0, style, 3))) * 0.25f;
    const int x = qBound(0, int(std::floor(u * float(m_image.width()))), m_image.width() - 1);
    const int y = qBound(0, int(std::floor(uv.y() * float(m_image.height()))), m_image.height() - 1);
    return m_image.pixelColor(x, y);
}
