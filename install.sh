#!/usr/bin/env bash
# Symlink the tracked dotfiles into $HOME, backing up anything real that is in
# the way. Safe to re-run.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
home="${HOME:?HOME is not set}"

files=(
  .bashrc
  .bash_profile
  .profile
  .gitconfig
  .config/fish/config.fish
  .config/fish/conf.d/uv.env.fish
  .config/fish/functions/emptytrash.fish
  .config/fish/functions/fish_greeting.fish
  .config/fish/functions/mixmeta.fish
  .config/fish/functions/rw.fish
  .config/fish/completions/grok.fish
  .config/kitty/kitty.conf
  .config/kitty/colors.conf
  .config/foot/foot.ini
  .local/bin/env
  .local/bin/env.fish
)

for rel in "${files[@]}"; do
  src="$repo/$rel"
  dest="$home/$rel"

  mkdir -p "$(dirname "$dest")"

  if [[ -L "$dest" ]]; then
    rm "$dest"
  elif [[ -e "$dest" ]]; then
    mv "$dest" "$dest.pre-dotfiles"
    echo "backed up  $dest -> $dest.pre-dotfiles"
  fi

  ln -s "$src" "$dest"
  echo "linked     $dest"
done

echo
echo "Done. Open a new shell to load the config."
