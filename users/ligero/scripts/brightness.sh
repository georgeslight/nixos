#!/usr/bin/env bash

get_brightness() {
  brightnessctl -m | awk -F, '{print $4}' | tr -d '%'
}

notify() {
  local brightness=$(get_brightness)
  local icon="$HOME/.icons/my-icons/brightness-color-3.png"

  if [ "$brightness" -eq 0 ]; then icon="$HOME/.icons/my-icons/brightness-color-0.png"
  elif [ "$brightness" -le 33 ]; then icon="$HOME/.icons/my-icons/brightness-color-1.png"
  elif [ "$brightness" -le 66 ]; then icon="$HOME/.icons/my-icons/brightness-color-2.png"
  else icon="$HOME/.icons/my-icons/brightness-color-3.png"
  fi

  notify-send -h string:x-canonical-private-synchronous:brightness \
    -h int:value:"$brightness" \
    -t 1000 \
    "Brightness: ${brightness}%" \
    --icon="$icon"
}

case "$1" in
  up)
    brightnessctl set 5%+
    notify
    ;;
  down)
    brightnessctl set 5%-
    notify
    ;;
esac
