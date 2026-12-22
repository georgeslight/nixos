#!/usr/bin/env bash

ICONS="$HOME/.icons/my-icons"
LID_MONITOR="eDP-1"
EXTERNAL_MONITOR="DP-3"
SPEC_FILE="${XDG_RUNTIME_DIR:-/tmp}/lid-${LID_MONITOR}.spec"
# Fallback matching hyprland.nix if no spec was captured.
DEFAULT_SPEC="1920x1200@60, 2560x840, 1, transform, 0"

# Show popups on the external monitor when docked, the laptop panel otherwise.
POPUP_MONITOR="eDP-1"
if hyprctl monitors all | grep -q "Monitor $EXTERNAL_MONITOR"; then
  POPUP_MONITOR="$EXTERNAL_MONITOR"
fi

monitor_spec() {
  hyprctl monitors -j 2>/dev/null | python3 -c "
import json, sys
for m in json.load(sys.stdin):
    if m['name'] == '$LID_MONITOR':
        print(f\"{m['width']}x{m['height']}@{m['refreshRate']:.0f}, {m['x']}x{m['y']}, {m['scale']}, transform, {m['transform']}\")
" | head -1
}

notify() {
  if [ "$(wayle config get modules.notifications.popup-monitor 2>/dev/null)" != "$POPUP_MONITOR" ]; then
    wayle config set modules.notifications.popup-monitor "$POPUP_MONITOR" >/dev/null
  fi
  dbus-send --session --type=method_call --dest=org.freedesktop.Notifications \
    /org/freedesktop/Notifications org.freedesktop.Notifications.Notify \
    string:"lid-handler" uint32:0 string:"$ICONS/laptop.png" \
    string:"$1" string:"$2" array:string: dict:string:variant: int32:3000
  paplay "$HOME/.sounds/dialog-information.oga" &>/dev/null
}

case "$1" in
  close)
    monitor_spec > "$SPEC_FILE"
    hyprctl keyword monitor "$LID_MONITOR", disable
    notify "Lid closed" "Screen deactivated"
    ;;
  open)
    SPEC="$(cat "$SPEC_FILE" 2>/dev/null || echo "$DEFAULT_SPEC")"
    rm -f "$SPEC_FILE"
    hyprctl keyword monitor "$LID_MONITOR", "$SPEC"
    notify "Lid opened" "Screen activated"
    ;;
esac
