pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

Singleton { id: root
// -- API --
    property string ico: muted ? "" :
        value == 0 ? "" :
        value <= 40 ? "" :
        ""

    property var info: [
        { type: "double", left: "Volume", right: root.fullval },
        { type: "double", left: "Output", right: sink?.description ?? "None" },
        { type: "sep" },
        { type: "swtch", conts: "Muted", checked: root.muted,
          pressed: () => { if (sink?.audio) sink.audio.muted = !sink.audio.muted } },
    ]

    readonly property int value: Math.round((sink?.audio?.volume ?? 0) * 100)
    property string fullval: (ready ? value : "-") + "%"
    readonly property bool ready: sink?.audio != null

    function set(pct) {
        if (sink?.audio)
            sink.audio.volume = Math.max(0, Math.min(100, pct)) / 100
    }


// -- Public --
    readonly property bool muted: sink?.audio?.muted ?? false


// -- Internals --
    readonly property PwNode sink: Pipewire.defaultAudioSink
    PwObjectTracker { objects: [root.sink] }
}
