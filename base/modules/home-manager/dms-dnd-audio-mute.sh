# shellcheck shell=bash

dms_bin="${DMS_BIN:-dms}"
window_ms="${DND_MUTE_WINDOW_MS:-2500}"
read -r -a app_patterns <<<"${DND_MUTE_APPS:-thunderbird signal whatsapp discord vesktop telegram slack element libcanberra}"

declare -A muted=()
mute_until=0

is_dnd() {
    local state
    state=$("$dms_bin" ipc call notifications getDoNotDisturb 2>/dev/null) || return 1
    [ "$state" = "true" ]
}

mute_matching() {
    local row id app bin name role hay pattern match
    local -a rows
    mapfile -t rows < <(
        pactl --format=json list sink-inputs 2>/dev/null |
            jq -r '.[] | [.index, (.properties["application.name"] // ""), (.properties["application.process.binary"] // ""), (.properties["media.name"] // ""), (.properties["media.role"] // "")] | @tsv'
    )
    for row in "${rows[@]}"; do
        IFS=$'\t' read -r id app bin name role <<<"$row"
        [ -n "$id" ] || continue
        [ -n "${muted[$id]:-}" ] && continue
        case "${role,,}" in
            communication | phone) continue ;;
        esac
        hay="${app,,} ${bin,,} ${name,,}"
        match=0
        for pattern in "${app_patterns[@]}"; do
            if [[ $hay == *"${pattern,,}"* ]]; then
                match=1
                break
            fi
        done
        [ "$match" -eq 1 ] || continue
        if pactl set-sink-input-mute "$id" 1 2>/dev/null; then
            muted[$id]=1
        fi
    done
}

unmute_all() {
    local id
    for id in "${!muted[@]}"; do
        pactl set-sink-input-mute "$id" 0 2>/dev/null || true
        unset 'muted[$id]'
    done
}

exec 3< <(stdbuf -oL dbus-monitor --session "type='method_call',interface='org.freedesktop.Notifications',member='Notify'")
dbus_pid=$!

while kill -0 "$dbus_pid" 2>/dev/null; do
    if IFS= read -r -t 0.1 -u 3 line; then
        if [[ $line == *"member=Notify"* ]] && is_dnd; then
            mute_until=$(($(date +%s%3N) + window_ms))
        fi
    fi

    now=$(date +%s%3N)
    if [ "$now" -lt "$mute_until" ]; then
        mute_matching
    else
        unmute_all
    fi
done
