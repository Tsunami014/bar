//@ pragma UseQApplication
import QtQuick
import Quickshell
import Niri

import "layouts/classic" as Classic

ShellRoot { id: root
    Niri {
        id: niri
        Component.onCompleted: connect()

        onConnected: console.info("Connected to niri")
        onErrorOccurred: function(error) {
            console.error("Niri error:", error)
        }
    }

    readonly property var layouts: ["classic"]
    readonly property string layout: layouts.includes(Theme.layout) ? Theme.layout : "classic"

    LazyLoader { active: root.layout === "classic"; Classic.Main {} }
}
