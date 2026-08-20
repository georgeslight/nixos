#!/usr/bin/env bash

# Emits JSON for the wayle custom audio module:
# {"percentage": 0-100, "alt": "muted|headset|headphone|speaker"}

get_vol() {
  wpctl get-volume @DEFAULT_AUDIO_SINK@
}

vol=$(get_vol | awk '{print $2}')
pct=$(awk -v v="$vol" 'BEGIN { printf "%d", v * 100 + 0.5 }')

if get_vol | grep -q MUTED; then
  echo "{\"percentage\": $pct, \"alt\": \"muted\"}"
  exit 0
fi

sink=$(pactl get-default-sink 2>/dev/null)
alt="speaker"
case "$sink" in
  bluez_output.*.2) alt="headset" ;;   # HFP headset profile
  bluez_output.*)   alt="headphone" ;; # A2DP stereo profile
  *usb*)            alt="headphone" ;;
esac

echo "{\"percentage\": $pct, \"alt\": \"$alt\"}"
