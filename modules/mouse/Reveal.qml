import QtQuick
import "../.."

QtObject { id: root
// Changeable stuff
    property string group: ""

    // 0 = hover never activates
    // 1 = hover activates only after being hovered for ~500ms
    // 2 = hover activates immediately
    property int allowhover: 2
    property bool clickOpen: true // Click to leave open/closed
    property bool dblTouchOpen: true // Double touch to leave open/closed

    property var link
// Externals
    property bool expand: false  // Reference this in other code
    property bool pinned: false  // clicked open
    property bool hoverOpen: false  // opened by the pointer
    property int counts: 0  // used by Hover/Hit

    readonly property bool inside: counts > 0
    readonly property bool wanted: pinned || hoverOpen

    // Only fires going 0 <-> more, so 2 -> 1 can't take the group back
    onInsideChanged: {
        if (!inside) { linger.restart(); return }
        linger.stop()
        claim()
        hoverOpen = true
    }
    onCountsChanged: if (counts < 0) {
        console.warn("Reveal: counts went negative")
        counts = 0
    }

    onWantedChanged: apply()
    function apply() { if (!Theme.expandLock) expand = wanted }
    function claim() { if (!Theme.expandLock) GroupMgr.claim(group, root) }

    function toggleForce() {
        if (Theme.expandLock) return
        if (pinned) close()
        else { claim(); pinned = true }
    }
    function close() {
        linger.stop()
        pinned = false
        hoverOpen = false
    }

    onExpandChanged: if (link) link.counts += expand ? 1 : -1

    property Timer linger: Timer {
        interval: 300
        onTriggered: root.hoverOpen = false
    }
    property Connections lockWatch: Connections {
        target: Theme
        function onExpandLockChanged() {
            if (Theme.expandLock) return
            root.hoverOpen = root.inside
            if (root.wanted) root.claim()
            root.apply()
        }
    }

    Component.onCompleted: apply()
    Component.onDestruction: {
        GroupMgr.unreg(group, root)
        if (link && expand) link.counts -= 1
    }
}
