#!/usr/bin/env bash

ICONS="$HOME/.icons/my-icons"
LID_MONITOR="eDP-1"

case "$1" in
  close)
    hyprctl dispatch dpms off "$LID_MONITOR"
    notify-send -t 3000 "Lid closed" "Screen deactivated" --icon="$ICONS/laptop.png"
    ;;
  open)
    hyprctl dispatch dpms on "$LID_MONITOR"
    notify-send -t 3000 "Lid opened" "Screen activated" --icon="$ICONS/laptop.png"
    ;;
esac
