#!/usr/bin/env bash
# Power menu for the waybar power button
set -euo pipefail

options=$(printf '%s\n' \
  "Lock" \
  "Logout" \
  "Suspend" \
  "Reboot" \
  "Shutdown")

chosen=$(printf '%s\n' "$options" | rofi -dmenu -p "Power" -i) || exit 0

case "$chosen" in
  Lock)     hyprlock ;;
  Logout)   hyprctl dispatch exit ;;
  Suspend)  systemctl suspend ;;
  Reboot)   systemctl reboot ;;
  Shutdown) systemctl poweroff ;;
esac
