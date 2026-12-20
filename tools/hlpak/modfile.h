// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef MODFILE_H
#define MODFILE_H

#include "wadfile.h"
#include "clipmesh.h"

#include <QByteArray>
#include <QDataStream>
#include <QDir>
#include <QImage>
#include <QString>
#include <QStringList>
#include <QVector>
#include <QVector3D>

#include <assimp/scene.h>

#include <CGAL/convex_hull_3.h>

struct aiNode;
struct aiMesh;
struct aiMaterial;

class ModFile
{
public:
    struct StudioHeader {
        qint32 ident = 0;
        qint32 version = 0;
        QString name;
        qint32 length = 0;
        QVector3D eyePosition;
        QVector3D min;
        QVector3D max;
        QVector3D bbMin;
        QVector3D bbMax;
        qint32 flags = 0;
        qint32 numBones = 0;
        qint32 boneIndex = 0;
        qint32 numBoneControllers = 0;
        qint32 boneControllerIndex = 0;
        qint32 numHitBoxes = 0;
        qint32 hitBoxIndex = 0;
        qint32 numSeq = 0;
        qint32 seqIndex = 0;
        qint32 numSeqGroups = 0;
        qint32 seqGroupIndex = 0;
        qint32 numTextures = 0;
        qint32 textureIndex = 0;
        qint32 textureDataIndex = 0;
        qint32 numSkinRef = 0;
        qint32 numSkinFamilies = 0;
        qint32 skinIndex = 0;
        qint32 numBodyParts = 0;
        qint32 bodyPartIndex = 0;
        qint32 numAttachments = 0;
        qint32 attachmentIndex = 0;
        qint32 studioHdr2Index = 0;
        qint32 numTransitions = 0;
        qint32 transitionIndex = 0;
    };

    struct StudioBone {
        QString name;
        qint32 parent = -1;
        qint32 boneController[6] = {-1, -1, -1, -1, -1, -1};
        float value[6] = {};
        float scale[6] = {};
    };

    struct StudioBoneController {
        qint32 bone = 0;
        qint32 type = 0;
        float start = 0;
        float end = 0;
        qint32 index = 0;
    };

    struct StudioSeqGroup {
        QString label;
        QString name;
    };

    struct StudioEvent {
        qint32 frame = 0;
        qint32 event = 0;
        QString options;
    };

    struct StudioSequence {
        QString label;
        float fps = 0;
        qint32 flags = 0;
        qint32 activity = 0;
        qint32 actWeight = 0;
        qint32 numEvents = 0;
        qint32 eventIndex = 0;
        qint32 numFrames = 0;
        qint32 motionType = 0;
        qint32 motionBone = 0;
        QVector3D linearMovement;
        QVector3D bbMin;
        QVector3D bbMax;
        qint32 numBlends = 0;
        qint32 animIndex = 0;
        qint32 blendType[2] = {};
        float blendStart[2] = {};
        float blendEnd[2] = {};
        qint32 seqGroup = 0;
        qint32 entryNode = 0;
        qint32 exitNode = 0;
        qint32 nodeFlags = 0;
        QVector<StudioEvent> events;
    };

    struct StudioTexture {
        QString name;
        quint32 flags = 0;
        qint32 width = 0;
        qint32 height = 0;
        qint32 index = 0;
        QByteArray pixels;
        QByteArray palette;
    };

    struct StudioTriVert {
        qint16 vertexIndex = 0;
        qint16 normalIndex = 0;
        qint16 s = 0;
        qint16 t = 0;
    };

    struct StudioMesh {
        qint32 numTris = 0;
        qint32 triIndex = 0;
        qint32 skinRef = 0;
        qint32 numNorms = 0;
        QVector<StudioTriVert> triangles;
    };

    struct StudioSubModel {
        QString name;
        qint32 numMesh = 0;
        qint32 meshIndex = 0;
        qint32 numVerts = 0;
        qint32 vertInfoIndex = 0;
        qint32 vertIndex = 0;
        qint32 numNorms = 0;
        qint32 normInfoIndex = 0;
        qint32 normIndex = 0;
        QVector<QVector3D> vertices;
        QVector<QVector3D> normals;
        QVector<quint8> vertexBones;
        QVector<quint8> normalBones;
        QVector<StudioMesh> meshes;
    };

    struct StudioBodyPart {
        QString name;
        qint32 numModels = 0;
        qint32 base = 0;
        qint32 modelIndex = 0;
        QVector<StudioSubModel> models;
    };

    struct Lump {
        qint32 offset = 0;
        qint32 size = 0;
    };

    struct Plane {
        QVector3D normal;
        float dist = 0;
        qint32 type = 0;
    };

    struct Edge {
        quint16 v[2] = {};
    };

    struct TexInfo {
        float vecs[2][4] = {};
        qint32 miptex = 0;
        qint32 flags = 0;
    };

    struct Face {
        quint16 planeNum = 0;
        qint16 side = 0;
        qint32 firstEdge = 0;
        qint16 numEdges = 0;
        qint16 texInfo = 0;
        quint8 styles[4] = {};
        qint32 lightOfs = -1;
        qint16 texturemins[2] = {};
        qint16 extents[2] = {};
        qint32 lightS = 0;
        qint32 lightT = 0;
        const quint8 *samples = nullptr;
    };

    enum class Contents : qint32 {
        Empty = -1,
        Solid = -2,
        Water = -3,
        Slime = -4,
        Lava = -5,
        Sky = -6,
        Origin = -7,
        Clip = -8,
        Current0 = -9,
        Current90 = -10,
        Current180 = -11,
        Current270 = -12,
        CurrentUp = -13,
        CurrentDown = -14,
        Translucent = -15,
        Ladder = -16
    };

    struct Node {
        Contents contents = Contents::Empty;
        qint32 visframe = 0;
        QVector3D mins;
        QVector3D maxs;
        const Node *parent = nullptr;
        const Plane *plane = nullptr;
        Node *children[2] = {};
    };

    struct Leaf {
        Contents contents = Contents::Empty;
        qint32 visframe = 0;
        QVector3D mins;
        QVector3D maxs;
        const Node *parent = nullptr;
    };

    struct ClipNode {
        qint32 planenum = 0;
        qint32 children[2] = {};
    };

    struct Hull {
        const ClipNode *clipnodes = nullptr;
        const Plane *planes = nullptr;
        qint32 firstclipnode = 0;
        qint32 lastclipnode = 0;
        QVector<Polyhedron> subsets[5];
    };

    struct SubModel {
        QVector3D mins;
        QVector3D maxs;
        QVector3D origin;
        qint32 headNode[4] = {};
        qint32 visLeafs = 0;
        qint32 firstFace = 0;
        qint32 numFaces = 0;
        Hull hull0;
    };

    struct Texture {
        QString name;
        qint32 width = 0;
        qint32 height = 0;
        QImage image;
    };

    struct SpriteHeader {
        qint32 ident = 0;
        qint32 version = 0;
        qint32 type = 0;
        qint32 texFormat = 0;
        qint32 boundingRadius = 0;
        qint32 bounds[2] = {};
        qint32 numFrames = 0;
        qint32 faceType = 0;
        qint32 syncType = 0;
    };

    QString import(QByteArray data, const QString &sourceFile, const QString &outputFile,
                   QStringList *generatedFiles = nullptr);

private:
    QString loadStudioModel(const QByteArray &buffer, const QString &sourceFile);
    QString loadHeader(QDataStream &stream, int dataSize, StudioHeader *header) const;
    QString studioTexName(const QString &modName) const;
    QString loadTextureFile(const QString &sourceFile);
    QString studioLoadTextures(QDataStream &stream, const QByteArray &buffer,
                               const StudioHeader &header);
    QString loadBones(QDataStream &stream);
    QString loadBoneControllers(QDataStream &stream);
    QString loadSeqGroups(QDataStream &stream);
    QString loadSequences(QDataStream &stream);
    QString loadBodyParts(QDataStream &stream);
    QString loadSkins(QDataStream &stream, const QByteArray &buffer, const StudioHeader &header);
    QString saveStudio(const QString &outputFile, QStringList *generatedFiles);
    QString saveStudioGibs(const QString &outputFile, QStringList *generatedFiles);
    QString saveStudioTextures(const QDir &outputDirectory, QStringList *textureFiles,
                               QStringList *generatedFiles);
    QImage createStudioImage(const StudioTexture &texture) const;
    int studioTextureIndex(const StudioMesh &mesh) const;
    QString studioGetAnim(const StudioSequence &sequence, const QByteArray **blob,
                          int *animBase);
    void studioCalcBoneAdj(const quint8 *controller, float *adj) const;
    void studioCalcBones(int frame, float s, const StudioBone &bone, const QByteArray &blob,
                         int animBase, const float *adj, QVector3D *pos, float *quat) const;
    QString studioCalcRotations(const StudioSequence &sequence, float f,
                                const quint8 *controller, QVector<QVector3D> *positions,
                                QVector<QVector3D> *angles);
    int studioBodyVariations() const;

    QString loadBrushModel(QDataStream &stream, const QByteArray &data, const QString &sourceFile);
    QString loadEntities(QDataStream &stream, const Lump &lump, const QByteArray &data);
    QString loadPlanes(QDataStream &stream, const Lump &lump);
    QString loadVertexes(QDataStream &stream, const Lump &lump);
    QString loadEdges(QDataStream &stream, const Lump &lump);
    QString loadSurfEdges(QDataStream &stream, const Lump &lump);
    QString loadTextures(QDataStream &stream, const Lump &lump, const QByteArray &data,
                         const QString &sourceFile);
    QString loadTexInfo(QDataStream &stream, const Lump &lump);
    QString loadLighting(QDataStream &stream, const Lump &lump);
    QString loadFaces(QDataStream &stream, const Lump &lump);
    QString loadLeafs(QDataStream &stream, const Lump &lump);
    QString loadNodes(QDataStream &stream, const Lump &lump);
    QString loadClipNodes(QDataStream &stream, const Lump &lump);
    QString loadModels(QDataStream &stream, const Lump &lump);
    void makeHull0();
    void calculateHullShapes(Hull *hull, int nodeNum, QVector<aiPlane> &planes, bool emptyOnly = false);
    bool isTriggerSubModel(const SubModel &model) const;
    QString loadWads(const QString &sourceFile);
    void calculateSurfaceExtents(Face *face) const;
    void buildLightmaps();
    void allocBlock(int w, int h, int *x, int *y);
    void buildLightMap(const Face &face, quint8 *data, int stride) const;
    void createSurfaceLightmap(Face *face);
    QString saveSprite(const QString &outputFile, QStringList *generatedFiles);
    void loadSpriteModel(QDataStream &stream);
    void spriteLoadTextures(QDataStream &stream);
    void spriteLoadFrame(QDataStream &stream, QImage &frame);
    void spriteLoadGroup(QDataStream &stream);
    QImage createTexture(const QByteArray &pixels, int width, int height) const;

    QString saveBrush(const QString &outputFile, QStringList *generatedFiles);
    QString saveTextures(const QDir &outputDirectory, QStringList *textureFiles,
                         QStringList *generatedFiles);
    QString saveLightmaps(const QDir &outputDirectory, QStringList *generatedFiles);
    QString saveEntities(const QDir &outputDirectory, QStringList *generatedFiles);
    QString saveScene(const QDir &outputDirectory, const QStringList &textureFiles,
                      QStringList *generatedFiles);
    QString saveHullScene(const QDir &outputDirectory, QStringList *generatedFiles);
    QString saveClipScene(const QDir &outputDirectory, QStringList *generatedFiles);
    void addSceneHullMeshes(const QVector<Polyhedron> &subsets, const QString &name,
                            QVector<aiNode *> &nodes, QVector<aiMesh *> &meshes,
                            QVector<aiMaterial *> &materials);

    QString m_sourceFile;
    QString m_name;
    QByteArray m_modelData;
    QVector<QByteArray> m_seqGroupCache;
    StudioHeader m_header;
    QVector<StudioBone> m_bones;
    QVector<StudioBoneController> m_boneControllers;
    QVector<StudioSeqGroup> m_seqGroups;
    QVector<StudioSequence> m_sequences;
    QVector<StudioTexture> m_textures;
    QVector<qint16> m_skinRefs;
    QVector<StudioBodyPart> m_bodyParts;

    qint32 m_bspVersion = 0;
    Lump m_lumps[15] = {};
    QString m_entitiesString;
    QStringList m_wadNames;
    QVector<WadFile> m_wads;
    QVector<QVector3D> m_vertexes;
    QVector<Plane> m_planes;
    QVector<Edge> m_edges;
    QVector<qint32> m_surfEdges;
    QVector<Texture> m_mapTextures;
    QVector<TexInfo> m_texInfos;
    QVector<Face> m_faces;
    QVector<SubModel> m_models;
    QVector<Leaf> m_leafs;
    QVector<Node> m_nodes;
    QVector<ClipNode> m_hull0ClipNodes;
    QVector<ClipNode> m_clipNodes;
    Hull m_hull0;
    QByteArray m_lightData;
    QByteArray m_lightmaps;
    QVector<qint32> m_allocated;

    SpriteHeader m_spriteHeader;
    QByteArray m_palette;
    QVector<QImage> m_frames;
};

QDataStream &operator>>(QDataStream &stream, ModFile::StudioHeader &header);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioBone &bone);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioBoneController &controller);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioSeqGroup &group);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioSequence &sequence);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioTexture &texture);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioTriVert &vert);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioMesh &mesh);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioSubModel &model);
QDataStream &operator>>(QDataStream &stream, ModFile::StudioBodyPart &bodyPart);
QDataStream &operator>>(QDataStream &stream, ModFile::Lump &lump);
QDataStream &operator>>(QDataStream &stream, ModFile::Plane &plane);
QDataStream &operator>>(QDataStream &stream, ModFile::Edge &edge);
QDataStream &operator>>(QDataStream &stream, ModFile::TexInfo &texInfo);
QDataStream &operator>>(QDataStream &stream, ModFile::Face &face);
QDataStream &operator>>(QDataStream &stream, ModFile::SubModel &model);

#endif // MODFILE_H
