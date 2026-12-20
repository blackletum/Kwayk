// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef CLIPMESH_H
#define CLIPMESH_H

#include <QString>
#include <QVector>
#include <QVector3D>

#include <CGAL/Exact_predicates_inexact_constructions_kernel.h>
#include <CGAL/Polyhedron_3.h>

typedef CGAL::Exact_predicates_inexact_constructions_kernel K;
typedef CGAL::Polyhedron_3<K> Polyhedron;
typedef K::Point_3 Point_3;

QVector<QVector3D> buildClipTriangles(const QVector<Polyhedron> &subsets,
                                      const QVector<Polyhedron> &solidSubsets,
                                      const QVector3D &mins, const QVector3D &maxs,
                                      const QVector3D &expandMins, const QVector3D &expandMaxs,
                                      const QVector<Polyhedron> &blocked = {});

QString saveClipMesh(const QVector<QVector3D> &triangles, const QString &name, const QString &filePath);

#endif
