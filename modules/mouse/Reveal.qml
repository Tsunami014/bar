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
    property bool expand: false // Reference this in other code
    onExpandChanged: {
        if (!link) return
        if (expand) link.counts += 1
        else link.counts -= 1
    }
    // Used by Hit objects
    property int counts: 0
    function toggleForce() {
        if (Theme.expandLock) return;
        if (force) {
            force = false
            if (collapseTimer.running) collapseTimer.stop()
        } else {
            force = true
        }
        updExpand()
    }
    function close() {
        force = counts > 0 ? false : undefined
        if (collapseTimer.running) {
            collapseTimer.stop()
            collapse()
        }
    }

// Internals
    property var force
    function updExpand() {
        if (Theme.expandLock) {
            collapseTimer.stop()
            return;
        }
        if (force !== undefined) {
            collapseTimer.stop()
            expand = force
            if (expand) GroupMgr.opened(group, root)
            return;
        }
        const resultexpand = counts > 0
        if (resultexpand) {
            GroupMgr.opened(group, root)
            collapseTimer.stop()
            expand = true
        } else {
            if (active) {
                collapseTimer.restart()
            } else {
                collapseTimer.stop()
                expand = false
            }
        }
    }
    onCountsChanged: {
        if (counts < 0) {
            console.warn("Uhhh there's a big problem, the math isn't mathing")
            counts = 0
        } else if (counts == 0 && force === false) {
            force = undefined
        }
        updExpand()
    }
    onForceChanged: updExpand()
    property Connections lockWatch: Connections {
        target: Theme
        function onExpandLockChanged() { root.updExpand() }
    }

    // From GroupMgr
    property bool active: true
    function changeActive(actv) {
        active = actv
        if (!active) {
            if (force) force = undefined
            if (collapseTimer.running) {
                collapseTimer.stop()
                collapse()
            }
        }
    }

    function collapse() { if (!Theme.expandLock && !force) expand = false }
    property Timer collapseTimer: Timer {
        interval: 300
        repeat: false
        onTriggered: root.collapse()
    }

    Component.onDestruction: {
        if (active) GroupMgr.unreg(group, root)
        if (link && expand) link.counts -= 1
    }
}
