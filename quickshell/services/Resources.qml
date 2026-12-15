pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property Usage memory: Usage {}
    property Usage swap: Usage {}
    property Usage cpu: Usage {}
    property var _prevCpuStats

    function kBToGB(value: real): real {
        return (value / (1024 * 1024));
    }

    function updateMem() {
        memInfo.reload();
        const text = memInfo.text();
        memory.total = Number(text.match(/MemTotal: *(\d+)/)?.[1] ?? 1);
        memory.free = Number(text.match(/MemAvailable: *(\d+)/)?.[1] ?? 0);

        swap.total = Number(text.match(/SwapTotal: *(\d+)/)?.[1] ?? 1);
        swap.free = Number(text.match(/SwapFree: *(\d+)/)?.[1] ?? 0);
    }

    function updateCpu() {
        cpuStat.reload();
        const text = cpuStat.text();

        const match = text.match(/cpu\s+(\d+)\s(\d+)\s(\d+)\s(\d+)\s(\d+)\s(\d+)\s(\d+)\s(\d+)\s(\d+)\s(\d+)/);
        if (!match) {
            cpu.total = cpu.free = 0;
            return;
        }
        const stats = match.slice(1).map(Number);
        const total = stats.reduce((ac, c) => ac + c, 0);
        const free = stats[3]; // idle
        if (_prevCpuStats) {
            cpu.total = total - _prevCpuStats.total;
            cpu.free = free - _prevCpuStats.free;
        }
        _prevCpuStats = { total, free };
    }

    Timer {
        id: updateTimer
        interval: 2000
        running: true
        repeat: true
        onTriggered: {
            root.updateMem();
            root.updateCpu();
        }
    }

    FileView {
        id: cpuStat
        path: "/proc/stat"
    }
    FileView {
        id: memInfo
        path: "/proc/meminfo"
    }

    component Usage: QtObject {
        property real total: 1
        property real free: 0
        property real used: total - free
        property real percentage: total > 0 ? (used / total) : 0
    }
}
