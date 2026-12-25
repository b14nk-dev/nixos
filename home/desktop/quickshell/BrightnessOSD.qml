import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: root
    required property var modelData
    screen: modelData
    property bool ready: false
    property int lastValue: -1
    property int value: 0
    property bool shown: false

    onShownChanged: {
        if (shown) {
            Qt.callLater(() => card.forceActiveFocus())
            hideTimer.restart()
        } else {
            hideTimer.stop()
            Sys.brightnessOpen = false
        }
    }
    Timer {
        id: hideTimer
        interval: 5000
        onTriggered: root.shown = false
    }
    Connections {
        target: Sys
        function onBrightnessOpenChanged() {
            root.shown = Sys.brightnessOpen
        }
    }
    function setBrightness(x, width) {
        const value = Math.max(1, Math.min(100, Math.round(x / width * 100)));
        Quickshell.execDetached(["brightnessctl", "set", value + "%"]);
    }

    WlrLayershell.namespace: "dwl-brightness-osd"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: root.shown ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors { bottom: true; left: true; right: true }
    implicitHeight: 68
    color: "transparent"
    mask: Region { item: root.shown ? card : null }

    Timer { interval: 500; running: true; repeat: true; onTriggered: if (!proc.running) proc.running = true }
    Process {
        id: proc
        command: ["sh", "-c", "brightnessctl info 2>/dev/null || true"]
        stdout: SplitParser {
            onRead: line => {
                const m = line.match(/Current brightness:\s*\d+\s*\((\d+)%\)/);
                if (!m) return;
                const nv = parseInt(m[1]);
                root.value = nv;
                if (!root.ready) {
                    root.ready = true;
                    root.lastValue = nv;
                    return;
                }
                if (nv !== root.lastValue) {
                    root.lastValue = nv;
                    root.shown = true;
                    hideTimer.restart();
                }
            }
        }
    }

    Box {
        id: card
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 10
        width: 230
        height: 52
        visible: root.shown
        focus: root.shown
        Keys.onEscapePressed: root.shown = false
        Row {
            anchors.centerIn: parent
            spacing: 8
            Row {
                spacing: 8
                Label { text: "\uf185"; font.family: Theme.icon; color: Theme.fg }
                Rectangle {
                    width: 120; height: 8
                    anchors.verticalCenter: parent.verticalCenter
                    color: Theme.line
                    Rectangle { width: parent.width * Math.min(root.value / 100, 1); height: parent.height; color: Theme.fg }
                    MouseArea {
                        anchors.fill: parent
                        onPressed: mouse => root.setBrightness(mouse.x, width)
                        onPositionChanged: mouse => { if (pressed) root.setBrightness(mouse.x, width); }
                    }
                }
                Label { width: 42; horizontalAlignment: Text.AlignRight; text: root.value + "%"; color: Theme.fg; font.pixelSize: Theme.fontSize - 2 }
            }
        }
    }
}
