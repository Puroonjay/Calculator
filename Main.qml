pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 360
    height: 540
    minimumWidth: 300
    minimumHeight: 450
    visible: true
    title: qsTr("Calculator")

    readonly property color bgColor: "#0f1218"
    readonly property color surfaceColor: "#171c26"
    readonly property color surfaceBorder: "#252c3b"
    readonly property color btnColor: "#1d2330"
    readonly property color btnHoverColor: "#252d3d"
    readonly property color btnPressedColor: "#171c27"
    readonly property color clearBtnColor: "#262e3e"
    readonly property color clearHoverColor: "#303a4e"
    readonly property color clearPressedColor: "#202735"
    readonly property color opBtnColor: "#1b334b"
    readonly property color opHoverColor: "#234260"
    readonly property color opPressedColor: "#172b3f"
    readonly property color opTextColor: "#6ec1f5"
    readonly property color eqBtnColor: "#e08e26"
    readonly property color eqHoverColor: "#eb9b34"
    readonly property color eqPressedColor: "#c97b18"
    readonly property color textColor: "#f3f6fb"
    readonly property color dangerTextColor: "#f87171"

    color: bgColor

    component CalcButton: Button {
        id: btn
        property string kind: "digit"
        property int fontSize: 22

        implicitWidth: 0
        implicitHeight: 0
        Layout.preferredWidth: 1
        Layout.preferredHeight: 1
        Layout.fillWidth: true
        Layout.fillHeight: true
        hoverEnabled: true
        focusPolicy: Qt.NoFocus

        scale: btn.down ? 0.96 : 1.0
        Behavior on scale {
            NumberAnimation { duration: 85; easing.type: Easing.OutCubic }
        }

        background: Rectangle {
            radius: 14
            border.width: (btn.kind === "digit" || btn.kind === "clear") ? 1 : 0
            border.color: window.surfaceBorder
            color: {
                if (btn.kind === "eq") {
                    return btn.down ? window.eqPressedColor
                         : (btn.hovered ? window.eqHoverColor : window.eqBtnColor)
                }
                if (btn.kind === "op") {
                    return btn.down ? window.opPressedColor
                         : (btn.hovered ? window.opHoverColor : window.opBtnColor)
                }
                if (btn.kind === "clear") {
                    return btn.down ? window.clearPressedColor
                         : (btn.hovered ? window.clearHoverColor : window.clearBtnColor)
                }
                return btn.down ? window.btnPressedColor
                     : (btn.hovered ? window.btnHoverColor : window.btnColor)
            }
            Behavior on color { ColorAnimation { duration: 120 } }
        }

        contentItem: Text {
            text: btn.text
            font.pixelSize: btn.fontSize
            font.weight: (btn.kind === "op" || btn.kind === "eq") ? Font.DemiBold : Font.Medium
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            color: {
                if (btn.kind === "eq") return "#ffffff"
                if (btn.kind === "op") return window.opTextColor
                if (btn.kind === "clear") return window.dangerTextColor
                return window.textColor
            }
        }
    }

    Item {
        anchors.fill: parent
        focus: true

        Keys.onPressed: function(event) {
            if (event.key >= Qt.Key_0 && event.key <= Qt.Key_9) {
                _calculator.appendInput(String.fromCharCode(event.key))
            } else if (event.key === Qt.Key_Plus) {
                _calculator.setOperator("+")
            } else if (event.key === Qt.Key_Minus) {
                _calculator.setOperator("-")
            } else if (event.key === Qt.Key_Asterisk) {
                _calculator.setOperator("*")
            } else if (event.key === Qt.Key_Slash) {
                _calculator.setOperator("/")
            } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || event.key === Qt.Key_Equal) {
                _calculator.calculate()
            } else if (event.key === Qt.Key_Escape || event.key === Qt.Key_Delete) {
                _calculator.clearAll()
            } else {
                return
            }
            event.accepted = true
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 14

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 112
                radius: 18
                color: window.surfaceColor
                border.width: 1
                border.color: window.surfaceBorder

                Label {
                    anchors.fill: parent
                    anchors.margins: 18
                    text: _calculator.displayText
                    color: window.textColor
                    font.pixelSize: 42
                    font.weight: Font.DemiBold
                    fontSizeMode: Text.HorizontalFit
                    minimumPixelSize: 20
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                }
            }

            GridLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                columns: 4
                rowSpacing: 10
                columnSpacing: 10
                uniformCellWidths: true
                uniformCellHeights: true

                CalcButton { text: "7"; onClicked: _calculator.appendInput("7") }
                CalcButton { text: "8"; onClicked: _calculator.appendInput("8") }
                CalcButton { text: "9"; onClicked: _calculator.appendInput("9") }
                CalcButton { text: "÷"; kind: "op"; fontSize: 24; onClicked: _calculator.setOperator("/") }

                CalcButton { text: "4"; onClicked: _calculator.appendInput("4") }
                CalcButton { text: "5"; onClicked: _calculator.appendInput("5") }
                CalcButton { text: "6"; onClicked: _calculator.appendInput("6") }
                CalcButton { text: "×"; kind: "op"; fontSize: 24; onClicked: _calculator.setOperator("*") }

                CalcButton { text: "1"; onClicked: _calculator.appendInput("1") }
                CalcButton { text: "2"; onClicked: _calculator.appendInput("2") }
                CalcButton { text: "3"; onClicked: _calculator.appendInput("3") }
                CalcButton { text: "−"; kind: "op"; fontSize: 24; onClicked: _calculator.setOperator("-") }

                CalcButton { text: "C"; kind: "clear"; fontSize: 20; onClicked: _calculator.clearAll() }
                CalcButton { text: "0"; onClicked: _calculator.appendInput("0") }
                CalcButton { text: "="; kind: "eq"; fontSize: 24; onClicked: _calculator.calculate() }
                CalcButton { text: "+"; kind: "op"; fontSize: 24; onClicked: _calculator.setOperator("+") }
            }
        }
    }
}
