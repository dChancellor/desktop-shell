import QtQuick
import "../../../components" as Components
import "../../../"

Components.SlidePanelTrigger {
    id: root

    Rectangle {
        implicitWidth: 48
        implicitHeight: 40
        radius: 8
        color: root.hovered ? Theme.backgroundSecondary : "transparent"

        Text {
            anchors.centerIn: parent
            text: "⏻"
            color: Theme.error
            font.pixelSize: 24
            font.bold: true
        }
    }
}
