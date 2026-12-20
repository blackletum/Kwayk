// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2007-2010 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

#include "modfile.h"
#include "clipmesh.h"
#include "geometryhelpers.h"
#include "mathutils.h"

#include <QColor>
#include <QDataStream>
#include <QDebug>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QHash>
#include <QImage>
#include <QIODevice>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QMatrix4x4>
#include <QPainter>
#include <QTextStream>

#include <algorithm>
#include <cmath>
#include <cstring>
#include <limits>
#include <map>
#include <utility>
#include <vector>

#include <assimp/Exceptional.h>
#include <assimp/Exporter.hpp>
#include <assimp/postprocess.h>
#include <assimp/scene.h>
#include <assimp/types.h>

using namespace Qt::Literals::StringLiterals;

namespace {

[[nodiscard]] static inline constexpr quint32 makeMagic(const char *string)
{
    return ((uint32_t)((string[0] << 24) + (string[1] << 16) + (string[2] << 8) + string[3]));
}

static constexpr quint32 IdStudioHeader = makeMagic("TSDI");
static constexpr quint32 IdSeqGrpHeader = makeMagic("QSDI");
static constexpr quint32 idSpriteHeader = makeMagic("PSDI");
static constexpr qint32 spriteVersionQ1 = 1;
static constexpr qint32 spriteVersionHl = 2;
static constexpr qint32 spriteVersion32 = 32;

enum FrameType : qint32 {
    frameSingle = 0,
    frameGroup,
    frameAngled
};

enum DrawType : qint32 {
    sprNormal = 0,
    sprAdditive,
    sprIndexAlpha,
    sprAlphTest
};

static constexpr qint32 STUDIO_VERSION = 10;
static constexpr qint32 MAXSTUDIOBONES = 128;
static constexpr qint32 MAXSTUDIOSEQUENCES = 256;
static constexpr qint32 MAXSTUDIOSKINS = 256;
static constexpr qint32 MAXSTUDIOMODELS = 32;
static constexpr qint32 MAXSTUDIOBODYPARTS = 32;
static constexpr qint32 MAXSTUDIOMESHES = 256;
static constexpr qint32 MAXSTUDIOGROUPS = 16;
static constexpr float StudioToMeters = 0.01f;

enum {
    LumpEntities = 0,
    LumpPlanes = 1,
    LumpTextures = 2,
    LumpVertexes = 3,
    LumpVisibility = 4,
    LumpNodes = 5,
    LumpTexInfo = 6,
    LumpFaces = 7,
    LumpLighting = 8,
    LumpClipNodes = 9,
    LumpLeafs = 10,
    LumpMarkSurfaces = 11,
    LumpEdges = 12,
    LumpSurfEdges = 13,
    LumpModels = 14,
    HeaderLumps = 15
};

static constexpr qint32 HlBspVersion = 30;
static constexpr qint32 Q1BspVersion = 29;
static constexpr qint32 LMBLOCK_WIDTH = 1024;
static constexpr qint32 LMBLOCK_HEIGHT = 1024;
static constexpr qint32 MAX_LIGHTMAPS = 4;
static constexpr qint32 LIT_LMBLOCK_WIDTH = LMBLOCK_WIDTH * MAX_LIGHTMAPS;
static constexpr qint32 LM_SAMPLE_SIZE = 16;
static constexpr qint32 MAXSTUDIOCONTROLLERS = 32;
static constexpr qint32 STUDIO_MOUTH = 4;
static constexpr qint32 STUDIO_TYPES = 0x7FFF;
static constexpr qint32 STUDIO_X = 0x0001;
static constexpr qint32 STUDIO_Y = 0x0002;
static constexpr qint32 STUDIO_Z = 0x0004;
static constexpr qint32 STUDIO_XR = 0x0008;
static constexpr qint32 STUDIO_YR = 0x0010;
static constexpr qint32 STUDIO_ZR = 0x0020;
static constexpr qint32 STUDIO_RLOOP = 0x8000;

static constexpr qint32 StudioHeaderSize = 244;
static constexpr qint32 StudioBoneSize = 112;
static constexpr qint32 StudioBoneControllerSize = 24;
static constexpr qint32 StudioSeqGroupSize = 104;
static constexpr qint32 StudioSequenceSize = 176;
static constexpr qint32 StudioEventSize = 76;
static constexpr qint32 StudioEventOptionsSize = 64;
static constexpr qint32 StudioTextureSize = 80;
static constexpr qint32 StudioBodyPartSize = 76;
static constexpr qint32 StudioSubModelSize = 112;
static constexpr qint32 StudioMeshSize = 20;
static constexpr qint32 StudioAnimSize = 12;
static constexpr qint32 StudioPaletteSize = 256 * 3;
static constexpr qint32 STUDIO_NF_MASKED = 0x0040;
static constexpr qint32 STUDIO_LOOPING = 0x0001;

struct StudioMat3x4 {
    float m[3][4] = {};
};

static QString checkTable(int offset, int count, int elemSize, int dataSize, const QString &name)
{
    if (count == 0)
        return {};
    if (offset < 0 || count < 0)
        return u"Invalid %1 table"_s.arg(name);
    if (qint64(offset) + qint64(count) * elemSize > dataSize)
        return u"%1 table out of range"_s.arg(name);
    return {};
}

static QString seekTable(QDataStream &stream, int offset, int count, int elemSize, int dataSize,
                         const QString &name)
{
    const auto error = checkTable(offset, count, elemSize, dataSize, name);
    if (!error.isEmpty())
        return error;
    if (count == 0)
        return {};
    if (!stream.device()->seek(offset))
        return u"Failed to seek %1"_s.arg(name);
    return {};
}

static qint16 readI16LE(const QByteArray &blob, int offset)
{
    if (offset < 0 || offset + 2 > blob.size())
        return 0;
    const auto *p = reinterpret_cast<const quint8 *>(blob.constData() + offset);
    return qint16(quint16(p[0]) | (quint16(p[1]) << 8));
}

static quint8 readU8(const QByteArray &blob, int offset)
{
    if (offset < 0 || offset >= blob.size())
        return 0;
    return quint8(blob[offset]);
}

static void studioAngleQuaternion(const float angles[3], float q[4])
{
    const float sy = std::sin(angles[2] * 0.5f);
    const float cy = std::cos(angles[2] * 0.5f);
    const float sp = std::sin(angles[1] * 0.5f);
    const float cp = std::cos(angles[1] * 0.5f);
    const float sr = std::sin(angles[0] * 0.5f);
    const float cr = std::cos(angles[0] * 0.5f);
    q[0] = sr * cp * cy - cr * sp * sy;
    q[1] = cr * sp * cy + sr * cp * sy;
    q[2] = cr * cp * sy - sr * sp * cy;
    q[3] = cr * cp * cy + sr * sp * sy;
}

static void vectorLerp(const float a[3], float s, const float b[3], float *out)
{
    out[0] = a[0] + s * (b[0] - a[0]);
    out[1] = a[1] + s * (b[1] - a[1]);
    out[2] = a[2] + s * (b[2] - a[2]);
}

static void quaternionSlerp(const float p[4], const float q[4], float t, float *out)
{
    float qt[4] = {q[0], q[1], q[2], q[3]};
    float cosom = p[0] * q[0] + p[1] * q[1] + p[2] * q[2] + p[3] * q[3];
    if (cosom < 0) {
        cosom = -cosom;
        qt[0] = -q[0];
        qt[1] = -q[1];
        qt[2] = -q[2];
        qt[3] = -q[3];
    }

    float sclp = 1.0f - t;
    float sclq = t;
    if (1.0f - cosom > 1e-6f) {
        const float omega = std::acos(cosom);
        const float sinom = std::sin(omega);
        sclp = std::sin((1.0f - t) * omega) / sinom;
        sclq = std::sin(t * omega) / sinom;
    }
    out[0] = sclp * p[0] + sclq * qt[0];
    out[1] = sclp * p[1] + sclq * qt[1];
    out[2] = sclp * p[2] + sclq * qt[2];
    out[3] = sclp * p[3] + sclq * qt[3];
}

static void studioQuaternionMatrix(const float q[4], StudioMat3x4 *matrix)
{
    auto &m = matrix->m;
    m[0][0] = 1.0f - 2.0f * q[1] * q[1] - 2.0f * q[2] * q[2];
    m[1][0] = 2.0f * q[0] * q[1] + 2.0f * q[3] * q[2];
    m[2][0] = 2.0f * q[0] * q[2] - 2.0f * q[3] * q[1];
    m[0][1] = 2.0f * q[0] * q[1] - 2.0f * q[3] * q[2];
    m[1][1] = 1.0f - 2.0f * q[0] * q[0] - 2.0f * q[2] * q[2];
    m[2][1] = 2.0f * q[1] * q[2] + 2.0f * q[3] * q[0];
    m[0][2] = 2.0f * q[0] * q[2] + 2.0f * q[3] * q[1];
    m[1][2] = 2.0f * q[1] * q[2] - 2.0f * q[3] * q[0];
    m[2][2] = 1.0f - 2.0f * q[0] * q[0] - 2.0f * q[1] * q[1];
}

static void studioConcatTransforms(const StudioMat3x4 &in1, const StudioMat3x4 &in2,
                                   StudioMat3x4 *out)
{
    out->m[0][0] = in1.m[0][0] * in2.m[0][0] + in1.m[0][1] * in2.m[1][0] + in1.m[0][2] * in2.m[2][0];
    out->m[0][1] = in1.m[0][0] * in2.m[0][1] + in1.m[0][1] * in2.m[1][1] + in1.m[0][2] * in2.m[2][1];
    out->m[0][2] = in1.m[0][0] * in2.m[0][2] + in1.m[0][1] * in2.m[1][2] + in1.m[0][2] * in2.m[2][2];
    out->m[0][3] = in1.m[0][0] * in2.m[0][3] + in1.m[0][1] * in2.m[1][3] + in1.m[0][2] * in2.m[2][3]
        + in1.m[0][3];
    out->m[1][0] = in1.m[1][0] * in2.m[0][0] + in1.m[1][1] * in2.m[1][0] + in1.m[1][2] * in2.m[2][0];
    out->m[1][1] = in1.m[1][0] * in2.m[0][1] + in1.m[1][1] * in2.m[1][1] + in1.m[1][2] * in2.m[2][1];
    out->m[1][2] = in1.m[1][0] * in2.m[0][2] + in1.m[1][1] * in2.m[1][2] + in1.m[1][2] * in2.m[2][2];
    out->m[1][3] = in1.m[1][0] * in2.m[0][3] + in1.m[1][1] * in2.m[1][3] + in1.m[1][2] * in2.m[2][3]
        + in1.m[1][3];
    out->m[2][0] = in1.m[2][0] * in2.m[0][0] + in1.m[2][1] * in2.m[1][0] + in1.m[2][2] * in2.m[2][0];
    out->m[2][1] = in1.m[2][0] * in2.m[0][1] + in1.m[2][1] * in2.m[1][1] + in1.m[2][2] * in2.m[2][1];
    out->m[2][2] = in1.m[2][0] * in2.m[0][2] + in1.m[2][1] * in2.m[1][2] + in1.m[2][2] * in2.m[2][2];
    out->m[2][3] = in1.m[2][0] * in2.m[0][3] + in1.m[2][1] * in2.m[1][3] + in1.m[2][2] * in2.m[2][3]
        + in1.m[2][3];
}

static void studioBoneMatrix(const float pos[3], const float angles[3], StudioMat3x4 *matrix)
{
    float q[4] = {};
    studioAngleQuaternion(angles, q);
    studioQuaternionMatrix(q, matrix);
    matrix->m[0][3] = pos[0];
    matrix->m[1][3] = pos[1];
    matrix->m[2][3] = pos[2];
}

static QVector3D studioVectorTransform(const QVector3D &in, const StudioMat3x4 &matrix)
{
    const float x = in.x();
    const float y = in.y();
    const float z = in.z();
    return QVector3D(x * matrix.m[0][0] + y * matrix.m[0][1] + z * matrix.m[0][2] + matrix.m[0][3],
                     x * matrix.m[1][0] + y * matrix.m[1][1] + z * matrix.m[1][2] + matrix.m[1][3],
                     x * matrix.m[2][0] + y * matrix.m[2][1] + z * matrix.m[2][2] + matrix.m[2][3]);
}

static QVector3D studioVectorRotate(const QVector3D &in, const StudioMat3x4 &matrix)
{
    const float x = in.x();
    const float y = in.y();
    const float z = in.z();
    return QVector3D(x * matrix.m[0][0] + y * matrix.m[0][1] + z * matrix.m[0][2],
                     x * matrix.m[1][0] + y * matrix.m[1][1] + z * matrix.m[1][2],
                     x * matrix.m[2][0] + y * matrix.m[2][1] + z * matrix.m[2][2]);
}

static aiMatrix4x4 studioToAiMatrix(const StudioMat3x4 &matrix)
{
    const auto &m = matrix.m;
    return aiMatrix4x4(m[0][0], m[0][1], m[0][2], m[0][3],
                       m[1][0], m[1][1], m[1][2], m[1][3],
                       m[2][0], m[2][1], m[2][2], m[2][3],
                       0, 0, 0, 1);
}

static aiMatrix4x4 studioToAiMatrix(const QMatrix4x4 &m)
{
    const auto *d = m.constData();
    return aiMatrix4x4(d[0], d[4], d[8], d[12],
                       d[1], d[5], d[9], d[13],
                       d[2], d[6], d[10], d[14],
                       d[3], d[7], d[11], d[15]);
}

// (x, y, z) -> (-y, z, -x)
static QMatrix4x4 quakeToQtMatrix()
{
    QMatrix4x4 m;
    m.rotate(90, 0, 1, 0);
    m.rotate(-90, 1, 0, 0);
    return m;
}

static QString uniqueName(const QString &name, QHash<QString, int> *used)
{
    const auto base = name.isEmpty() ? u"unnamed"_s : name;
    const int count = ++(*used)[base];
    if (count == 1)
        return base;
    return u"%1_%2"_s.arg(base).arg(count);
}

static QString uniqueAnimName(const QString &name, QHash<QString, int> *used)
{
    const auto base = name.isEmpty() ? u"anim"_s : name;
    auto result = base;
    for (int count = 2; used->contains(result); ++count)
        result = u"%1%2"_s.arg(base).arg(count);
    (*used)[result] = 1;
    return result;
}

static QString textureBaseName(const QString &name)
{
    QString fileName = name;
    fileName.replace(u'\\', u'/');
    const auto base = QFileInfo(fileName).completeBaseName();
    return base.isEmpty() ? u"texture"_s : base;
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

static bool isAnimationFrame(const QString &name)
{
    if (name.size() < 3 || name[0] != u'+')
        return false;
    const auto c = name[1].toLower();
    return (c >= u'0' && c <= u'9') || (c >= u'a' && c <= u'j');
}

static int animationFrame(const QString &name)
{
    const auto c = name[1].toLower();
    return c.isDigit() ? c.unicode() - u'0' : c.unicode() - u'a';
}

static QString animationSequence(const QString &name)
{
    const auto kind = name[1].isDigit() ? u"+0"_s : u"+a"_s;
    return kind + name.mid(2).toLower();
}

static QImage animationStrip(const QVector<QImage> &frames)
{
    const auto size = frames.constFirst().size();
    QImage strip(size.width() * frames.size(), size.height(), QImage::Format_RGBA8888);
    QPainter painter(&strip);
    painter.setCompositionMode(QPainter::CompositionMode_Source);
    for (int i = 0; i < frames.size(); ++i)
        painter.drawImage(QRect(QPoint(i * size.width(), 0), size), frames[i]);
    painter.end();
    return strip;
}

static bool lumpLooksLikeEntities(const QByteArray &data, const ModFile::Lump &lump)
{
    if (lump.offset < 0 || lump.size <= 0)
        return false;
    if (qint64(lump.offset) + lump.size > data.size())
        return false;
    return data.mid(lump.offset, lump.size).contains("\"classname\"");
}

static QList<QHash<QString, QString>> parseEntities(const QString &entities)
{
    QList<QHash<QString, QString>> out;
    QHash<QString, QString> entity;
    QStringList pair;
    for (int i = 0; i < entities.size(); ++i) {
        const auto c = entities[i];
        if (c == u'{') {
            entity.clear();
            pair.clear();
        } else if (c == u'}') {
            out << entity;
        } else if (c == u'"') {
            const int end = entities.indexOf(u'"', i + 1);
            if (end < 0)
                break;
            pair << entities.mid(i + 1, end - i - 1);
            i = end;
            if (pair.size() == 2) {
                entity.insert(pair[0], pair[1]);
                pair.clear();
            }
        }
    }
    return out;
}

static QList<int> blockingModels(const QString &entities)
{
    QList<int> models;
    for (const auto &entity : parseEntities(entities)) {
        const auto model = entity.value(u"model"_s);
        if (!model.startsWith(u'*') || entity.contains(u"origin"_s))
            continue;
        const auto classname = entity.value(u"classname"_s);
        const int spawnflags = entity.value(u"spawnflags"_s).toInt();
        const bool wall = classname == u"func_wall"_s;
        const bool conveyor = classname == u"func_conveyor"_s && !(spawnflags & 2);
        if (wall || conveyor)
            models << model.mid(1).toInt();
    }
    return models;
}

static QStringList parseWadList(const QString &entities)
{
    const int key = entities.indexOf(u"\"wad\""_s);
    if (key < 0)
        return {};
    int cursor = key + 5;
    while (cursor < entities.size() && entities[cursor].isSpace())
        ++cursor;
    if (cursor >= entities.size() || entities[cursor] != u'"')
        return {};
    const int end = entities.indexOf(u'"', cursor + 1);
    if (end < 0)
        return {};

    const auto raw = entities.mid(cursor + 1, end - cursor - 1);
    QStringList names;
    const auto parts = raw.split(u';', Qt::SkipEmptyParts);
    for (QString part : parts) {
        part.replace(u'\\', u'/');
        const auto base = QFileInfo(part).fileName();
        if (base.endsWith(u".wad"_s, Qt::CaseInsensitive))
            names << base;
    }
    return names;
}

static bool isTriggerTexture(const QString &name)
{
    const auto n = name.toLower();
    return n.startsWith(u"aaatrigger"_s) || n.startsWith(u"trigger"_s);
}

static bool isHelperTexture(const QString &name)
{
    const auto n = name.toLower();
    return isTriggerTexture(n) || n == u"clip"_s
        || n == u"origin"_s || n == u"hint"_s || n == u"skip"_s || n == u"null"_s
        || n == u"bevel"_s;
}

static bool isSkyTexture(const QString &name)
{
    return name.toLower().startsWith(u"sky"_s);
}

static bool isTiledTexture(const QString &name)
{
    return name.startsWith(u'*') || name.startsWith(u'!');
}

struct MeshVert {
    QVector3D position;
    QVector3D normal;
    float lightS = 0;
    float lightT = 0;
    float s = 0;
    float t = 0;
    float styles[4] = {};
};

struct MeshBucket {
    int textureIndex = 0;
    QVector<MeshVert> triangles;
};

static QVector3D faceVertex(const QVector<QVector3D> &vertexes, const QVector<ModFile::Edge> &edges,
                            const QVector<qint32> &surfEdges, int edgeIndex)
{
    if (edgeIndex < 0 || edgeIndex >= surfEdges.size())
        return {};
    const auto index = surfEdges[edgeIndex];
    int vert = 0;
    if (index > 0) {
        if (index >= edges.size())
            return {};
        vert = edges[index].v[0];
    } else {
        const int e = -index;
        if (e >= edges.size())
            return {};
        vert = edges[e].v[1];
    }
    if (vert < 0 || vert >= vertexes.size())
        return {};
    return vertexes[vert];
}

static void setNodeChildren(aiNode *parent, const QVector<aiNode *> &children)
{
    parent->mNumChildren = unsigned(children.size());
    if (children.isEmpty())
        return;
    parent->mChildren = new aiNode *[parent->mNumChildren];
    for (int i = 0; i < children.size(); ++i) {
        parent->mChildren[i] = children[i];
        children[i]->mParent = parent;
    }
}

static QVector<aiMatrix4x4> studioExportedBindWorld(const QVector<ModFile::StudioBone> &bones,
                                                    const QVector<StudioMat3x4> &bindLocal,
                                                    const aiMatrix4x4 &rotateYupAi)
{
    QVector<aiMatrix4x4> bindWorldAi(bones.size());
    for (int i = 0; i < bones.size(); ++i) {
        StudioMat3x4 scaledLocal = bindLocal[i];
        scaledLocal.m[0][3] *= StudioToMeters;
        scaledLocal.m[1][3] *= StudioToMeters;
        scaledLocal.m[2][3] *= StudioToMeters;
        const aiMatrix4x4 localAi = studioToAiMatrix(scaledLocal);
        if (bones[i].parent < 0)
            bindWorldAi[i] = rotateYupAi * localAi;
        else
            bindWorldAi[i] = bindWorldAi[bones[i].parent] * localAi;
    }
    return bindWorldAi;
}

static void addStudioMeshBones(aiMesh *mesh, const QVector<QVector<aiVertexWeight>> &boneWeights,
                               const QStringList &boneNames, const QVector<aiMatrix4x4> &bindWorldAi)
{
    QVector<aiBone *> bones;
    bones.reserve(boneNames.size());
    for (int i = 0; i < boneNames.size(); ++i) {
        if (boneWeights[i].isEmpty())
            continue;
        auto *bone = new aiBone();
        bone->mName.Set(boneNames[i].toStdString());
        bone->mOffsetMatrix = bindWorldAi[i];
        bone->mOffsetMatrix.Inverse();
        bone->mNumWeights = unsigned(boneWeights[i].size());
        bone->mWeights = new aiVertexWeight[bone->mNumWeights];
        for (int w = 0; w < boneWeights[i].size(); ++w)
            bone->mWeights[w] = boneWeights[i][w];
        bones << bone;
    }

    mesh->mNumBones = unsigned(bones.size());
    if (bones.isEmpty())
        return;
    mesh->mBones = new aiBone *[mesh->mNumBones];
    for (int i = 0; i < bones.size(); ++i)
        mesh->mBones[i] = bones[i];
}

static QVector<aiNode *> createStudioBoneNodes(const QVector<ModFile::StudioBone> &bones,
                                               const QStringList &boneNames,
                                               const QVector<aiMatrix4x4> &bindWorldAi)
{
    QVector<aiNode *> boneNodes(bones.size());
    QVector<QVector<int>> boneChildren(bones.size());
    for (int i = 0; i < bones.size(); ++i) {
        auto *node = new aiNode();
        node->mName.Set(boneNames[i].toStdString());
        if (bones[i].parent < 0) {
            node->mTransformation = bindWorldAi[i];
        } else {
            auto parentInv = bindWorldAi[bones[i].parent];
            parentInv.Inverse();
            node->mTransformation = parentInv * bindWorldAi[i];
        }
        boneNodes[i] = node;
        if (bones[i].parent >= 0)
            boneChildren[bones[i].parent].append(i);
    }

    for (int i = 0; i < bones.size(); ++i) {
        QVector<aiNode *> children;
        children.reserve(boneChildren[i].size());
        for (int child : std::as_const(boneChildren[i]))
            children << boneNodes[child];
        setNodeChildren(boneNodes[i], children);
    }
    return boneNodes;
}

static QVector<aiNode *> studioRootBoneNodes(const QVector<ModFile::StudioBone> &bones,
                                             const QVector<aiNode *> &boneNodes)
{
    QVector<aiNode *> roots;
    for (int i = 0; i < bones.size(); ++i) {
        if (bones[i].parent < 0)
            roots << boneNodes[i];
    }
    return roots;
}

} // namespace

QString ModFile::import(QByteArray data, const QString &sourceFile, const QString &outputFile,
                         QStringList *generatedFiles)
{
    if (data.size() < 4)
        return u"File too small: %1"_s.arg(sourceFile);

    QDataStream stream(&data, QIODevice::ReadOnly);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.setFloatingPointPrecision(QDataStream::SinglePrecision);

    qint32 ident = 0;
    stream >> ident;
    if (!stream.device()->seek(0))
        return u"Failed to rewind stream"_s;

    if (ident == qint32(IdStudioHeader)) {
        auto error = loadStudioModel(data, sourceFile);
        if (!error.isEmpty())
            return error;
        const auto baseName = QFileInfo(sourceFile).completeBaseName();
        if (baseName.contains(u"gibs"_s, Qt::CaseInsensitive))
            return saveStudioGibs(outputFile, generatedFiles);
        return saveStudio(outputFile, generatedFiles);
    }
    if (ident == HlBspVersion || ident == Q1BspVersion) {
        auto error = loadBrushModel(stream, data, sourceFile);
        if (!error.isEmpty())
            return error;
        return saveBrush(outputFile, generatedFiles);
    }
    if (ident == qint32(idSpriteHeader)) {
        m_name = QFileInfo(sourceFile).completeBaseName();
        if (m_name.isEmpty())
            m_name = u"sprite"_s;
        loadSpriteModel(stream);
        return saveSprite(outputFile, generatedFiles);
    }
    return u"Unknown GoldSrc ident %1"_s.arg(ident);
}

QString ModFile::saveSprite(const QString &outputFile, QStringList *generatedFiles)
{
    const QFileInfo fileInfo(outputFile);
    const QDir outputDirectory = fileInfo.absoluteDir().absolutePath() + u"/sprites/"_s;
    if (!outputDirectory.exists()) {
        if (!outputDirectory.mkpath("."))
            return u"Failed to create directory: %1"_s.arg(outputDirectory.absolutePath());
    }

    QImage sprite(m_frames.size() * m_spriteHeader.bounds[0], m_spriteHeader.bounds[1], QImage::Format_RGBA8888);
    sprite.fill(Qt::transparent);
    QPainter painter(&sprite);

    for (int i = 0; i < m_frames.length(); ++i) {
        const auto &image = m_frames[i];
        painter.drawImage(i * m_spriteHeader.bounds[0], 0, image);
    }
    painter.end();

    const auto &outputFilePath = outputDirectory.absolutePath() + "/" + fileInfo.baseName() + u".png"_s;
    if (!sprite.save(outputFilePath, "png"))
        return u"File open error %1.png"_s.arg(fileInfo.baseName());

    if (generatedFiles)
        *generatedFiles << outputFilePath;

    return QString();
}

void ModFile::loadSpriteModel(QDataStream &stream)
{
    m_spriteHeader = {};
    m_palette.clear();
    m_frames.clear();

    stream >> m_spriteHeader.ident
        >> m_spriteHeader.version;

    if (m_spriteHeader.ident != qint32(idSpriteHeader)) {
        qWarning("%s is not a sprite", qPrintable(m_name));
        return;
    }

    if (m_spriteHeader.version == spriteVersionHl) {
        stream >> m_spriteHeader.type
            >> m_spriteHeader.texFormat
            >> m_spriteHeader.boundingRadius
            >> m_spriteHeader.bounds[0]
            >> m_spriteHeader.bounds[1]
            >> m_spriteHeader.numFrames
            >> m_spriteHeader.faceType
            >> m_spriteHeader.syncType;
    } else if (m_spriteHeader.version == spriteVersionQ1
               || m_spriteHeader.version == spriteVersion32) {
        float boundingRadius = 0;
        float beamLength = 0;
        stream >> m_spriteHeader.type
            >> boundingRadius
            >> m_spriteHeader.bounds[0]
            >> m_spriteHeader.bounds[1]
            >> m_spriteHeader.numFrames
            >> beamLength
            >> m_spriteHeader.syncType;
        m_spriteHeader.boundingRadius = qint32(boundingRadius);
        m_spriteHeader.texFormat = sprAdditive;
        m_spriteHeader.faceType = 0;
    } else {
        qWarning("%s has wrong version number (%d should be %d)", qPrintable(m_name),
                 m_spriteHeader.version, spriteVersionHl);
        return;
    }

    if (m_spriteHeader.numFrames < 1) {
        qWarning("loadSpriteModel: invalid # of frames: %d", m_spriteHeader.numFrames);
        return;
    }

    spriteLoadTextures(stream);
}

void ModFile::spriteLoadTextures(QDataStream &stream)
{
    m_palette.clear();
    m_frames.clear();

    if (m_spriteHeader.version == spriteVersionHl) {
        qint16 numi = 0;
        stream >> numi;
        if (numi < 0 || numi > 256) {
            qWarning("%s has wrong number of palette colors %d", qPrintable(m_name), numi);
            return;
        }

        const int palBytes = int(numi) * 3;
        m_palette.resize(palBytes);
        if (palBytes > 0 && stream.readRawData(m_palette.data(), palBytes) != palBytes) {
            qWarning("%s failed to read palette", qPrintable(m_name));
            return;
        }
    }

    for (qint32 i = 0; i < m_spriteHeader.numFrames; ++i) {
        qint32 frameType = 0;
        stream >> frameType;

        switch (frameType) {
        case frameSingle: {
            QImage frame;
            spriteLoadFrame(stream, frame);
            m_frames << frame;
            break;
        }
        case frameGroup:
        case frameAngled:
            spriteLoadGroup(stream);
            break;
        default:
            qWarning("spriteLoadTextures: unknown frame type %d", frameType);
            return;
        }
    }

    qDebug() << "parsed spr" << m_name
             << "version" << m_spriteHeader.version
             << "type" << m_spriteHeader.type
             << "texFormat" << m_spriteHeader.texFormat
             << "size" << m_spriteHeader.bounds[0] << "x" << m_spriteHeader.bounds[1]
             << "frames" << m_frames.size();
}

void ModFile::spriteLoadFrame(QDataStream &stream, QImage &frame)
{
    struct {
        qint32 origin[2];
        qint32 width;
        qint32 height;
    } pinFrame;

    stream >> pinFrame.origin[0]
        >> pinFrame.origin[1]
        >> pinFrame.width
        >> pinFrame.height;

    const int bytes = m_spriteHeader.version == spriteVersion32 ? 4 : 1;
    const qint32 size = pinFrame.width * pinFrame.height * bytes;

    QByteArray pixels;
    pixels.resize(size);
    stream.readRawData(pixels.data(), pixels.size());

    if (bytes == 4) {
        frame = QImage(reinterpret_cast<const quint8 *>(pixels.constData()),
                       pinFrame.width, pinFrame.height, QImage::Format_RGBA8888)
                    .copy();
        return;
    }

    frame = createTexture(pixels, pinFrame.width, pinFrame.height);
}

void ModFile::spriteLoadGroup(QDataStream &stream)
{
    qint32 numFrames = 0;
    stream >> numFrames;
    if (numFrames < 1) {
        qWarning("spriteLoadGroup: invalid # of frames: %d", numFrames);
        return;
    }

    for (qint32 i = 0; i < numFrames; ++i) {
        float interval = 0;
        stream >> interval;
        if (interval <= 0.0f)
            interval = 1.0f;
        Q_UNUSED(interval);
    }

    for (qint32 i = 0; i < numFrames; ++i) {
        QImage frame;
        spriteLoadFrame(stream, frame);
        m_frames << frame;
    }
}

QImage ModFile::createTexture(const QByteArray &pixels, int width, int height) const
{
    auto *imageData = new quint8[pixels.size() * 4];
    auto *out = reinterpret_cast<quint32 *>(imageData);
    const int palColors = qMin(256, m_palette.size() / 3);

    for (int i = 0; i < pixels.size(); ++i) {
        const quint8 index = quint8(pixels[i]);
        quint32 r = index;
        quint32 g = index;
        quint32 b = index;
        quint32 a = 255;

        if (m_spriteHeader.texFormat == sprIndexAlpha && palColors > 0) {
            const int last = (palColors - 1) * 3;
            r = quint8(m_palette[last]);
            g = quint8(m_palette[last + 1]);
            b = quint8(m_palette[last + 2]);
            a = index;
        } else if (palColors > 0 && int(index) < palColors) {
            const int pal = int(index) * 3;
            r = quint8(m_palette[pal]);
            g = quint8(m_palette[pal + 1]);
            b = quint8(m_palette[pal + 2]);
            if (m_spriteHeader.texFormat == sprAlphTest && index == 255)
                a = 0;
        }

        *out++ = r | (g << 8) | (b << 16) | (a << 24);
    }

    return QImage(imageData, width, height, QImage::Format_RGBA8888,
                  [](void *ptr) { delete[] reinterpret_cast<quint8 *>(ptr); });
}

QString ModFile::loadStudioModel(const QByteArray &buffer, const QString &sourceFile)
{
    m_sourceFile = sourceFile;
    m_modelData = buffer;

    QDataStream stream(&m_modelData, QIODevice::ReadOnly);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.setFloatingPointPrecision(QDataStream::SinglePrecision);

    auto error = loadHeader(stream, m_modelData.size(), &m_header);
    if (!error.isEmpty())
        return error;

    m_seqGroupCache.resize(qMax(1, m_header.numSeqGroups));
    m_seqGroupCache[0] = m_modelData;

    if (m_header.numTextures == 0) {
        error = loadTextureFile(sourceFile);
        if (!error.isEmpty())
            return error;
    } else {
        error = studioLoadTextures(stream, m_modelData, m_header);
        if (!error.isEmpty())
            return error;
        error = loadSkins(stream, m_modelData, m_header);
        if (!error.isEmpty())
            return error;
    }

    error = loadBones(stream);
    if (!error.isEmpty())
        return error;
    error = loadBoneControllers(stream);
    if (!error.isEmpty())
        return error;
    error = loadSeqGroups(stream);
    if (!error.isEmpty())
        return error;
    error = loadSequences(stream);
    if (!error.isEmpty())
        return error;
    error = loadBodyParts(stream);
    if (!error.isEmpty())
        return error;

    qDebug() << "parsed mdl" << m_header.name
             << "bones" << m_bones.size()
             << "seqs" << m_sequences.size()
             << "bodyparts" << m_bodyParts.size()
             << "textures" << m_textures.size()
             << "bodyvars" << studioBodyVariations();
    return {};
}

QString ModFile::loadHeader(QDataStream &stream, int dataSize, StudioHeader *header) const
{
    if (dataSize < StudioHeaderSize)
        return u"Studio header truncated"_s;

    stream >> *header;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read studio header"_s;
    if (header->ident != qint32(IdStudioHeader))
        return u"Incorrect IDST ident %1"_s.arg(header->ident);
    if (header->version != STUDIO_VERSION)
        return u"Unsupported studio version %1"_s.arg(header->version);
    if (header->length < StudioHeaderSize)
        return u"Invalid studio length %1"_s.arg(header->length);
    return {};
}

QString ModFile::studioTexName(const QString &modName) const
{
    const QFileInfo info(modName);
    const auto dir = info.absolutePath() + u"/"_s;
    const auto stem = info.completeBaseName();
    const auto upper = dir + stem + u"T.mdl"_s;
    if (QFileInfo::exists(upper))
        return upper;
    return dir + stem + u"t.mdl"_s;
}

QString ModFile::loadTextureFile(const QString &sourceFile)
{
    const auto path = studioTexName(sourceFile);
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly))
        return u"Failed to open texture file: %1"_s.arg(path);

    auto data = file.readAll();
    QDataStream stream(&data, QIODevice::ReadOnly);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.setFloatingPointPrecision(QDataStream::SinglePrecision);

    StudioHeader textureHeader;
    auto error = loadHeader(stream, data.size(), &textureHeader);
    if (!error.isEmpty())
        return error;
    if (textureHeader.numTextures <= 0)
        return u"No textures in %1"_s.arg(path);

    m_header.numTextures = textureHeader.numTextures;
    m_header.numSkinRef = textureHeader.numSkinRef;
    m_header.numSkinFamilies = textureHeader.numSkinFamilies;
    m_header.textureIndex = textureHeader.textureIndex;
    m_header.textureDataIndex = textureHeader.textureDataIndex;
    m_header.skinIndex = textureHeader.skinIndex;

    error = studioLoadTextures(stream, data, textureHeader);
    if (!error.isEmpty())
        return error;
    return loadSkins(stream, data, textureHeader);
}

QString ModFile::studioLoadTextures(QDataStream &stream, const QByteArray &buffer,
                                     const StudioHeader &header)
{
    if (header.numTextures < 0 || header.numTextures > MAXSTUDIOSKINS)
        return u"Invalid texture count %1"_s.arg(header.numTextures);

    auto error = seekTable(stream, header.textureIndex, header.numTextures, StudioTextureSize,
                           buffer.size(), u"texture"_s);
    if (!error.isEmpty())
        return error;

    m_textures.resize(header.numTextures);
    for (auto &texture : m_textures)
        stream >> texture;

    for (auto &texture : m_textures) {
        if (texture.width <= 0 || texture.height <= 0)
            return u"Invalid texture size %1x%2"_s.arg(texture.width).arg(texture.height);

        const int pixelCount = texture.width * texture.height;
        if (texture.index < 0
            || qint64(texture.index) + pixelCount + StudioPaletteSize > buffer.size()) {
            return u"Texture data out of range"_s;
        }

        texture.pixels = buffer.mid(texture.index, pixelCount);
        texture.palette = buffer.mid(texture.index + pixelCount, StudioPaletteSize);
    }
    return {};
}

QString ModFile::loadBones(QDataStream &stream)
{
    if (m_header.numBones < 0 || m_header.numBones > MAXSTUDIOBONES)
        return u"Invalid bone count %1"_s.arg(m_header.numBones);

    auto error = seekTable(stream, m_header.boneIndex, m_header.numBones, StudioBoneSize,
                           m_modelData.size(), u"bone"_s);
    if (!error.isEmpty())
        return error;

    m_bones.resize(m_header.numBones);
    for (auto &bone : m_bones)
        stream >> bone;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read bones"_s;
    return {};
}

QString ModFile::loadBoneControllers(QDataStream &stream)
{
    if (m_header.numBoneControllers < 0 || m_header.numBoneControllers > MAXSTUDIOCONTROLLERS)
        return u"Invalid bone controller count %1"_s.arg(m_header.numBoneControllers);

    auto error = seekTable(stream, m_header.boneControllerIndex, m_header.numBoneControllers,
                           StudioBoneControllerSize, m_modelData.size(), u"bone controller"_s);
    if (!error.isEmpty())
        return error;

    m_boneControllers.resize(m_header.numBoneControllers);
    for (auto &controller : m_boneControllers)
        stream >> controller;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read bone controllers"_s;
    return {};
}

QString ModFile::loadSeqGroups(QDataStream &stream)
{
    if (m_header.numSeqGroups < 0 || m_header.numSeqGroups > MAXSTUDIOGROUPS)
        return u"Invalid seqgroup count %1"_s.arg(m_header.numSeqGroups);

    auto error = seekTable(stream, m_header.seqGroupIndex, m_header.numSeqGroups, StudioSeqGroupSize,
                           m_modelData.size(), u"seqgroup"_s);
    if (!error.isEmpty())
        return error;

    m_seqGroups.resize(m_header.numSeqGroups);
    for (auto &group : m_seqGroups)
        stream >> group;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read seqgroups"_s;
    return {};
}

QString ModFile::loadSequences(QDataStream &stream)
{
    if (m_header.numSeq < 0 || m_header.numSeq > MAXSTUDIOSEQUENCES)
        return u"Invalid sequence count %1"_s.arg(m_header.numSeq);

    auto error = seekTable(stream, m_header.seqIndex, m_header.numSeq, StudioSequenceSize,
                           m_modelData.size(), u"sequence"_s);
    if (!error.isEmpty())
        return error;

    m_sequences.resize(m_header.numSeq);
    for (auto &sequence : m_sequences)
        stream >> sequence;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read sequences"_s;

    for (auto &sequence : m_sequences) {
        error = seekTable(stream, sequence.eventIndex, sequence.numEvents, StudioEventSize,
                          m_modelData.size(), u"event"_s);
        if (!error.isEmpty())
            return error;

        sequence.events.resize(sequence.numEvents);
        for (auto &event : sequence.events) {
            qint32 unused = 0;
            char options[StudioEventOptionsSize + 1];
            stream >> event.frame >> event.event >> unused;
            if (stream.readRawData(options, StudioEventOptionsSize) != StudioEventOptionsSize)
                return u"Failed to read events"_s;
            options[StudioEventOptionsSize] = '\0';
            event.options = QString::fromLatin1(options);
        }
        if (stream.status() != QDataStream::Ok)
            return u"Failed to read events"_s;
    }
    return {};
}

QString ModFile::loadBodyParts(QDataStream &stream)
{
    if (m_header.numBodyParts < 0 || m_header.numBodyParts > MAXSTUDIOBODYPARTS)
        return u"Invalid body part count %1"_s.arg(m_header.numBodyParts);

    auto error = seekTable(stream, m_header.bodyPartIndex, m_header.numBodyParts, StudioBodyPartSize,
                           m_modelData.size(), u"body part"_s);
    if (!error.isEmpty())
        return error;

    m_bodyParts.resize(m_header.numBodyParts);
    for (auto &bodyPart : m_bodyParts)
        stream >> bodyPart;

    for (auto &bodyPart : m_bodyParts) {
        if (bodyPart.numModels < 0 || bodyPart.numModels > MAXSTUDIOMODELS)
            return u"Invalid submodel count %1"_s.arg(bodyPart.numModels);

        error = seekTable(stream, bodyPart.modelIndex, bodyPart.numModels, StudioSubModelSize,
                          m_modelData.size(), u"submodel"_s);
        if (!error.isEmpty())
            return error;

        bodyPart.models.resize(bodyPart.numModels);
        for (auto &model : bodyPart.models)
            stream >> model;

        for (auto &model : bodyPart.models) {
            error = checkTable(model.vertIndex, model.numVerts, int(sizeof(float) * 3),
                               m_modelData.size(), u"vertex"_s);
            if (!error.isEmpty())
                return error;
            error = checkTable(model.normIndex, model.numNorms, int(sizeof(float) * 3),
                               m_modelData.size(), u"normal"_s);
            if (!error.isEmpty())
                return error;
            error = checkTable(model.vertInfoIndex, model.numVerts, 1, m_modelData.size(),
                               u"vertex bone"_s);
            if (!error.isEmpty())
                return error;
            error = checkTable(model.normInfoIndex, model.numNorms, 1, m_modelData.size(),
                               u"normal bone"_s);
            if (!error.isEmpty())
                return error;

            if (!stream.device()->seek(model.vertIndex))
                return u"Failed to seek vertices"_s;
            model.vertices.resize(model.numVerts);
            for (auto &vertex : model.vertices)
                stream >> vertex;

            if (!stream.device()->seek(model.normIndex))
                return u"Failed to seek normals"_s;
            model.normals.resize(model.numNorms);
            for (auto &normal : model.normals)
                stream >> normal;

            if (!stream.device()->seek(model.vertInfoIndex))
                return u"Failed to seek vertex bones"_s;
            model.vertexBones.resize(model.numVerts);
            if (stream.readRawData(reinterpret_cast<char *>(model.vertexBones.data()),
                                   model.numVerts)
                != model.numVerts) {
                return u"Failed to read vertex bones"_s;
            }

            if (!stream.device()->seek(model.normInfoIndex))
                return u"Failed to seek normal bones"_s;
            model.normalBones.resize(model.numNorms);
            if (stream.readRawData(reinterpret_cast<char *>(model.normalBones.data()),
                                   model.numNorms)
                != model.numNorms) {
                return u"Failed to read normal bones"_s;
            }

            if (model.numMesh < 0 || model.numMesh > MAXSTUDIOMESHES)
                return u"Invalid mesh count %1"_s.arg(model.numMesh);

            error = seekTable(stream, model.meshIndex, model.numMesh, StudioMeshSize,
                              m_modelData.size(), u"mesh"_s);
            if (!error.isEmpty())
                return error;

            model.meshes.resize(model.numMesh);
            for (auto &mesh : model.meshes)
                stream >> mesh;

            for (auto &mesh : model.meshes) {
                if (mesh.triIndex < 0 || mesh.triIndex >= m_modelData.size())
                    return u"Mesh triangle index out of range"_s;
                if (!stream.device()->seek(mesh.triIndex))
                    return u"Failed to seek mesh triangles"_s;

                while (true) {
                    qint16 count = 0;
                    stream >> count;
                    if (stream.status() != QDataStream::Ok)
                        return u"Failed to read mesh triangle commands"_s;
                    if (count == 0)
                        break;

                    const bool fan = count < 0;
                    const int vertCount = fan ? -count : count;
                    if (vertCount < 3)
                        return u"Invalid mesh triangle command count"_s;

                    QVector<StudioTriVert> verts(vertCount);
                    for (auto &vert : verts) {
                        stream >> vert;
                        if (vert.vertexIndex < 0 || vert.vertexIndex >= model.vertices.size())
                            return u"Mesh vertex index out of range"_s;
                        if (vert.normalIndex < 0 || vert.normalIndex >= model.normals.size())
                            return u"Mesh normal index out of range"_s;
                    }

                    const auto addTriangle = [&mesh](const StudioTriVert &a, const StudioTriVert &b,
                                                     const StudioTriVert &c) {
                        if (a.vertexIndex == b.vertexIndex || a.vertexIndex == c.vertexIndex
                            || b.vertexIndex == c.vertexIndex)
                            return;
                        mesh.triangles << a << b << c;
                    };

                    if (fan) {
                        for (int n = 1; n + 1 < vertCount; ++n)
                            addTriangle(verts[0], verts[n], verts[n + 1]);
                    } else {
                        for (int n = 0; n + 2 < vertCount; ++n) {
                            if (n % 2 == 0)
                                addTriangle(verts[n], verts[n + 1], verts[n + 2]);
                            else
                                addTriangle(verts[n], verts[n + 2], verts[n + 1]);
                        }
                    }
                }
            }
        }
    }
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read body parts"_s;
    return {};
}

QString ModFile::loadSkins(QDataStream &stream, const QByteArray &buffer, const StudioHeader &header)
{
    const int count = header.numSkinFamilies * header.numSkinRef;
    auto error = seekTable(stream, header.skinIndex, count, int(sizeof(qint16)), buffer.size(),
                           u"skin"_s);
    if (!error.isEmpty())
        return error;
    if (count <= 0)
        return {};

    m_skinRefs.resize(count);
    for (auto &ref : m_skinRefs)
        stream >> ref;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read skins"_s;
    return {};
}

QString ModFile::studioGetAnim(const StudioSequence &sequence, const QByteArray **blob,
                               int *animBase)
{
    if (sequence.seqGroup == 0) {
        *blob = &m_modelData;
        *animBase = sequence.animIndex;
        return {};
    }
    if (sequence.seqGroup < 0 || sequence.seqGroup >= MAXSTUDIOGROUPS)
        return u"Sequence %1 has invalid seqgroup %2"_s.arg(sequence.label).arg(sequence.seqGroup);

    if (sequence.seqGroup >= m_seqGroupCache.size())
        m_seqGroupCache.resize(sequence.seqGroup + 1);

    if (m_seqGroupCache[sequence.seqGroup].isEmpty()) {
        const QFileInfo info(m_sourceFile);
        const auto path = info.absolutePath() + u"/"_s + info.completeBaseName()
            + u"%1%2.mdl"_s.arg(sequence.seqGroup / 10).arg(sequence.seqGroup % 10);
        QFile file(path);
        if (!file.open(QIODevice::ReadOnly))
            return u"Failed to open sequence file: %1"_s.arg(path);
        auto data = file.readAll();
        if (data.size() < 4)
            return u"Sequence file too small: %1"_s.arg(path);
        qint32 ident = 0;
        QDataStream stream(&data, QIODevice::ReadOnly);
        stream.setByteOrder(QDataStream::LittleEndian);
        stream.setFloatingPointPrecision(QDataStream::SinglePrecision);
        stream >> ident;
        if (ident != qint32(IdSeqGrpHeader))
            return u"Sequence file is corrupted: %1"_s.arg(path);
        m_seqGroupCache[sequence.seqGroup] = std::move(data);
    }

    *blob = &m_seqGroupCache[sequence.seqGroup];
    *animBase = sequence.animIndex;
    return {};
}

void ModFile::studioCalcBoneAdj(const quint8 *controller, float *adj) const
{
    for (int j = 0; j < m_boneControllers.size(); ++j) {
        const auto &boneController = m_boneControllers[j];
        const int i = boneController.index;
        if (i == STUDIO_MOUTH || i >= MAXSTUDIOCONTROLLERS)
            continue;

        float value = 0;
        if (boneController.type & STUDIO_RLOOP) {
            value = controller[i] * (360.0f / 256.0f) + boneController.start;
        } else {
            value = controller[i] / 255.0f;
            value = qBound(0.0f, value, 1.0f);
            value = (1.0f - value) * boneController.start + value * boneController.end;
        }

        switch (boneController.type & STUDIO_TYPES) {
        case STUDIO_XR:
        case STUDIO_YR:
        case STUDIO_ZR:
            adj[j] = value * (3.14159265f / 180.0f);
            break;
        case STUDIO_X:
        case STUDIO_Y:
        case STUDIO_Z:
            adj[j] = value;
            break;
        default:
            break;
        }
    }
}

void ModFile::studioCalcBones(int frame, float s, const StudioBone &bone, const QByteArray &blob,
                               int animBase, const float *adj, QVector3D *pos, float *quat) const
{
    float v1[6] = {};
    float v2[6] = {};
    const int max = quat ? 6 : 3;

    quint16 offsets[6] = {};
    if (animBase >= 0 && animBase + StudioAnimSize <= blob.size()) {
        for (int i = 0; i < 6; ++i)
            offsets[i] = quint16(readI16LE(blob, animBase + i * 2));
    }

    for (int i = 0; i < max; ++i) {
        float fadj = 0;
        if (bone.boneController[i] >= 0 && adj)
            fadj = adj[bone.boneController[i]];

        if (offsets[i] == 0) {
            v1[i] = v2[i] = bone.value[i] + fadj;
            continue;
        }

        int cursor = animBase + int(offsets[i]);
        int j = frame;
        auto valid = readU8(blob, cursor);
        auto total = readU8(blob, cursor + 1);
        if (total < valid)
            j = 0;
        while (total <= j) {
            j -= total;
            cursor += (int(valid) + 1) * 2;
            valid = readU8(blob, cursor);
            total = readU8(blob, cursor + 1);
            if (total < valid)
                j = 0;
        }

        if (valid > j) {
            v1[i] = readI16LE(blob, cursor + (j + 1) * 2);
            if (valid > j + 1)
                v2[i] = readI16LE(blob, cursor + (j + 2) * 2);
            else if (total > j + 1)
                v2[i] = v1[i];
            else
                v2[i] = readI16LE(blob, cursor + (int(valid) + 2) * 2);
        } else {
            v1[i] = readI16LE(blob, cursor + int(valid) * 2);
            if (total > j + 1)
                v2[i] = v1[i];
            else
                v2[i] = readI16LE(blob, cursor + (int(valid) + 2) * 2);
        }

        v1[i] = bone.value[i] + v1[i] * bone.scale[i] + fadj;
        v2[i] = bone.value[i] + v2[i] * bone.scale[i] + fadj;
    }

    float out[3] = {};
    if (v1[0] != v2[0] || v1[1] != v2[1] || v1[2] != v2[2])
        vectorLerp(v1, s, v2, out);
    else
        std::memcpy(out, v1, sizeof(out));
    *pos = QVector3D(out[0], out[1], out[2]);

    if (!quat)
        return;
    if (v1[3] != v2[3] || v1[4] != v2[4] || v1[5] != v2[5]) {
        float q1[4] = {};
        float q2[4] = {};
        studioAngleQuaternion(v1 + 3, q1);
        studioAngleQuaternion(v2 + 3, q2);
        quaternionSlerp(q1, q2, s, quat);
    } else {
        studioAngleQuaternion(v1 + 3, quat);
    }
}

QString ModFile::studioCalcRotations(const StudioSequence &sequence, float f,
                                      const quint8 *controller, QVector<QVector3D> *positions,
                                      QVector<QVector3D> *angles)
{
    if (f > sequence.numFrames - 1)
        f = 0;
    else if (f < -0.01f)
        f = -0.01f;

    const int frame = int(f);
    const float s = f - float(frame);
    float adj[MAXSTUDIOCONTROLLERS] = {};
    studioCalcBoneAdj(controller, adj);

    const QByteArray *blob = nullptr;
    int animBase = 0;
    auto error = studioGetAnim(sequence, &blob, &animBase);
    if (!error.isEmpty())
        return error;

    const int animCount = sequence.numBlends * m_bones.size();
    error = checkTable(animBase, animCount, StudioAnimSize, blob->size(), u"animation"_s);
    if (!error.isEmpty())
        return error;

    positions->resize(m_bones.size());
    if (angles)
        angles->resize(m_bones.size());

    for (int i = m_bones.size() - 1; i >= 0; --i) {
        float quat[4] = {};
        studioCalcBones(frame, s, m_bones[i], *blob, animBase + i * StudioAnimSize, adj,
                        &(*positions)[i], angles ? quat : nullptr);
        if (angles)
            (*angles)[i] = QVector3D(quat[0], quat[1], quat[2]);
    }

    if (sequence.motionType & STUDIO_X)
        (*positions)[sequence.motionBone][0] = 0;
    if (sequence.motionType & STUDIO_Y)
        (*positions)[sequence.motionBone][1] = 0;
    if (sequence.motionType & STUDIO_Z)
        (*positions)[sequence.motionBone][2] = 0;
    return {};
}

int ModFile::studioBodyVariations() const
{
    int count = 1;
    for (const auto &bodyPart : std::as_const(m_bodyParts))
        count *= qMax(1, bodyPart.numModels);
    return count;
}

int ModFile::studioTextureIndex(const StudioMesh &mesh) const
{
    if (mesh.skinRef < 0)
        return 0;
    if (m_header.numSkinRef > 0 && mesh.skinRef < m_header.numSkinRef && !m_skinRefs.isEmpty())
        return m_skinRefs[mesh.skinRef];
    return mesh.skinRef;
}

QImage ModFile::createStudioImage(const StudioTexture &texture) const
{
    const int pixelCount = texture.width * texture.height;
    auto *imageData = new quint8[pixelCount * 4];
    auto *out = reinterpret_cast<quint32 *>(imageData);
    const bool masked = texture.flags & STUDIO_NF_MASKED;

    for (int i = 0; i < pixelCount; ++i) {
        const auto index = quint8(texture.pixels[i]);
        const int pal = int(index) * 3;
        if (masked && index == 255) {
            *out++ = 0;
            continue;
        }
        const quint32 r = quint8(texture.palette[pal]);
        const quint32 g = quint8(texture.palette[pal + 1]);
        const quint32 b = quint8(texture.palette[pal + 2]);
        *out++ = r | (g << 8) | (b << 16) | (255u << 24);
    }

    QImage img(imageData, texture.width, texture.height, QImage::Format_RGBA8888,
               [](void *ptr) { delete[] reinterpret_cast<quint8 *>(ptr); });

    const int scaledWidth = nextPowerOfTwo(texture.width);
    const int scaledHeight = nextPowerOfTwo(texture.height);
    if (scaledWidth != texture.width || scaledHeight != texture.height)
        img = img.scaled(scaledWidth, scaledHeight, Qt::IgnoreAspectRatio, Qt::SmoothTransformation);

    return img;
}

QString ModFile::saveStudioTextures(const QDir &outputDirectory, QStringList *textureFiles,
                                     QStringList *generatedFiles)
{
    const QDir imagesDirectory = outputDirectory.absolutePath() + u"/images"_s;
    if (!imagesDirectory.exists() && !imagesDirectory.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(imagesDirectory.absolutePath());

    QHash<QString, int> usedNames;
    textureFiles->resize(m_textures.size());

    for (int i = 0; i < m_textures.size(); ++i) {
        QString stem = textureBaseName(m_textures[i].name);
        stem.replace(u'{', u'_');
        const auto fileName = uniqueName(stem, &usedNames) + u".png"_s;
        const auto outputFilePath = imagesDirectory.absoluteFilePath(fileName);
        const auto image = createStudioImage(m_textures[i]);
        if (!image.save(outputFilePath, "png"))
            return u"Could not save texture: %1"_s.arg(outputFilePath);

        (*textureFiles)[i] = u"images/%1"_s.arg(fileName);
        if (generatedFiles)
            *generatedFiles << outputFilePath;
    }

    return {};
}

static QString exportStudioGltf(const aiScene *scene, const QString &path, QStringList *generatedFiles)
{
    try {
        Assimp::Exporter exporter;
        const auto result = exporter.Export(scene, "gltf2", path.toStdString(), aiProcess_FlipWindingOrder);
        if (result != AI_SUCCESS || !QFileInfo::exists(path)) {
            const auto exporterError = QString::fromUtf8(exporter.GetErrorString());
            if (!exporterError.isEmpty())
                qDebug() << "studio gltf2 failed" << exporterError;
            return u"Model export error."_s;
        }
    } catch (DeadlyErrorBase &ex) {
        qDebug() << "studio gltf2 DeadlyErrorBase" << ex.what();
        return u"Model export error."_s;
    }

    if (generatedFiles) {
        *generatedFiles << path;
        const auto binPath = QFileInfo(path).absolutePath() + u"/"_s + QFileInfo(path).completeBaseName() + u".bin"_s;
        if (QFileInfo::exists(binPath))
            *generatedFiles << binPath;
    }
    return {};
}

QString ModFile::saveStudio(const QString &outputFile, QStringList *generatedFiles)
{
    const QFileInfo fileInfo(outputFile);
    m_name = fileInfo.completeBaseName();
    if (m_name.isEmpty())
        m_name = u"model"_s;

    const QDir outputDirectory = fileInfo.absoluteDir().absolutePath() + u"/"_s + m_name;
    if (!outputDirectory.exists() && !outputDirectory.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(outputDirectory.absolutePath());

    QStringList textureFiles;
    auto error = saveStudioTextures(outputDirectory, &textureFiles, generatedFiles);
    if (!error.isEmpty())
        return error;

    for (const auto &sequence : std::as_const(m_sequences)) {
        if (sequence.numBlends <= 0 || sequence.numFrames <= 0)
            continue;
        const QByteArray *blob = nullptr;
        int animBase = 0;
        error = studioGetAnim(sequence, &blob, &animBase);
        if (!error.isEmpty())
            return error;
        error = checkTable(animBase, sequence.numBlends * m_bones.size(), StudioAnimSize,
                           blob->size(), u"animation"_s);
        if (!error.isEmpty())
            return error;
    }

    QHash<QString, int> usedBoneNames;
    QStringList boneNames;
    boneNames.reserve(m_bones.size());
    for (int i = 0; i < m_bones.size(); ++i)
        boneNames << uniqueName(m_bones[i].name.isEmpty() ? u"bone_%1"_s.arg(i) : m_bones[i].name,
                                &usedBoneNames);

    QString rootName = m_name;
    for (const auto &boneName : std::as_const(boneNames)) {
        if (boneName.compare(m_name, Qt::CaseInsensitive) == 0) {
            rootName = m_name + u"_model"_s;
            break;
        }
    }

    const QMatrix4x4 rotateYup = quakeToQtMatrix();
    const aiMatrix4x4 rotateYupAi = studioToAiMatrix(rotateYup);
    aiVector3D yupPosition;
    aiQuaternion yupRotation;
    rotateYupAi.DecomposeNoScaling(yupRotation, yupPosition);
    Q_UNUSED(yupPosition);

    QVector<StudioMat3x4> bindLocal(m_bones.size());
    QVector<StudioMat3x4> bindWorld(m_bones.size());
    for (int i = 0; i < m_bones.size(); ++i) {
        const auto &bone = m_bones[i];
        if (bone.parent >= i)
            return u"Invalid bone parent order"_s;

        studioBoneMatrix(bone.value, bone.value + 3, &bindLocal[i]);
        if (bone.parent < 0)
            bindWorld[i] = bindLocal[i];
        else
            studioConcatTransforms(bindWorld[bone.parent], bindLocal[i], &bindWorld[i]);
    }

    const auto bindWorldAi = studioExportedBindWorld(m_bones, bindLocal, rotateYupAi);

    QVector<aiMatrix4x4> restWorldAi = bindWorldAi;
    if (!m_sequences.isEmpty() && m_sequences[0].numBlends > 0 && m_sequences[0].numFrames > 0) {
        const QByteArray *blob = nullptr;
        int animBase = 0;
        if (studioGetAnim(m_sequences[0], &blob, &animBase).isEmpty()) {
            restWorldAi.resize(m_bones.size());
            for (int i = 0; i < m_bones.size(); ++i) {
                QVector3D position;
                float quat[4] = {};
                studioCalcBones(0, 0, m_bones[i], *blob, animBase + i * StudioAnimSize, nullptr,
                                &position, quat);
                position *= StudioToMeters;
                const aiQuaternion rotation(quat[3], quat[0], quat[1], quat[2]);
                aiMatrix4x4 localAi(rotation.GetMatrix());
                localAi.a4 = position.x();
                localAi.b4 = position.y();
                localAi.c4 = position.z();
                if (m_bones[i].parent < 0)
                    restWorldAi[i] = rotateYupAi * localAi;
                else
                    restWorldAi[i] = restWorldAi[m_bones[i].parent] * localAi;
            }
        }
    }

    QVector<aiMesh *> meshes;
    QVector<aiMaterial *> materials;
    QVector<int> materialOfTexture(m_textures.size(), -1);

    // "blank" submodels have no node
    QVector<QPair<QString, QVector<unsigned>>> meshNodes;
    QJsonArray bodyPartJson;
    for (const auto &bodyPart : std::as_const(m_bodyParts)) {
        QJsonArray submodelJson;
        for (int submodel = 0; submodel < bodyPart.models.size(); ++submodel) {
            const StudioSubModel *model = &bodyPart.models[submodel];
            if (model->name.startsWith(u"blank"_s)) {
                submodelJson.append(QString());
                continue;
            }
            const auto nodeName = u"%1_%2"_s.arg(bodyPart.name).arg(submodel);
            submodelJson.append(nodeName);
            meshNodes.append({nodeName, {}});

            for (int meshIndex = 0; meshIndex < model->meshes.size(); ++meshIndex) {
                const auto &studioMesh = model->meshes[meshIndex];
                if (studioMesh.triangles.size() < 3)
                    continue;

                const int textureIndex = studioTextureIndex(studioMesh);
                const StudioTexture *texture =
                    (textureIndex >= 0 && textureIndex < m_textures.size()) ? &m_textures[textureIndex]
                                                                            : nullptr;
                const float sScale = texture && texture->width > 0 ? 1.0f / float(texture->width) : 1.0f;
                const float tScale =
                    texture && texture->height > 0 ? 1.0f / float(texture->height) : 1.0f;

                auto *mesh = new aiMesh();
                mesh->mName.Set((bodyPart.name + u"_"_s + model->name + u"_"_s
                                 + QString::number(meshes.size()))
                                    .toStdString());
                mesh->mPrimitiveTypes = aiPrimitiveType_TRIANGLE;
                mesh->mNumVertices = unsigned(studioMesh.triangles.size());
                mesh->mVertices = new aiVector3D[mesh->mNumVertices];
                mesh->mNormals = new aiVector3D[mesh->mNumVertices];
                mesh->mTextureCoords[0] = new aiVector3D[mesh->mNumVertices];
                mesh->mNumUVComponents[0] = 2;
                mesh->mNumFaces = mesh->mNumVertices / 3;
                mesh->mFaces = new aiFace[mesh->mNumFaces];

                QVector<QVector<aiVertexWeight>> boneWeights;
                if (!m_bones.isEmpty())
                    boneWeights.resize(m_bones.size());

                for (unsigned int v = 0; v < mesh->mNumVertices; ++v) {
                    const auto &triVert = studioMesh.triangles[int(v)];
                    const int bone =
                        (triVert.vertexIndex >= 0 && triVert.vertexIndex < model->vertexBones.size())
                        ? int(model->vertexBones[triVert.vertexIndex])
                        : 0;
                    QVector3D position =
                        (triVert.vertexIndex >= 0 && triVert.vertexIndex < model->vertices.size()
                         && bone >= 0 && bone < bindWorld.size())
                        ? studioVectorTransform(model->vertices[triVert.vertexIndex], bindWorld[bone])
                        : QVector3D();
                    position = rotateYup.map(position * StudioToMeters);
                    QVector3D normal;
                    if (triVert.normalIndex >= 0 && triVert.normalIndex < model->normals.size()
                        && bone >= 0 && bone < bindWorld.size()) {
                        normal = rotateYup.mapVector(
                            studioVectorRotate(model->normals[triVert.normalIndex], bindWorld[bone]));
                        normal.normalize();
                    }

                    mesh->mVertices[v] = aiVector3D(position.x(), position.y(), position.z());
                    mesh->mNormals[v] = aiVector3D(normal.x(), normal.y(), normal.z());
                    mesh->mTextureCoords[0][v] =
                        aiVector3D(triVert.s * sScale, 1.0f - triVert.t * tScale, 0);

                    if (!boneWeights.isEmpty() && bone >= 0 && bone < boneWeights.size())
                        boneWeights[bone] << aiVertexWeight(v, 1.0f);
                }

                for (unsigned int f = 0; f < mesh->mNumFaces; ++f) {
                    mesh->mFaces[f].mNumIndices = 3;
                    mesh->mFaces[f].mIndices = new unsigned[3]{f * 3, f * 3 + 1, f * 3 + 2};
                }

                if (!boneWeights.isEmpty())
                    addStudioMeshBones(mesh, boneWeights, boneNames, bindWorldAi);

                if (textureIndex >= 0 && textureIndex < materialOfTexture.size()) {
                    if (materialOfTexture[textureIndex] < 0) {
                        auto *material = new aiMaterial();
                        const auto matName = texture ? textureBaseName(texture->name) : u"material"_s;
                        aiString name;
                        name.Set(matName.toStdString());
                        material->AddProperty(&name, AI_MATKEY_NAME);
                        if (textureIndex < textureFiles.size()) {
                            name.Set(textureFiles[textureIndex].toStdString());
                            material->AddProperty(&name, AI_MATKEY_TEXTURE_DIFFUSE(0));
                        }
                        materialOfTexture[textureIndex] = materials.size();
                        materials.push_back(material);
                    }
                    mesh->mMaterialIndex = unsigned(materialOfTexture[textureIndex]);
                }

                meshNodes.last().second << unsigned(meshes.size());
                meshes.push_back(mesh);
            }
        }
        QJsonObject bodyPartObject;
        bodyPartObject.insert(u"name"_s, bodyPart.name);
        bodyPartObject.insert(u"models"_s, submodelJson);
        bodyPartJson.append(bodyPartObject);
    }

    QJsonArray skinJson;
    for (int family = 1; family < m_header.numSkinFamilies; ++family) {
        QJsonArray swaps;
        for (int ref = 0; ref < m_header.numSkinRef; ++ref) {
            const int from = m_skinRefs[ref];
            const int to = m_skinRefs[family * m_header.numSkinRef + ref];
            if (from == to || from >= textureFiles.size() || to >= textureFiles.size())
                continue;
            QJsonObject swap;
            swap.insert(u"from"_s, QFileInfo(textureFiles[from]).fileName());
            swap.insert(u"to"_s, QFileInfo(textureFiles[to]).fileName());
            swaps.append(swap);
        }
        skinJson.append(swaps);
    }

    auto *scene = new aiScene();
    scene->mName.Set(m_name.toStdString());
    scene->mRootNode = new aiNode();
    scene->mRootNode->mName.Set(rootName.toStdString());

    QVector<aiNode *> rootChildren;
    for (const auto &[nodeName, nodeMeshes] : std::as_const(meshNodes)) {
        if (nodeMeshes.isEmpty())
            continue;
        auto *meshNode = new aiNode();
        meshNode->mName.Set(nodeName.toStdString());
        meshNode->mNumMeshes = unsigned(nodeMeshes.size());
        meshNode->mMeshes = new unsigned[meshNode->mNumMeshes];
        for (unsigned int i = 0; i < meshNode->mNumMeshes; ++i)
            meshNode->mMeshes[i] = nodeMeshes[int(i)];
        rootChildren << meshNode;
    }

    QVector<aiAnimation *> animations;
    if (!m_bones.isEmpty()) {
        const auto boneNodes = createStudioBoneNodes(m_bones, boneNames, restWorldAi);
        auto *armatureNode = new aiNode();
        armatureNode->mName.Set("Armature");
        setNodeChildren(armatureNode, studioRootBoneNodes(m_bones, boneNodes));
        rootChildren << armatureNode;

        constexpr double clipGapSeconds = 0.001;
        constexpr double timelineFps = 1000.0;

        struct ClipExport {
            int animBase = 0;
            double start = 0;
            double end = 0;
        };

        QJsonArray sequenceJson;
        QHash<QString, int> usedAnimNames;
        usedAnimNames[rootName] = 1;
        usedAnimNames[u"Armature"_s] = 1;
        for (const auto &boneName : std::as_const(boneNames))
            usedAnimNames[boneName] = 1;
        for (const auto &sequence : std::as_const(m_sequences)) {
            if (sequence.numBlends <= 0 || sequence.numFrames <= 0)
                continue;

            const QByteArray *blob = nullptr;
            int animBase = 0;
            studioGetAnim(sequence, &blob, &animBase);

            const float fps = sequence.fps > 0 ? sequence.fps : 30.0f;
            const double duration =
                sequence.numFrames > 1 ? (sequence.numFrames - 1) / double(fps) : 0;
            QVector<ClipExport> clips;
            double cursor = 0;
            for (int blend = 0; blend < sequence.numBlends; ++blend) {
                clips.push_back({animBase + blend * int(m_bones.size()) * StudioAnimSize, cursor,
                                 cursor + duration});
                cursor += duration + clipGapSeconds;
            }
            const int totalKeys = int(clips.size()) * (sequence.numFrames + 1);

            const auto animName = uniqueAnimName(sequence.label, &usedAnimNames);
            auto *animation = new aiAnimation();
            animation->mName.Set(animName.toStdString());
            animation->mTicksPerSecond = 1.0;
            animation->mDuration = qRound(clips.last().end * timelineFps) / timelineFps;
            animation->mNumChannels = unsigned(m_bones.size());
            animation->mChannels = new aiNodeAnim *[animation->mNumChannels];

            for (int bone = 0; bone < m_bones.size(); ++bone) {
                auto *channel = new aiNodeAnim();
                channel->mNodeName.Set(boneNames[bone].toStdString());
                channel->mNumPositionKeys = unsigned(totalKeys);
                channel->mNumRotationKeys = unsigned(totalKeys);
                channel->mNumScalingKeys = unsigned(totalKeys);
                channel->mPositionKeys = new aiVectorKey[channel->mNumPositionKeys];
                channel->mRotationKeys = new aiQuatKey[channel->mNumRotationKeys];
                channel->mScalingKeys = new aiVectorKey[channel->mNumScalingKeys];

                int key = 0;
                for (const auto &clip : std::as_const(clips)) {
                    const int boneAnimBase = clip.animBase + bone * StudioAnimSize;
                    for (int frame = 0; frame < sequence.numFrames; ++frame) {
                        QVector3D position;
                        float quat[4] = {};
                        studioCalcBones(frame, 0, m_bones[bone], *blob, boneAnimBase, nullptr,
                                        &position, quat);
                        if (bone == sequence.motionBone) {
                            if (sequence.motionType & STUDIO_X)
                                position[0] = 0;
                            if (sequence.motionType & STUDIO_Y)
                                position[1] = 0;
                            if (sequence.motionType & STUDIO_Z)
                                position[2] = 0;
                        }
                        position *= StudioToMeters;
                        aiQuaternion rotation(quat[3], quat[0], quat[1], quat[2]);
                        if (m_bones[bone].parent < 0) {
                            position = rotateYup.map(position);
                            rotation = yupRotation * rotation;
                        }

                        const double time = clip.start + frame / double(fps);
                        channel->mPositionKeys[key].mTime = time;
                        channel->mPositionKeys[key].mValue =
                            aiVector3D(position.x(), position.y(), position.z());
                        channel->mRotationKeys[key].mTime = time;
                        channel->mRotationKeys[key].mValue = rotation;
                        channel->mScalingKeys[key].mTime = time;
                        channel->mScalingKeys[key].mValue = aiVector3D(1, 1, 1);
                        ++key;
                    }

                    const auto &prevPos = channel->mPositionKeys[key - 1];
                    const auto &prevRot = channel->mRotationKeys[key - 1];
                    const double holdTime = std::max(
                        prevPos.mTime, qRound(clip.end * timelineFps) / timelineFps);
                    channel->mPositionKeys[key].mTime = holdTime;
                    channel->mPositionKeys[key].mValue = prevPos.mValue;
                    channel->mPositionKeys[key].mValue.x +=
                        qMax(qAbs(prevPos.mValue.x), 1.0f) * 2.0e-5f;
                    channel->mRotationKeys[key].mTime = holdTime;
                    channel->mRotationKeys[key].mValue = prevRot.mValue;
                    channel->mRotationKeys[key].mValue.x += 2.0e-4f;
                    channel->mRotationKeys[key].mValue.Normalize();
                    channel->mScalingKeys[key].mTime = holdTime;
                    channel->mScalingKeys[key].mValue = aiVector3D(1, 1, 1);
                    ++key;
                }

                animation->mChannels[bone] = channel;
            }

            animations << animation;

            QJsonObject object;
            object.insert(u"name"_s, animName);
            object.insert(u"index"_s, sequenceJson.size());
            object.insert(u"startFrame"_s, 0);
            object.insert(u"endFrame"_s, qRound(clips.first().end * timelineFps));
            object.insert(u"loop"_s, bool(sequence.flags & STUDIO_LOOPING));
            object.insert(u"fps"_s, sequence.fps);
            object.insert(u"numFrames"_s, sequence.numFrames);
            object.insert(u"activity"_s, sequence.activity);
            object.insert(u"actweight"_s, sequence.actWeight);
            QJsonArray events;
            for (const auto &event : std::as_const(sequence.events)) {
                QJsonObject eventObject;
                eventObject.insert(u"frame"_s, event.frame);
                eventObject.insert(u"event"_s, event.event);
                eventObject.insert(u"options"_s, event.options);
                events.append(eventObject);
            }
            object.insert(u"events"_s, events);
            QJsonArray movement;
            movement.append(sequence.linearMovement.x());
            movement.append(sequence.linearMovement.y());
            movement.append(sequence.linearMovement.z());
            object.insert(u"linearMovement"_s, movement);
            if (sequence.numBlends > 1) {
                QJsonArray blends;
                for (int b = 1; b < clips.size(); ++b) {
                    QJsonObject blendObject;
                    blendObject.insert(u"startFrame"_s, qRound(clips[b].start * timelineFps));
                    blendObject.insert(u"endFrame"_s, qRound(clips[b].end * timelineFps));
                    blends.append(blendObject);
                }
                object.insert(u"blends"_s, blends);
                object.insert(u"blendType"_s, QJsonArray{sequence.blendType[0], sequence.blendType[1]});
                object.insert(u"blendStart"_s, QJsonArray{sequence.blendStart[0], sequence.blendStart[1]});
                object.insert(u"blendEnd"_s, QJsonArray{sequence.blendEnd[0], sequence.blendEnd[1]});
            }
            sequenceJson.append(object);
        }

        if (!sequenceJson.isEmpty()) {
            QJsonObject root;
            root.insert(u"gap"_s, clipGapSeconds);
            root.insert(u"timelineFps"_s, timelineFps);
            root.insert(u"sequences"_s, sequenceJson);
            root.insert(u"bodyParts"_s, bodyPartJson);
            root.insert(u"skins"_s, skinJson);
            const auto jsonPath = outputDirectory.absoluteFilePath(m_name + u".sequences.json"_s);
            QFile jsonFile(jsonPath);
            if (jsonFile.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
                jsonFile.write(QJsonDocument(root).toJson(QJsonDocument::Indented));
                jsonFile.close();
                if (generatedFiles)
                    *generatedFiles << jsonPath;
            }
        }
    }

    setNodeChildren(scene->mRootNode, rootChildren);

    scene->mNumMeshes = unsigned(meshes.size());
    if (!meshes.isEmpty()) {
        scene->mMeshes = new aiMesh *[scene->mNumMeshes];
        for (unsigned int i = 0; i < scene->mNumMeshes; ++i)
            scene->mMeshes[i] = meshes[i];
    }

    if (materials.isEmpty()) {
        auto *material = new aiMaterial();
        aiString name;
        name.Set("default");
        material->AddProperty(&name, AI_MATKEY_NAME);
        materials.push_back(material);
    }
    scene->mNumMaterials = unsigned(materials.size());
    scene->mMaterials = new aiMaterial *[scene->mNumMaterials];
    for (unsigned int i = 0; i < scene->mNumMaterials; ++i)
        scene->mMaterials[i] = materials[i];

    if (!animations.isEmpty()) {
        scene->mNumAnimations = 1;
        scene->mAnimations = new aiAnimation *[1];
        scene->mAnimations[0] = animations.first();
    }

    auto errorString = exportStudioGltf(scene, outputDirectory.absoluteFilePath(m_name + u".gltf"_s),
                                        generatedFiles);

    delete[] scene->mAnimations;
    scene->mAnimations = nullptr;
    scene->mNumAnimations = 0;
    delete scene;

    if (animations.isEmpty())
        return errorString;
    if (!errorString.isEmpty()) {
        qDeleteAll(animations);
        return errorString;
    }

    auto *animationScene = new aiScene();
    const auto animationName = m_name + u"_animations"_s;
    animationScene->mName.Set(animationName.toStdString());
    animationScene->mRootNode = new aiNode();
    animationScene->mRootNode->mName.Set(rootName.toStdString());
    auto *armatureNode = new aiNode();
    armatureNode->mName.Set("Armature");
    setNodeChildren(armatureNode,
                    studioRootBoneNodes(m_bones, createStudioBoneNodes(m_bones, boneNames, restWorldAi)));
    setNodeChildren(animationScene->mRootNode, {armatureNode});

    auto *material = new aiMaterial();
    aiString materialName;
    materialName.Set("default");
    material->AddProperty(&materialName, AI_MATKEY_NAME);
    animationScene->mNumMaterials = 1;
    animationScene->mMaterials = new aiMaterial *[1];
    animationScene->mMaterials[0] = material;

    animationScene->mNumAnimations = unsigned(animations.size());
    animationScene->mAnimations = new aiAnimation *[animationScene->mNumAnimations];
    for (int i = 0; i < animations.size(); ++i)
        animationScene->mAnimations[i] = animations[i];

    errorString = exportStudioGltf(animationScene, outputDirectory.absoluteFilePath(animationName + u".gltf"_s),
                                   generatedFiles);
    delete animationScene;
    return errorString;
}

QString ModFile::saveStudioGibs(const QString &outputFile, QStringList *generatedFiles)
{
    const QFileInfo fileInfo(outputFile);
    m_name = fileInfo.completeBaseName();
    if (m_name.isEmpty())
        m_name = u"gibs"_s;

    const QDir outputDirectory = fileInfo.absoluteDir().absolutePath() + u"/"_s + m_name;
    if (!outputDirectory.exists() && !outputDirectory.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(outputDirectory.absolutePath());

    QStringList textureFiles;
    auto error = saveStudioTextures(outputDirectory, &textureFiles, generatedFiles);
    if (!error.isEmpty())
        return error;

    QVector<StudioMat3x4> bindLocal(m_bones.size());
    QVector<StudioMat3x4> bindWorld(m_bones.size());
    for (int i = 0; i < m_bones.size(); ++i) {
        const auto &bone = m_bones[i];
        if (bone.parent >= i)
            return u"Invalid bone parent order"_s;
        studioBoneMatrix(bone.value, bone.value + 3, &bindLocal[i]);
        if (bone.parent < 0)
            bindWorld[i] = bindLocal[i];
        else
            studioConcatTransforms(bindWorld[bone.parent], bindLocal[i], &bindWorld[i]);
    }

    const QMatrix4x4 rotateYup = quakeToQtMatrix();
    QVector<aiMesh *> meshes;
    QVector<aiMaterial *> materials;
    QVector<int> materialOfTexture(m_textures.size(), -1);

    for (const auto &bodyPart : std::as_const(m_bodyParts)) {
        for (const auto &model : bodyPart.models) {
            if (model.name.startsWith(u"blank"_s))
                continue;

            for (int meshIndex = 0; meshIndex < model.meshes.size(); ++meshIndex) {
                const auto &studioMesh = model.meshes[meshIndex];
                if (studioMesh.triangles.size() < 3)
                    continue;

                const int textureIndex = studioTextureIndex(studioMesh);
                const StudioTexture *texture =
                    (textureIndex >= 0 && textureIndex < m_textures.size())
                    ? &m_textures[textureIndex]
                    : nullptr;
                const float sScale = texture && texture->width > 0 ? 1.0f / float(texture->width) : 1.0f;
                const float tScale =
                    texture && texture->height > 0 ? 1.0f / float(texture->height) : 1.0f;

                auto *mesh = new aiMesh();
                mesh->mName.Set((model.name.isEmpty() ? u"shard"_s : model.name).toStdString());
                mesh->mPrimitiveTypes = aiPrimitiveType_TRIANGLE;
                mesh->mNumVertices = unsigned(studioMesh.triangles.size());
                mesh->mVertices = new aiVector3D[mesh->mNumVertices];
                mesh->mNormals = new aiVector3D[mesh->mNumVertices];
                mesh->mTextureCoords[0] = new aiVector3D[mesh->mNumVertices];
                mesh->mNumUVComponents[0] = 2;
                mesh->mNumFaces = mesh->mNumVertices / 3;
                mesh->mFaces = new aiFace[mesh->mNumFaces];

                for (unsigned int v = 0; v < mesh->mNumVertices; ++v) {
                    const auto &triVert = studioMesh.triangles[int(v)];
                    const int bone =
                        (triVert.vertexIndex >= 0 && triVert.vertexIndex < model.vertexBones.size())
                        ? int(model.vertexBones[triVert.vertexIndex])
                        : 0;
                    QVector3D position;
                    if (triVert.vertexIndex >= 0 && triVert.vertexIndex < model.vertices.size()) {
                        const auto &src = model.vertices[triVert.vertexIndex];
                        position = (bone >= 0 && bone < bindWorld.size())
                            ? studioVectorTransform(src, bindWorld[bone])
                            : src;
                    }
                    position = rotateYup.map(position * StudioToMeters);
                    QVector3D normal;
                    if (triVert.normalIndex >= 0 && triVert.normalIndex < model.normals.size()) {
                        const auto &srcN = model.normals[triVert.normalIndex];
                        normal = (bone >= 0 && bone < bindWorld.size())
                            ? studioVectorRotate(srcN, bindWorld[bone])
                            : srcN;
                        normal = rotateYup.mapVector(normal);
                        normal.normalize();
                    }
                    mesh->mVertices[v] = aiVector3D(position.x(), position.y(), position.z());
                    mesh->mNormals[v] = aiVector3D(normal.x(), normal.y(), normal.z());
                    mesh->mTextureCoords[0][v] =
                        aiVector3D(triVert.s * sScale, 1.0f - triVert.t * tScale, 0);
                }

                for (unsigned int f = 0; f < mesh->mNumFaces; ++f) {
                    mesh->mFaces[f].mNumIndices = 3;
                    mesh->mFaces[f].mIndices = new unsigned[3]{f * 3, f * 3 + 1, f * 3 + 2};
                }

                if (textureIndex >= 0 && textureIndex < materialOfTexture.size()) {
                    if (materialOfTexture[textureIndex] < 0) {
                        auto *material = new aiMaterial();
                        const auto matName = texture ? textureBaseName(texture->name) : u"material"_s;
                        aiString name;
                        name.Set(matName.toStdString());
                        material->AddProperty(&name, AI_MATKEY_NAME);
                        if (textureIndex < textureFiles.size()) {
                            name.Set(textureFiles[textureIndex].toStdString());
                            material->AddProperty(&name, AI_MATKEY_TEXTURE_DIFFUSE(0));
                        }
                        materialOfTexture[textureIndex] = materials.size();
                        materials.push_back(material);
                    }
                    mesh->mMaterialIndex = unsigned(materialOfTexture[textureIndex]);
                }

                meshes.push_back(mesh);
            }
        }
    }

    auto *scene = new aiScene();
    scene->mName.Set(m_name.toStdString());
    scene->mRootNode = new aiNode();
    scene->mRootNode->mName.Set(m_name.toStdString());

    QVector<aiNode *> rootChildren;
    for (int i = 0; i < meshes.size(); ++i) {
        auto *meshNode = new aiNode();
        meshNode->mName = meshes[i]->mName;
        meshNode->mNumMeshes = 1;
        meshNode->mMeshes = new unsigned[1]{unsigned(i)};
        rootChildren << meshNode;
    }
    setNodeChildren(scene->mRootNode, rootChildren);

    scene->mNumMeshes = unsigned(meshes.size());
    if (!meshes.isEmpty()) {
        scene->mMeshes = new aiMesh *[scene->mNumMeshes];
        for (unsigned int i = 0; i < scene->mNumMeshes; ++i)
            scene->mMeshes[i] = meshes[i];
    }

    if (materials.isEmpty()) {
        auto *material = new aiMaterial();
        aiString name;
        name.Set("default");
        material->AddProperty(&name, AI_MATKEY_NAME);
        materials.push_back(material);
    }
    scene->mNumMaterials = unsigned(materials.size());
    scene->mMaterials = new aiMaterial *[scene->mNumMaterials];
    for (unsigned int i = 0; i < scene->mNumMaterials; ++i)
        scene->mMaterials[i] = materials[i];

    const auto outputFilePath = outputDirectory.absoluteFilePath(m_name + u".gltf"_s);
    QString errorString;
    try {
        Assimp::Exporter exporter;
        const auto result = exporter.Export(scene, "gltf2", outputFilePath.toStdString(),
                                            aiProcess_FlipWindingOrder);
        if (result != AI_SUCCESS || !QFileInfo::exists(outputFilePath)) {
            errorString = u"Model export error."_s;
            const auto exporterError = QString::fromUtf8(exporter.GetErrorString());
            if (!exporterError.isEmpty())
                qDebug() << "studio gibs gltf2 failed" << exporterError;
        } else if (generatedFiles) {
            *generatedFiles << outputFilePath;
            const auto binPath = outputDirectory.absoluteFilePath(m_name + u".bin"_s);
            if (QFileInfo::exists(binPath))
                *generatedFiles << binPath;
        }
    } catch (DeadlyErrorBase &ex) {
        errorString = u"Model export error."_s;
        qDebug() << "studio gibs gltf2 DeadlyErrorBase" << ex.what();
    }

    delete scene;
    return errorString;
}

QString ModFile::loadBrushModel(QDataStream &stream, const QByteArray &data,
                                const QString &sourceFile)
{
    m_sourceFile = sourceFile;
    m_name = QFileInfo(sourceFile).completeBaseName();
    if (m_name.isEmpty())
        m_name = u"map"_s;

    if (data.size() < 4 + HeaderLumps * 8)
        return u"BSP header truncated"_s;

    stream >> m_bspVersion;
    if (m_bspVersion != HlBspVersion && m_bspVersion != Q1BspVersion)
        return u"Unsupported BSP version %1"_s.arg(m_bspVersion);

    for (int i = 0; i < HeaderLumps; ++i)
        stream >> m_lumps[i];
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read BSP header"_s;

    if (m_bspVersion == HlBspVersion
        && !lumpLooksLikeEntities(data, m_lumps[LumpEntities])
        && lumpLooksLikeEntities(data, m_lumps[LumpPlanes])) {
        const auto entities = m_lumps[LumpEntities];
        m_lumps[LumpEntities] = m_lumps[LumpPlanes];
        m_lumps[LumpPlanes] = entities;
        qDebug() << "blue shift entity/plane lumps swapped";
    }

    auto error = loadEntities(stream, m_lumps[LumpEntities], data);
    if (!error.isEmpty())
        return error;
    error = loadPlanes(stream, m_lumps[LumpPlanes]);
    if (!error.isEmpty())
        return error;
    error = loadVertexes(stream, m_lumps[LumpVertexes]);
    if (!error.isEmpty())
        return error;
    error = loadEdges(stream, m_lumps[LumpEdges]);
    if (!error.isEmpty())
        return error;
    error = loadSurfEdges(stream, m_lumps[LumpSurfEdges]);
    if (!error.isEmpty())
        return error;
    error = loadTextures(stream, m_lumps[LumpTextures], data, sourceFile);
    if (!error.isEmpty())
        return error;
    error = loadTexInfo(stream, m_lumps[LumpTexInfo]);
    if (!error.isEmpty())
        return error;
    error = loadLighting(stream, m_lumps[LumpLighting]);
    if (!error.isEmpty())
        return error;
    error = loadFaces(stream, m_lumps[LumpFaces]);
    if (!error.isEmpty())
        return error;
    error = loadLeafs(stream, m_lumps[LumpLeafs]);
    if (!error.isEmpty())
        return error;
    error = loadNodes(stream, m_lumps[LumpNodes]);
    if (!error.isEmpty())
        return error;
    error = loadClipNodes(stream, m_lumps[LumpClipNodes]);
    if (!error.isEmpty())
        return error;
    makeHull0();
    error = loadModels(stream, m_lumps[LumpModels]);
    if (!error.isEmpty())
        return error;

    for (auto &model : m_models) {
        model.hull0 = m_hull0;
        model.hull0.firstclipnode = model.headNode[0];
        if (isTriggerSubModel(model))
            continue;

        QVector<aiPlane> planes;
        planes.push_back(aiPlane(-1, 0, 0, -(model.mins.x() - 1)));
        planes.push_back(aiPlane(0, -1, 0, -(model.mins.y() - 1)));
        planes.push_back(aiPlane(0, 0, -1, -(model.mins.z() - 1)));
        planes.push_back(aiPlane(1, 0, 0, model.maxs.x() + 1));
        planes.push_back(aiPlane(0, 1, 0, model.maxs.y() + 1));
        planes.push_back(aiPlane(0, 0, 1, model.maxs.z() + 1));
        calculateHullShapes(&model.hull0, model.hull0.firstclipnode, planes);
    }

    buildLightmaps();

    qDebug() << "parsed bsp" << m_name
             << "version" << m_bspVersion
             << "models" << m_models.size()
             << "faces" << m_faces.size()
             << "textures" << m_mapTextures.size()
             << "wads" << m_wadNames;
    return {};
}

QString ModFile::loadEntities(QDataStream &stream, const Lump &lump, const QByteArray &data)
{
    if (lump.size < 0 || lump.offset < 0 || qint64(lump.offset) + lump.size > data.size())
        return u"Entities lump out of range"_s;
    if (!stream.device()->seek(lump.offset))
        return u"Failed to seek entities"_s;

    QByteArray bytes(lump.size, Qt::Uninitialized);
    if (lump.size > 0 && stream.readRawData(bytes.data(), lump.size) != lump.size)
        return u"Failed to read entities"_s;
    const auto nul = bytes.indexOf('\0');
    if (nul >= 0)
        bytes.truncate(nul);
    m_entitiesString = QString::fromLatin1(bytes);
    m_wadNames = parseWadList(m_entitiesString);
    return {};
}

QString ModFile::loadPlanes(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 20)
        return u"Funny plane lump size"_s;
    const int count = lump.size / 20;
    auto error = seekTable(stream, lump.offset, count, 20, stream.device()->size(), u"plane"_s);
    if (!error.isEmpty())
        return error;

    m_planes.resize(count);
    for (auto &plane : m_planes)
        stream >> plane;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read planes"_s;
    return {};
}

QString ModFile::loadVertexes(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 12)
        return u"Funny vertex lump size"_s;
    const int count = lump.size / 12;
    auto error = seekTable(stream, lump.offset, count, 12, stream.device()->size(), u"vertex"_s);
    if (!error.isEmpty())
        return error;

    m_vertexes.resize(count);
    for (auto &vertex : m_vertexes)
        stream >> vertex;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read vertexes"_s;
    return {};
}

QString ModFile::loadEdges(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 4)
        return u"Funny edge lump size"_s;
    const int count = lump.size / 4;
    auto error = seekTable(stream, lump.offset, count, 4, stream.device()->size(), u"edge"_s);
    if (!error.isEmpty())
        return error;

    m_edges.resize(count);
    for (auto &edge : m_edges)
        stream >> edge;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read edges"_s;
    return {};
}

QString ModFile::loadSurfEdges(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 4)
        return u"Funny surfedge lump size"_s;
    const int count = lump.size / 4;
    auto error = seekTable(stream, lump.offset, count, 4, stream.device()->size(), u"surfedge"_s);
    if (!error.isEmpty())
        return error;

    m_surfEdges.resize(count);
    for (auto &edge : m_surfEdges)
        stream >> edge;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read surfedges"_s;
    return {};
}

QString ModFile::loadWads(const QString &sourceFile)
{
    QStringList searchDirs;
    const QFileInfo info(sourceFile);
    searchDirs << info.absolutePath();
    const auto parent = QFileInfo(info.absolutePath()).absolutePath();
    if (!parent.isEmpty() && parent != info.absolutePath())
        searchDirs << parent;

    QStringList paths;
    for (const auto &wadName : std::as_const(m_wadNames)) {
        for (const auto &dir : std::as_const(searchDirs)) {
            const auto path = QDir(dir).absoluteFilePath(wadName);
            if (QFileInfo::exists(path) && !paths.contains(path))
                paths << path;
        }
    }
    for (const auto &dir : std::as_const(searchDirs)) {
        const auto extras = QDir(dir).entryList({u"*.wad"_s}, QDir::Files);
        for (const auto &fileName : extras) {
            const auto path = QDir(dir).absoluteFilePath(fileName);
            if (!paths.contains(path))
                paths << path;
        }
    }

    m_wads.clear();
    for (const auto &path : std::as_const(paths)) {
        WadFile wad;
        const auto error = wad.load(path);
        if (!error.isEmpty()) {
            qWarning() << "skip wad" << path << error;
            continue;
        }
        m_wads << wad;
    }
    return {};
}

QString ModFile::loadTextures(QDataStream &stream, const Lump &lump, const QByteArray &data,
                             const QString &sourceFile)
{
    if (lump.size == 0) {
        qWarning() << "no textures in bsp file";
        return {};
    }
    if (lump.offset < 0 || qint64(lump.offset) + lump.size > data.size())
        return u"Texture lump out of range"_s;
    if (!stream.device()->seek(lump.offset))
        return u"Failed to seek textures"_s;

    qint32 numMipTex = 0;
    stream >> numMipTex;
    if (numMipTex < 0)
        return u"Invalid miptex count"_s;
    if (qint64(lump.offset) + 4 + qint64(numMipTex) * 4 > data.size())
        return u"Miptex offset table out of range"_s;

    QVector<qint32> dataofs(numMipTex);
    for (auto &ofs : dataofs)
        stream >> ofs;

    auto error = loadWads(sourceFile);
    if (!error.isEmpty())
        return error;

    m_mapTextures.resize(numMipTex);
    for (int i = 0; i < numMipTex; ++i) {
        auto &texture = m_mapTextures[i];
        if (dataofs[i] < 0) {
            texture.name = u"missing_%1"_s.arg(i);
            texture.width = 16;
            texture.height = 16;
            QImage placeholder(16, 16, QImage::Format_RGBA8888);
            placeholder.fill(QColor(255, 0, 255));
            texture.image = placeholder;
            continue;
        }

        Mip mip;
        QImage image = mip.createImage(data, lump.offset + dataofs[i], &error);
        if (!error.isEmpty())
            return error;
        if (mip.offsets()[0] == 0) {
            for (int w = m_wads.size() - 1; w >= 0; --w) {
                if (m_wads[w].findTexture(mip.name(), &mip, &image))
                    break;
            }
        }
        texture.name = mip.name();
        texture.width = qint32(mip.width());
        texture.height = qint32(mip.height());
        if (!image.isNull())
            texture.image = image;
        if (texture.image.isNull()) {
            QImage placeholder(16, 16, QImage::Format_RGBA8888);
            placeholder.fill(QColor(255, 0, 255));
            texture.image = placeholder;
            if (texture.width <= 0)
                texture.width = 16;
            if (texture.height <= 0)
                texture.height = 16;
            qWarning() << "missing texture" << texture.name;
        }
    }
    return {};
}

QString ModFile::loadTexInfo(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 40)
        return u"Funny texinfo lump size"_s;
    const int count = lump.size / 40;
    auto error = seekTable(stream, lump.offset, count, 40, stream.device()->size(), u"texinfo"_s);
    if (!error.isEmpty())
        return error;

    m_texInfos.resize(count);
    for (auto &texInfo : m_texInfos)
        stream >> texInfo;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read texinfo"_s;
    return {};
}

QString ModFile::loadLighting(QDataStream &stream, const Lump &lump)
{
    if (lump.size < 0 || lump.offset < 0)
        return u"Lighting lump out of range"_s;
    if (lump.size == 0)
        return {};
    if (qint64(lump.offset) + lump.size > stream.device()->size())
        return u"Lighting lump out of range"_s;
    if (!stream.device()->seek(lump.offset))
        return u"Failed to seek lighting"_s;

    QByteArray raw(lump.size, Qt::Uninitialized);
    if (stream.readRawData(raw.data(), lump.size) != lump.size)
        return u"Failed to read lighting"_s;

    if (m_bspVersion == HlBspVersion) {
        m_lightData = std::move(raw);
        return {};
    }

    m_lightData.resize(lump.size * 3);
    for (int i = 0; i < lump.size; ++i) {
        const quint8 value = quint8(raw[i]);
        m_lightData[i * 3 + 0] = char(value);
        m_lightData[i * 3 + 1] = char(value);
        m_lightData[i * 3 + 2] = char(value);
    }
    return {};
}

QString ModFile::loadFaces(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 20)
        return u"Funny face lump size"_s;
    const int count = lump.size / 20;
    auto error = seekTable(stream, lump.offset, count, 20, stream.device()->size(), u"face"_s);
    if (!error.isEmpty())
        return error;

    m_faces.resize(count);
    for (auto &face : m_faces) {
        stream >> face;
        calculateSurfaceExtents(&face);
        if (face.lightOfs < 0 || m_lightData.isEmpty()) {
            face.samples = nullptr;
            continue;
        }
        const qsizetype offset = m_bspVersion == HlBspVersion ? face.lightOfs : qsizetype(face.lightOfs) * 3;
        if (offset >= m_lightData.size()) {
            face.samples = nullptr;
            continue;
        }
        face.samples = reinterpret_cast<const quint8 *>(m_lightData.constData()) + offset;
    }
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read faces"_s;
    return {};
}

QString ModFile::loadLeafs(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 28)
        return u"Funny leaf lump size"_s;
    const int count = lump.size / 28;
    auto error = seekTable(stream, lump.offset, count, 28, stream.device()->size(), u"leaf"_s);
    if (!error.isEmpty())
        return error;

    m_leafs.resize(count);
    for (auto &leaf : m_leafs) {
        qint32 contents = 0;
        qint32 visofs = 0;
        qint16 mins[3] = {};
        qint16 maxs[3] = {};
        quint16 firstMarkSurface = 0;
        quint16 numMarkSurfaces = 0;
        quint8 ambient[4] = {};
        stream >> contents >> visofs
            >> mins[0] >> mins[1] >> mins[2]
            >> maxs[0] >> maxs[1] >> maxs[2]
            >> firstMarkSurface >> numMarkSurfaces
            >> ambient[0] >> ambient[1] >> ambient[2] >> ambient[3];
        Q_UNUSED(visofs);
        Q_UNUSED(firstMarkSurface);
        Q_UNUSED(numMarkSurfaces);
        leaf.contents = static_cast<Contents>(contents);
        leaf.mins = QVector3D(mins[0], mins[1], mins[2]);
        leaf.maxs = QVector3D(maxs[0], maxs[1], maxs[2]);
        leaf.parent = nullptr;
    }
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read leafs"_s;
    return {};
}

QString ModFile::loadNodes(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 24)
        return u"Funny node lump size"_s;
    const int count = lump.size / 24;
    if (count > 0 && m_leafs.isEmpty())
        return u"Nodes without leafs"_s;
    auto error = seekTable(stream, lump.offset, count, 24, stream.device()->size(), u"node"_s);
    if (!error.isEmpty())
        return error;

    m_nodes.resize(count);
    for (int i = 0; i < count; ++i) {
        qint32 planenum = 0;
        qint16 children[2] = {};
        qint16 mins[3] = {};
        qint16 maxs[3] = {};
        quint16 firstFace = 0;
        quint16 numFaces = 0;
        stream >> planenum >> children[0] >> children[1]
            >> mins[0] >> mins[1] >> mins[2]
            >> maxs[0] >> maxs[1] >> maxs[2]
            >> firstFace >> numFaces;
        Q_UNUSED(firstFace);
        Q_UNUSED(numFaces);

        Node out;
        out.contents = static_cast<Contents>(0);
        out.parent = nullptr;
        out.mins = QVector3D(mins[0], mins[1], mins[2]);
        out.maxs = QVector3D(maxs[0], maxs[1], maxs[2]);
        if (planenum < 0 || planenum >= m_planes.size())
            return u"Node planenum out of range"_s;
        out.plane = m_planes.data() + planenum;

        for (int j = 0; j < 2; ++j) {
            const qint16 child = children[j];
            if (child >= 0) {
                if (child >= m_nodes.size())
                    return u"Node child out of range"_s;
                out.children[j] = m_nodes.data() + child;
            } else {
                const int leafIndex = -1 - child;
                if (leafIndex < 0 || leafIndex >= m_leafs.size())
                    out.children[j] = reinterpret_cast<Node *>(m_leafs.data());
                else
                    out.children[j] = reinterpret_cast<Node *>(m_leafs.data() + leafIndex);
            }
        }

        m_nodes[i] = out;
    }
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read nodes"_s;
    return {};
}

QString ModFile::loadClipNodes(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 8)
        return u"Funny clipnode lump size"_s;
    const int count = lump.size / 8;
    auto error = seekTable(stream, lump.offset, count, 8, stream.device()->size(), u"clipnode"_s);
    if (!error.isEmpty())
        return error;
    m_clipNodes.resize(count);
    for (auto &node : m_clipNodes) {
        qint16 front = 0;
        qint16 back = 0;
        stream >> node.planenum >> front >> back;
        if (node.planenum < 0 || node.planenum >= m_planes.size())
            return u"Clipnode plane out of range"_s;
        node.children[0] = front;
        node.children[1] = back;
        if (front >= count || back >= count)
            return u"Clipnode child out of range"_s;
    }
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read clipnodes"_s;
    return {};
}

void ModFile::makeHull0()
{
    m_hull0ClipNodes.resize(m_nodes.size());
    m_hull0.lastclipnode = m_hull0ClipNodes.size() - 1;
    m_hull0.clipnodes = m_hull0ClipNodes.data();
    m_hull0.planes = m_planes.data();

    for (int i = 0; i < m_hull0ClipNodes.size(); ++i) {
        const Node &node = m_nodes[i];
        ClipNode &out = m_hull0ClipNodes[i];
        out.planenum = int(node.plane - m_planes.data());
        for (int j = 0; j < 2; ++j) {
            const Node *child = node.children[j];
            if (static_cast<qint32>(child->contents) < 0)
                out.children[j] = static_cast<qint32>(child->contents);
            else
                out.children[j] = int(child - m_nodes.data());
        }
    }
}

bool ModFile::isTriggerSubModel(const SubModel &model) const
{
    const int lastFace = model.firstFace + model.numFaces;
    for (int f = model.firstFace; f < lastFace; ++f) {
        if (f < 0 || f >= m_faces.size())
            continue;
        const auto &face = m_faces[f];
        if (face.texInfo < 0 || face.texInfo >= m_texInfos.size())
            continue;
        const auto miptex = m_texInfos[face.texInfo].miptex;
        if (miptex < 0 || miptex >= m_mapTextures.size())
            continue;
        return isTriggerTexture(m_mapTextures[miptex].name);
    }
    return false;
}

void ModFile::calculateHullShapes(Hull *hull, int nodeNum, QVector<aiPlane> &planes, bool emptyOnly)
{
    if (nodeNum < 0) {
        if ((nodeNum == static_cast<int>(Contents::Empty)) == emptyOnly) {
            const auto &points = compute_convex_mesh_points(planes);
            if (points.size() < 3)
                return;

            QVector<Point_3> vertexes;
            for (const auto &p : std::as_const(points))
                vertexes.push_back(Point_3(p.x, p.y, p.z));

            Polyhedron polyhedron;
            CGAL::convex_hull_3(vertexes.begin(), vertexes.end(), polyhedron);

            const auto contents = static_cast<Contents>(nodeNum);
            if (emptyOnly)
                hull->subsets[0].push_back(polyhedron);
            else if (contents == Contents::Lava)
                hull->subsets[1].push_back(polyhedron);
            else if (contents == Contents::Slime)
                hull->subsets[2].push_back(polyhedron);
            else if (contents == Contents::Water
                     || contents == Contents::Current0
                     || contents == Contents::Current90
                     || contents == Contents::Current180
                     || contents == Contents::Current270
                     || contents == Contents::CurrentUp
                     || contents == Contents::CurrentDown)
                hull->subsets[3].push_back(polyhedron);
            else if (contents == Contents::Sky)
                hull->subsets[4].push_back(polyhedron);
            else if (contents == Contents::Solid || contents == Contents::Ladder
                     || contents == Contents::Clip)
                hull->subsets[0].push_back(polyhedron);
        }
        return;
    }

    if (!hull->clipnodes || nodeNum > hull->lastclipnode)
        return;

    const ClipNode &node = hull->clipnodes[nodeNum];
    if (node.planenum < 0 || node.planenum >= m_planes.size())
        return;
    const Plane plane = hull->planes[node.planenum];

    planes.push_back(aiPlane(-plane.normal.x(), -plane.normal.y(), -plane.normal.z(), -plane.dist));
    calculateHullShapes(hull, node.children[0], planes, emptyOnly);
    planes.pop_back();

    planes.push_back(aiPlane(plane.normal.x(), plane.normal.y(), plane.normal.z(), plane.dist));
    calculateHullShapes(hull, node.children[1], planes, emptyOnly);
    planes.pop_back();
}

QString ModFile::loadModels(QDataStream &stream, const Lump &lump)
{
    if (lump.size % 64)
        return u"Funny model lump size"_s;
    const int count = lump.size / 64;
    auto error = seekTable(stream, lump.offset, count, 64, stream.device()->size(), u"model"_s);
    if (!error.isEmpty())
        return error;

    m_models.resize(count);
    for (auto &model : m_models)
        stream >> model;
    if (stream.status() != QDataStream::Ok)
        return u"Failed to read models"_s;
    return {};
}

void ModFile::calculateSurfaceExtents(Face *face) const
{
    if (!face || face->texInfo < 0 || face->texInfo >= m_texInfos.size())
        return;

    float mins[2] = {std::numeric_limits<float>::max(), std::numeric_limits<float>::max()};
    float maxs[2] = {-std::numeric_limits<float>::max(), -std::numeric_limits<float>::max()};
    const auto &tex = m_texInfos[face->texInfo];

    for (int i = 0; i < face->numEdges; ++i) {
        const auto position = faceVertex(m_vertexes, m_edges, m_surfEdges, face->firstEdge + i);
        for (int j = 0; j < 2; ++j) {
            const float val = position.x() * tex.vecs[j][0]
                + position.y() * tex.vecs[j][1]
                + position.z() * tex.vecs[j][2]
                + tex.vecs[j][3];
            mins[j] = std::min(mins[j], val);
            maxs[j] = std::max(maxs[j], val);
        }
    }

    for (int i = 0; i < 2; ++i) {
        const int bmins = int(std::floor(mins[i] / float(LM_SAMPLE_SIZE)));
        const int bmaxs = int(std::ceil(maxs[i] / float(LM_SAMPLE_SIZE)));
        face->texturemins[i] = qint16(bmins * LM_SAMPLE_SIZE);
        face->extents[i] = qint16((bmaxs - bmins) * LM_SAMPLE_SIZE);
    }
}

void ModFile::allocBlock(int w, int h, int *x, int *y)
{
    qint32 best = LMBLOCK_HEIGHT;
    *x = 0;
    *y = 0;

    for (int i = 0; i < LMBLOCK_WIDTH - w; ++i) {
        qint32 best2 = 0;
        qint32 j = 0;
        for (j = 0; j < w; ++j) {
            if (m_allocated[i + j] >= best)
                break;
            if (m_allocated[i + j] > best2)
                best2 = m_allocated[i + j];
        }
        if (j == w) {
            *x = i;
            *y = best = best2;
        }
    }

    if (best + h > LMBLOCK_HEIGHT)
        qWarning("AllocBlock: full");

    for (int i = 0; i < w; ++i)
        m_allocated[*x + i] = best + h;
}

void ModFile::buildLightMap(const Face &face, quint8 *data, int stride) const
{
    const qint32 smax = (face.extents[0] >> 4) + 1;
    const qint32 tmax = (face.extents[1] >> 4) + 1;
    const auto *lightmap = face.samples;
    if (!lightmap)
        return;

    for (int maps = 0; maps < MAX_LIGHTMAPS && face.styles[maps] != 255; ++maps) {
        for (int i = 0; i < tmax; ++i) {
            auto *dest = data
                + ((face.lightT + i) * stride + maps * LMBLOCK_WIDTH + face.lightS) * sizeof(qint32);
            for (int j = 0; j < smax; ++j) {
                dest[j * sizeof(qint32) + 0] = lightmap[j * 3 + 0];
                dest[j * sizeof(qint32) + 1] = lightmap[j * 3 + 1];
                dest[j * sizeof(qint32) + 2] = lightmap[j * 3 + 2];
                dest[j * sizeof(qint32) + 3] = 255;
            }
            lightmap += smax * 3;
        }
    }
}

void ModFile::createSurfaceLightmap(Face *face)
{
    const qint32 smax = (face->extents[0] >> 4) + 1;
    const qint32 tmax = (face->extents[1] >> 4) + 1;
    allocBlock(smax, tmax, &face->lightS, &face->lightT);
    auto *base = reinterpret_cast<quint8 *>(m_lightmaps.data());
    buildLightMap(*face, base, LIT_LMBLOCK_WIDTH);
}

void ModFile::buildLightmaps()
{
    m_lightmaps.resize(LIT_LMBLOCK_WIDTH * LMBLOCK_HEIGHT * sizeof(qint32));
    m_lightmaps.fill(0);
    m_allocated.resize(LMBLOCK_WIDTH);
    m_allocated.fill(0);

    const auto textureName = [this](const Face &face) -> QString {
        if (face.texInfo < 0 || face.texInfo >= m_texInfos.size())
            return {};
        const auto miptex = m_texInfos[face.texInfo].miptex;
        if (miptex < 0 || miptex >= m_mapTextures.size())
            return {};
        return m_mapTextures[miptex].name;
    };

    const auto shouldPack = [&](const Face &face, bool tiledPass) {
        if (face.numEdges <= 2)
            return false;
        const auto name = textureName(face);
        if (name.isEmpty() || isHelperTexture(name) || isSkyTexture(name))
            return false;
        return isTiledTexture(name) == tiledPass;
    };

    for (int pass = 0; pass < 2; ++pass) {
        for (int i = 0; i < m_models.size(); ++i) {
            const auto &model = m_models[i];
            const int lastFace = model.firstFace + model.numFaces;
            for (int f = model.firstFace; f < lastFace; ++f) {
                if (f < 0 || f >= m_faces.size())
                    continue;
                auto &face = m_faces[f];
                if (!shouldPack(face, pass == 1))
                    continue;
                createSurfaceLightmap(&face);
            }
        }
    }
}

QString ModFile::saveBrush(const QString &outputFile, QStringList *generatedFiles)
{
    const QFileInfo fileInfo(outputFile);
    m_name = fileInfo.completeBaseName();
    if (m_name.isEmpty())
        m_name = u"map"_s;

    const QDir outputDirectory = fileInfo.absoluteDir().absolutePath() + u"/"_s + m_name;
    if (!outputDirectory.exists() && !outputDirectory.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(outputDirectory.absolutePath());

    QStringList textureFiles;
    auto error = saveTextures(outputDirectory, &textureFiles, generatedFiles);
    if (!error.isEmpty())
        return error;
    error = saveLightmaps(outputDirectory, generatedFiles);
    if (!error.isEmpty())
        return error;
    error = saveEntities(outputDirectory, generatedFiles);
    if (!error.isEmpty())
        return error;
    error = saveScene(outputDirectory, textureFiles, generatedFiles);
    if (!error.isEmpty())
        return error;
    error = saveHullScene(outputDirectory, generatedFiles);
    if (!error.isEmpty())
        return error;
    return saveClipScene(outputDirectory, generatedFiles);
}

QString ModFile::saveTextures(const QDir &outputDirectory, QStringList *textureFiles,
                              QStringList *generatedFiles)
{
    const QDir imagesDirectory = outputDirectory.absolutePath() + u"/images"_s;
    if (!imagesDirectory.exists() && !imagesDirectory.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(imagesDirectory.absolutePath());

    QHash<QString, QVector<int>> animations;
    for (int i = 0; i < m_mapTextures.size(); ++i) {
        const auto &name = m_mapTextures[i].name;
        if (!isAnimationFrame(name) || m_mapTextures[i].image.isNull())
            continue;
        auto &frames = animations[animationSequence(name)];
        const int frame = animationFrame(name);
        if (frames.size() <= frame)
            frames.resize(frame + 1, -1);
        frames[frame] = i;
    }

    QHash<QString, int> usedNames;
    QHash<QString, QString> strips;
    textureFiles->resize(m_mapTextures.size());
    for (int i = 0; i < m_mapTextures.size(); ++i) {
        const auto &texture = m_mapTextures[i];
        if (texture.image.isNull())
            continue;

        QImage image = texture.image;
        QString stem = textureFileStem(texture.name);
        if (isAnimationFrame(texture.name)) {
            const auto sequence = animationSequence(texture.name);
            if (strips.contains(sequence)) {
                (*textureFiles)[i] = strips[sequence];
                continue;
            }
            QVector<QImage> frames;
            int first = -1;
            for (int index : std::as_const(animations[sequence])) {
                if (index < 0) {
                    qWarning() << "missing animation frame of" << texture.name;
                    continue;
                }
                if (first < 0)
                    first = index;
                frames << m_mapTextures[index].image;
            }
            image = animationStrip(frames);
            stem = textureFileStem(m_mapTextures[first].name);
        }

        const auto fileName = uniqueName(stem, &usedNames) + u".png"_s;
        const auto outputFilePath = imagesDirectory.absoluteFilePath(fileName);
        if (!image.save(outputFilePath, "png"))
            return u"Could not save texture: %1"_s.arg(outputFilePath);
        (*textureFiles)[i] = u"images/%1"_s.arg(fileName);
        if (isAnimationFrame(texture.name))
            strips[animationSequence(texture.name)] = (*textureFiles)[i];
        if (generatedFiles)
            *generatedFiles << outputFilePath;
    }
    return {};
}

QString ModFile::saveLightmaps(const QDir &outputDirectory, QStringList *generatedFiles)
{
    const QDir imagesDirectory = outputDirectory.absolutePath() + u"/images"_s;
    if (!imagesDirectory.exists() && !imagesDirectory.mkpath(u"."_s))
        return u"Failed to create directory: %1"_s.arg(imagesDirectory.absolutePath());

    const QImage image(reinterpret_cast<const uchar *>(m_lightmaps.constData()),
                       LIT_LMBLOCK_WIDTH, LMBLOCK_HEIGHT, LIT_LMBLOCK_WIDTH * int(sizeof(qint32)),
                       QImage::Format_RGBA8888);
    const auto outputFilePath = imagesDirectory.absoluteFilePath(u"lightmap.png"_s);
    if (!image.save(outputFilePath, "png"))
        return u"Could not save lightmap: %1"_s.arg(outputFilePath);
    if (generatedFiles)
        *generatedFiles << outputFilePath;
    return {};
}

QString ModFile::saveEntities(const QDir &outputDirectory, QStringList *generatedFiles)
{
    const auto outputFilePath = outputDirectory.absoluteFilePath(m_name + u".txt"_s);
    QFile file(outputFilePath);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text))
        return u"Failed to open file for writing: %1"_s.arg(outputFilePath);
    QTextStream stream(&file);
    stream << m_entitiesString;
    if (generatedFiles)
        *generatedFiles << outputFilePath;
    return {};
}

QString ModFile::saveScene(const QDir &outputDirectory, const QStringList &textureFiles,
                           QStringList *generatedFiles)
{
    const QMatrix4x4 rotateYup = quakeToQtMatrix();

    QVector<aiMesh *> meshes;
    QVector<aiMaterial *> materials;
    QVector<int> materialOfTexture(m_mapTextures.size(), -1);
    QVector<aiNode *> modelNodes;

    for (int modelIndex = 0; modelIndex < m_models.size(); ++modelIndex) {
        const auto &model = m_models[modelIndex];
        QHash<int, MeshBucket> buckets;

        const int lastFace = model.firstFace + model.numFaces;
        for (int f = model.firstFace; f < lastFace; ++f) {
            if (f < 0 || f >= m_faces.size())
                continue;
            const auto &face = m_faces[f];
            if (face.numEdges < 3)
                continue;
            if (face.texInfo < 0 || face.texInfo >= m_texInfos.size())
                continue;
            const auto &texInfo = m_texInfos[face.texInfo];
            if (texInfo.miptex < 0 || texInfo.miptex >= m_mapTextures.size())
                continue;
            const auto &texture = m_mapTextures[texInfo.miptex];
            if (isHelperTexture(texture.name)
                    && (modelIndex == 0 || !isTriggerTexture(texture.name))) {
                continue;
            }

            const float sScale = texture.width > 0 ? 1.0f / float(texture.width) : 1.0f;
            const float tScale = texture.height > 0 ? 1.0f / float(texture.height) : 1.0f;
            QVector3D normal;
            if (face.planeNum < m_planes.size()) {
                normal = m_planes[face.planeNum].normal;
                if (face.side)
                    normal = -normal;
            }

            const bool sky = isSkyTexture(texture.name);
            auto &bucket = buckets[texInfo.miptex];
            bucket.textureIndex = texInfo.miptex;
            const QVector3D sVec(texInfo.vecs[0][0], texInfo.vecs[0][1], texInfo.vecs[0][2]);
            const QVector3D tVec(texInfo.vecs[1][0], texInfo.vecs[1][1], texInfo.vecs[1][2]);
            QVector<MeshVert> poly;
            poly.reserve(face.numEdges);
            for (int e = 0; e < face.numEdges; ++e) {
                const auto position = faceVertex(m_vertexes, m_edges, m_surfEdges, face.firstEdge + e);
                MeshVert vert;
                vert.position = position;
                vert.normal = normal;
                const float s = QVector3D::dotProduct(position, sVec) + texInfo.vecs[0][3];
                const float t = QVector3D::dotProduct(position, tVec) + texInfo.vecs[1][3];
                vert.s = s * sScale;
                vert.t = t * tScale;
                if (sky) {
                    vert.lightS = -1;
                    vert.lightT = vert.t;
                } else {
                    vert.lightS = (s - face.texturemins[0] + face.lightS * LM_SAMPLE_SIZE + LM_SAMPLE_SIZE * 0.5f)
                        / float(LMBLOCK_WIDTH * LM_SAMPLE_SIZE);
                    vert.lightT = (t - face.texturemins[1] + face.lightT * LM_SAMPLE_SIZE + LM_SAMPLE_SIZE * 0.5f)
                        / float(LMBLOCK_HEIGHT * LM_SAMPLE_SIZE);
                }
                for (int i = 0; i < MAX_LIGHTMAPS; ++i)
                    vert.styles[i] = face.styles[i] != 255 ? float(face.styles[i]) : 0.0f;
                poly << vert;
            }
            for (int k = 2; k < poly.size(); ++k)
                bucket.triangles << poly[0] << poly[k - 1] << poly[k];
        }

        if (buckets.isEmpty())
            continue;

        auto *node = new aiNode();
        node->mName.Set((modelIndex == 0 ? m_name : u"*%1"_s.arg(modelIndex)).toStdString());

        QVector<unsigned int> nodeMeshes;
        auto textureKeys = buckets.keys();
        std::sort(textureKeys.begin(), textureKeys.end());
        for (int textureKey : std::as_const(textureKeys)) {
            const auto &bucket = buckets[textureKey];
            if (bucket.triangles.size() < 3)
                continue;

            auto *mesh = new aiMesh();
            if (modelIndex > 0 && isTriggerTexture(m_mapTextures[bucket.textureIndex].name))
                mesh->mName.Set(u"_%1"_s.arg(modelIndex).toStdString());
            else
                mesh->mName.Set(m_mapTextures[bucket.textureIndex].name.toStdString());
            mesh->mPrimitiveTypes = aiPrimitiveType_TRIANGLE;
            mesh->mNumVertices = unsigned(bucket.triangles.size());
            mesh->mVertices = new aiVector3D[mesh->mNumVertices];
            mesh->mNormals = new aiVector3D[mesh->mNumVertices];
            mesh->mTextureCoords[0] = new aiVector3D[mesh->mNumVertices];
            mesh->mTextureCoords[1] = new aiVector3D[mesh->mNumVertices];
            mesh->mColors[0] = new aiColor4D[mesh->mNumVertices];
            mesh->mNumUVComponents[0] = 2;
            mesh->mNumUVComponents[1] = 2;
            mesh->mNumFaces = mesh->mNumVertices / 3;
            mesh->mFaces = new aiFace[mesh->mNumFaces];

            for (unsigned int v = 0; v < mesh->mNumVertices; ++v) {
                const auto &src = bucket.triangles[int(v)];
                const auto position = rotateYup.map(src.position * StudioToMeters);
                const auto normal = rotateYup.mapVector(src.normal).normalized();
                mesh->mVertices[v] = aiVector3D(position.x(), position.y(), position.z());
                mesh->mNormals[v] = aiVector3D(normal.x(), normal.y(), normal.z());
                mesh->mTextureCoords[0][v] = aiVector3D(src.lightS, src.lightT, 0);
                mesh->mTextureCoords[1][v] = aiVector3D(src.s, src.t, 0);
                mesh->mColors[0][v] = aiColor4D(src.styles[0] / 255.0f, src.styles[1] / 255.0f,
                                                src.styles[2] / 255.0f, src.styles[3] / 255.0f);
            }
            for (unsigned int faceIndex = 0; faceIndex < mesh->mNumFaces; ++faceIndex) {
                mesh->mFaces[faceIndex].mNumIndices = 3;
                mesh->mFaces[faceIndex].mIndices =
                    new unsigned[3]{faceIndex * 3, faceIndex * 3 + 1, faceIndex * 3 + 2};
            }

            const int textureIndex = bucket.textureIndex;
            if (textureIndex >= 0 && textureIndex < materialOfTexture.size()) {
                if (materialOfTexture[textureIndex] < 0) {
                    auto *material = new aiMaterial();
                    const auto matName = textureFileStem(m_mapTextures[textureIndex].name);
                    aiString name;
                    name.Set(matName.toStdString());
                    material->AddProperty(&name, AI_MATKEY_NAME);
                    if (textureIndex < textureFiles.size() && !textureFiles[textureIndex].isEmpty()) {
                        name.Set(textureFiles[textureIndex].toStdString());
                        material->AddProperty(&name, AI_MATKEY_TEXTURE_DIFFUSE(0));
                    }
                    materialOfTexture[textureIndex] = materials.size();
                    materials.push_back(material);
                }
                mesh->mMaterialIndex = unsigned(materialOfTexture[textureIndex]);
            }

            nodeMeshes << unsigned(meshes.size());
            meshes.push_back(mesh);
        }

        node->mNumMeshes = unsigned(nodeMeshes.size());
        if (!nodeMeshes.isEmpty()) {
            node->mMeshes = new unsigned[node->mNumMeshes];
            for (unsigned int i = 0; i < node->mNumMeshes; ++i)
                node->mMeshes[i] = nodeMeshes[int(i)];
        }
        modelNodes << node;
    }

    auto *scene = new aiScene();
    scene->mName.Set(m_name.toStdString());
    scene->mRootNode = new aiNode();
    scene->mRootNode->mName.Set((m_name + u"_root"_s).toStdString());
    setNodeChildren(scene->mRootNode, modelNodes);

    scene->mNumMeshes = unsigned(meshes.size());
    if (!meshes.isEmpty()) {
        scene->mMeshes = new aiMesh *[scene->mNumMeshes];
        for (unsigned int i = 0; i < scene->mNumMeshes; ++i)
            scene->mMeshes[i] = meshes[i];
    }

    if (materials.isEmpty()) {
        auto *material = new aiMaterial();
        aiString name;
        name.Set("default");
        material->AddProperty(&name, AI_MATKEY_NAME);
        materials.push_back(material);
    }
    scene->mNumMaterials = unsigned(materials.size());
    scene->mMaterials = new aiMaterial *[scene->mNumMaterials];
    for (unsigned int i = 0; i < scene->mNumMaterials; ++i)
        scene->mMaterials[i] = materials[i];

    QString errorString;
    try {
        Assimp::Exporter exporter;
        const auto outputFilePath = outputDirectory.absoluteFilePath(m_name + u"_map.gltf"_s);
        exporter.Export(scene, "gltf2", outputFilePath.toStdString(),
                        aiProcess_OptimizeMeshes | aiProcess_FlipWindingOrder | aiProcess_FlipUVs);
        if (generatedFiles)
            *generatedFiles << outputFilePath;
    } catch (DeadlyErrorBase &) {
        errorString = u"BSP export error."_s;
    }

    delete scene;
    return errorString;
}

void ModFile::addSceneHullMeshes(const QVector<Polyhedron> &subsets, const QString &name,
                                 QVector<aiNode *> &nodes, QVector<aiMesh *> &meshes,
                                 QVector<aiMaterial *> &materials)
{
    if (subsets.isEmpty())
        return;

    const QMatrix4x4 rot = quakeToQtMatrix();

    auto *node = new aiNode();
    node->mNumMeshes = unsigned(subsets.size());
    node->mMeshes = new unsigned[node->mNumMeshes];
    node->mName.Set(name.toStdString());
    nodes.push_back(node);

    for (int i = 0; i < subsets.size(); ++i) {
        const auto &polyhedron = subsets[i];

        auto *mesh = new aiMesh();
        mesh->mName.Set(name.toStdString());
        mesh->mNumVertices = unsigned(polyhedron.size_of_vertices());
        mesh->mVertices = new aiVector3D[mesh->mNumVertices];

        std::map<Polyhedron::Vertex_const_handle, int> vertexIndexMap;

        int idx = 0;
        for (auto v = polyhedron.vertices_begin(); v != polyhedron.vertices_end(); ++v, ++idx) {
            const Point_3 &p = v->point();
            const auto position = rot.map(QVector3D(p.x(), p.y(), p.z()) * StudioToMeters);
            vertexIndexMap[v] = idx;
            mesh->mVertices[idx] = aiVector3D(position.x(), position.y(), position.z());
        }

        mesh->mNumFaces = unsigned(polyhedron.size_of_facets());
        mesh->mFaces = new aiFace[mesh->mNumFaces];
        mesh->mPrimitiveTypes = aiPrimitiveType_TRIANGLE;

        int face = 0;
        for (auto f = polyhedron.facets_begin(); f != polyhedron.facets_end(); ++f, ++face) {
            auto halfedge = f->halfedge();
            std::vector<int> faceIndices;
            do {
                faceIndices.push_back(vertexIndexMap[halfedge->vertex()]);
                halfedge = halfedge->next();
            } while (halfedge != f->halfedge());

            if (faceIndices.size() == 3) {
                mesh->mFaces[face].mNumIndices = 3;
                mesh->mFaces[face].mIndices =
                    new unsigned[3]{unsigned(faceIndices[0]), unsigned(faceIndices[1]),
                                    unsigned(faceIndices[2])};
            }
        }

        auto *material = new aiMaterial();
        mesh->mMaterialIndex = unsigned(materials.size());
        node->mMeshes[i] = unsigned(meshes.size());
        materials.push_back(material);
        meshes.push_back(mesh);
    }
}

QString ModFile::saveHullScene(const QDir &outputDirectory, QStringList *generatedFiles)
{
    QVector<aiNode *> nodes;
    QVector<aiMesh *> meshes;
    QVector<aiMaterial *> materials;

    for (int i = 0; i < m_models.size(); ++i) {
        const auto &hull = m_models[i].hull0;
        addSceneHullMeshes(hull.subsets[0], u"solid_%1_hull0"_s.arg(i), nodes, meshes, materials);
        if (i == 0) {
            addSceneHullMeshes(hull.subsets[1], u"lava_hull0"_s, nodes, meshes, materials);
            addSceneHullMeshes(hull.subsets[2], u"slime_hull0"_s, nodes, meshes, materials);
            addSceneHullMeshes(hull.subsets[3], u"water_hull0"_s, nodes, meshes, materials);
            addSceneHullMeshes(hull.subsets[4], u"sky_hull0"_s, nodes, meshes, materials);
        }
    }

    auto *scene = new aiScene();
    scene->mName.Set(m_name.toStdString());
    scene->mRootNode = new aiNode();
    scene->mRootNode->mName.Set(m_name.toStdString());
    setNodeChildren(scene->mRootNode, nodes);

    scene->mNumMeshes = unsigned(meshes.size());
    if (!meshes.isEmpty()) {
        scene->mMeshes = new aiMesh *[scene->mNumMeshes];
        for (unsigned int i = 0; i < scene->mNumMeshes; ++i)
            scene->mMeshes[i] = meshes[i];
    }

    if (materials.isEmpty()) {
        auto *material = new aiMaterial();
        aiString name;
        name.Set("default");
        material->AddProperty(&name, AI_MATKEY_NAME);
        materials.push_back(material);
    }
    scene->mNumMaterials = unsigned(materials.size());
    scene->mMaterials = new aiMaterial *[scene->mNumMaterials];
    for (unsigned int i = 0; i < scene->mNumMaterials; ++i)
        scene->mMaterials[i] = materials[i];

    QString errorString;
    try {
        Assimp::Exporter exporter;
        const auto outputFilePath = outputDirectory.absoluteFilePath(m_name + u"_map_hull0.gltf"_s);
        exporter.Export(scene, "gltf2", outputFilePath.toStdString(), aiProcess_OptimizeMeshes);
        if (generatedFiles)
            *generatedFiles << outputFilePath;
    } catch (DeadlyErrorBase &) {
        errorString = u"BSP hull export error."_s;
    }

    delete scene;
    return errorString;
}

QString ModFile::saveClipScene(const QDir &outputDirectory, QStringList *generatedFiles)
{
    if (m_bspVersion != HlBspVersion || m_models.isEmpty() || m_clipNodes.isEmpty())
        return {};
    const auto &world = m_models[0];
    if (world.headNode[3] >= m_clipNodes.size())
        return u"World crouched hull out of range"_s;

    Hull hull;
    hull.clipnodes = m_clipNodes.data();
    hull.planes = m_planes.data();
    hull.firstclipnode = world.headNode[3];
    hull.lastclipnode = m_clipNodes.size() - 1;
    QVector<aiPlane> bounds{
        aiPlane(-1, 0, 0, -(world.mins.x() - 1)),
        aiPlane(0, -1, 0, -(world.mins.y() - 1)),
        aiPlane(0, 0, -1, -(world.mins.z() - 1)),
        aiPlane(1, 0, 0, world.maxs.x() + 1),
        aiPlane(0, 1, 0, world.maxs.y() + 1),
        aiPlane(0, 0, 1, world.maxs.z() + 1)
    };
    calculateHullShapes(&hull, hull.firstclipnode, bounds, true);
    QVector<Polyhedron> solids = world.hull0.subsets[0];
    QVector<Polyhedron> blocked;
    for (const int index : blockingModels(m_entitiesString)) {
        if (index <= 0 || index >= m_models.size())
            continue;
        const auto &model = m_models[index];
        if (model.headNode[3] < 0 || model.headNode[3] >= m_clipNodes.size())
            continue;
        solids += model.hull0.subsets[0];

        Hull crouched;
        crouched.clipnodes = m_clipNodes.data();
        crouched.planes = m_planes.data();
        crouched.firstclipnode = model.headNode[3];
        crouched.lastclipnode = m_clipNodes.size() - 1;
        QVector<aiPlane> around{
            aiPlane(-1, 0, 0, -(model.mins.x() - 32)),
            aiPlane(0, -1, 0, -(model.mins.y() - 32)),
            aiPlane(0, 0, -1, -(model.mins.z() - 32)),
            aiPlane(1, 0, 0, model.maxs.x() + 32),
            aiPlane(0, 1, 0, model.maxs.y() + 32),
            aiPlane(0, 0, 1, model.maxs.z() + 32)
        };
        calculateHullShapes(&crouched, crouched.firstclipnode, around);
        blocked += crouched.subsets[0];
    }
    const auto triangles = buildClipTriangles(hull.subsets[0], solids,
                                              world.mins - QVector3D(1, 1, 1), world.maxs + QVector3D(1, 1, 1),
                                              QVector3D(-16, -16, -18), QVector3D(16, 16, 18), blocked);
    if (triangles.isEmpty())
        return {};

    const auto outputFilePath = outputDirectory.absoluteFilePath(m_name + u"_map_clip.gltf"_s);
    const auto error = saveClipMesh(triangles, m_name, outputFilePath);
    if (error.isEmpty() && generatedFiles)
        *generatedFiles << outputFilePath;
    return error;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioHeader &header)
{
    qint32 unused = 0;
    stream >> header.ident >> header.version;
    char name[65];
    name[64] = '\0';
    if (stream.readRawData(name, 64) != 64)
        name[0] = '\0';
    header.name = QString::fromLatin1(name);
    stream >> header.length
        >> header.eyePosition
        >> header.min
        >> header.max
        >> header.bbMin
        >> header.bbMax
        >> header.flags
        >> header.numBones >> header.boneIndex
        >> header.numBoneControllers >> header.boneControllerIndex
        >> header.numHitBoxes >> header.hitBoxIndex
        >> header.numSeq >> header.seqIndex
        >> header.numSeqGroups >> header.seqGroupIndex
        >> header.numTextures >> header.textureIndex >> header.textureDataIndex
        >> header.numSkinRef >> header.numSkinFamilies >> header.skinIndex
        >> header.numBodyParts >> header.bodyPartIndex
        >> header.numAttachments >> header.attachmentIndex
        >> header.studioHdr2Index
        >> unused >> unused >> unused
        >> header.numTransitions >> header.transitionIndex;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioBone &bone)
{
    qint32 unused = 0;
    char name[33];
    name[32] = '\0';
    if (stream.readRawData(name, 32) != 32)
        name[0] = '\0';
    bone.name = QString::fromLatin1(name);
    stream >> bone.parent >> unused;
    for (int i = 0; i < 6; ++i)
        stream >> bone.boneController[i];
    for (int i = 0; i < 6; ++i)
        stream >> bone.value[i];
    for (int i = 0; i < 6; ++i)
        stream >> bone.scale[i];
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioBoneController &controller)
{
    qint32 unused = 0;
    stream >> controller.bone >> controller.type >> controller.start >> controller.end
        >> unused >> controller.index;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioSeqGroup &group)
{
    qint32 unused = 0;
    char label[33];
    label[32] = '\0';
    if (stream.readRawData(label, 32) != 32)
        label[0] = '\0';
    group.label = QString::fromLatin1(label);
    char name[65];
    name[64] = '\0';
    if (stream.readRawData(name, 64) != 64)
        name[0] = '\0';
    group.name = QString::fromLatin1(name);
    stream >> unused >> unused;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioSequence &sequence)
{
    qint32 unused = 0;
    quint8 groupSize0 = 0;
    quint8 groupSize1 = 0;
    quint8 numAutoLayers = 0;
    quint8 numIkLocks = 0;
    quint8 nodeFlags = 0;
    quint8 cyclePose = 0;
    quint8 fadeIn = 0;
    quint8 fadeOut = 0;
    char label[33];
    label[32] = '\0';
    if (stream.readRawData(label, 32) != 32)
        label[0] = '\0';
    sequence.label = QString::fromLatin1(label);
    stream >> sequence.fps >> sequence.flags >> sequence.activity >> sequence.actWeight
        >> sequence.numEvents >> sequence.eventIndex >> sequence.numFrames
        >> unused >> unused
        >> sequence.motionType >> sequence.motionBone >> sequence.linearMovement
        >> unused >> unused
        >> sequence.bbMin >> sequence.bbMax
        >> sequence.numBlends >> sequence.animIndex
        >> sequence.blendType[0] >> sequence.blendType[1]
        >> sequence.blendStart[0] >> sequence.blendStart[1]
        >> sequence.blendEnd[0] >> sequence.blendEnd[1]
        >> groupSize0 >> groupSize1 >> numAutoLayers >> numIkLocks
        >> sequence.seqGroup >> sequence.entryNode >> sequence.exitNode
        >> nodeFlags >> cyclePose >> fadeIn >> fadeOut >> unused;
    Q_UNUSED(groupSize0);
    Q_UNUSED(groupSize1);
    Q_UNUSED(numAutoLayers);
    Q_UNUSED(numIkLocks);
    Q_UNUSED(cyclePose);
    Q_UNUSED(fadeIn);
    Q_UNUSED(fadeOut);
    sequence.nodeFlags = nodeFlags;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioTexture &texture)
{
    char name[65];
    name[64] = '\0';
    if (stream.readRawData(name, 64) != 64)
        name[0] = '\0';
    texture.name = QString::fromLatin1(name);
    stream >> texture.flags >> texture.width >> texture.height >> texture.index;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioTriVert &vert)
{
    stream >> vert.vertexIndex >> vert.normalIndex >> vert.s >> vert.t;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioMesh &mesh)
{
    qint32 unused = 0;
    stream >> mesh.numTris >> mesh.triIndex >> mesh.skinRef >> mesh.numNorms >> unused;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioSubModel &model)
{
    qint32 unused = 0;
    float unusedF = 0;
    char name[65];
    name[64] = '\0';
    if (stream.readRawData(name, 64) != 64)
        name[0] = '\0';
    model.name = QString::fromLatin1(name);
    stream >> unused >> unusedF
        >> model.numMesh >> model.meshIndex
        >> model.numVerts >> model.vertInfoIndex >> model.vertIndex
        >> model.numNorms >> model.normInfoIndex >> model.normIndex
        >> unused >> unused;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::StudioBodyPart &bodyPart)
{
    char name[65];
    name[64] = '\0';
    if (stream.readRawData(name, 64) != 64)
        name[0] = '\0';
    bodyPart.name = QString::fromLatin1(name);
    stream >> bodyPart.numModels >> bodyPart.base >> bodyPart.modelIndex;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::Lump &lump)
{
    stream >> lump.offset >> lump.size;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::Plane &plane)
{
    stream >> plane.normal >> plane.dist >> plane.type;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::Edge &edge)
{
    stream >> edge.v[0] >> edge.v[1];
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::TexInfo &texInfo)
{
    stream >> texInfo.vecs[0][0] >> texInfo.vecs[0][1] >> texInfo.vecs[0][2] >> texInfo.vecs[0][3]
        >> texInfo.vecs[1][0] >> texInfo.vecs[1][1] >> texInfo.vecs[1][2] >> texInfo.vecs[1][3]
        >> texInfo.miptex >> texInfo.flags;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::Face &face)
{
    stream >> face.planeNum >> face.side >> face.firstEdge >> face.numEdges >> face.texInfo
        >> face.styles[0] >> face.styles[1] >> face.styles[2] >> face.styles[3]
        >> face.lightOfs;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, ModFile::SubModel &model)
{
    stream >> model.mins >> model.maxs >> model.origin
        >> model.headNode[0] >> model.headNode[1] >> model.headNode[2] >> model.headNode[3]
        >> model.visLeafs >> model.firstFace >> model.numFaces;
    return stream;
}
