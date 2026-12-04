#!/bin/sh
pkexec /usr/bin/envycontrol -s hybrid ||
  exit 1
notify-send "GPU set to hybrid, Rebooting..."
sleep 2
systemctl reboot
