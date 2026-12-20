// SPDX-License-Identifier: GPL-3.0-or-later

#include <QCoreApplication>
#include <QCommandLineParser>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QDebug>
#include <QImage>

#include "assetkind.h"
#include "modfile.h"
#include "pakfile.h"
#include "wadfile.h"

using namespace Qt::Literals::StringLiterals;

static bool loadImage(const QString &sourceFile, AssetKind kind, QImage *image)
{
    if (kind != AssetKind::Tga)
        return image->load(sourceFile);

    QFile file(sourceFile);
    if (!file.open(QIODevice::ReadOnly))
        return false;
    QByteArray data = file.readAll();
    const QByteArray signature = "TRUEVISION-XFILE."_ba;
    const QByteArray footer = data.right(18);
    if (!footer.startsWith(signature)) {
        data.append(8, '\0');
        data.append(signature);
        data.append('\0');
    }
    return image->loadFromData(data, "TGA");
}

static QString convertFile(const QString &sourceFile, const QDir &outputDirectory,
                           QStringList *generatedFiles)
{
    const QFileInfo fileInfo(sourceFile);
    if (!fileInfo.exists())
        return u"File does not exist: %1"_s.arg(sourceFile);

    const auto kind = fileSuffixKind(sourceFile);
    if (kind == AssetKind::Tga || kind == AssetKind::Bmp) {
        QImage image;
        if (!loadImage(sourceFile, kind, &image))
            return u"Failed to load image: %1"_s.arg(sourceFile);
        const auto baseName = fileInfo.completeBaseName();
        auto directory = fileInfo.absoluteDir();
        if (directory.dirName() == u"env" && directory.cdUp() && directory.dirName() == u"gfx"
                && (baseName.endsWith(u"up", Qt::CaseInsensitive) || baseName.endsWith(u"dn", Qt::CaseInsensitive))) {
            image = image.flipped(Qt::Horizontal | Qt::Vertical);
        }
        const auto dest = outputDirectory.absoluteFilePath(baseName + u".png"_s);
        if (!image.save(dest, "png"))
            return u"Could not save: %1"_s.arg(dest);
        if (generatedFiles)
            *generatedFiles << dest;
        return {};
    }

    if (kind == AssetKind::Unknown || kind == AssetKind::Lmp)
        return u"Unknown asset type: %1"_s.arg(sourceFile);

    if (kind == AssetKind::Pak) {
        PakFile pak;
        return pak.extract(sourceFile, outputDirectory, generatedFiles);
    }

    if (kind == AssetKind::Wad) {
        WadFile wad;
        return wad.extract(sourceFile, outputDirectory, generatedFiles);
    }

    QFile file(sourceFile);
    if (!file.open(QIODevice::ReadOnly))
        return u"File open error: %1"_s.arg(sourceFile);

    const auto data = file.readAll();
    const QString destHint = outputDirectory.absoluteFilePath(fileInfo.fileName());
    ModFile mod;
    return mod.import(data, sourceFile, destHint, generatedFiles);
}

int main(int argc, char *argv[])
{
    QCoreApplication app(argc, argv);

    QCommandLineParser cmdLineParser;
    cmdLineParser.addHelpOption();
    cmdLineParser.addPositionalArgument(u"source"_s, u"Asset file (pak, wad, bsp, mdl, spr, tga, bmp)"_s,
                                        u"[source...]"_s);
    cmdLineParser.addOption({
        { u"outputPath"_s, u"o"_s },
        u"Output directory. Default is the current directory."_s,
        u"outputPath"_s,
        QDir::currentPath()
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

    for (const auto &sourceFile : std::as_const(sourceFiles)) {
        QStringList generatedFiles;
        const auto errorMsg = convertFile(sourceFile, outputDirectory, &generatedFiles);

        for (const auto &file : std::as_const(generatedFiles))
            qDebug() << "generated file:" << file;

        if (!errorMsg.isEmpty()) {
            qCritical() << "Failed to import file with error: " << qPrintable(errorMsg) << "\n";
            return 2;
        }
    }

    return 0;
}
