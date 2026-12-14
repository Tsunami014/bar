import qs // For Niri

Txt {
    property string title: Niri.focusedWindow?.title ?? ""
    property int mxlen: 55
    text: title.length > mxlen ? title.substring(0, mxlen) + "…" : title
    font.bold: false
}
