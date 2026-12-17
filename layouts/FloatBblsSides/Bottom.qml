import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"
import "../../modules/bottom"

BotPanel { id: root
    component Chp: Chip {
        rev: root.rev
        group: "fb-bottom"
        edge: Edges.Bottom
        text: src.fullval
    }

    BotCol { rev: root.rev
        RowLayout {
            spacing: Theme.barSpacing
            Chp { src: Clock; col: Theme.colOrange }
            Chp { src: BlueTth; col: Theme.colIndigo }
            Chp { src: Disk; col: Theme.colPurple }
            Chp { src: Weather; col: Theme.colYellow }
        }
    }
}
