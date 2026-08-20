#!/usr/bin/env bash

# Per-core CPU usage bars + overall percentage for the wayle custom cpu module.
# Usage is computed over the full poll interval (state file), matching waybar's
# interval-based reading. Emits: "▁▃▅█▂▄▃▅ 45%"

bar_chars=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)
STATE="${XDG_CACHE_HOME:-$HOME/.cache}/wayle-cpu"

snapshot() {
  awk '{
    if ($1 == "cpu") {
      t = $2+$3+$4+$5+$6+$7+$8+$9+$10+$11
      i = $5+$6
      print "cpu", t, i
    } else if ($1 ~ /^cpu[0-9]+$/) {
      t = $2+$3+$4+$5+$6+$7+$8+$9+$10+$11
      i = $5+$6
      print $1, t, i
    }
  }' /proc/stat
}

now=$(snapshot)

overall=0
bars=""
if [ -f "$STATE" ]; then
  prev=$(cat "$STATE")
  while read -r name t2 i2; do
    read -r _ t1 i1 <<< "$(echo "$prev" | awk -v n="$name" '$1==n{print; exit}')"
    if [ -n "$t1" ] && [ "$t2" -gt "$t1" ]; then
      u=$(( (t2 - t1 - i2 + i1) * 100 / (t2 - t1) ))
    else
      u=0
    fi
    [ "$u" -gt 100 ] && u=100
    if [ "$name" = "cpu" ]; then
      overall=$u
    else
      idx=$((u * 7 / 100))
      bars+="${bar_chars[$idx]}"
    fi
  done <<< "$now"
fi

echo "$now" > "$STATE"

if [ -n "$bars" ]; then
  echo "$bars $overall%"
else
  echo "▁▁▁▁▁▁▁▁ 0%"
fi
