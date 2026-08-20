#!/usr/bin/env bash

case "$1" in
  up)
    wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
    paplay ~/.sounds/audio-volume-change.oga &>/dev/null
    ;;
  down)
    wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%-
    paplay ~/.sounds/audio-volume-change.oga &>/dev/null
    ;;
  mute)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    paplay ~/.sounds/audio-volume-change.oga &>/dev/null
    ;;
esac
