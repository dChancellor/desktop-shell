import QtQuick
import QtQuick.Shapes

Item {
    id: root

    enum Corner {
        TopLeft,
        TopRight,
        BottomLeft,
        BottomRight
    }

    property int corner: SlidePanelConnector.Corner.TopLeft
    property int size: 22
    property color fill: "transparent"

    width: size
    height: size

    Shape {
        anchors.fill: parent
        visible: root.corner === SlidePanelConnector.Corner.TopLeft

        ShapePath {
            fillColor: root.fill
            strokeColor: "transparent"
            startX: 0
            startY: 0
            PathArc {
                x: root.size
                y: root.size
                radiusX: root.size
                radiusY: root.size
                direction: PathArc.Counterclockwise
            }
            PathLine { x: 0; y: root.size }
            PathLine { x: 0; y: 0 }
        }
    }

    Shape {
        anchors.fill: parent
        visible: root.corner === SlidePanelConnector.Corner.BottomLeft

        ShapePath {
            fillColor: root.fill
            strokeColor: "transparent"
            startX: 0
            startY: root.size
            PathArc {
                x: root.size
                y: 0
                radiusX: root.size
                radiusY: root.size
                direction: PathArc.Clockwise
            }
            PathLine { x: 0; y: 0 }
            PathLine { x: 0; y: root.size }
        }
    }

    Shape {
        anchors.fill: parent
        visible: root.corner === SlidePanelConnector.Corner.TopRight

        ShapePath {
            fillColor: root.fill
            strokeColor: "transparent"
            startX: root.size
            startY: 0
            PathArc {
                x: 0
                y: root.size
                radiusX: root.size
                radiusY: root.size
                direction: PathArc.Clockwise
            }
            PathLine { x: root.size; y: root.size }
            PathLine { x: root.size; y: 0 }
        }
    }

    Shape {
        anchors.fill: parent
        visible: root.corner === SlidePanelConnector.Corner.BottomRight

        ShapePath {
            fillColor: root.fill
            strokeColor: "transparent"
            startX: root.size
            startY: root.size
            PathArc {
                x: 0
                y: 0
                radiusX: root.size
                radiusY: root.size
                direction: PathArc.Counterclockwise
            }
            PathLine { x: root.size; y: 0 }
            PathLine { x: root.size; y: root.size }
        }
    }
}
