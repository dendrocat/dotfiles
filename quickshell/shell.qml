//@ pragma UseQApplication
import QtQuick
import Quickshell

import "Daemons"
import "Lock"
import "Polkit"
import "Statusbar"

ShellRoot {
	Idle {}

	Lock {}
	PolkitPanel {}
    Statusbar {}
}
