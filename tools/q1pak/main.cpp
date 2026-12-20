// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#include <QCoreApplication>
#include <QCommandLineParser>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QDebug>

#include "assetkind.h"
#include "lmpfile.h"
#include "modfile.h"
#include "pakfile.h"
#include "palettefile.h"
#include "wadfile.h"

using namespace Qt::Literals::StringLiterals;

static inline bool needsPalette(AssetKind kind)
{
    return kind == AssetKind::Wad
        || kind == AssetKind::Bsp
        || kind == AssetKind::Mdl
        || kind == AssetKind::Spr
        || kind == AssetKind::Lmp;
}

static QString loadPalette(PaletteFile *palette, const QString &palettePath)
{
    if (palettePath.isEmpty())
        return u"this format needs --palette <palette.lmp>"_s;
    return palette->loadFromFile(palettePath);
}

static QString convertFile(const QString &sourceFile, const QDir &outputDirectory,
                           const QString &palettePath, QStringList *generatedFiles)
{
    const QFileInfo fileInfo(sourceFile);
    if (!fileInfo.exists())
        return u"File does not exist: %1"_s.arg(sourceFile);

    const auto kind = fileSuffixKind(sourceFile);
    if (kind == AssetKind::Unknown || kind == AssetKind::Tga || kind == AssetKind::Bmp)
        return u"Unknown asset type: %1"_s.arg(sourceFile);

    if (kind == AssetKind::Pak) {
        PakFile pak;
        return pak.extract(sourceFile, outputDirectory, generatedFiles);
    }

    PaletteFile palette;
    if (needsPalette(kind)) {
        const auto error = loadPalette(&palette, palettePath);
        if (!error.isEmpty())
            return error;
    }

    const QString destHint = outputDirectory.absoluteFilePath(fileInfo.fileName());

    if (kind == AssetKind::Wad) {
        WadFile wad(&palette);
        return wad.extract(sourceFile, outputDirectory, generatedFiles);
    }

    QFile file(sourceFile);
    if (!file.open(QIODevice::ReadOnly))
        return u"File open error: %1"_s.arg(sourceFile);
    const auto data = file.readAll();

    if (kind == AssetKind::Lmp) {
        const auto baseName = fileInfo.completeBaseName().toLower();
        if (baseName == u"colormap" || baseName == u"palette") {
            qDebug() << "skip" << fileInfo.fileName() << "(not a picture lump)";
            return {};
        }

        LmpFile lmp(&palette);
        return lmp.import(data, destHint, generatedFiles);
    }

    ModFile mod(&palette);
    return mod.import(data, destHint, generatedFiles);
}

int main(int argc, char *argv[])
{
    QCoreApplication app(argc, argv);

    QCommandLineParser cmdLineParser;
    cmdLineParser.addHelpOption();
    cmdLineParser.addPositionalArgument(u"source"_s, u"Asset file (pak, wad, bsp, mdl, spr, lmp)"_s);
    cmdLineParser.addOption({
        { u"outputPath"_s, u"o"_s },
        u"Output directory. Default is the current directory."_s,
        u"outputPath"_s,
        QDir::currentPath()
    });
    cmdLineParser.addOption({
        { u"palette"_s, u"p"_s },
        u"Path to gfx/palette.lmp (required for wad, lmp, bsp, mdl, spr)."_s,
        u"palette"_s
    });

    cmdLineParser.process(app);

    QDir outputDirectory(cmdLineParser.value(u"outputPath"_s));
    if (!outputDirectory.exists()) {
        if (!outputDirectory.mkpath(u"."_s)) {
            qCritical() << "Failed to create export directory:" << outputDirectory.path();
            return 2;
        }
    }

    const auto &sourceFiles = cmdLineParser.positionalArguments();
    if (sourceFiles.isEmpty())
        cmdLineParser.showHelp();

    const QString palettePath = cmdLineParser.value(u"palette"_s);

    for (const auto &sourceFile : std::as_const(sourceFiles)) {
        QStringList generatedFiles;
        const auto errorMsg = convertFile(sourceFile, outputDirectory, palettePath, &generatedFiles);

        for (const auto &file : std::as_const(generatedFiles))
            qDebug() << "generated file:" << file;

        if (!errorMsg.isEmpty()) {
            qCritical() << "Failed to import file with error: " << qPrintable(errorMsg) << "\n";
            return 2;
        }
    }

    return 0;
}
