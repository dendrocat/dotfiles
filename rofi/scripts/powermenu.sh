#!/bin/bash

# original script: https://github.com/adi1090x/rofi/blob/master/files/powermenu/type-2/powermenu.sh

uptime="`uptime -p | sed 's/up //g'`"

# Options
lock=' '
suspend=' '
logout='󰍃 '
shutdown='󰐥 '
reboot=' '

ipc() {
	qs ipc call session $1
}

# Rofi CMD
rofi_cmd() {
	rofi -dmenu \
		-mesg "Uptime: $uptime" \
		-theme "$HOME/.config/rofi/style/powermenu.rasi"
}

# Pass variables to rofi dmenu
run_rofi() {
	echo -e "$lock\n$suspend\n$logout\n$shutdown\n$reboot" | rofi_cmd
}

# Actions
chosen="$(run_rofi)"
case ${chosen} in
    $lock) ipc lock ;;
    $suspend) ipc suspend ;;
    $logout) ipc logout ;;
    $shutdown) ipc shutdown	;;
    $reboot) ipc reboot ;;
esac
