#!/usr/bin/env bash
set -euo pipefail

mode="${1:-area}"
out_dir="$HOME/Pictures/Screenshots"
mkdir -p "$out_dir"
out_file="$out_dir/screenshot-$(date +%Y%m%d-%H%M%S).png"

notify() {
    local summary="$1" body="$2"
    if pgrep -x dunst >/dev/null 2>&1 || pgrep -x mako >/dev/null 2>&1 || pgrep -x swaync >/dev/null 2>&1; then
        if command -v dunstify >/dev/null 2>&1; then
            dunstify -a "Screenshot" -u low -t 2500 -i "$out_file" "$summary" "$body" >/dev/null 2>&1 || true
            return
        elif command -v notify-send >/dev/null 2>&1; then
            notify-send -a "Screenshot" -u low -t 2500 -i "$out_file" "$summary" "$body" >/dev/null 2>&1 || true
            return
        fi
    fi
    if command -v hyprctl >/dev/null 2>&1; then
        hyprctl notify 5 2500 "rgb(8a9868)" "$summary: $body" >/dev/null 2>&1 || true
    fi
}

case "$mode" in
    full)
        grim "$out_file"
        wl-copy --type image/png < "$out_file"
        notify "Screenshot copied" "$(basename "$out_file")"
        ;;
    annotate)
        region="$(slurp)" || exit 0
        if command -v satty >/dev/null 2>&1; then
            grim -g "$region" - | satty --filename - --output-filename "$out_file" --copy-command wl-copy --early-exit
        else
            grim -g "$region" "$out_file"
            wl-copy --type image/png < "$out_file"
            notify "Screenshot copied" "$(basename "$out_file")"
        fi
        ;;
    area|*)
        region="$(slurp)" || exit 0
        grim -g "$region" "$out_file"
        wl-copy --type image/png < "$out_file"
        notify "Screenshot copied" "$(basename "$out_file")"
        ;;
esac
