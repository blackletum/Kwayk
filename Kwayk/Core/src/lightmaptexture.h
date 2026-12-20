// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef LIGHTMAPTEXTURE_H
#define LIGHTMAPTEXTURE_H

#include <QQuick3DTextureData>
#include <QUrl>
#include <QImage>
#include <QColor>
#include <QVector2D>

class LightmapTexture : public QQuick3DTextureData
{
    Q_OBJECT
    Q_PROPERTY(QUrl source READ source WRITE setSource NOTIFY sourceChanged)
    QML_ELEMENT

public:
    LightmapTexture();

    QUrl source() const;
    void setSource(const QUrl &source);

    // style 0–3 selects the atlas quarter
    Q_INVOKABLE QColor sample(const QVector2D &uv, int style = 0) const;

signals:
    void sourceChanged();

protected:
    void componentComplete() override;

private:
    void load();

    QUrl m_source;
    QImage m_image;
};

#endif // LIGHTMAPTEXTURE_H
