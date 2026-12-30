#!/usr/bin/env bash
set -euo pipefail

pactl_vol="$(pactl get-sink-volume @DEFAULT_SINK@)"
read -ra words <<< "$pactl_vol"
vol_num="${words[4]%\%}"

if [[ -z "${1:-}" ]]; then
    new_vol_num="$((vol_num + 5))"
else
    new_vol_num="$((vol_num - 5))"
fi

(( new_vol_num > 100 )) && new_vol_num=100

pactl set-sink-volume @DEFAULT_SINK@ "${new_vol_num}%"
printf '%s\n' "$new_vol_num" > "$XDG_RUNTIME_DIR/wob.sock"


