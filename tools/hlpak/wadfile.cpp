// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

#include "wadfile.h"

#include <QDataStream>
#include <QFile>
#include <QFileInfo>
#include <QHash>
#include <QIODevice>
#include <QVector>

using namespace Qt::Literals::StringLiterals;

namespace {

[[nodiscard]] static inline constexpr quint32 makeMagic(const char *string)
{
    return ((uint32_t)((string[0] << 24) + (string[1] << 16) + (string[2] << 8) + string[3]));
}

static constexpr quint32 Wad3Magic = makeMagic("3DAW");
static constexpr int Wad3NameLen = 16;
static constexpr int TypMipTex = 67;

static QString uniqueName(const QString &name, QHash<QString, int> *used)
{
    const auto base = name.isEmpty() ? u"unnamed"_s : name;
    const int count = ++(*used)[base];
    if (count == 1)
        return base;
    return u"%1_%2"_s.arg(base).arg(count);
}

static QString textureFileStem(const QString &name)
{
    QString stem = name;
    stem.replace(u'\\', u'_');
    stem.replace(u'/', u'_');
    stem.replace(u'*', u'!');
    stem.replace(u'{', u'_');
    if (stem.isEmpty())
        return u"texture"_s;
    return stem;
}

} // namespace

QString WadFile::load(const QString &wadPath)
{
    m_textures.clear();

    QFile file(wadPath);
    if (!file.open(QIODevice::ReadOnly))
        return u"wad open error: %1"_s.arg(wadPath);

    auto data = file.readAll();
    if (data.size() < 12)
        return u"WAD file too small: %1"_s.arg(wadPath);

    QDataStream stream(&data, QIODevice::ReadOnly);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.setFloatingPointPrecision(QDataStream::SinglePrecision);

    WadHeader header;
    stream >> header;
    if (header.ident != qint32(Wad3Magic))
        return u"Incorrect WAD3 ident: %1"_s.arg(header.ident);
    if (header.numLumps < 0)
        return u"Invalid WAD lump count"_s;
    if (header.infoTableOfs < 0 || qint64(header.infoTableOfs) + qint64(header.numLumps) * 32 > data.size())
        return u"WAD directory out of range"_s;

    if (!stream.device()->seek(header.infoTableOfs))
        return u"Failed to seek WAD directory"_s;

    QVector<WadLump> lumps(header.numLumps);
    for (auto &lump : lumps)
        stream >> lump;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read WAD directory"_s;

    const bool decals = QFileInfo(wadPath).completeBaseName().compare(u"decals"_s, Qt::CaseInsensitive) == 0;

    for (const auto &lump : std::as_const(lumps)) {
        if (lump.type != TypMipTex)
            continue;
        Texture texture;
        QString error;
        texture.image = texture.mip.createImage(data, lump.filePos, &error, decals);
        if (!error.isEmpty())
            return error;
        if (texture.image.isNull())
            continue;
        m_textures << texture;
    }
    return {};
}

bool WadFile::findTexture(const QString &name, Mip *mip, QImage *image) const
{
    const auto key = name.toLower();
    for (const auto &texture : std::as_const(m_textures)) {
        if (texture.mip.name().toLower() != key)
            continue;
        if (mip)
            *mip = texture.mip;
        if (image)
            *image = texture.image;
        return true;
    }
    return false;
}

QString WadFile::extract(const QString &wadPath, const QDir &outputPath, QStringList *generatedFiles)
{
    auto error = load(wadPath);
    if (!error.isEmpty())
        return error;

    if (!outputPath.exists() && !outputPath.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(outputPath.path());

    QHash<QString, int> usedNames;
    for (const auto &texture : std::as_const(m_textures)) {
        const auto fileName = uniqueName(textureFileStem(texture.mip.name()), &usedNames) + u".png"_s;
        const auto outputFilePath = outputPath.absoluteFilePath(fileName);
        const auto &image = texture.image;
        if (image.isNull() || !image.save(outputFilePath, "png"))
            return u"Could not save gfx: %1"_s.arg(outputFilePath);
        if (generatedFiles)
            *generatedFiles << outputFilePath;
    }
    return {};
}

QDataStream &operator>>(QDataStream &stream, WadFile::WadHeader &header)
{
    stream >> header.ident >> header.numLumps >> header.infoTableOfs;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, WadFile::WadLump &lump)
{
    stream >> lump.filePos >> lump.diskSize >> lump.size >> lump.type >> lump.attribs
        >> lump.pad0 >> lump.pad1;
    char name[Wad3NameLen + 1];
    name[Wad3NameLen] = '\0';
    if (stream.readRawData(name, Wad3NameLen) != Wad3NameLen)
        name[0] = '\0';
    lump.name = QString::fromLatin1(name);
    return stream;
}