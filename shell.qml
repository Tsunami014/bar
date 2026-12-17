import QtQuick
import Quickshell

import "layouts"

ShellRoot { id: root
    property var known: []
    property bool ready: false

    PersistentProperties {
        id: persist
        reloadableId: "shellState"
        property string layout: ""
    }

    readonly property string target: Theme.loaded ? Theme.layout : persist.layout
    readonly property bool settled: Theme.loaded || persist.layout !== ""

    readonly property string layout: !ready || !settled ? ""
        : known.includes(target) ? target
        : "main"

    // Remember the resolved layout, but only once the real value is known
    onLayoutChanged: if (Theme.loaded && layout !== "") persist.layout = layout

    Component.onCompleted: {
        Niri
        ready = true
    }


    component Slot: LazyLoader {
        required property string name
        active: root.layout === name
        Component.onCompleted: root.known = [...root.known, name]
    }


    Slot { name: "main"; Main {} }
    Slot { name: "term"; Term {} }
    Slot { name: "float"; Float {} }
    Slot { name: "floatbbls"; FloatBbls {} }
    // Slot { name: "top"; TopBar {} }
}
