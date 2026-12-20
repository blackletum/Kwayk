// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#include "wadfile.h"
#include "palettefile.h"

#include <QIODevice>
#include <QImage>
#include <QDir>

using namespace Qt::Literals::StringLiterals;

[[nodiscard]] static inline constexpr quint32 makeMagic(const char *string)
{
    return ((uint32_t)((string[0] << 24) + (string[1] << 16) + (string[2] << 8) + string[3]));
}

static constexpr quint32 Wad2Magic = makeMagic("2DAW");

WadFile::WadFile(const PaletteFile *paletteFile)
    : m_paletteFile{paletteFile}
{
}

QString WadFile::extract(const QString &wadPath, const QDir &outputPath, QStringList *generatedFiles)
{
    QFile file(wadPath);
    if (!file.open(QIODevice::ReadOnly))
        return u"wad open error: %1"_s.arg(wadPath);

    QDataStream stream(&file);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.setFloatingPointPrecision(QDataStream::SinglePrecision);

    WadHeader header;
    stream >> header;
    if (header.ident != Wad2Magic)
        return u"Incorrect WAD2 ident: %1"_s.arg(header.ident);

    if (!outputPath.exists() && !outputPath.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(outputPath.path());

    QString concharsPath;
    stream.device()->seek(header.offset);
    for (qint32 i = 0; i < header.numLumps; ++i) {
        LumpEntry entry;
        stream >> entry;

        const auto offset = file.pos();
        const QString &name = QString::fromLatin1(entry.data);
        const QString outputFilePath = outputPath.absoluteFilePath(name + u".png"_s);
        const auto error = importEntry(file, entry, name, outputFilePath);
        if (!error.isEmpty())
            return error;

        if (generatedFiles)
            *generatedFiles << outputFilePath;

        if (name == u"CONCHARS")
            concharsPath = outputFilePath;

        file.seek(offset);
    }

    if (!concharsPath.isEmpty())
        return splitConchars(concharsPath, outputPath, generatedFiles);

    return {};
}

QString WadFile::importEntry(QFile &file, const LumpEntry &entry, const QString &name, const QString &outputFilePath)
{
    file.seek(entry.offset);

    QDataStream stream(&file);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.setFloatingPointPrecision(QDataStream::SinglePrecision);

    int width;
    int height;

    QVector<quint32> table;

    if (name == u"CONCHARS") {
        width = height = 128;
        table = m_paletteFile->d8to24tableConchars();
    } else {
        stream >> width >> height;
        table = m_paletteFile->d8to24table();
    }

    QByteArray pic;
    pic.resize(width * height);
    stream.readRawData(pic.data(), pic.size());

    QByteArray imageData;
    imageData.resize(4 * pic.size());
    auto *out = reinterpret_cast<quint32 *>(imageData.data());
    for (int i = 0; i < pic.size(); ++i) {
        const quint8 index = static_cast<quint8>(pic[i]);
        *out++ = table[index];
    }

    QImage img(reinterpret_cast<const quint8 *>(imageData.data()), width, height, QImage::Format_RGBA8888);
    if (!img.save(outputFilePath, "png"))
        return u"Could not save gfx: %1"_s.arg(outputFilePath);

    return {};
}

QString WadFile::splitConchars(const QString &concharsPath, const QDir &outputPath, QStringList *generatedFiles)
{
    QImage img;
    if (!img.load(concharsPath))
        return u"CONCHARS.png open error"_s;

    for (int i = 0; i < 16; ++i) {
        for (int j = 0; j < 16; ++j) {
            const auto img2 = img.copy(j * 8, i * 8, 8, 8);
            const auto outputFilePath = outputPath.absoluteFilePath(u"CONCHARS_%1.png"_s.arg(i * 16 + j));
            if (!img2.save(outputFilePath, "png"))
                return u"Failed to save file: %1"_s.arg(outputFilePath);

            if (generatedFiles)
                *generatedFiles << outputFilePath;
        }
    }

    return {};
}

QDataStream &operator>>(QDataStream &stream, WadFile::WadHeader &header)
{
    stream >> header.ident >> header.numLumps >> header.offset;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, WadFile::LumpEntry &entry)
{
    stream >> entry.offset >> entry.diskSize >> entry.size
           >> entry.type >> entry.compression >> entry.pad[0] >> entry.pad[1];
    stream.readRawData(entry.data, 16);
    return stream;
}
