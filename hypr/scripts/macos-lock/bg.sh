#!/usr/bin/env bash
set -euo pipefail

cache_bg="/var/cache/macos-lock/login-background"
cache_kind="/var/cache/macos-lock/login-background.kind"
out_dir="$HOME/.cache/macos-lock"
out_img="$out_dir/lock-bg.png"

mkdir -p "$out_dir"

kind="image"
if [[ -r "$cache_kind" ]]; then
  k=$(tr -d ' \n\r' < "$cache_kind" | tr '[:upper:]' '[:lower:]')
  [[ "$k" == "video" ]] && kind="video"
fi

if [[ "$kind" == "image" && -r "$cache_bg" ]]; then
  printf '%s\n' "$cache_bg"
  exit 0
fi

# hyprlock cannot play video; fall back to blurred screenshot
if command -v grim >/dev/null 2>&1 && command -v magick >/dev/null 2>&1; then
  grim -t png "$out_img" >/dev/null 2>&1 || true
  magick "$out_img" -filter Gaussian -blur 0x12 "$out_img" >/dev/null 2>&1 || true
  if [[ -r "$out_img" ]]; then
    printf '%s\n' "$out_img"
    exit 0
  fi
fi

# last resort: theme fallback
printf '%s\n' "/usr/share/sddm/themes/macos-lock/assets/background.jpg"
