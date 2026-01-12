import QtQuick

Item {
    id: root

    readonly property bool hovered: hoverHandler.hovered

    default property alias content: contentItem.data

    property int hitWidth: contentItem.implicitWidth
    property int hitHeight: contentItem.implicitHeight
    implicitWidth: hitWidth
    implicitHeight: hitHeight

    Item {
        id: contentItem

        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height

        anchors.centerIn: parent
    }

    HoverHandler {
        id: hoverHandler
    }

    signal entered
    signal exited

    onHoveredChanged: {
        if (hovered) {
            entered();
        } else {
            exited();
        }
    }
}
