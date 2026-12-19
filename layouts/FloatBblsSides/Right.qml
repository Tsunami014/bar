import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"
import "../../modules/base"
import "../../modules/bar"
import "../../modules/mouse"

Item { id: root
    // The bubbles are wider than the bar window; the extra (bleed) is offscreen
    readonly property real side: Theme.align(Theme.barBorder + Theme.barPadding)  // bubble edge to contents
    readonly property real contentW: Theme.align(Theme.fontSize*2.2)
    readonly property real bleed: Theme.barRound + Theme.barBorder
    readonly property real visibleW: side*2 + contentW    // width of the bar window
    width: visibleW + bleed

    // The open section, if any. While one is open the other expanding sections vanish.
    readonly property var openSection: [clk, sld, wx, cmd].find(s => s.open)
    readonly property bool allClosed: !openSection

    component Bubl: Expander { padL: root.side; padR: root.side + root.bleed }
    component Gap: Item { Layout.fillHeight: true }

    // Chip that shows its value on hover, or icon + value on two lines when `full`
    component Small: Chip {
        property bool square: true
        property bool full: false
        readonly property bool showValue: full || (square && hovering)
        edge: Edges.Right
        group: "right"
        padAmnt: 0.5
        text: showValue ? src.fullval : ""
        ico: showValue && !full ? "" : src.ico
        txtSize: showValue ? 0.8 : 1.1
        Layout.preferredHeight: square && !full ? width : -1
    }
    component Stat: Small {
        info: [
            { type: 'text', bold: true, centre: true, conts: src.ico + "  " + src.fullval },
            { type: 'sep' },
            ...(src.info ?? [])
        ]
    }

    // Looks like a chip, but has no popup
    component Plain: Bubble { id: pb
        property var src
        type: Theme.chipBblTyp
        padAmnt: 0.5
        Layout.fillWidth: true
        Layout.preferredHeight: width
        item: Text {
            anchors.centerIn: parent
            text: pb.src.ico
            color: pb.fg
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize*1.1
            font.bold: true
        }
    }

    component Slidr: SrcSlider {
        Layout.fillWidth: false
        implicitWidth: Theme.fontSize*2
        Layout.fillHeight: false
        Layout.preferredHeight: Theme.fontSize*7
    }

    // The empty space around the open section counts as hovering it
    Item {
        width: parent.width
        y: root.openSection === clk ? 0 : clk.y + clk.height
        height: Math.max(0, wsb.y - y)
        Hover { rev: root.openSection?.rev ?? null }
    }

    ColumnLayout { id: col
        anchors.fill: parent
        spacing: Theme.barSpacing/2 // Each item is separated by a gap anyway

        Bubl { id: clk
            Small { src: Clock; col: Theme.colOrange; square: false; text: Clock.format("hh\nmm"); ico: clk.open ? src.ico : ""; rev: clk.rev }
            Small { src: Battery; full: root.allClosed || clk.open; rev: clk.rev }
            Small { src: Wifi; col: Theme.colPurple; full: root.allClosed || clk.open; rev: clk.rev }
            hover: [
                Small { src: BlueTth; col: Theme.colIndigo; full: true; rev: clk.rev },
                Stat { src: Cpu; col: Theme.colGreen; full: true; rev: clk.rev },
                Stat { src: Memory; col: Theme.colBlue; full: true; rev: clk.rev }
            ]
        }

        Gap { visible: sld.visible }

        Bubl { id: sld
            visible: !root.openSection || root.openSection === sld
            replace: true
            hoverSpacing: splitGap
            Plain { src: Brightness; col: Theme.colRed }
            Plain { src: Volume; col: Theme.colIndigo }
            hover: [
                Slidr { src: Brightness; col: Theme.colRed; handlecol: Theme.colOrange; live: sld.open },
                Slidr { src: Volume; col: Theme.colIndigo; handlecol: Theme.colBlue; live: sld.open }
            ]
        }

        Gap { visible: wx.visible }

        Bubl { id: wx
            visible: !root.openSection || root.openSection === wx
            Stat { src: Weather; col: Theme.colYellow; full: wx.open; rev: wx.rev }
            hover: Tray { edge: Edges.Right; type: Theme.chipBblTyp; group: "right"; rev: wx.rev }
        }

        Gap { visible: cmd.visible }

        Bubl { id: cmd
            visible: !root.openSection || root.openSection === cmd
            collight: Cmds.anyOn ? Theme.colPalette : Theme.colBorder
            Btns.IdleBtn { Layout.fillWidth: true; txtSize: 1 }
            Btns.RotBtn { Layout.fillWidth: true; txtSize: 1 }
            hover: [
                Btns.PopKbdBtn { Layout.fillWidth: true; txtSize: 1 },
                Btns.TouchDbgBtn { Layout.fillWidth: true; txtSize: 1 },
                Btns.LockBtn { Layout.fillWidth: true; txtSize: 1 }
            ]
        }

        Gap {}

        Bubl { id: wsb
            hoverable: false
            Workspaces {}
        }

        Item {} // To get the same gap

        Bubl {
            hoverable: false
            Btns.ExeBtn { Layout.fillWidth: true; implicitHeight: width }
            ThemeButton { edge: Edges.Right; ico: true; txtSize: 1.1; padAmnt: 0.5; Layout.fillWidth: true }
        }
    }
}
