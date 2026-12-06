#!/usr/bin/env bash
# Install the Glasswing configs from this repo.
#
# Every existing config is copied to ~/.config-backup-<date> first, then the
# repo directories are symlinked into ~/.config so edits stay in the repo.
# Safe to re-run.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
home="${HOME:?HOME is not set}"
stamp="$(date +%Y%m%d-%H%M%S)"
backup="$home/.config-backup-$stamp"

config_dir="$home/.config"
mkdir -p "$config_dir"

# --- 1. Back up anything that is in the way -------------------------------
backed_up=()
for name in hypr waybar swaync glass fish kitty foot; do
  dest="$config_dir/$name"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$backup"
    cp -a "$dest" "$backup/$name"
    backed_up+=("$dest")
  fi
done
for name in .bashrc .bash_profile .profile .gitconfig; do
  src="$home/$name"
  if [ -e "$src" ] || [ -L "$src" ]; then
    mkdir -p "$backup"
    cp -a "$src" "$backup/$name"
  fi
done

# --- 2. Link the repo into place ------------------------------------------
link_dir() {
  local name="$1"
  local src="$repo/$name"
  local dest="$config_dir/$name"
  [ -d "$src" ] || return 0
  rm -rf "$dest"
  ln -s "$src" "$dest"
  echo "linked  $dest -> $src"
}

link_file() {
  local rel="$1"
  local src="$repo/$rel"
  local dest="$home/$rel"
  [ -f "$src" ] || return 0
  mkdir -p "$(dirname "$dest")"
  rm -f "$dest"
  ln -s "$src" "$dest"
  echo "linked  $dest -> $src"
}

for name in hypr waybar swaync glass fish kitty foot; do
  link_dir "$name"
done
for name in .bashrc .bash_profile .profile; do
  link_file "$name"
done
# The shell profiles source ~/.local/bin/env, so install the helpers there.
mkdir -p "$home/.local/bin"
for name in env env.fish; do
  src="$repo/bin/$name"
  [ -f "$src" ] || continue
  rm -f "$home/.local/bin/$name"
  ln -s "$src" "$home/.local/bin/$name"
  echo "linked  $home/.local/bin/$name -> $src"
done

# --- 3. Theme directory ----------------------------------------------------
mkdir -p "$repo/glass/themes"

echo
if [ "${#backed_up[@]}" -gt 0 ]; then
  echo "Backed up your previous configs to: $backup"
fi
echo "Done. Log out and back in (or restart Hyprland) to load the shell."
