pragma Singleton
import Quickshell
import QtQuick

Singleton {
    id: root
    property var opens: ({})

    function opened(group, item) {
        if (!group) return
        const prev = opens[group]
        opens[group] = item
        item.changeActive(true)
        if (prev && prev !== item) {
            prev.changeActive(false)
        }
    }

    function unreg(group, item) {
        if (!group) return
        if (opens[group] === item) {
            delete opens[group]
        }
    }
}
