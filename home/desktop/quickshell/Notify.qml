pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Notifications

Singleton {
    id: root

    property bool open: false
    property bool dnd: false
    property var popups: []
    property var stamps: ({})
    readonly property var items: Array.from(server.trackedNotifications.values).reverse()
    readonly property int count: items.length

    function toggle() { open = !open }
    function show() { open = true }
    function close() { open = false }
    function dismissToast(n) { popups = popups.filter(p => p !== n) }
    function clearToasts() { popups = [] }
    function clearAll() {
        const list = Array.from(server.trackedNotifications.values);
        for (const n of list) n.dismiss();
    }
    onOpenChanged: if (open) popups = []
    onDndChanged: if (dnd) popups = []

    property NotificationServer server: NotificationServer {
        id: srv
        keepOnReload: true
        bodySupported: true
        bodyMarkupSupported: false
        actionsSupported: true
        imageSupported: false
        persistenceSupported: true
        onNotification: n => {
            n.tracked = true;
            const s = root.stamps;
            s[n.id] = Date.now();
            root.stamps = s;
            if (!root.open && !root.dnd) {
                n.closed.connect(() => root.dismissToast(n));
                root.popups = [n, ...root.popups.filter(p => p !== n)].slice(-4);
            }
            const all = Array.from(srv.trackedNotifications.values);
            if (all.length > 50) all[0].dismiss();
        }
    }
}
