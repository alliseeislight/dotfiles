<p align="center">
  <img src="assets/banner.svg" alt="dotfiles — fish, bash, kitty, foot and starship configuration" width="100%">
</p>

<p align="center">
  <a href="https://fishshell.com"><img alt="fish" src="https://img.shields.io/badge/shell-fish-4d5a8a?logo=fish&logoColor=white"></a>
  <a href="https://archlinux.org"><img alt="Arch Linux" src="https://img.shields.io/badge/OS-Arch%20Linux-1793d1?logo=archlinux&logoColor=white"></a>
  <img alt="kitty" src="https://img.shields.io/badge/terminal-kitty-e5c07b">
  <img alt="foot" src="https://img.shields.io/badge/terminal-foot-e06c75">
  <a href="https://starship.rs"><img alt="starship" src="https://img.shields.io/badge/prompt-starship-c678dd"></a>
</p>

<p align="center">
  Shell and terminal configuration for my Arch Linux / Hyprland setup.<br>
  Fish first, with bash as a fallback, plus kitty and foot themes.
</p>

---

## Screenshots

![Kitty running fish: fastfetch greeting, starship prompt, eza icons and git status](assets/hero.png)

*Kitty + fish on launch: `fastfetch` greeting, starship prompt, `eza` icons and `git status`.*

![bat highlighting the main fish config](assets/config.png)

*`bat` showing `~/.config/fish/config.fish` — prompt setup, tools and git abbreviations.*

---

## Quick start

```sh
git clone https://github.com/alliseeislight/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` symlinks every tracked file into `$HOME`, moving any existing
real file to `<file>.pre-dotfiles` first. Re-running it is safe, and it never
deletes your original configs.

---

## What's inside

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

### Highlights

- **Starship prompt** with git branch/status, styled for the glass theme
- **eza** as `ls`, with icons and grouped directories
- **zoxide** and **direnv** hooked into every interactive shell
- **Fish abbreviations** for the git workflow (`gs`, `ga`, `gc`, `gp`, `gl`, …)
- **Custom functions** — `mixmeta` for tagging mixes, `rw` to restart the glass widgets, `emptytrash`
- Matching **kitty** and **foot** color schemes

### Layout

```text
dotfiles/
├── .config/
│   ├── fish/
│   │   ├── config.fish
│   │   ├── conf.d/
│   │   ├── completions/
│   │   └── functions/
│   ├── kitty/
│   │   ├── kitty.conf
│   │   └── colors.conf
│   └── foot/
│       └── foot.ini
├── .local/bin/
│   ├── env
│   └── env.fish
├── .bashrc · .bash_profile · .profile
├── .gitconfig
├── install.sh
└── assets/
```

---

## Notes

Deliberately **not** committed:

- `fish_variables` — machine-local, and it can contain credentials
- shell history and `*.bak` backups

Screenshots were captured from a real kitty + fish session (1240×780 crop,
opaque background) and live in [`assets/`](assets/).

## Dependencies

- `fish` (default shell), `starship`, `eza`, `zoxide`, `direnv`, `fastfetch`
- `kitty` and/or `foot` terminals
- Optional: `lazygit`, `git-lfs`, `uv`
