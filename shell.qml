//@ pragma UseQApplication
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Niri

// Every possible layout
import "layouts/classic" as Classic

ShellRoot{
    id: root

    Niri {
        id: niri
        Component.onCompleted: connect()

        onConnected: console.info("Connected to niri")
        onErrorOccurred: function(error) {
            console.error("Niri error:", error)
        }
    }

    Loader {
        sourceComponent: classic
    }
    Component { id: classic;  Classic.Main {} }
}
