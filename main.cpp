#include <QGuiApplication>
#include <QIcon>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "calculator.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setApplicationName("Calculator");
    app.setApplicationDisplayName("Calculator");
    app.setOrganizationName("Puroonjay");
    app.setOrganizationDomain("puroonjay.com");
    app.setWindowIcon(QIcon(":/qt/qml/Calculator/resources/icons/calculator.jpg"));

    calculator calculator;

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("_calculator", &calculator);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Calculator", "Main");

    return QGuiApplication::exec();
}