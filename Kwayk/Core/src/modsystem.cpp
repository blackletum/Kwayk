// SPDX-License-Identifier: GPL-3.0-or-later

#include "modsystem.h"

#include <QCoreApplication>
#include <QDir>
#include <QFileInfo>
#include <QQmlComponent>
#include <QQmlContext>
#include <QQmlExpression>
#include <QQmlEngine>
#include <QResource>

namespace {

QUrl modQrcUrl(const QString &id)
{
    return QUrl(QStringLiteral("qrc:/Kwayk/Mods/%1/Mod.qml").arg(id));
}

} // namespace

ModSystem::ModSystem(QObject *parent)
    : QObject(parent)
    , m_modsPath(QCoreApplication::applicationDirPath() + QStringLiteral("/Mods"))
{
}

ModSystem::~ModSystem()
{
    clear();
}

QString ModSystem::modsPath() const
{
    return m_modsPath;
}

void ModSystem::setModsPath(const QString &path)
{
    if (m_modsPath == path)
        return;

    m_modsPath = path;
    Q_EMIT modsPathChanged();
}

QVariantList ModSystem::mods() const
{
    auto list = QVariantList{};
    list.reserve(m_mods.size());
    for (const auto &mod : m_mods) {
        auto map = QVariantMap{};
        map.insert(QStringLiteral("id"), mod.id);
        map.insert(QStringLiteral("name"), mod.name);
        map.insert(QStringLiteral("version"), mod.version);
        map.insert(QStringLiteral("description"), mod.description);
        map.insert(QStringLiteral("dependencies"), mod.dependencies);
        map.insert(QStringLiteral("running"), mod.running);
        list.append(map);
    }
    return list;
}

ModSystem::Mod *ModSystem::find(const QString &id)
{
    for (auto &mod : m_mods) {
        if (mod.id == id)
            return &mod;
    }
    return nullptr;
}

bool ModSystem::registerResource(Mod &mod)
{
    if (mod.rccPath.isEmpty() || mod.resourceRegistered)
        return true;

    if (!QResource::registerResource(mod.rccPath)) {
        Q_EMIT message(QStringLiteral("Failed to register mod resource: %1\n").arg(mod.rccPath),
                       QStringLiteral("warning"));
        return false;
    }

    mod.resourceRegistered = true;
    return true;
}

void ModSystem::unregisterResource(Mod &mod)
{
    if (!mod.resourceRegistered)
        return;

    QResource::unregisterResource(mod.rccPath);
    mod.resourceRegistered = false;
}

void ModSystem::releaseInstance(Mod &mod)
{
    if (mod.instance) {
        mod.instance->deleteLater();
        mod.instance.clear();
    }
    unregisterResource(mod);
}

bool ModSystem::createInstance(Mod &mod)
{
    if (mod.instance)
        return true;

    auto *engine = qmlEngine(this);
    if (!engine) {
        Q_EMIT message(QStringLiteral("No QML engine for mod '%1'\n").arg(mod.id),
                       QStringLiteral("warning"));
        return false;
    }

    auto component = QQmlComponent(engine, mod.url);
    if (component.isError() || !component.isReady()) {
        Q_EMIT message(QStringLiteral("Failed to load Mod.qml for '%1': %2\n")
                           .arg(mod.id, component.errorString()),
                       QStringLiteral("warning"));
        return false;
    }

    auto *instance = component.create(qmlContext(this));
    if (!instance) {
        Q_EMIT message(QStringLiteral("Failed to create Mod for '%1': %2\n")
                           .arg(mod.id, component.errorString()),
                       QStringLiteral("warning"));
        return false;
    }

    instance->setParent(this);
    QQmlEngine::setObjectOwnership(instance, QQmlEngine::CppOwnership);
    mod.instance = instance;
    return true;
}

bool ModSystem::readMetadata(Mod &mod)
{
    if (!mod.instance)
        return false;

    mod.name = mod.instance->property("name").toString();
    if (mod.name.isEmpty())
        mod.name = mod.id;

    mod.version = mod.instance->property("version").toString();
    mod.description = mod.instance->property("description").toString();

    const auto deps = mod.instance->property("dependencies");
    if (deps.userType() == QMetaType::QString)
        mod.dependencies = { deps.toString() };
    else
        mod.dependencies = deps.toStringList();

    return true;
}

bool ModSystem::invokeQmlMethod(const Mod &mod, const char *method)
{
    if (!mod.instance)
        return false;

    if (QMetaObject::invokeMethod(mod.instance.data(), method, Qt::DirectConnection))
        return true;

    auto *context = qmlContext(mod.instance.data());
    if (!context)
        context = qmlContext(this);
    if (!context) {
        Q_EMIT message(QStringLiteral("No QML context to call %1() on '%2'\n")
                           .arg(QString::fromLatin1(method), mod.id),
                       QStringLiteral("warning"));
        return false;
    }

    const auto call = QString::fromLatin1(method) + QStringLiteral("()");
    auto expression = QQmlExpression(context, mod.instance.data(), call);
    expression.setNotifyOnValueChanged(false);
    expression.evaluate();
    if (expression.hasError()) {
        Q_EMIT message(QStringLiteral("Mod '%1' %2 error: %3\n")
                           .arg(mod.id, call, expression.error().toString()),
                       QStringLiteral("warning"));
        return false;
    }
    return true;
}

bool ModSystem::openMod(Mod &mod, const QString &rccPath)
{
    mod.rccPath = rccPath;
    mod.id = QFileInfo(rccPath).completeBaseName();
    mod.url = modQrcUrl(mod.id);
    if (mod.id.isEmpty()) {
        Q_EMIT message(QStringLiteral("Invalid mod rcc path: %1\n").arg(rccPath),
                       QStringLiteral("warning"));
        return false;
    }

    if (!registerResource(mod))
        return false;

    if (!createInstance(mod))
        return false;

    const auto ok = readMetadata(mod);
    releaseInstance(mod);
    return ok;
}

bool ModSystem::startMod(Mod &mod)
{
    if (mod.running)
        return true;

    if (!registerResource(mod) || !createInstance(mod)) {
        stopMod(mod);
        return false;
    }

    if (!invokeQmlMethod(mod, "initialize")) {
        stopMod(mod);
        return false;
    }

    mod.running = true;
    return true;
}

void ModSystem::stopMod(Mod &mod)
{
    unregisterResource(mod);
    mod.running = false;
}

void ModSystem::stopActive()
{
    for (auto it = m_activeMods.crbegin(); it != m_activeMods.crend(); ++it) {
        if (auto *mod = find(*it))
            stopMod(*mod);
    }
    m_activeMods.clear();
}

bool ModSystem::checkCircularDependency(const QString &id, QStringList *out)
{
    out->clear();
    auto circularityCheckQueue = QStringList{};
    return checkCircularDependency(id, *out, circularityCheckQueue);
}

bool ModSystem::checkCircularDependency(const QString &id, QStringList &queue, QStringList &circularityCheckQueue)
{
    if (queue.contains(id))
        return true;

    if (circularityCheckQueue.contains(id)) {
        auto error = QStringLiteral("Circular dependency detected:\n");
        const auto index = circularityCheckQueue.indexOf(id);
        for (int i = index; i < circularityCheckQueue.size(); ++i) {
            const auto *dep = find(circularityCheckQueue.at(i));
            const auto name = dep ? dep->name : circularityCheckQueue.at(i);
            error += QStringLiteral("%1 depends on\n").arg(name);
        }
        const auto *mod = find(id);
        error += mod ? mod->name : id;
        error += QLatin1Char('\n');
        Q_EMIT message(error, QStringLiteral("warning"));
        return false;
    }

    auto *mod = find(id);
    if (!mod) {
        Q_EMIT message(QStringLiteral("Missing dependency '%1'\n").arg(id),
                       QStringLiteral("warning"));
        return false;
    }

    circularityCheckQueue.append(id);

    for (const auto &dep : std::as_const(mod->dependencies)) {
        if (!checkCircularDependency(dep, queue, circularityCheckQueue))
            return false;
    }

    queue.append(id);
    return true;
}

void ModSystem::clear()
{
    if (m_mods.isEmpty())
        return;

    stopActive();
    for (auto &mod : m_mods)
        releaseInstance(mod);
    m_mods.clear();
    Q_EMIT modsChanged();
}

void ModSystem::discover()
{
    clear();

    const auto modsDir = QDir(m_modsPath);
    if (!modsDir.exists()) {
        Q_EMIT message(QStringLiteral("Mods path not found: %1\n").arg(m_modsPath),
                       QStringLiteral("warning"));
        Q_EMIT modsChanged();
        return;
    }

    const auto entries = modsDir.entryInfoList({QStringLiteral("*.rcc")}, QDir::Files, QDir::Name);
    m_mods.reserve(m_mods.size() + entries.size());
    for (const auto &entry : std::as_const(entries)) {
        auto mod = Mod{};
        if (!openMod(mod, entry.absoluteFilePath()))
            continue;

        m_mods.append(std::move(mod));
        const auto &added = m_mods.last();
        Q_EMIT message(QStringLiteral("Found mod: %1\n").arg(added.name),
                       QStringLiteral("system"));
    }

    Q_EMIT modsChanged();
}

bool ModSystem::start(const QString &id)
{
    auto *mod = find(id);
    if (!mod) {
        Q_EMIT message(QStringLiteral("Unknown mod: %1\n").arg(id), QStringLiteral("warning"));
        return false;
    }

    auto queue = QStringList{};
    if (!checkCircularDependency(id, &queue))
        return false;

    Q_EMIT aboutToStart();
    stopActive();
    Q_EMIT aboutToInitialize();

    for (const auto &modId : std::as_const(queue)) {
        auto *item = find(modId);
        if (!item || !registerResource(*item)) {
            stopActive();
            return false;
        }
        m_activeMods.append(modId);
    }

    if (!startMod(*mod)) {
        stopActive();
        return false;
    }

    Q_EMIT message(QStringLiteral("Started mod: %1\n").arg(mod->name), QStringLiteral("system"));
    Q_EMIT modsChanged();
    return true;
}

bool ModSystem::invoke(const QString &id, const QString &method)
{
    auto *mod = find(id);
    if (!mod) {
        Q_EMIT message(QStringLiteral("Unknown mod: %1\n").arg(id), QStringLiteral("warning"));
        return false;
    }

    if (!mod->instance) {
        Q_EMIT message(QStringLiteral("Mod '%1' is not loaded\n").arg(id), QStringLiteral("warning"));
        return false;
    }

    if (method.isEmpty())
        return false;

    return invokeQmlMethod(*mod, method.toUtf8().constData());
}

void ModSystem::stop(const QString &id)
{
    if (m_activeMods.isEmpty() || m_activeMods.last() != id)
        return;

    const auto *selected = find(id);
    const auto name = selected ? selected->name : id;
    stopActive();
    Q_EMIT message(QStringLiteral("Stopped mod: %1\n").arg(name), QStringLiteral("system"));
    Q_EMIT modsChanged();
}

void ModSystem::stopAll()
{
    if (m_activeMods.isEmpty())
        return;

    stopActive();
    Q_EMIT modsChanged();
}
