# dotfiles

Shell and terminal configuration for my Arch Linux setup.

## Components

| Path | What it is |
| --- | --- |
| `.config/fish/config.fish` | Main fish config: starship prompt, direnv, zoxide, eza, git abbreviations |
| `.config/fish/conf.d/` | Fish startup snippets (`uv.env.fish`) |
| `.config/fish/functions/` | Custom fish functions: `emptytrash`, `mixmeta`, `rw`, `fish_greeting` |
| `.config/fish/completions/` | Fish completions for `grok` |
| `.bashrc`, `.bash_profile`, `.profile` | Bash fallback/login profiles |
| `.config/kitty/` | Kitty terminal: `kitty.conf` + `colors.conf` |
| `.config/foot/foot.ini` | Foot terminal config |
| `.local/bin/env`, `.local/bin/env.fish` | PATH helpers sourced by the shell profiles |
| `.gitconfig` | Git identity, LFS filter, GitHub credential helper |

Deliberately **not** included: `fish_variables` (machine-local and contains
credentials), shell history, and `*.bak` backups.

## Install

```sh
git clone https://github.com/alliseeislight/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` symlinks each tracked file into `$HOME`, moving any existing
real file to `<file>.pre-dotfiles` first. Re-running it is safe.

## Dependencies

- `fish` (default shell), `starship`, `eza`, `zoxide`, `direnv`, `fastfetch`
- `kitty` and/or `foot` terminals
- Optional: `lazygit`, `git-lfs`, `uv`
