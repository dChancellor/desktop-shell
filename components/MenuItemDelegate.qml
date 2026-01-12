import QtQuick
import "../"

Item {
    id: root

    required property var modelData

    property int minWidth: 180
    property int leftPadding: 10
    property int rightPadding: 10
    property int itemSpacing: 10

    signal triggered
    signal submenuRequested

    implicitHeight: modelData.isSeparator ? 10 : 30
    implicitWidth: modelData.isSeparator ? minWidth : Math.max(minWidth, leftPadding + labelText.implicitWidth + (modelData.hasChildren ? (itemSpacing + arrowText.implicitWidth) : 0) + rightPadding)

    Rectangle {
        visible: modelData.isSeparator
        anchors.verticalCenter: parent.verticalCenter
        width: parent.width
        height: 1
        opacity: 0.22
        color: Theme.foreground
    }

    Rectangle {
        visible: !modelData.isSeparator
        anchors.fill: parent
        radius: Theme.borderRadius
        color: Theme.backgroundSecondary
        opacity: hover.hovered ? 1.0 : 0.0
    }

    HoverHandler {
        id: hover
    }

    Row {
        id: row
        visible: !modelData.isSeparator
        anchors.fill: parent
        anchors.leftMargin: root.leftPadding
        anchors.rightMargin: root.rightPadding
        spacing: root.itemSpacing

        Text {
            id: labelText
            text: modelData.text
            color: Theme.foreground
            opacity: modelData.enabled ? 1.0 : 0.45
            font.pixelSize: Theme.fontSizeNormal
            elide: Text.ElideRight
            anchors.verticalCenter: parent.verticalCenter

            width: Math.max(0, row.width - (modelData.hasChildren ? (arrowText.implicitWidth + root.itemSpacing) : 0))
        }

        Text {
            id: arrowText
            visible: modelData.hasChildren
            text: "›"
            color: Theme.foreground
            opacity: 0.7
            font.pixelSize: Theme.fontSizeLarge
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        visible: !modelData.isSeparator
        anchors.fill: parent
        enabled: modelData.enabled
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            if (modelData.hasChildren) {
                root.submenuRequested();
                return;
            }
            modelData.triggered();
            root.triggered();
        }
    }
}
