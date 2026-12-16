import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import ".."

// One line of output from a random command, changing every few seconds
Text { id: root
    readonly property var cmds: [
        // system load and task count
        `awk '{print "loadavg " $1 " " $2 " " $3 " :: tasks " $4}' /proc/loadavg`,
        // a loaded kernel module (address omitted, it's zeroed without root)
        `shuf -n1 /proc/modules | awk '{print "kmod " $1 " :: " $2 " bytes :: used by " $3}'`,
        // memory mapping, with hex addresses and a library path
        `shuf -n1 /proc/self/maps | tr -s ' '`,
        // bytes received and sent on a physical-looking interface
        `awk 'NR>2 {print $1 " rx=" $2 " tx=" $10}' /proc/net/dev | grep -vE '^ *(lo|veth|docker|br-|tailscale|wg|tun|tap)' | shuf -n1`,
        // a kernel crypto driver
        `grep '^driver' /proc/crypto | shuf -n1 | awk '{print "cipher loaded: " $3}'`,
        // prime factorisation of a random number
        `echo "factor $(factor $(od -An -N4 -tu4 /dev/urandom))"`,
        // unix time with nanoseconds
        `date +'epoch %s.%N'`,
        // a kernel memory statistic
        `grep -E '^(Slab|Dirty|Mapped|PageTables):' /proc/meminfo | shuf -n1 | tr -s ' '`,
        // 16 real bytes from a real binary, hexdump style (may be empty for tiny scripts)
        `f=$(for x in $(ls /run/current-system/sw/bin | shuf -n20); do p=/run/current-system/sw/bin/$x; [ "$(head -c4 $p | tail -c3)" = ELF ] && echo $p && break; done); [ -n "$f" ] && od -Ax -tx1z -N16 -j $(( $(shuf -i 0-127 -n1) * 16 )) "$f" | head -n1`,
        // scheduler counters
        `awk '/^(ctxt|processes|procs_running|procs_blocked|intr) / {print "sched " $1 " = " $2}' /proc/stat | shuf -n1`,
        // a virtual memory counter
        `shuf -n1 /proc/vmstat | awk '{print "vmstat " $1 " = " $2}'`,
        // memory fragmentation per zone
        `shuf -n1 /proc/buddyinfo | tr -s ' '`,
        // pressure stall info
        `f=$(shuf -n1 -e cpu memory io); echo "psi $f :: $(head -n1 /proc/pressure/$f)"`,
        // a live core clock
        `grep MHz /proc/cpuinfo | shuf -n1 | awk '{print "core clock " $4 " MHz"}'`,
        // a CPU feature flag
        `grep -m1 '^flags' /proc/cpuinfo | cut -d: -f2 | xargs -n1 | shuf -n1 | sed 's/^/cpu feature: /'`,
        // a kernel symbol name (no addresses: they leak KASLR if you ever run this as root)
        `shuf -n1 /proc/kallsyms | awk '{print "ksym " $3 " [" $2 "]"}'`,
        // a kernel build option
        `zcat /proc/config.gz | grep -E '=(y|m)$' | shuf -n1`,
        // a filesystem driver the kernel knows
        `shuf -n1 /proc/filesystems | awk '{print "fs driver: " $NF (NF>1 ? " (virtual)" : " (block)")}'`,
        // a well-known port
        `getent services | shuf -n1 | awk '{print "port " $2 " = " $1}'`,
        // a temperature sensor
        `cat /sys/class/thermal/thermal_zone*/temp | shuf -n1 | awk '{print "die temp " $1/1000 " C"}'`,
        // an active interrupt line
        `awk 'NR>1 && $2>0 {print "irq " $1 " " $NF}' /proc/interrupts | shuf -n1`,
    ]

    Layout.fillWidth: true
    Layout.alignment: Qt.AlignVCenter
    horizontalAlignment: Text.AlignHCenter
    elide: Text.ElideRight
    textFormat: Text.PlainText
    color: Theme.colGreen
    font.family: Theme.monoFontFamily
    font.pixelSize: Theme.fontSize

    Process { id: proc
        stdout: StdioCollector {
            onStreamFinished: {
                const line = text.trim()
                if (line) root.text = "> " + line
            }
        }
    }

    Timer {
        interval: root.text ? 10000 : 200
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (proc.running) return
            proc.command = ["sh", "-c", root.cmds[Math.floor(Math.random() * root.cmds.length)]]
            proc.running = true
        }
    }
}
