#!/usr/bin/env bash

MAX=$(brightnessctl -m | awk -F, '{print $5}')

get_brightness() {
  brightnessctl -m | awk -F, '{print $4}' | tr -d '%'
}

get_raw() {
  brightnessctl -m | awk -F, '{print $3}'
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
    raw=$(get_raw)
    current=$(get_brightness)
    if [ "$current" -lt 1 ]; then
        step_raw=$(awk -v m="$MAX" 'BEGIN { print m/500 }')
    elif [ "$current" -lt 5 ]; then
        step_raw=$(awk -v m="$MAX" 'BEGIN { print m/100 }')
    else
        step_raw=$(awk -v m="$MAX" 'BEGIN { print m/20 }')
    fi
    target=$(awk -v r="$raw" -v s="$step_raw" -v m="$MAX" 'BEGIN { t=r+s; if (t>m) t=m; printf "%d\n", t }')
    brightnessctl set "$target"
    notify
    ;;
  down)
    raw=$(get_raw)
    current=$(get_brightness)
    if [ "$current" -le 1 ]; then
        step_raw=$(awk -v m="$MAX" 'BEGIN { print m/500 }')
    elif [ "$current" -le 5 ]; then
        step_raw=$(awk -v m="$MAX" 'BEGIN { print m/100 }')
    else
        step_raw=$(awk -v m="$MAX" 'BEGIN { print m/20 }')
    fi
    target=$(awk -v r="$raw" -v s="$step_raw" 'BEGIN { t=r-s; if (t<0) t=0; printf "%d\n", t }')
    brightnessctl set "$target"
    notify
    ;;
esac
