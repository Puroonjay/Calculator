#include "calculator.h"

calculator::calculator(QObject *parent)
    : QObject(parent)
{
}

QString calculator::displayText() const
{
    return m_displayText;
}

void calculator::appendInput(const QString &value)
{
    if (m_displayText == "0") {
        m_displayText = value;
    } else {
        m_displayText += value;
    }

    emit displayTextChanged();
}

void calculator::setOperator(const QString &op)
{
    m_first = m_displayText.toDouble();
    m_op = op;
    m_displayText = op;
    emit displayTextChanged();
}

void calculator::calculate()
{
    double second = m_displayText.toDouble();
    double ans = 0.0;

    if (m_op == "+") {
        ans = m_first + second;
    } else if (m_op == "-") {
        ans = m_first - second;
    } else if (m_op == "*") {
        ans = m_first * second;
    } else if (m_op == "/") {
        if (second == 0.0) {
            m_displayText = "Error";
            emit displayTextChanged();
            return;
        }
        ans = m_first / second;
    } else {
        return;
    }

    m_displayText = QString::number(ans);
    m_op.clear();
    emit displayTextChanged();
}

void calculator::clearAll()
{
    m_first = 0.0;
    m_op.clear();
    m_displayText = "0";
    emit displayTextChanged();
}