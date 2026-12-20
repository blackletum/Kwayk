// SPDX-License-Identifier: GPL-3.0-or-later

#include "assetkind.h"

#include <QFileInfo>

using namespace Qt::Literals::StringLiterals;

AssetKind fileSuffixKind(const QString &path)
{
    const auto suffix = QFileInfo(path).suffix().toLower();
    if (suffix == u"pak")
        return AssetKind::Pak;
    if (suffix == u"wad")
        return AssetKind::Wad;
    if (suffix == u"bsp")
        return AssetKind::Bsp;
    if (suffix == u"mdl")
        return AssetKind::Mdl;
    if (suffix == u"spr")
        return AssetKind::Spr;
    if (suffix == u"lmp")
        return AssetKind::Lmp;
    if (suffix == u"tga")
        return AssetKind::Tga;
    if (suffix == u"bmp")
        return AssetKind::Bmp;
    return AssetKind::Unknown;
}
