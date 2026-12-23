pragma Singleton

import QtQuick
import Quickshell

Singleton {
    SystemClock {
		id: clock
        precision: SystemClock.Seconds
    }

    function format(formattingDate: date, format: string): string {
        return formattingDate.toLocaleString(Qt.locale(), format);
    }

    readonly property string time: format(clock.date, "hh:mm")
    readonly property string longTime: format(clock.date, "hh:mm:ss")
    readonly property string date: format(clock.date, "dd.MM.yyyy")
    readonly property string longDate: format(clock.date, "dddd, d MMMM yyyy")

    function formatSecondsTime(durationSec: int): string {
        const ms = durationSec * 1000;
        let date = new Date(ms);
        date.setMinutes(date.getMinutes() + date.getTimezoneOffset());
        return format(date, "h 'h' m 'm'");
    }
}
