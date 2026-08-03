#!/usr/bin/env bash

get_volume() {
  wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}'
}

get_muted() {
  wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED && echo "yes" || echo "no"
}

ICONS="$HOME/.icons/my-icons"

notify() {
  local vol=$(get_volume)
  local muted=$(get_muted)
  local icon="$ICONS/volume-4-color.png"

  if [ "$muted" = "yes" ]; then
    icon="$ICONS/volume-0-color.png"
    notify-send -h string:x-canonical-private-synchronous:volume \
      -h int:value:0 \
      -t 1000 \
      "Volume: Muted" \
      --icon="$icon"
    return
  fi

  if [ "$vol" -eq 0 ]; then icon="$ICONS/volume-0-color.png"
  elif [ "$vol" -le 25 ]; then icon="$ICONS/volume-1-color.png"
  elif [ "$vol" -le 50 ]; then icon="$ICONS/volume-2-color.png"
  elif [ "$vol" -le 75 ]; then icon="$ICONS/volume-3-color.png"
  else icon="$ICONS/volume-4-color.png"
  fi

  notify-send -h string:x-canonical-private-synchronous:volume \
    -h int:value:"$vol" \
    -t 1000 \
    "Volume: ${vol}%" \
    --icon="$icon"
}

case "$1" in
  up)
    wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
    notify
    paplay ~/.sounds/audio-volume-change.oga &>/dev/null
    ;;
  down)
    wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%-
    notify
    paplay ~/.sounds/audio-volume-change.oga &>/dev/null
    ;;
  mute)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    notify
    paplay ~/.sounds/audio-volume-change.oga &>/dev/null
    ;;
esac
