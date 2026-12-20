// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef ASSETKIND_H
#define ASSETKIND_H

#include <QString>

enum class AssetKind {
    Pak,
    Wad,
    Bsp,
    Mdl,
    Spr,
    Lmp,
    Tga,
    Bmp,
    Unknown
};

AssetKind fileSuffixKind(const QString &path);

#endif // ASSETKIND_H
