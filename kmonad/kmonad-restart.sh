#!/bin/bash


while true; do
	if ls /dev/input/by-id/usb-Keychron_Keychron_C3_Pro-event-kbd >/dev/null 2>&1; then
		kmonad /home/soufiane/.dotfiles/kmonad/.config/kmonad/configexternal.kbd
	fi
	sleep 5
	done

