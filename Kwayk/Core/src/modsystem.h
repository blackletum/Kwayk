// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef MODSYSTEM_H
#define MODSYSTEM_H

#include <QList>
#include <QObject>
#include <QPointer>
#include <QString>
#include <QStringList>
#include <QUrl>
#include <QVariantList>
#include <QVariantMap>
#include <QQmlEngine>

class ModSystem : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString modsPath READ modsPath WRITE setModsPath NOTIFY modsPathChanged)
    Q_PROPERTY(QVariantList mods READ mods NOTIFY modsChanged)
    QML_ELEMENT

public:
    explicit ModSystem(QObject *parent = nullptr);
    ~ModSystem() override;

    QString modsPath() const;
    void setModsPath(const QString &path);

    QVariantList mods() const;

    Q_INVOKABLE void discover();
    Q_INVOKABLE bool start(const QString &id);
    Q_INVOKABLE void stopAll();
    Q_INVOKABLE void stop(const QString &id);

    Q_INVOKABLE bool invoke(const QString &id, const QString &method);

Q_SIGNALS:
    void modsPathChanged();
    void modsChanged();
    void message(const QString &text, const QString &type);
    void aboutToStart();
    void aboutToInitialize();

private:
    struct Mod {
        QString id;
        QString rccPath;
        QUrl url;
        QString name;
        QString version;
        QString description;
        QStringList dependencies;
        bool resourceRegistered = false;
        bool running = false;
        QPointer<QObject> instance;
    };

    Mod *find(const QString &id);
    void clear();

    bool checkCircularDependency(const QString &id, QStringList *out);
    bool checkCircularDependency(const QString &id, QStringList &queue, QStringList &circularityCheckQueue);
    void stopActive();

    bool openMod(Mod &mod, const QString &rccPath);
    bool startMod(Mod &mod);
    void stopMod(Mod &mod);

    bool registerResource(Mod &mod);
    void unregisterResource(Mod &mod);
    void releaseInstance(Mod &mod);
    bool createInstance(Mod &mod);
    bool readMetadata(Mod &mod);
    bool invokeQmlMethod(const Mod &mod, const char *method);

    QString m_modsPath;
    QList<Mod> m_mods;
    QStringList m_activeMods;
};

#endif // MODSYSTEM_H
