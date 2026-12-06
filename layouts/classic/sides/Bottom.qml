import "../../.."
import "../../../components"
import "../../../modules/bottom"

BotPanel {
    BotModule { src: Weather; col: Theme.colYellow; strongTitle: true }
    BotModule { src: Cpu;     col: Theme.colGreen }
    BotModule { src: Memory;  col: Theme.colBlue }
    BotModule { src: Disk;    col: Theme.colPurple }
}
