#pragma once

#include <QObject>
#include <QString>

class calculator : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString displayText READ displayText NOTIFY displayTextChanged)

public:
    explicit calculator(QObject *parent = nullptr);

    QString displayText() const;

    Q_INVOKABLE void appendInput(const QString &value);
    Q_INVOKABLE void setOperator(const QString &op);
    Q_INVOKABLE void calculate();
    Q_INVOKABLE void clearAll();

signals:
    void displayTextChanged();

private:
    bool evaluate(double second, double &result) const;
    void setErrorState();

    double m_first = 0.0;
    QString m_op;
    QString m_displayText = "0";
    bool m_waitingForOperand = false;
    bool m_justCalculated = false;
};