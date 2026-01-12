import QtQuick
import QtQuick.Layouts
import Quickshell
import "../../../"

Rectangle {
    id: root

    Layout.preferredWidth: parent.width
    Layout.preferredHeight: 50
    color: "transparent"
    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    ColumnLayout {
        anchors.centerIn: root
        Repeater {
            model: ["hh", "mm"]
            Text {
                text: Qt.formatDateTime(clock.date, modelData)
                horizontalAlignment: Text.AlignHCenter
                width: parent.width
                font.pointSize: 14
                color: "white"
            }
        }
    }
}
