#!/usr/bin/env bash
set -euo pipefail
for d in /sys/class/backlight/intel_backlight /sys/class/backlight/*; do
  [[ -r "$d/brightness" && -r "$d/max_brightness" ]] || continue
  b=$(tr -dc '0-9' < "$d/brightness")
  m=$(tr -dc '0-9' < "$d/max_brightness")
  [[ -n "$b" && -n "$m" && "$m" -gt 0 ]] || continue
  awk -v b="$b" -v m="$m" 'BEGIN { printf "%d", (b/m)*100 }'
  exit 0
done
exit 0
