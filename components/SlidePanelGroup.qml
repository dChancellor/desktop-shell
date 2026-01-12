import QtQuick

Item {
    id: root

    enum Anchor {
        Center,  // Panel centered on trigger (default, shows connectors)
        Top,     // Panel's top edge aligns with trigger's top edge
        Bottom,  // Panel's bottom edge aligns with trigger's bottom edge
        Left,    // Panel's left edge aligns with trigger's left edge
        Right    // Panel's right edge aligns with trigger's right edge
    }

    property int slideDirection: SlidePanel.Direction.Right

    property int anchor: SlidePanelGroup.Anchor.Center

    property int closeDelay: 150

    property SlidePanelTrigger trigger: null

    property SlidePanel panel: null

    readonly property bool isOpen: panel ? panel.open : false
property bool includePanelInLayout: true
    readonly property real triggerW: trigger ? (trigger.width > 0 ? trigger.width : trigger.implicitWidth) : 0
    readonly property real triggerH: trigger ? (trigger.height > 0 ? trigger.height : trigger.implicitHeight) : 0

    readonly property real panelW: panel ? (panel.width > 0 ? panel.width : panel.implicitWidth) : 0
    readonly property real panelH: panel ? (panel.height > 0 ? panel.height : panel.implicitHeight) : 0
readonly property real layoutH: includePanelInLayout ? implicitHeight : triggerH
readonly property real layoutW: includePanelInLayout ? implicitWidth : triggerW


implicitWidth: {
    if (!trigger || !panel) return 0;

    if (!includePanelInLayout)
        return triggerW;

    if (anchor !== SlidePanelGroup.Anchor.Center)
        return triggerW;

    switch (slideDirection) {
    case SlidePanel.Direction.Left:
    case SlidePanel.Direction.Right:
        return triggerW + panelW;
    default:
        return Math.max(triggerW, panelW);
    }
}

implicitHeight: {
    if (!trigger || !panel) return 0;

    if (!includePanelInLayout)
        return triggerH;

    if (anchor !== SlidePanelGroup.Anchor.Center)
        return triggerH;

    switch (slideDirection) {
    case SlidePanel.Direction.Up:
    case SlidePanel.Direction.Down:
        return triggerH + panelH;
    default:
        return Math.max(triggerH, panelH);
    }
}
    property bool internalTriggerHovered: trigger ? trigger.hovered : false

    property bool internalPanelHovered: false

readonly property bool panelHovered: internalPanelHovered
    Timer {
        id: closeTimer
        interval: root.closeDelay
        repeat: false
        onTriggered: {
            if (panel && !root.internalTriggerHovered && !root.internalPanelHovered)
                panel.hide();
        }
    }

    onInternalTriggerHoveredChanged: {
        if (!panel)
            return;
        if (internalTriggerHovered) {
            closeTimer.stop();
            panel.show();
        } else {
            closeTimer.restart();
        }
    }

    onInternalPanelHoveredChanged: {
        if (!panel)
            return;
        if (internalPanelHovered) {
            closeTimer.stop();
        } else {
            closeTimer.restart();
        }
      }    
onTriggerChanged: {
    if (trigger) {
        trigger.parent = root;

        trigger.x = Qt.binding(function () {
            if (root.anchor !== SlidePanelGroup.Anchor.Center) {
                return 0;
            }

            switch (root.slideDirection) {
            case SlidePanel.Direction.Left:
                return root.layoutW - triggerW;
            case SlidePanel.Direction.Right:
            case SlidePanel.Direction.Up:
            case SlidePanel.Direction.Down:
            default:
                return 0;
            }
        });

        trigger.y = Qt.binding(function () {
            if (root.anchor !== SlidePanelGroup.Anchor.Center) {
                return 0;
            }

            switch (root.slideDirection) {
            case SlidePanel.Direction.Up:
                return root.layoutH - triggerH;
            case SlidePanel.Direction.Down:
                return 0;
            case SlidePanel.Direction.Left:
            case SlidePanel.Direction.Right:
            default:
                return (root.layoutH - triggerH) / 2;
            }
        });
    }
}

    onPanelChanged: {
        if (panel) {
            panel.parent = root;

            panel.direction = Qt.binding(function () {
                return root.slideDirection;
            });

            panel.anchor = Qt.binding(function () {
                return root.anchor;
            });

            panel.showConnectors = Qt.binding(function () {
                return root.anchor === SlidePanelGroup.Anchor.Center;
            });

            panel.x = Qt.binding(function () {
                if (!trigger)
                    return 0;

                switch (root.slideDirection) {
                case SlidePanel.Direction.Right:
                    return trigger.x + triggerW;
                case SlidePanel.Direction.Left:
                    return trigger.x - panelW;
                case SlidePanel.Direction.Up:
                case SlidePanel.Direction.Down:
                default:
                    switch (root.anchor) {
                    case SlidePanelGroup.Anchor.Left:
                        return trigger.x - panel.visibleContentOffsetX;
                    case SlidePanelGroup.Anchor.Right:
                        return trigger.x + triggerW - panel.visibleContentOffsetX - panel.visibleContentWidth;
                    case SlidePanelGroup.Anchor.Center:
                    default:
                        return trigger.x + (triggerW - panelW) / 2;
                    }
                }
            });

            panel.y = Qt.binding(function () {
                if (!trigger)
                    return 0;

                switch (root.slideDirection) {
                case SlidePanel.Direction.Down:
                    return trigger.y + triggerH;
                case SlidePanel.Direction.Up:
                    return trigger.y - panelH;
                case SlidePanel.Direction.Left:
                case SlidePanel.Direction.Right:
                default:
                    switch (root.anchor) {
                    case SlidePanelGroup.Anchor.Top:
                        return trigger.y - panel.visibleContentOffsetY;
                    case SlidePanelGroup.Anchor.Bottom:
                        return trigger.y + triggerH - panel.visibleContentOffsetY - panel.visibleContentHeight;
                    case SlidePanelGroup.Anchor.Center:
                    default:
                        return trigger.y + (triggerH - panelH) / 2;
                    }
                }
            });


        }
    }



Connections {
    target: root.panel
    function onPanelEntered() { root.internalPanelHovered = true }
    function onPanelExited()  { root.internalPanelHovered = false }
}
    function show() {
        closeTimer.stop();
        if (panel)
            panel.show();
    }

    function hide() {
        if (panel)
            panel.hide();
    }

    function toggle() {
        if (panel)
            panel.toggle();
    }
}
