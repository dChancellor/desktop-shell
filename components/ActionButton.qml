import QtQuick
import QtQuick.Layouts
import "../"

Rectangle {
    id: root

    property string icon: ""
    property string iconFont: Theme.font
    property string label: ""
    property color accentColor: Theme.foreground

    signal clicked

    Layout.fillWidth: true
    Layout.preferredHeight: 50
    Layout.preferredWidth: 200

    color: hover.hovered ? Theme.backgroundTertiary : Theme.backgroundSecondary
    border.color: Theme.border
    border.width: Theme.borderWidth
    radius: Theme.borderRadius

    HoverHandler { id: hover }

    RowLayout {
        anchors.centerIn: parent
        spacing: Theme.spacing

        Text {
            text: root.icon
            color: root.accentColor
            font.pixelSize: 20
            font.family: root.iconFont
        }

        Text {
            text: root.label
            color: root.accentColor
            font.pixelSize: Theme.fontSizeNormal
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
