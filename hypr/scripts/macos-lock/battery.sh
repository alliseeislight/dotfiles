#!/usr/bin/env bash
set -euo pipefail
f="/sys/class/power_supply/BAT0/capacity"
[[ -r "$f" ]] || exit 0
v=$(tr -dc '0-9' < "$f")
[[ -n "$v" ]] || exit 0
printf '%s%%\n' "$v"
