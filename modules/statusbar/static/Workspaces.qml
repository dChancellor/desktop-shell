import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

Item {
    id: root

    property int workspaceCount: 5
    property bool vertical: true
    property int gap: 8

    property int dot: 7
    property int activeLength: 22
    property int radius: 999

    property color idleColor: Qt.rgba(1, 1, 1, 0.25)
    property color usedColor: Qt.rgba(1, 1, 1, 0.55)
    property color activeColor: Qt.rgba(1, 1, 1, 0.90)

    function focusedWorkspaceId() {
        if (!Hyprland.focusedWorkspace)
            return 1;
        return Hyprland.focusedWorkspace.id;
    }

    function findWorkspaceById(id) {
        var m = Hyprland.workspaces;
        if (!m)
            return null;

        for (var i = 0; i < m.count; i++) {
            var ws = m.get(i);
            if (ws && ws.id === id)
                return ws;
        }
        return null;
    }

    function isUsed(id) {
        var ws = findWorkspaceById(id);
        if (!ws || !ws.toplevels)
            return false;
        return ws.toplevels.count > 0;
    }

    function gotoWs(id) {
        Hyprland.dispatch("workspace " + id);
    }

    function nextWs() {
        Hyprland.dispatch("workspace e+1");
    }
    function prevWs() {
        Hyprland.dispatch("workspace e-1");
    }

    implicitWidth: vertical ? activeLength : (workspaceCount * dot + (workspaceCount - 1) * gap) + (activeLength - dot)

    implicitHeight: vertical ? (workspaceCount * dot + (workspaceCount - 1) * gap) + (activeLength - dot) : activeLength

    WheelHandler {
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        onWheel: function (event) {
            if (event.angleDelta.y < 0)
                root.nextWs();
            else if (event.angleDelta.y > 0)
                root.prevWs();
            event.accepted = true;
        }
    }

    Flow {
        anchors.fill: parent
        flow: root.vertical ? Flow.TopToBottom : Flow.LeftToRight
        spacing: root.gap

        Repeater {
            model: root.workspaceCount

            delegate: Item {
                readonly property int wsId: index + 1
                readonly property bool active: root.focusedWorkspaceId() === wsId
                readonly property bool used: root.isUsed(wsId)

                width: root.vertical ? root.activeLength : (active ? root.activeLength : root.dot)
                height: root.vertical ? (active ? root.activeLength : root.dot) : root.activeLength

                Rectangle {
                    anchors.centerIn: parent

                    width: root.vertical ? root.dot : (active ? root.activeLength : root.dot)
                    height: root.vertical ? (active ? root.activeLength : root.dot) : root.dot

                    radius: root.radius
                    color: active ? root.activeColor : (used ? root.usedColor : root.idleColor)
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.gotoWs(wsId)
                }
            }
        }
    }
}
