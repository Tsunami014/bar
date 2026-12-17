pragma Singleton
import Quickshell
import QtQuick

Singleton {
    id: root
    property var opens: ({})

    function claim(group, item) {
        if (!group) return
        const prev = opens[group]
        opens[group] = item
        if (prev && prev !== item) prev.close()
    }

    function unreg(group, item) {
        if (!group) return
        if (opens[group] === item) {
            delete opens[group]
        }
    }
}
