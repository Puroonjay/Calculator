#include <QGuiApplication>
#include <QIcon>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setApplicationName("Calculator");
    app.setApplicationDisplayName("Calculator");
    app.setOrganizationDomain("puroonjay.com");
    app.setWindowIcon(QIcon(":/qt/qml/Calculator/resources/icons/calculator.jpg"));

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Calculator", "Main");

    return QGuiApplication::exec();
}
