import QtQuick
import QtQuick.Layouts
import "../../../"
import "../../../components/" as Components
import Quickshell

Components.SlidePanel {
    id: root

    property var menuHandle: null
    property var requestClose: null
    property string title: ""

    property int minMenuWidth: 180
    property int maxMenuWidth: 520

    property var _stack: []
    property var _current: menuHandle

    function _resetToRoot() {
        _stack = [];
        _current = menuHandle;
    }
    function pushMenu(handle) {
        if (!handle)
            return;
        _stack.push(_current);
        _current = handle;
    }
    function popMenu() {
        if (_stack.length > 0)
            _current = _stack.pop();
    }

    onMenuHandleChanged: _resetToRoot()
    Component.onCompleted: _resetToRoot()

    QsMenuOpener {
        id: opener
        menu: root._current
    }

    Item {
        id: contentRoot

        implicitWidth: Math.min(root.maxMenuWidth, Math.max(root.minMenuWidth, layout.implicitWidth))
        implicitHeight: layout.implicitHeight

        width: implicitWidth
        height: implicitHeight

        ColumnLayout {
            id: layout
            spacing: 8

            implicitWidth: Math.max(headerItem.visible ? headerText.implicitWidth : 0, entriesColumn.implicitWidth, root.minMenuWidth)

            Item {
                id: headerItem
                visible: root.title.length > 0
                Layout.fillWidth: true
                implicitHeight: 24

                Text {
                    id: headerText
                    anchors.verticalCenter: parent.verticalCenter
                    text: root.title
                    color: Theme.textPrimary ?? "white"
                    font.pixelSize: 13
                    font.bold: true
                    elide: Text.ElideRight
                }
            }
            Text {
                visible: !root._current
                text: "No menu"
                opacity: 0.6
                color: Theme.textPrimary ?? "white"
                font.pixelSize: 12
            }

            ColumnLayout {
                id: entriesColumn
                visible: !!root._current
                spacing: 4
                Layout.fillWidth: true

                implicitWidth: {
                    let w = 0;
                    const kids = entriesColumn.children;
                    for (let i = 0; i < kids.length; i++) {
                        const c = kids[i];
                        if (!c || !c.visible)
                            continue;
                        w = Math.max(w, c.implicitWidth || 0);
                    }
                    return w;
                }

                Repeater {
                    model: root._current ? opener.children : []

                    delegate: Components.MenuItemDelegate {
                        Layout.fillWidth: true
                        minWidth: root.minMenuWidth

                        onSubmenuRequested: root.pushMenu(modelData)
                        onTriggered: {
                            if (typeof root.requestClose === "function")
                                root.requestClose();
                        }
                    }
                }
            }
        }
    }
}
