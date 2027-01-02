#!/usr/bin/env bash
# Toggle screen recording (area or fullscreen) and copy video URI on stop.
# Keybinds: Ctrl + Print (area), Ctrl + Shift + Print (fullscreen)
set -u

export PATH="/run/current-system/sw/bin:$HOME/.local/bin:$PATH"

VIDEO_DIR="$HOME/Videos"
STATE_DIR="${XDG_RUNTIME_DIR:-/tmp}/screen-record"
LOCK_FILE="$STATE_DIR/lock"
OUT_FILE="$STATE_DIR/output-path"
START_FILE="$STATE_DIR/start-time"
LOG_FILE="$STATE_DIR/wf-recorder.log"
NOTIFY_ID=4242

mkdir -p "$VIDEO_DIR" "$STATE_DIR"

notify() {
    local urgency="$1" timeout="$2" summary="$3" body="$4"
    if pgrep -x dunst >/dev/null 2>&1 || pgrep -x mako >/dev/null 2>&1 || pgrep -x swaync >/dev/null 2>&1; then
        if command -v dunstify >/dev/null 2>&1; then
            dunstify -a "Screen Recorder" -u "$urgency" -t "$timeout" -r "$NOTIFY_ID" \
                "$summary" "$body" >/dev/null 2>&1 || true
            return
        elif command -v notify-send >/dev/null 2>&1; then
            notify-send -a "Screen Recorder" -u "$urgency" -t "$timeout" \
                "$summary" "$body" >/dev/null 2>&1 || true
            return
        fi
    fi
    if command -v hyprctl >/dev/null 2>&1; then
        local color="rgb(e08060)"
        [ "$urgency" = "critical" ] && color="rgb(b07878)"
        hyprctl notify 5 "$timeout" "$color" "$summary: $body" >/dev/null 2>&1 || true
    fi
}

update_waybar() {
    pkill -SIGRTMIN+8 -x waybar >/dev/null 2>&1 || true
}

is_recording() {
    pgrep -x wf-recorder >/dev/null 2>&1
}

stop_recording() {
    local pid out
    pid="$(pgrep -x wf-recorder | head -n1 || true)"
    if [ -z "$pid" ]; then
        rm -f "$START_FILE" "$STATE_DIR/wf-recorder.pid"
        update_waybar
        return 0
    fi

    out="$(cat "$OUT_FILE" 2>/dev/null || true)"
    kill -INT "$pid" 2>/dev/null || true

    # Give wf-recorder time to finalize the MP4 container.
    for _ in $(seq 1 50); do
        kill -0 "$pid" 2>/dev/null || break
        sleep 0.1
    done

    rm -f "$START_FILE" "$STATE_DIR/wf-recorder.pid"
    update_waybar

    if [ -n "$out" ] && [ -f "$out" ]; then
        # Copy file URI so Ctrl+V attaches the video in Discord, browsers, etc.
        # Close fd 9 so wl-copy's background server doesn't hold our flock.
        printf 'file://%s\n' "$out" | wl-copy --type text/uri-list >/dev/null 2>&1 9>&-
        notify normal 3500 "Recording copied" "$(basename "$out")"
    else
        notify normal 2500 "Recording stopped" ""
    fi
}

start_recording() {
    local mode="$1" out pid region=""

    if [ "$mode" = "area" ]; then
        region="$(slurp)" || exit 0
        [ -z "$region" ] && exit 0
    fi

    out="$VIDEO_DIR/rec-$(date +%Y%m%d-%H%M%S).mp4"

    # Video only. To include system audio, add:
    #   -a --audio-backend=pipewire \
    #   --audio=alsa_output.pci-0000_00_1b.0.analog-stereo.monitor
    # Close the lock fd in the child so later invocations can still toggle/stop.
    if [ -n "$region" ]; then
        nohup wf-recorder -g "$region" -f "$out" >"$LOG_FILE" 2>&1 9>&- &
    else
        nohup wf-recorder -f "$out" >"$LOG_FILE" 2>&1 9>&- &
    fi
    pid=$!
    echo "$pid" >"$STATE_DIR/wf-recorder.pid"
    echo "$out" >"$OUT_FILE"
    date +%s >"$START_FILE"

    sleep 0.3
    if ! kill -0 "$pid" 2>/dev/null; then
        rm -f "$STATE_DIR/wf-recorder.pid" "$START_FILE"
        notify critical 5000 "Screen recording failed" \
            "$(tail -n 3 "$LOG_FILE" | tr '\n' ' ')"
        update_waybar
        exit 1
    fi

    update_waybar
}

# Prevent double-starting while starting/stopping.
exec 9>"$LOCK_FILE"
if ! flock -n 9; then
    exit 0
fi

case "${1:-area}" in
    stop)
        stop_recording
        ;;
    full)
        if is_recording; then
            stop_recording
        else
            start_recording full
        fi
        ;;
    area|*)
        if is_recording; then
            stop_recording
        else
            start_recording area
        fi
        ;;
esac
