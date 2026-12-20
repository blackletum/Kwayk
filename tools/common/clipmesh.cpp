// SPDX-License-Identifier: GPL-3.0-or-later

#include "clipmesh.h"

#include <CGAL/Exact_predicates_exact_constructions_kernel.h>
#include <CGAL/Nef_polyhedron_3.h>
#include <CGAL/Nef_nary_union_3.h>
#include <CGAL/Polygon_triangulation_decomposition_2.h>
#include <CGAL/boost/graph/copy_face_graph.h>
#include <CGAL/convex_decomposition_3.h>
#include <CGAL/convex_hull_3.h>
#include <CGAL/number_utils.h>

#include <QDebug>
#include <QMatrix4x4>

#include <assimp/Exceptional.h>
#include <assimp/Exporter.hpp>
#include <assimp/postprocess.h>
#include <assimp/scene.h>

#include <iterator>
#include <utility>
#include <vector>

namespace {

using ExactKernel = CGAL::Exact_predicates_exact_constructions_kernel;
using Nef = CGAL::Nef_polyhedron_3<ExactKernel>;

QVector<Polyhedron> expandSubsets(const QVector<Polyhedron> &subsets, const QVector3D &mins, const QVector3D &maxs)
{
    QVector<Polyhedron> expandedSubsets;
    expandedSubsets.reserve(subsets.size());
    for (const auto &subset : subsets) {
        if (subset.size_of_vertices() < 4)
            continue;
        std::vector<Point_3> points;
        points.reserve(subset.size_of_vertices() * 8);
        for (auto v = subset.vertices_begin(); v != subset.vertices_end(); ++v) {
            for (float x : {mins.x(), maxs.x()}) {
                for (float y : {mins.y(), maxs.y()}) {
                    for (float z : {mins.z(), maxs.z()})
                        points.emplace_back(v->point().x() + x, v->point().y() + y, v->point().z() + z);
                }
            }
        }
        Polyhedron expanded;
        CGAL::convex_hull_3(points.begin(), points.end(), expanded);
        expandedSubsets.push_back(std::move(expanded));
    }
    return expandedSubsets;
}

Nef uniteSubsets(const QVector<Polyhedron> &subsets)
{
    using ExactPolyhedron = CGAL::Polyhedron_3<ExactKernel>;

    CGAL::Nef_nary_union_3<Nef> united;
    for (const auto &subset : subsets) {
        ExactPolyhedron exactSubset;
        CGAL::copy_face_graph(subset, exactSubset);
        united.add_polyhedron(Nef(exactSubset));
    }
    return united.get_union();
}

struct ConvexHullPoints
{
    std::vector<Point_3> *points;

    void visit(Nef::Vertex_const_handle vertex)
    {
        const auto &p = vertex->point();
        points->emplace_back(CGAL::to_double(p.x()), CGAL::to_double(p.y()), CGAL::to_double(p.z()));
    }
    void visit(Nef::Halfedge_const_handle) {}
    void visit(Nef::Halffacet_const_handle) {}
    void visit(Nef::SHalfedge_const_handle) {}
    void visit(Nef::SHalfloop_const_handle) {}
    void visit(Nef::SFace_const_handle) {}
};

QVector<Polyhedron> subtractBlocked(const QVector<Polyhedron> &subsets, const QVector<Polyhedron> &blocked)
{
    using ExactPolyhedron = CGAL::Polyhedron_3<ExactKernel>;

    if (blocked.isEmpty())
        return subsets;

    QVector<CGAL::Bbox_3> blockedBoxes;
    for (const auto &cell : blocked)
        blockedBoxes << CGAL::bbox_3(cell.points_begin(), cell.points_end());

    QVector<Polyhedron> open;
    for (const auto &subset : subsets) {
        const auto box = CGAL::bbox_3(subset.points_begin(), subset.points_end());
        QVector<Polyhedron> near;
        for (int i = 0; i < blocked.size(); ++i) {
            if (CGAL::do_overlap(box, blockedBoxes[i]))
                near << blocked[i];
        }
        if (near.isEmpty()) {
            open << subset;
            continue;
        }

        ExactPolyhedron exactSubset;
        CGAL::copy_face_graph(subset, exactSubset);
        Nef rest = (Nef(exactSubset) - uniteSubsets(near)).regularization();
        if (rest.is_empty())
            continue;

        try {
            CGAL::convex_decomposition_3(rest);
        } catch (const CGAL::Failure_exception &) {
            qWarning() << "clip: cell near a brush entity left whole at" << box.xmin() << box.ymin() << box.zmin();
            open << subset;
            continue;
        }
        for (auto volume = ++rest.volumes_begin(); volume != rest.volumes_end(); ++volume) {
            if (!volume->mark())
                continue;
            std::vector<Point_3> points;
            ConvexHullPoints visitor{&points};
            const Nef::SFace_const_handle shell(volume->shells_begin());
            rest.visit_shell_objects(shell, visitor);
            if (points.size() < 4)
                continue;
            Polyhedron convex;
            CGAL::convex_hull_3(points.begin(), points.end(), convex);
            open << convex;
        }
    }
    return open;
}

Nef makeBox(const QVector3D &mins, const QVector3D &maxs)
{
    std::vector<ExactKernel::Point_3> points;
    for (float x : {mins.x(), maxs.x()}) {
        for (float y : {mins.y(), maxs.y()}) {
            for (float z : {mins.z(), maxs.z()})
                points.emplace_back(x, y, z);
        }
    }
    CGAL::Polyhedron_3<ExactKernel> box;
    CGAL::convex_hull_3(points.begin(), points.end(), box);
    return Nef(box);
}

} // namespace

QVector<QVector3D> buildClipTriangles(const QVector<Polyhedron> &subsets,
                                      const QVector<Polyhedron> &solidSubsets,
                                      const QVector3D &mins, const QVector3D &maxs,
                                      const QVector3D &expandMins, const QVector3D &expandMaxs,
                                      const QVector<Polyhedron> &blocked)
{
    const auto openSubsets = subtractBlocked(subsets, blocked);
    const auto expandedSubsets = expandSubsets(openSubsets, expandMins, expandMaxs);
    const auto bounds = makeBox(mins, maxs);
    const auto empty = uniteSubsets(expandedSubsets);
    const auto solid = uniteSubsets(solidSubsets);
    const auto clipVolume = (bounds - empty - solid).regularization();
    if (clipVolume.is_empty())
        return {};

    using Polygon = CGAL::Polygon_2<ExactKernel>;
    CGAL::Polygon_triangulation_decomposition_2<ExactKernel> triangulate;
    QVector<QVector3D> triangles;
    for (auto facet = clipVolume.halffacets_begin(); facet != clipVolume.halffacets_end(); ++facet) {
        if (facet->incident_volume()->mark() || !facet->twin()->incident_volume()->mark())
            continue;

        const auto &plane = facet->plane();
        std::vector<Polygon> contours;
        for (auto cycle = facet->facet_cycles_begin(); cycle != facet->facet_cycles_end(); ++cycle) {
            if (!cycle.is_shalfedge())
                continue;
            auto &contour = contours.emplace_back();
            Nef::SHalfedge_around_facet_const_circulator edge(cycle), begin(edge);
            do {
                contour.push_back(plane.to_2d(edge->source()->center_vertex()->point()));
                ++edge;
            } while (edge != begin);
            if (contour.size() < 3 || contour.area() == 0)
                contours.pop_back();
        }
        if (contours.empty())
            continue;

        const CGAL::Polygon_with_holes_2<ExactKernel> polygon(contours.front(), contours.begin() + 1, contours.end());
        std::vector<Polygon> parts;
        triangulate(polygon, std::back_inserter(parts));
        for (const auto &part : parts) {
            QVector<QVector3D> corners;
            for (const auto &vertex : part) {
                const auto point = plane.to_3d(vertex);
                corners << QVector3D(CGAL::to_double(point.x()), CGAL::to_double(point.y()), CGAL::to_double(point.z()));
            }
            if (!QVector3D::crossProduct(corners[1] - corners[0], corners[2] - corners[0]).normalized().isNull())
                triangles << corners;
        }
    }
    return triangles;
}

QString saveClipMesh(const QVector<QVector3D> &triangles, const QString &name, const QString &filePath)
{
    QMatrix4x4 toQt;
    toQt.rotate(90, 0, 1, 0);
    toQt.rotate(-90, 1, 0, 0);

    QVector<QVector3D> vertexes;
    for (int i = 0; i + 2 < triangles.size(); i += 3) {
        const auto a = toQt.map(triangles[i] / 100.0f);
        const auto b = toQt.map(triangles[i + 1] / 100.0f);
        const auto c = toQt.map(triangles[i + 2] / 100.0f);
        if (QVector3D::crossProduct(b - a, c - a).lengthSquared() > 0)
            vertexes << a << b << c;
    }

    aiScene scene;
    scene.mName.Set(name.toStdString());
    scene.mRootNode = new aiNode();
    scene.mRootNode->mName.Set((name + QStringLiteral("_clip")).toStdString());
    scene.mRootNode->mNumMeshes = 1;
    scene.mRootNode->mMeshes = new unsigned[1]{0};
    scene.mNumMeshes = 1;
    scene.mMeshes = new aiMesh *[1]{new aiMesh()};
    scene.mNumMaterials = 1;
    scene.mMaterials = new aiMaterial *[1]{new aiMaterial()};

    auto *mesh = scene.mMeshes[0];
    mesh->mName.Set("clip");
    mesh->mPrimitiveTypes = aiPrimitiveType_TRIANGLE;
    mesh->mNumFaces = vertexes.size() / 3;
    mesh->mFaces = new aiFace[mesh->mNumFaces];
    mesh->mNumVertices = mesh->mNumFaces * 3;
    mesh->mVertices = new aiVector3D[mesh->mNumVertices];
    for (unsigned i = 0; i < mesh->mNumVertices; ++i)
        mesh->mVertices[i] = aiVector3D(vertexes[i].x(), vertexes[i].y(), vertexes[i].z());
    for (unsigned i = 0; i < mesh->mNumFaces; ++i) {
        mesh->mFaces[i].mNumIndices = 3;
        mesh->mFaces[i].mIndices = new unsigned[3]{i * 3, i * 3 + 1, i * 3 + 2};
    }

    try {
        Assimp::Exporter exporter;
        if (exporter.Export(&scene, "gltf2", filePath.toStdString(), aiProcess_JoinIdenticalVertices) != aiReturn_SUCCESS)
            return QStringLiteral("BSP clip export error: %1").arg(QString::fromUtf8(exporter.GetErrorString()));
    } catch (DeadlyErrorBase &) {
        return QStringLiteral("BSP clip export error.");
    }
    return {};
}
