pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property bool locked: false
    property bool volumeOpen: false
    property bool brightnessOpen: false
    property bool networkOpen: false
    property bool bluetoothOpen: false
    property bool profileOpen: false
    property bool calendarOpen: false
    property string mode: "NORMAL"
    property var monitors: ({})
    property string devDir: ""
    property string devBranch: ""
    property string devDirty: ""

    function setMode(name) {
        const m = String(name).toUpperCase();
        mode = ["NORMAL", "INSERT", "VISUAL", "COMMAND"].includes(m) ? m : "NORMAL";
    }
    function modeColor() {
        if (mode === "INSERT") return Theme.success;
        if (mode === "VISUAL") return Theme.purple;
        if (mode === "COMMAND") return Theme.warning;
        return Theme.fg;
    }

    function info(name) {
        return monitors[name] ?? { title: "", appid: "", sel: 0, occ: 0, urg: 0, layout: "" };
    }

    FileView {
        id: devFile
        path: Quickshell.env("HOME") + "/.cache/devcontext"
        watchChanges: true
        printErrors: false
        onFileChanged: reload()
        onLoaded: {
            const l = devFile.text().split("\n");
            root.devDir = (l[0] ?? "").trim();
            root.devBranch = (l[1] ?? "").trim();
            root.devDirty = (l[2] ?? "").trim();
        }
    }

    FileView {
        id: status
        path: (Quickshell.env("XDG_RUNTIME_DIR") ?? "/tmp") + "/dwl-status"
        watchChanges: true
        printErrors: false
        onFileChanged: reload()
        onLoaded: {
            const next = {};
            for (const line of status.text().split("\n")) {
                const i = line.indexOf(" ");
                if (i < 0) continue;
                const mon = line.slice(0, i);
                const rest = line.slice(i + 1);
                const j = rest.indexOf(" ");
                const kind = j < 0 ? rest : rest.slice(0, j);
                const val = j < 0 ? "" : rest.slice(j + 1);
                const m = next[mon] ?? (next[mon] = { title: "", appid: "", sel: 0, occ: 0, urg: 0, layout: "" });
                if (kind === "title") m.title = val;
                else if (kind === "appid") m.appid = val;
                else if (kind === "layout") m.layout = val;
                else if (kind === "tags") {
                    const n = val.trim().split(/\s+/).map(Number);
                    m.occ = n[0] || 0;
                    m.sel = n[1] || 0;
                    m.urg = n[3] || 0;
                }
            }
            root.monitors = next;
        }
    }
}
