#include "calculator.h"

namespace {
QString operatorDisplayText(const QString &op)
{
    if (op == "*") {
        return QStringLiteral("x");
    }
    if (op == "/") {
        return QStringLiteral("\u00F7");
    }
    return op;
}
}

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
    if (m_displayText == "Error") {
        m_first = 0.0;
        m_op.clear();
        m_displayText = value;
        m_waitingForOperand = false;
        m_justCalculated = false;
    } else if (m_waitingForOperand || m_justCalculated || m_displayText == "0") {
        m_displayText = value;
        m_waitingForOperand = false;
        m_justCalculated = false;
    } else {
        m_displayText += value;
    }

    emit displayTextChanged();
}

void calculator::setOperator(const QString &op)
{
    if (m_displayText == "Error") {
        return;
    }

    if (!m_waitingForOperand) {
        double current = m_displayText.toDouble();
        if (!m_op.isEmpty()) {
            double result = 0.0;
            if (!evaluate(current, result)) {
                setErrorState();
                return;
            }
            m_first = result;
        } else {
            m_first = current;
        }
    }

    m_op = op;
    m_displayText = operatorDisplayText(op);
    m_waitingForOperand = true;
    m_justCalculated = false;
    emit displayTextChanged();
}

void calculator::calculate()
{
    if (m_op.isEmpty() || m_waitingForOperand) {
        return;
    }

    double second = m_displayText.toDouble();
    double ans = 0.0;
    if (!evaluate(second, ans)) {
        setErrorState();
        return;
    }

    if (ans == 0.0) {
        ans = 0.0;
    }

    m_displayText = QString::number(ans, 'g', 12);
    m_first = ans;
    m_op.clear();
    m_waitingForOperand = false;
    m_justCalculated = true;
    emit displayTextChanged();
}

void calculator::clearAll()
{
    m_first = 0.0;
    m_op.clear();
    m_displayText = "0";
    m_waitingForOperand = false;
    m_justCalculated = false;
    emit displayTextChanged();
}

void calculator::setErrorState()
{
    m_first = 0.0;
    m_op.clear();
    m_displayText = "Error";
    m_waitingForOperand = false;
    m_justCalculated = false;
    emit displayTextChanged();
}

bool calculator::evaluate(double second, double &result) const
{
    if (m_op == "+") {
        result = m_first + second;
        return true;
    }
    if (m_op == "-") {
        result = m_first - second;
        return true;
    }
    if (m_op == "*") {
        result = m_first * second;
        return true;
    }
    if (m_op == "/") {
        if (second == 0.0) {
            return false;
        }
        result = m_first / second;
        return true;
    }
    return false;
}