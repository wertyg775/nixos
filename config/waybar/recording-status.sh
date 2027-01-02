#!/usr/bin/env bash
STATE_DIR="${XDG_RUNTIME_DIR:-/tmp}/screen-record"

if pgrep -x wf-recorder >/dev/null 2>&1; then
    start_ts="$(cat "$STATE_DIR/start-time" 2>/dev/null || true)"
    if [[ "$start_ts" =~ ^[0-9]+$ ]]; then
        elapsed=$(( $(date +%s) - start_ts ))
        (( elapsed < 0 )) && elapsed=0
        timer="$(printf '%02d:%02d' $((elapsed / 60)) $((elapsed % 60)))"
    else
        timer="REC"
    fi
    printf '{"text":"󰑊 %s","tooltip":"Recording — click or press Ctrl+Print to stop","class":"recording"}\n' "$timer"
else
    printf '{"text":"","class":"idle"}\n'
fi
