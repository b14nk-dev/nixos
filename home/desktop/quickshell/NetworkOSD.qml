import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: root
    required property var modelData
    screen: modelData
    property var networks: []
    property string selected: ""
    property string selectedSecurity: ""
    property string status: ""

    WlrLayershell.namespace: "dwl-network-osd"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: Sys.networkOpen ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; left: true; right: true; bottom: true }
    color: "transparent"
    mask: Region { item: Sys.networkOpen ? panel : null }

    function refresh() {
        networks = [];
        scan.running = true;
    }
    onVisibleChanged: if (Sys.networkOpen) refresh()
    Connections {
        target: Sys
        function onNetworkOpenChanged() {
            if (Sys.networkOpen) root.refresh();
            else root.selected = "";
        }
    }

    Process {
        id: scan
        command: ["nmcli", "--terse", "--escape", "no", "--fields", "IN-USE,SSID,SIGNAL,SECURITY", "device", "wifi", "list", "--rescan", "yes"]
        stdout: SplitParser {
            onRead: line => {
                const p = line.split(":");
                if (p.length < 4 || p[1] === "") return;
                const entry = { active: p[0] === "*", ssid: p[1], signal: Number(p[2]), security: p.slice(3).join(":") };
                root.networks = root.networks.concat([entry]);
            }
        }
        onExited: (code, status) => root.status = code === 0 ? "" : "Wi-Fi scan failed"
    }
    Process {
        id: connect
        command: root.selectedSecurity === ""
            ? ["nmcli", "--wait", "25", "device", "wifi", "connect", root.selected]
            : ["nmcli", "--wait", "25", "device", "wifi", "connect", root.selected, "password", password.text]
        onExited: (code, exitStatus) => {
            root.status = code === 0 ? "Connected" : "Could not connect. Check the password."
            if (code === 0) {
                Sys.networkOpen = false;
                password.text = "";
            }
        }
    }
    Process { id: wifiOn; command: ["nmcli", "radio", "wifi", "on"]; onExited: root.refresh() }

    Rectangle {
        id: panel
        anchors { top: parent.top; right: parent.right; topMargin: 42; rightMargin: 12 }
        width: 360
        height: 420
        color: Theme.bg
        border.color: Theme.fg
        border.width: 1
        visible: Sys.networkOpen

        Row {
            id: header
            anchors { top: parent.top; left: parent.left; right: parent.right; margins: 14 }
            height: 28
            Label { text: "WI-FI"; color: Theme.fg; font.bold: true; font.pixelSize: Theme.fontSize + 2; anchors.verticalCenter: parent.verticalCenter }
            Item { width: parent.width - 150; height: 1 }
            Label {
                text: "SCAN"
                color: Theme.info
                anchors.verticalCenter: parent.verticalCenter
                MouseArea { anchors.fill: parent; anchors.margins: -6; onClicked: root.refresh() }
            }
            Label {
                text: "ON"
                color: Theme.success
                anchors.verticalCenter: parent.verticalCenter
                MouseArea { anchors.fill: parent; anchors.margins: -6; onClicked: wifiOn.running = true }
            }
            Label {
                text: "×"
                color: Theme.dim
                anchors.verticalCenter: parent.verticalCenter
                MouseArea { anchors.fill: parent; anchors.margins: -6; onClicked: Sys.networkOpen = false }
            }
        }
        Label {
            id: statusText
            anchors { top: header.bottom; left: parent.left; right: parent.right; leftMargin: 14; rightMargin: 14; topMargin: 4 }
            height: 20
            text: root.status !== "" ? root.status : (scan.running ? "Scanning networks…" : "Select a network to connect")
            color: root.status !== "" ? Theme.warning : Theme.dim
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }
        ListView {
            id: list
            anchors {
                top: statusText.bottom
                left: parent.left
                right: parent.right
                bottom: root.selected === "" ? parent.bottom : connectRow.top
                leftMargin: 12
                rightMargin: 12
                topMargin: 6
                bottomMargin: 10
            }
            clip: true
            spacing: 2
            model: root.networks
            delegate: Rectangle {
                required property var modelData
                width: list.width
                height: 38
                color: modelData.active ? Theme.surfaceElevated : "transparent"
                Row {
                    anchors { fill: parent; leftMargin: 8; rightMargin: 8 }
                    spacing: 8
                    Label { width: 16; text: modelData.active ? "●" : "○"; color: modelData.active ? Theme.success : Theme.dim; anchors.verticalCenter: parent.verticalCenter }
                    Label { width: parent.width - 112; text: modelData.ssid; color: Theme.fg; elide: Text.ElideRight; anchors.verticalCenter: parent.verticalCenter }
                    Label { width: 42; text: modelData.signal + "%"; color: Theme.dim; horizontalAlignment: Text.AlignRight; anchors.verticalCenter: parent.verticalCenter }
                    Label { width: 24; text: modelData.security === "" ? "" : ""; color: Theme.dim; font.family: Theme.icon; horizontalAlignment: Text.AlignRight; anchors.verticalCenter: parent.verticalCenter }
                }
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        root.selected = modelData.ssid;
                        root.selectedSecurity = modelData.security;
                        root.status = "";
                        if (modelData.security !== "") password.forceActiveFocus();
                        else connect.running = true;
                    }
                }
            }
            Label {
                anchors.centerIn: parent
                visible: root.networks.length === 0 && !scan.running
                text: "No Wi-Fi networks found"
                color: Theme.dim
            }
        }
        Row {
            id: connectRow
            visible: root.selected !== ""
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom; leftMargin: 14; rightMargin: 14; bottomMargin: 14 }
            height: 34
            spacing: 8
            TextInput {
                id: password
                width: parent.width - 86
                height: parent.height
                color: Theme.fg
                selectionColor: Theme.info
                selectedTextColor: Theme.bg
                font.family: Theme.mono
                echoMode: TextInput.Password
                clip: true
                Keys.onReturnPressed: connect.running = true
                Rectangle { anchors.fill: parent; z: -1; color: Theme.surfaceElevated; border.color: Theme.border }
                Label { anchors.left: parent.left; anchors.leftMargin: 6; anchors.verticalCenter: parent.verticalCenter; visible: password.text === ""; text: "Wi-Fi password"; color: Theme.dim }
            }
            Label {
                text: "CONNECT"
                width: 64
                height: parent.height
                color: Theme.success
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignRight
                MouseArea { anchors.fill: parent; onClicked: connect.running = true }
            }
        }
    }
}
