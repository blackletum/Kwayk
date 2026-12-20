// SPDX-License-Identifier: GPL-3.0-or-later

#include "worldnode.h"

#include <QJSEngine>
#include <QMetaMethod>
#include <QVariant>
#include <algorithm>
#include <utility>

WorldNode::~WorldNode()
{
    for (QObject *child : m_children.keys())
        disconnect(child, nullptr, this, nullptr);
}

void WorldNode::itemChange(ItemChange change, const ItemChangeData &data)
{
    QQuick3DNode::itemChange(change, data);
    if (!m_initialized)
        return;

    if (change == ItemChildAddedChange)
        addChild(data.item);
    else if (change == ItemChildRemovedChange)
        removeChild(data.item);
}

void WorldNode::addChild(QObject *child)
{
    if (m_children.contains(child))
        return;

    m_children.insert(child, m_nextOrder++);
    m_pendingChildren.insert(child);
    connect(child, &QObject::destroyed, this, [this, child]() { removeChild(child); });
}

void WorldNode::removeEntry(Index &index, QObject *child, const Entry &entry)
{
    if (entry.value.isEmpty())
        return;

    auto bucket = index.values.find(entry.value);
    if (bucket == index.values.end())
        return;
    bucket->removeOne(child);
    if (bucket->isEmpty())
        index.values.erase(bucket);
}

void WorldNode::removeChild(QObject *child)
{
    if (!m_children.remove(child))
        return;

    m_pendingChildren.remove(child);
    for (auto &index : m_indexes) {
        auto entry = index.entries.find(child);
        if (entry == index.entries.end())
            continue;
        removeEntry(index, child, *entry);
        index.entries.erase(entry);
    }
    disconnect(child, nullptr, this, nullptr);
}

void WorldNode::updateEntry(Index &index, QObject *child, Entry &entry)
{
    const QVariant variant = entry.property.read(child);
    const QString value = variant.typeId() == QMetaType::QString ? variant.toString() : QString();
    if (value == entry.value)
        return;

    removeEntry(index, child, entry);
    entry.value = value;
    if (value.isEmpty())
        return;

    auto &bucket = index.values[entry.value];
    const quint64 order = m_children.value(child);
    const auto position = std::lower_bound(bucket.begin(), bucket.end(), order,
                                          [this](QObject *object, quint64 order) {
        return m_children.value(object) < order;
    });
    bucket.insert(position, child);
}

void WorldNode::indexChild(Index &index, const QByteArray &property, QObject *child)
{
    const int propertyIndex = child->metaObject()->indexOfProperty(property.constData());
    if (propertyIndex < 0)
        return;

    Entry entry;
    entry.property = child->metaObject()->property(propertyIndex);
    if (entry.property.hasNotifySignal()) {
        static const QMetaMethod slot =
                staticMetaObject.method(staticMetaObject.indexOfSlot("indexedPropertyChanged()"));
        connect(child, entry.property.notifySignal(), this, slot, Qt::UniqueConnection);
    }
    updateEntry(index, child, entry);
    index.entries.insert(child, entry);
}

void WorldNode::indexedPropertyChanged()
{
    QObject *child = sender();
    for (auto &index : m_indexes) {
        auto entry = index.entries.find(child);
        if (entry != index.entries.end())
            updateEntry(index, child, *entry);
    }
}

QJSValue WorldNode::find(const QString &property, const QJSValue &value)
{
    QJSEngine *engine = qjsEngine(this);
    if (!engine)
        return {};

    QJSValue result = engine->newArray();
    quint32 count = 0;
    const QByteArray name = property.toUtf8();
    if (!value.isString() || value.toString().isEmpty()) {
        for (QQuick3DObject *child : childItems()) {
            if (child->property("removed").toBool())
                continue;
            const QJSValue candidate = engine->toScriptValue(child->property(name.constData()));
            if (candidate.strictlyEquals(value))
                result.setProperty(count++, engine->newQObject(child));
        }
        return result;
    }

    if (!m_initialized) {
        m_initialized = true;
        for (QQuick3DObject *child : childItems())
            addChild(child);
    }

    const auto pending = std::exchange(m_pendingChildren, {});
    for (QObject *child : pending) {
        for (auto index = m_indexes.begin(); index != m_indexes.end(); ++index)
            indexChild(*index, index.key(), child);
    }

    auto index = m_indexes.find(name);
    if (index == m_indexes.end()) {
        index = m_indexes.insert(name, Index());
        for (QObject *child : m_children.keys())
            indexChild(*index, name, child);
    }

    const auto bucket = index->values.constFind(value.toString());
    if (bucket != index->values.cend()) {
        for (QObject *child : *bucket) {
            if (!child->property("removed").toBool())
                result.setProperty(count++, engine->newQObject(child));
        }
    }
    return result;
}
