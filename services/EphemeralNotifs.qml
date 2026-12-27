pragma Singleton

import QtQuick
import Quickshell

// Ephemeral notifs show their popup, then get removed from history instead of being kept.
// Applies to apps in CAELESTIA_EPHEMERAL_NOTIF_APPS (comma-separated, case-insensitive) and to notifs
// with the freedesktop "transient" hint. Timeout: CAELESTIA_EPHEMERAL_NOTIF_TIMEOUT ms (default 10000).
Singleton {
    id: root

    readonly property list<string> apps: (Quickshell.env("CAELESTIA_EPHEMERAL_NOTIF_APPS") ?? "").toLowerCase().split(",").map(a => a.trim()).filter(a => a)
    readonly property int timeout: parseInt(Quickshell.env("CAELESTIA_EPHEMERAL_NOTIF_TIMEOUT") ?? "") || 10000

    function track(notif: var): void {
        if (apps.includes((notif.appName ?? "").toLowerCase()) || notif.transient)
            expiry.createObject(root, {
                notif
            });
    }

    Component {
        id: expiry

        Timer {
            id: timer

            property var notif

            running: true
            interval: root.timeout
            onTriggered: {
                notif?.dismiss();
                destroy();
            }

            readonly property Connections closeWatcher: Connections {
                function onClosed(): void {
                    timer.destroy();
                }

                target: timer.notif
            }
        }
    }
}
