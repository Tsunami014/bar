pragma Singleton
import QtQuick
import Niri as N

N.Niri {
    Component.onCompleted: connect()

    onConnected: console.info("Connected to niri")
    onErrorOccurred: function(error) {
        console.error("Niri error:", error)
    }
}
