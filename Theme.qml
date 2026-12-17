pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Window

Singleton { id: root
    readonly property string paletteName: pal.name
    readonly property string layout: pal.layout
    readonly property color colPalette: pal.button

    readonly property var palettes: idx.palettes.length > 0
        ? idx.palettes
        : [{ name: pal.name, button: pal.button }]
    readonly property int paletteIndex: wanted - 1
    function setPalette(i) { setVariant(i + 1) }

    property int wanted: 1
    property int launched: 0
    property bool pending: false

    function nextPalette() { setVariant(wanted % pal.count + 1) }
    function resetPalette() { setVariant(1) }

    function setVariant(n) {
        wanted = n
        pending = true
        if (!setter.running) launch()
    }
    function launch() {
        launched = wanted
        setter.command = ["upd-theme-variant", String(wanted)]
        setter.running = true
    }
    Process {
        id: setter
        onRunningChanged: {
            if (running) return
            if (root.launched !== root.wanted) {
                root.launch()  // Another click came in while it ran
            } else {
                root.pending = false
                root.wanted = pal.variant  // If the script failed this drops back to what is really applied
            }
        }
    }

    FileView {
        path: Quickshell.env("HOME") + "/.local/state/theme/palettes.json"
        watchChanges: true
        onFileChanged: reload()
        adapter: JsonAdapter {
            id: idx
            property var palettes: []
        }
    }

    property bool loaded: false
    FileView {
        path: Quickshell.env("HOME") + "/.local/state/theme/current/palette.json"
        onLoaded: root.loaded = true
        onLoadFailed: root.loaded = true
        watchChanges: true
        onFileChanged: reload()
        adapter: JsonAdapter {
            id: pal
            onVariantChanged: if (!root.pending) root.wanted = variant

            // Fallbacks
            property string layout: ""
            property int variant: 1
            property int count: 4
            property string name: "Spacey"
            property string button: "#aeb0b8"
            property real lighten: 1.2
            property string bg: "#1a1b26"
            property string bg2: "#222436"
            property string bg3: "#2f334d"
            property string fg: "#c0caf5"
            property string muted1: "#9aa5ce"
            property string muted2: "#545c7e"
            property string accent: "#7ca1f2"
            property string primary: "#7ca1f2"
            property string secondary: "#9aa5ce"
            property string tertiary: "#c099ff"
            property var background: ["#ff966c", "#b8db87", "#89ddff", "#7ca1f2", "#c099ff"]
            property string red: "#ff757f"
            property string orange: "#ff966c"
            property string yellow: "#ffc777"
            property string green: "#b8db87"
            property string cyan: "#89ddff"
            property string blue: "#7ca1f2"
            property string purple: "#c099ff"
        }
    }

    readonly property color colTransparent: "transparent"  // Fully transparent background
    readonly property color colFg: pal.fg
    readonly property color colMuted1: pal.muted1
    readonly property color colMuted2: pal.muted2
    readonly property color colBg: pal.bg2
    readonly property color colBorder: pal.muted2

    readonly property color colRed: pal.red
    readonly property color colOrange: pal.orange
    readonly property color colYellow: pal.yellow
    readonly property color colGreen: pal.green
    readonly property color colBlue: pal.cyan
    readonly property color colIndigo: pal.blue
    readonly property color colPurple: pal.purple

    readonly property color colPrimary: pal.primary
    readonly property color colSecondary: pal.secondary
    readonly property color colTertiary: pal.tertiary
    readonly property var colBackground: pal.background

    readonly property real dpr: Screen.devicePixelRatio

    property QtObject overrides: null
    function attachOverrides(o) { overrides = o }
    function detachOverrides(o) { if (overrides === o) overrides = null }
    // The override for `key` if the layout set one, otherwise `fallback`
    function pick(key, fallback) {
        const v = overrides ? overrides[key] : undefined
        return (v === undefined || v === null) ? fallback : v
    }

    // Smallest whole number of logical px that is also whole device px (4 at 1.25x, 2 at 1.5x, 1 at 1x/2x)
    readonly property int pxStep: {
        for (let s = 1; s < 25; s++)
            if (Math.abs(s*dpr - Math.round(s*dpr)) < 0.001) return s
        return 1
    }
    // Window sizes and anything shared between windows, whole logical px and whole device px
    function align(v) { return Math.floor(v / pxStep) * pxStep }
    // Positions and sizes inside a window, whole device px
    function snap(v) { return Math.floor(v * dpr) / dpr }


    // Font
    readonly property string fontFamily: pick("fontFamily", "Ubuntu Nerd Font")
    readonly property string monoFontFamily: pick("monoFontFamily", "AdwaitaMono Nerd Font Mono")
    readonly property int fontSize: pick("fontSize", 16)

    // Bar sizing
    readonly property int barPadding: align(pick("barPadding", 7))
    readonly property int barBaseSze: align(pick("barBaseSze", 12))
    readonly property int barSpacing: 8
    readonly property int barRound: align(pick("barRound", 24))
    readonly property real barSliderLen: snap(Screen.desktopAvailableHeight * (2/9))

    // Border stuff
    readonly property int borderRadius: pick("borderRadius", 15)
    readonly property int smallRadius: pick("smallRadius", 10)
    readonly property double borderWidth: pick("borderWidth", 2.5)
    readonly property int barBorder: align(pick("barBorder", 4))

    // Bubbles
    readonly property int bubblePad: pick("bubblePad", 4)
    readonly property int bubbleShadow: pick("bubbleShadow", 4)
    readonly property int creamWidth: pick("creamWidth", 3)

    // Misc
    property bool expandLock: false
    readonly property int animMs: 120
    readonly property double capsuleRound: Math.min(0.5, Math.max(0.01, pick("capsuleRound", 0.45))) // >0 and <=0.5
    readonly property real lighten: pal.lighten
    readonly property int popupGap: align(pick("popupGap", 0))  // > 0: popups float this far off their bubble

    // Bubble types
    enum BublTyps {
        BublPlain, // Colour inside
        BublFill, // Colour inside with cream inside border
        BublOutline, // Slightly less dark inside with brighter colour border
        BublDark, // Dark inside with colour border
        BublDarkBordr, // Dark inside with colour border and cream
        BublBorder, // Light inside with colour border
        BublFlat, // Just plain colour
        BublFlatBorder, // Same as above with cream border
        BublFlatDark // Inverse of above (with colour border)
    }
    readonly property var bublBarTyp: pick("bublBarTyp", Theme.BublFlatDark)
    readonly property var chipBblTyp: pick("chipBblTyp", Theme.BublFill)
    readonly property var cmdBtnTyp: pick("cmdBtnTyp", Theme.BublDark)
    readonly property var sliderTrackTyp: pick("sliderTrackTyp", Theme.BublDarkBordr)
    readonly property var sliderFillTyp: pick("sliderFillTyp", Theme.BublFill)
    readonly property var sliderHandleTyp: pick("sliderHandleTyp", Theme.BublFill)
}
