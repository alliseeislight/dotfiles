#!/usr/bin/env bash
set -euo pipefail
f="/proc/meminfo"
[[ -r "$f" ]] || exit 0
total=$(awk '/^MemTotal:/ {print $2}' "$f")
avail=$(awk '/^MemAvailable:/ {print $2}' "$f")
[[ -n "$total" && -n "$avail" && "$total" -gt 0 ]] || exit 0
awk -v t="$total" -v a="$avail" 'BEGIN { printf "%d", ((t-a)/t)*100 }'
