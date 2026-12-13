import QtQuick
import "../.."
import "../../components"
import "../../modules/bottom"

BotPanel { id: root
    component BM: BotModule { rev: root.rev }
    BM { src: Weather; col: Theme.colYellow; strongTitle: true }
    BM { src: Cpu;     col: Theme.colGreen }
    BM { src: Memory;  col: Theme.colBlue }
    BM { src: Disk;    col: Theme.colPurple }
}
