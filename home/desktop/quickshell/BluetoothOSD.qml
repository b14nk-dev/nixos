import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: root
    required property var modelData
    screen: modelData
    property bool powered: false
    property var devices: []
    property string status: ""
    WlrLayershell.namespace: "dwl-bluetooth-osd"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: Sys.bluetoothOpen ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; left: true; right: true; bottom: true }
    color: "transparent"
    mask: Region { item: Sys.bluetoothOpen ? panel : null }
    function refresh() { devices = []; show.running = true; paired.running = true; }
    function run(args) { action.command = ["bluetoothctl"].concat(args); action.running = true; }
    onVisibleChanged: if (Sys.bluetoothOpen) refresh()
    Process {
        id: show
        command: ["bluetoothctl", "show"]
        stdout: SplitParser { onRead: line => { const m = line.match(/Powered:\s*(yes|no)/); if (m) root.powered = m[1] === "yes"; } }
    }
    Process {
        id: paired
        command: ["bluetoothctl", "devices", "Paired"]
        stdout: SplitParser {
            onRead: line => {
                const m = line.match(/^Device\s+([0-9A-Fa-f:]+)\s+(.+)$/);
                if (m) root.devices = root.devices.concat([{ address: m[1], name: m[2], connected: false }]);
            }
        }
        onExited: connected.running = true
    }
    Process {
        id: connected
        command: ["bluetoothctl", "devices", "Connected"]
        stdout: SplitParser {
            onRead: line => {
                const m = line.match(/^Device\s+([0-9A-Fa-f:]+)/);
                if (!m) return;
                root.devices = root.devices.map(d => d.address === m[1] ? ({ address: d.address, name: d.name, connected: true }) : d);
            }
        }
    }
    Process {
        id: action
        command: ["bluetoothctl", "show"]
        onExited: (code, exitStatus) => { root.status = code === 0 ? "" : "Bluetooth command failed"; root.refresh(); }
    }
    Rectangle {
        id: panel
        anchors { top: parent.top; right: parent.right; topMargin: 42; rightMargin: 12 }
        width: 340; height: Math.min(450, body.implicitHeight + 24)
        color: Theme.bg; border.color: Theme.fg; border.width: 1
        visible: Sys.bluetoothOpen
        Column {
            id: body
            anchors { top: parent.top; left: parent.left; right: parent.right; margins: 12 }
            spacing: 7
            Row {
                width: parent.width
                Label { text: "BLUETOOTH"; color: Theme.fg; font.bold: true; font.pixelSize: Theme.fontSize + 1 }
                Label { anchors.right: parent.right; text: "×"; color: Theme.dim; MouseArea { anchors.fill: parent; anchors.margins: -5; onClicked: Sys.bluetoothOpen = false } }
            }
            Rectangle {
                width: body.width; height: 34; color: "transparent"
                Row {
                    anchors.fill: parent
                    Label { text: root.powered ? "Bluetooth on" : "Bluetooth off"; color: Theme.fg; anchors.verticalCenter: parent.verticalCenter }
                    Label { anchors.right: parent.right; text: root.powered ? "TURN OFF" : "TURN ON"; color: root.powered ? Theme.warning : Theme.success; anchors.verticalCenter: parent.verticalCenter
                        MouseArea { anchors.fill: parent; anchors.margins: -5; onClicked: root.run(["power", root.powered ? "off" : "on"]) }
                    }
                }
            }
            Label { text: root.status !== "" ? root.status : "Paired devices"; color: Theme.dim; font.pixelSize: Theme.fontSize - 2 }
            Repeater {
                model: root.devices
                Rectangle {
                    required property var modelData
                    width: body.width; height: 38; color: modelData.connected ? Theme.surfaceElevated : "transparent"
                    Label { x: 8; width: parent.width - 90; anchors.verticalCenter: parent.verticalCenter; text: parent.parent.modelData.name; color: Theme.fg; elide: Text.ElideRight }
                    Label { anchors.right: parent.right; anchors.rightMargin: 8; anchors.verticalCenter: parent.verticalCenter; text: parent.parent.modelData.connected ? "DISCONNECT" : "CONNECT"; color: parent.parent.modelData.connected ? Theme.warning : Theme.info; font.pixelSize: Theme.fontSize - 4 }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.run(modelData.connected ? ["disconnect", modelData.address] : ["connect", modelData.address]) }
                }
            }
            Label { visible: root.devices.length === 0; text: "No paired devices"; color: Theme.dim }
            Label { text: "Pair new devices with bluetoothctl or Blueman"; color: Theme.dim; font.pixelSize: Theme.fontSize - 4 }
        }
    }
}
