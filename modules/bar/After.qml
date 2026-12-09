import Quickshell

// Creates its contents only once every window in `windows` exists
LazyLoader {
    property var windows: []
    active: windows.length > 0 && windows.every(w => w.backingWindowVisible)
}
