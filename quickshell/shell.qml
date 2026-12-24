//@ pragma UseQApplication
import QtQuick
import Quickshell
import qs.services

import "Lock"
import "Statusbar"
import "Polkit"

ShellRoot {
	Lock {}
    Statusbar {}
	PolkitPanel {}
	Idle {}
}
