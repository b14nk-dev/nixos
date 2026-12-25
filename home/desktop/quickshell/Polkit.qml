import QtQuick
import Quickshell
import Quickshell.Services.Polkit
import Quickshell.Wayland

PanelWindow {
    id: win
    readonly property var flow: agent.flow

    PolkitAgent {
        id: agent
        onIsActiveChanged: {
            input.text = "";
            if (!isActive) return;
            input.forceActiveFocus();
        }
    }
    Connections {
        target: win.flow
        function onIsResponseRequiredChanged() {
            if (win.flow?.isResponseRequired) { input.text = ""; input.forceActiveFocus(); }
        }
    }

    function submit() {
        if (!flow?.isResponseRequired) return;
        flow.submit(input.text);
        input.text = "";
    }
    function cancel() { flow?.cancelAuthenticationRequest() }

    WlrLayershell.namespace: "dwl-polkit"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    visible: agent.isActive
    screen: Quickshell.screens[0] ?? null

    MouseArea { anchors.fill: parent }

    Box {
        anchors.centerIn: parent
        width: 360
        height: body.implicitHeight + 44
        border.color: win.flow?.failed ? Theme.crit : Theme.fg

        Label { anchors.horizontalCenter: parent.horizontalCenter; y: 4; text: "Authorization" }
        Rectangle { y: 21; width: parent.width; height: 1; color: Theme.fg }

        Column {
            id: body
            x: 16; y: 31
            width: parent.width - 32
            spacing: 10
            Label { width: parent.width; text: win.flow?.message ?? ""; wrapMode: Text.Wrap; maximumLineCount: 6 }
            Label {
                width: parent.width
                text: win.flow?.actionId ?? ""
                color: Theme.dim
                elide: Text.ElideMiddle
            }
            Rectangle {
                width: parent.width; height: 28
                color: Theme.bg
                border.color: win.flow?.failed ? Theme.crit : Theme.fg
                TextInput {
                    id: input
                    x: 7; width: parent.width - 14
                    anchors.verticalCenter: parent.verticalCenter
                    clip: true
                    focus: true
                    echoMode: win.flow?.responseVisible ? TextInput.Normal : TextInput.Password
                    color: Theme.fg
                    font.family: Theme.mono
                    font.pixelSize: Theme.fontSize
                    onAccepted: win.submit()
                    Keys.onEscapePressed: win.cancel()
                }
            }
            Label {
                width: parent.width
                wrapMode: Text.Wrap
                color: win.flow?.failed || win.flow?.supplementaryIsError ? Theme.crit : Theme.dim
                text: win.flow?.supplementaryMessage
                    || (win.flow?.failed ? "Incorrect password" : win.flow?.isResponseRequired ? "Password for " + Quickshell.env("USER") : "Checking...")
            }
            Row {
                anchors.right: parent.right
                spacing: 8
                Rectangle {
                    width: 80; height: 26
                    color: Theme.bg; border.color: Theme.fg
                    Label { anchors.centerIn: parent; text: "Cancel" }
                    MouseArea { anchors.fill: parent; onClicked: win.cancel() }
                }
                Rectangle {
                    width: 80; height: 26
                    color: Theme.bg; border.color: Theme.fg
                    Label { anchors.centerIn: parent; text: "OK" }
                    MouseArea { anchors.fill: parent; onClicked: win.submit() }
                }
            }
        }
    }
}
