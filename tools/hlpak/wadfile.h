// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef WADFILE_H
#define WADFILE_H

#include "mip.h"

#include <QDir>
#include <QImage>
#include <QString>
#include <QStringList>
#include <QVector>

class QDataStream;

class WadFile
{
public:
    QString extract(const QString &wadPath, const QDir &outputPath, QStringList *generatedFiles);
    QString load(const QString &wadPath);
    bool findTexture(const QString &name, Mip *mip, QImage *image) const;

private:
    struct WadHeader {
        qint32 ident = 0;
        qint32 numLumps = 0;
        qint32 infoTableOfs = 0;
    };

    struct WadLump {
        qint32 filePos = 0;
        qint32 diskSize = 0;
        qint32 size = 0;
        qint8 type = 0;
        qint8 attribs = 0;
        qint8 pad0 = 0;
        qint8 pad1 = 0;
        QString name;
    };

    struct Texture {
        Mip mip;
        QImage image;
    };

    QVector<Texture> m_textures;

    friend QDataStream &operator>>(QDataStream &stream, WadHeader &header);
    friend QDataStream &operator>>(QDataStream &stream, WadLump &lump);
};

#endif // WADFILE_H
