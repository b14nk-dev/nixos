import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pam
import Quickshell.Wayland

Scope {
    id: root
    property string password: ""
    property string error: ""

    function lock() {
        if (session.locked) return;
        password = "";
        error = "";
        Sys.locked = true;
    }
    function submit(text) {
        if (pam.active || text === "") return;
        password = text;
        error = "";
        pam.start();
    }

    IpcHandler {
        target: "lock"
        function lock(): void { root.lock() }
    }

    PamContext {
        id: pam
        config: "login"
        onPamMessage: {
            if (responseRequired) respond(root.password);
            else if (messageIsError) root.error = message;
        }
        onCompleted: result => {
            root.password = "";
            if (result === PamResult.Success) {
                root.error = "";
                Sys.locked = false;
            } else if (root.error === "") {
                root.error = "Incorrect password";
            }
        }
        onError: {
            root.password = "";
            root.error = "Authentication failed";
        }
    }

    IdleMonitor {
        timeout: 300
        onIsIdleChanged: if (isIdle) root.lock()
    }

    SystemClock { id: clock; precision: SystemClock.Minutes }

    WlSessionLock {
        id: session
        locked: Sys.locked
        WlSessionLockSurface {
            color: Theme.bg
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                y: parent.height / 2 - 150
                color: Theme.fg
                font.family: Theme.font
                text: Qt.formatDateTime(clock.date, "hh:mm")
                font.pixelSize: 60
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                y: parent.height / 2 - 80
                color: Theme.dim
                font.family: Theme.font
                text: Qt.formatDateTime(clock.date, "dddd, dd MMMM")
                font.pixelSize: 18
            }
            Box {
                anchors.centerIn: parent
                width: 320; height: 48
                Rectangle {
                    x: 8; y: 8
                    width: parent.width - 16; height: 30
                    color: Theme.bg
                    border.color: root.error !== "" ? Theme.crit : Theme.fg
                    TextInput {
                        id: input
                        anchors.fill: parent
                        anchors.margins: 5
                        focus: true
                        clip: true
                        readOnly: pam.active
                        echoMode: TextInput.Password
                        horizontalAlignment: TextInput.AlignHCenter
                        color: Theme.fg
                        font.family: Theme.mono
                        font.pixelSize: Theme.fontSize
                        cursorDelegate: Item {}
                        onTextEdited: root.error = ""
                        onAccepted: { root.submit(text); text = ""; }
                        Keys.onEscapePressed: text = ""
                        Component.onCompleted: forceActiveFocus()
                    }
                    Label {
                        anchors.centerIn: parent
                        visible: input.text === ""
                        text: pam.active ? "Checking..." : root.error || "Password"
                        color: root.error !== "" ? Theme.crit : Theme.dim
                    }
                }
                Label {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: -18
                    text: "Locked"
                    color: Theme.dim
                }
            }
        }
    }
}
