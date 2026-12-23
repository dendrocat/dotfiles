//@ pragma UseQApplication
import Quickshell
import QtQuick

import "Lock"
import "Statusbar"
import "Polkit"

ShellRoot {
	Lock {}
    Statusbar {}
	PolkitPanel {}
}
