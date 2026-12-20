// SPDX-License-Identifier: GPL-3.0-or-later

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QSurfaceFormat>
#include <QQuick3D>
#include <QQmlContext>

#if defined(Q_PROCESSOR_X86)
#include <immintrin.h>
#endif

#include "import_qml_plugins.h"

#include "mousecontroller.h"
#include "keycontroller.h"

int main(int argc, char *argv[])
{
    qputenv("QV4_GC_TIMELIMIT", "0");

#if defined(Q_PROCESSOR_X86)
    _mm_setcsr(_mm_getcsr() | _MM_FLUSH_ZERO_ON | _MM_DENORMALS_ZERO_ON);
#endif

#if defined(Q_OS_LINUX) && !defined(Q_OS_ANDROID)
    if (!qEnvironmentVariableIsSet("PIPEWIRE_QUANTUM"))
        qputenv("PIPEWIRE_QUANTUM", "512/48000");
#endif

    QGuiApplication app(argc, argv);

    MouseController mouseController;
    KeyController keyController;
    keyController.install(&app);

    QQmlApplicationEngine engine;
    QObject::connect(&engine, &QQmlApplicationEngine::quit, &app, &QGuiApplication::quit);
    engine.rootContext()->setContextProperty("mouseController", &mouseController);
    engine.rootContext()->setContextProperty("keyController", &keyController);
    engine.rootContext()->setContextProperty("BUILD_TIME", __TIME__);
    engine.rootContext()->setContextProperty("BUILD_DATE", __DATE__);

    QSurfaceFormat::setDefaultFormat(QQuick3D::idealSurfaceFormat());

    engine.addImportPath(QStringLiteral(":/"));
    const QUrl url(QStringLiteral("qrc:/Kwayk/App.qml"));

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl)
                             QCoreApplication::exit(-1);
                     }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}
