// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef WORLDNODE_H
#define WORLDNODE_H

#include <QtQuick3D/private/qquick3dnode_p.h>
#include <QHash>
#include <QJSValue>
#include <QList>
#include <QMetaProperty>
#include <QSet>

class WorldNode : public QQuick3DNode
{
    Q_OBJECT
    QML_ELEMENT

public:
    using QQuick3DNode::QQuick3DNode;
    ~WorldNode() override;

    Q_INVOKABLE QJSValue find(const QString &property, const QJSValue &value);

protected:
    void itemChange(ItemChange change, const ItemChangeData &data) override;

private slots:
    void indexedPropertyChanged();

private:
    // empty for a child not in the index
    struct Entry {
        QMetaProperty property;
        QString value;
    };

    struct Index {
        QHash<QString, QList<QObject *>> values;
        QHash<QObject *, Entry> entries;
    };

    void addChild(QObject *child);
    void removeChild(QObject *child);
    void indexChild(Index &index, const QByteArray &property, QObject *child);
    void updateEntry(Index &index, QObject *child, Entry &entry);
    void removeEntry(Index &index, QObject *child, const Entry &entry);

    QHash<QObject *, quint64> m_children;
    QSet<QObject *> m_pendingChildren;
    QHash<QByteArray, Index> m_indexes;
    quint64 m_nextOrder = 0;
    bool m_initialized = false;
};

#endif // WORLDNODE_H
