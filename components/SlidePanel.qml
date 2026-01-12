import QtQuick
import QtQuick.Shapes
import QtQuick.Effects
import "../"

Item {
    id: root

    enum Direction {
        Left,
        Right,
        Up,
        Down
    }

    property int direction: SlidePanel.Direction.Right

    property bool open: false

    property int duration: 180

    property int easingType: Easing.OutCubic

    property int radius: 8

    property color panelColor: Theme.background

    property int panelPadding: 12

    property int anchor: 0

    property bool showConnectors: true

    property int connectorSize: 22

    property color connectorColor: panelColor

    property bool showShadow: true

    property int shadowWidth: 12

    property color shadowColor: Theme.dropShadow

    property bool keepOpenOnHover: true

    readonly property bool _showAnchorConnector: !showConnectors && anchor !== 0

    readonly property int _connectorWidth: {
        if (direction !== SlidePanel.Direction.Up && direction !== SlidePanel.Direction.Down)
            return 0;
        if (showConnectors)
            return 2 * connectorSize;
        if (_showAnchorConnector)
            return connectorSize;
        return 0;
    }
    readonly property int _connectorHeight: {
        if (direction !== SlidePanel.Direction.Left && direction !== SlidePanel.Direction.Right)
            return 0;
        if (showConnectors)
            return 2 * connectorSize;
        if (_showAnchorConnector)
            return connectorSize;
        return 0;
    }

    readonly property bool _hasAnyConnector: showConnectors || _showAnchorConnector
    readonly property int _shadowWidthExtra: showShadow && (direction === SlidePanel.Direction.Left || direction === SlidePanel.Direction.Right) ? shadowWidth : (showShadow && _hasAnyConnector ? shadowWidth : 0)
    readonly property int _shadowHeightExtra: showShadow && (direction === SlidePanel.Direction.Up || direction === SlidePanel.Direction.Down) ? shadowWidth : (showShadow && _hasAnyConnector ? shadowWidth : 0)
    readonly property int _shadowOffsetX: showShadow && _hasAnyConnector && (direction === SlidePanel.Direction.Up || direction === SlidePanel.Direction.Down) ? shadowWidth / 2 : 0
    readonly property int _shadowOffsetY: showShadow && _hasAnyConnector && (direction === SlidePanel.Direction.Left || direction === SlidePanel.Direction.Right) ? shadowWidth / 2 : 0

    implicitWidth: panel.implicitWidth + _connectorWidth + _shadowWidthExtra
    implicitHeight: panel.implicitHeight + _connectorHeight + _shadowHeightExtra

    default property alias content: contentItem.data

    readonly property Item panelItem: panel

    readonly property real visibleContentOffsetX: panel.connectorOffsetX
    readonly property real visibleContentOffsetY: panel.connectorOffsetY
    readonly property real visibleContentWidth: panel.width
    readonly property real visibleContentHeight: panel.height

    function show() {
        open = true;
    }

    function hide() {
        open = false;
    }

    function toggle() {
        open = !open;
    }

    signal panelEntered

    signal panelExited

    property real progress: open ? 1 : 0

    Behavior on progress {
        NumberAnimation {
            duration: root.duration
            easing.type: root.easingType
        }
    }

    clip: true

    Item {
        id: panel

        clip: true
        implicitWidth: contentItem.implicitWidth + root.panelPadding * 2
        implicitHeight: contentItem.implicitHeight + root.panelPadding * 2

        width: implicitWidth
        height: implicitHeight
        function _shouldZeroCorner(corner) {
            const d = root.direction;
            const a = root.anchor;

            const leftEdge = corner === "tl" || corner === "bl";
            const rightEdge = corner === "tr" || corner === "br";
            const topEdge = corner === "tl" || corner === "tr";
            const bottomEdge = corner === "bl" || corner === "br";

            if (root.showConnectors) {
                if (d === SlidePanel.Direction.Right && leftEdge)
                    return true;
                if (d === SlidePanel.Direction.Left && rightEdge)
                    return true;
                if (d === SlidePanel.Direction.Down && topEdge)
                    return true;
                if (d === SlidePanel.Direction.Up && bottomEdge)
                    return true;
            } else if (a !== 0) {
                if (d === SlidePanel.Direction.Right && leftEdge)
                    return true;
                if (d === SlidePanel.Direction.Left && rightEdge)
                    return true;
                if (d === SlidePanel.Direction.Down && topEdge)
                    return true;
                if (d === SlidePanel.Direction.Up && bottomEdge)
                    return true;
            }
            return false;
        }

        readonly property real tlRadius: _shouldZeroCorner("tl") ? 0 : root.radius
        readonly property real trRadius: _shouldZeroCorner("tr") ? 0 : root.radius
        readonly property real brRadius: _shouldZeroCorner("br") ? 0 : root.radius
        readonly property real blRadius: _shouldZeroCorner("bl") ? 0 : root.radius

        Shape {
            anchors.fill: parent

            ShapePath {
                fillColor: root.panelColor
                strokeColor: "transparent"

                startX: panel.tlRadius
                startY: 0

                PathLine {
                    x: panel.width - panel.trRadius
                    y: 0
                }

                PathArc {
                    x: panel.width
                    y: panel.trRadius
                    radiusX: panel.trRadius
                    radiusY: panel.trRadius
                    direction: PathArc.Clockwise
                }

                PathLine {
                    x: panel.width
                    y: panel.height - panel.brRadius
                }

                PathArc {
                    x: panel.width - panel.brRadius
                    y: panel.height
                    radiusX: panel.brRadius
                    radiusY: panel.brRadius
                    direction: PathArc.Clockwise
                }
                PathLine {
                    x: panel.blRadius
                    y: panel.height
                }

                PathArc {
                    x: 0
                    y: panel.height - panel.blRadius
                    radiusX: panel.blRadius
                    radiusY: panel.blRadius
                    direction: PathArc.Clockwise
                }

                PathLine {
                    x: 0
                    y: panel.tlRadius
                }

                PathArc {
                    x: panel.tlRadius
                    y: 0
                    radiusX: panel.tlRadius
                    radiusY: panel.tlRadius
                    direction: PathArc.Clockwise
                }
            }
        }

        readonly property real connectorOffsetX: {
            if (root.direction !== SlidePanel.Direction.Up && root.direction !== SlidePanel.Direction.Down)
                return 0;
            if (root.showConnectors)
                return root.connectorSize + root._shadowOffsetX;
            if (root._showAnchorConnector && root.anchor === 4)
                return root.connectorSize + root._shadowOffsetX;
            return root._shadowOffsetX;
        }
        readonly property real connectorOffsetY: {
            if (root.direction !== SlidePanel.Direction.Left && root.direction !== SlidePanel.Direction.Right)
                return 0;
            if (root.showConnectors)
                return root.connectorSize + root._shadowOffsetY;
            if (root._showAnchorConnector && root.anchor === 2)
                return root.connectorSize + root._shadowOffsetY;
            return root._shadowOffsetY;
        }

        x: {
            switch (root.direction) {
            case SlidePanel.Direction.Right:
                return -width * (1 - root.progress);
            case SlidePanel.Direction.Left:
                return width * (1 - root.progress);
            default:
                return connectorOffsetX;
            }
        }

        y: {
            switch (root.direction) {
            case SlidePanel.Direction.Down:
                return -height * (1 - root.progress);
            case SlidePanel.Direction.Up:
                return height * (1 - root.progress);
            default:
                return connectorOffsetY;
            }
        }

        HoverHandler {
            id: panelHover

            enabled: root.keepOpenOnHover

            onHoveredChanged: {
                if (hovered) {
                    root.panelEntered();
                } else {
                    root.panelExited();
                }
            }
        }
        Item {
            id: contentItem

            x: root.panelPadding
            y: root.panelPadding

            implicitWidth: {
                let w = 0;
                const kids = contentItem.children;
                for (let i = 0; i < kids.length; i++) {
                    const c = kids[i];
                    w = Math.max(w, (c.x || 0) + (c.implicitWidth || c.width || 0));
                }
                return w;
            }

            implicitHeight: {
                let h = 0;
                const kids = contentItem.children;
                for (let i = 0; i < kids.length; i++) {
                    const c = kids[i];
                    h = Math.max(h, (c.y || 0) + (c.implicitHeight || c.height || 0));
                }
                return h;
            }

            width: implicitWidth
            height: implicitHeight
        }
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Right) || (!root.showConnectors && root.direction === SlidePanel.Direction.Right && root.anchor === 2)
        corner: SlidePanelConnector.Corner.TopLeft
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x
        y: panel.y - root.connectorSize
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Right) || (!root.showConnectors && root.direction === SlidePanel.Direction.Right && root.anchor === 1)
        corner: SlidePanelConnector.Corner.BottomLeft
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x
        y: panel.y + panel.height
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Left) || (!root.showConnectors && root.direction === SlidePanel.Direction.Left && root.anchor === 2)
        corner: SlidePanelConnector.Corner.TopRight
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x + panel.width - root.connectorSize
        y: panel.y - root.connectorSize
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Left) || (!root.showConnectors && root.direction === SlidePanel.Direction.Left && root.anchor === 1)
        corner: SlidePanelConnector.Corner.BottomRight
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x + panel.width - root.connectorSize
        y: panel.y + panel.height
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Down) || (!root.showConnectors && root.direction === SlidePanel.Direction.Down && root.anchor === 4)
        corner: SlidePanelConnector.Corner.TopLeft
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x - root.connectorSize
        y: panel.y
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Down) || (!root.showConnectors && root.direction === SlidePanel.Direction.Down && root.anchor === 3)
        corner: SlidePanelConnector.Corner.TopRight
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x + panel.width
        y: panel.y
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Up) || (!root.showConnectors && root.direction === SlidePanel.Direction.Up && root.anchor === 4)
        corner: SlidePanelConnector.Corner.BottomLeft
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x - root.connectorSize
        y: panel.y + panel.height - root.connectorSize
    }

    SlidePanelConnector {
        visible: (root.showConnectors && root.direction === SlidePanel.Direction.Up) || (!root.showConnectors && root.direction === SlidePanel.Direction.Up && root.anchor === 3)
        corner: SlidePanelConnector.Corner.BottomRight
        size: root.connectorSize
        fill: root.connectorColor
        x: panel.x + panel.width
        y: panel.y + panel.height - root.connectorSize
    }

    RectangularShadow {
        visible: root.showShadow && root.direction === SlidePanel.Direction.Right && root.progress > 0
        z: -1
        x: panel.x
        y: panel.y
        width: panel.width
        height: panel.height

        radius: root.radius
        blur: root.shadowWidth
        color: root.shadowColor
    }
}
