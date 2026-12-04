#!/bin/sh
pkexec /usr/bin/envycontrol -s integrated ||
  exit 1
noitfy-send "GPU set to Integrated, Rebooting..."
sleep 2
systemctl reboot
