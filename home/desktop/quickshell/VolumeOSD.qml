import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: root
    required property var modelData
    screen: modelData
    property bool ready: false
    property int lastVol: -1
    property bool lastMuted: false
    property int vol: 0
    property bool muted: false
    property bool shown: false

    onShownChanged: {
        if (shown) {
            Qt.callLater(() => card.forceActiveFocus())
            hideTimer.restart()
        } else {
            hideTimer.stop()
            Sys.volumeOpen = false
        }
    }
    Timer {
        id: hideTimer
        interval: 5000
        onTriggered: root.shown = false
    }
    Connections {
        target: Sys
        function onVolumeOpenChanged() {
            root.shown = Sys.volumeOpen
        }
    }
    function setVolume(x, width) {
        const value = Math.max(0, Math.min(1, x / width));
        Quickshell.execDetached(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", Math.round(value * 100) + "%"]);
    }

    WlrLayershell.namespace: "dwl-volume-osd"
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
        command: ["sh", "-c", "wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null || true"]
        stdout: SplitParser {
            onRead: line => {
                const m = line.match(/Volume:\s*([0-9.]+)/);
                if (!m) return;
                const nv = Math.round(Number(m[1]) * 100);
                const nm = line.includes("MUTED");
                root.vol = nv;
                root.muted = nm;
                if (!root.ready) {
                    root.ready = true;
                    root.lastVol = nv;
                    root.lastMuted = nm;
                    return;
                }
                if (nv !== root.lastVol || nm !== root.lastMuted) {
                    root.lastVol = nv;
                    root.lastMuted = nm;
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
        width: 260
        height: 52
        visible: root.shown
        focus: root.shown
        Keys.onEscapePressed: root.shown = false
        Row {
            anchors.centerIn: parent
            spacing: 8
            Column {
                spacing: 7
                Row {
                    spacing: 8
                    Label { text: root.muted || root.vol === 0 ? "\uf026" : root.vol > 50 ? "\uf028" : "\uf027"; font.family: Theme.icon; color: root.muted ? Theme.crit : Theme.fg }
                    Rectangle {
                        width: 120; height: 8
                        anchors.verticalCenter: parent.verticalCenter
                        color: Theme.line
                        Rectangle { width: parent.width * Math.min(root.vol / 100, 1); height: parent.height; color: root.muted ? Theme.crit : Theme.fg }
                        MouseArea {
                            anchors.fill: parent
                            onPressed: mouse => root.setVolume(mouse.x, width)
                            onPositionChanged: mouse => { if (pressed) root.setVolume(mouse.x, width); }
                        }
                    }
                    Label { width: 42; horizontalAlignment: Text.AlignRight; text: root.muted ? "MUTE" : root.vol + "%"; color: root.muted ? Theme.crit : Theme.fg; font.pixelSize: Theme.fontSize - 2 }
                }
                Label {
                    text: "OPEN MIXER"
                    color: Theme.info
                    font.pixelSize: Theme.fontSize - 4
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: Quickshell.execDetached(["pavucontrol"])
                    }
                }
            }
        }
    }
}
