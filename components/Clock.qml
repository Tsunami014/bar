pragma Singleton
import Quickshell

Singleton { id: root
// -- API --
    property string ico: ""

    property var info: [
        { type: 'text', bold: true, conts: format("h:mm:ss AP\nddd d MMM yyyy") },
        { type: 'text', conts: format("dd/MM/yy\nt") },
    ]

    property int value: (clock.hours*60 + clock.minutes)*100 / (24*60)
    property string fullval: (ready ? format("hh:mm") : "-")
    property bool ready: true


// -- Public --
    function format(fmt) {
        return Qt.formatDateTime(clock.date, fmt)
    }


// -- Internals --
    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }
}
