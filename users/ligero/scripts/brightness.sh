#!/usr/bin/env bash

MAX=$(brightnessctl -m | awk -F, '{print $5}')

get_raw() {
  brightnessctl -m | awk -F, '{print $3}'
}

get_brightness() {
  brightnessctl -m | awk -F, '{print $4}' | tr -d '%'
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
    ;;
esac
