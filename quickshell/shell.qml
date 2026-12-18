//@ pragma UseQApplication
import Quickshell
import QtQuick

import "Statusbar"
import "Polkit"

ShellRoot {
    Statusbar {}
	PolkitPanel {}
}
