import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: root
    required property var modelData
    screen: modelData
    property string active: ""
    property string status: ""
    readonly property var profiles: [
        { id: "power-saver", name: "Power saver", icon: "\uf0e7" },
        { id: "balanced", name: "Balanced", icon: "\uf24e" },
        { id: "performance", name: "Performance", icon: "\uf0e4" }
    ]
    WlrLayershell.namespace: "dwl-power-profile-osd"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: Sys.profileOpen ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; left: true; right: true; bottom: true }
    color: "transparent"
    mask: Region { item: Sys.profileOpen ? panel : null }
    function refresh() { status = ""; getProfile.running = true; }
    function select(profile) { setProfile.command = ["powerprofilesctl", "set", profile]; setProfile.running = true; }
    onVisibleChanged: if (Sys.profileOpen) refresh()
    Process {
        id: getProfile
        command: ["powerprofilesctl", "get"]
        stdout: SplitParser { onRead: line => root.active = line.trim() }
        onExited: (code, exitStatus) => { if (code !== 0) root.status = "Power profiles unavailable" }
    }
    Process {
        id: setProfile
        command: ["powerprofilesctl", "get"]
        onExited: (code, exitStatus) => { root.status = code === 0 ? "Profile changed" : "Could not change profile"; root.refresh(); }
    }
    Rectangle {
        id: panel
        anchors { top: parent.top; right: parent.right; topMargin: 42; rightMargin: 12 }
        width: 280; height: body.implicitHeight + 22
        color: Theme.bg; border.color: Theme.fg; border.width: 1
        visible: Sys.profileOpen
        Column {
            id: body
            anchors { top: parent.top; left: parent.left; right: parent.right; margins: 12 }
            spacing: 8
            Row {
                width: parent.width
                Label { text: "POWER PROFILE"; color: Theme.fg; font.bold: true; font.pixelSize: Theme.fontSize + 1 }
                Label { anchors.right: parent.right; text: "×"; color: Theme.dim; MouseArea { anchors.fill: parent; anchors.margins: -5; onClicked: Sys.profileOpen = false } }
            }
            Label { text: root.status !== "" ? root.status : "Choose a power mode"; color: Theme.dim; font.pixelSize: Theme.fontSize - 2 }
            Repeater {
                model: root.profiles
                Rectangle {
                    required property var modelData
                    width: body.width; height: 36
                    color: root.active === modelData.id ? Theme.surfaceElevated : "transparent"
                    Row {
                        anchors { fill: parent; leftMargin: 8; rightMargin: 8 }
                        spacing: 9
                        Label { text: parent.parent.modelData.icon; font.family: Theme.icon; color: root.active === parent.parent.modelData.id ? Theme.accent : Theme.dim; anchors.verticalCenter: parent.verticalCenter }
                        Label { text: parent.parent.modelData.name; color: Theme.fg; anchors.verticalCenter: parent.verticalCenter }
                        Label { anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter; text: root.active === parent.parent.modelData.id ? "ACTIVE" : ""; color: Theme.success; font.pixelSize: Theme.fontSize - 4 }
                    }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.select(modelData.id) }
                }
            }
        }
    }
}
