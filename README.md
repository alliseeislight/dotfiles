<p align="center">
  <img src="assets/banner.svg" alt="Glasswing dotfiles — the glass shell for Hyprland" width="100%">
</p>

<p align="center">
  <a href="https://archlinux.org"><img alt="Arch Linux" src="https://img.shields.io/badge/OS-Arch%20Linux-1793d1?logo=archlinux&logoColor=white"></a>
  <a href="https://hypr.land"><img alt="Hyprland" src="https://img.shields.io/badge/compositor-Hyprland-58e1ff"></a>
  <a href="https://github.com/Alexays/Waybar"><img alt="Waybar" src="https://img.shields.io/badge/bar-Waybar-00b4d8"></a>
  <a href="https://github.com/ErikReider/SwayNotificationCenter"><img alt="SwayNC" src="https://img.shields.io/badge/notifications-SwayNC-f4a261"></a>
  <img alt="License" src="https://img.shields.io/badge/license-MIT-9ece6a">
</p>

<p align="center">
  Configuration for <b>Glasswing</b> — a translucent, macOS-flavoured desktop shell<br>
  for Arch Linux on Hyprland. Fish and bash, kitty and foot, the glass bar,<br>
  dock, widgets, popouts and notification center.
</p>

---

## Screenshots

<p align="center">
  <img src="assets/glass-hero.jpg" alt="Glasswing desktop" width="100%">
</p>

*The full glass shell: floating bar, dock, widgets and popups over a live wallpaper.*

| | |
| --- | --- |
| ![Desktop](assets/glass-desktop.jpg) | ![Glass Files](assets/glass-files.jpg) |
| ![Popouts](assets/glass-popouts.jpg) | ![Terminal](assets/hero.png) |

*Glass Files, the popout panels, and a kitty + fish session.*

---

## What's inside

| Path | What it is |
| --- | --- |
| `hypr/` | Hyprland config (Lua API): binds, rules, monitors, glass effects, lock and idle |
| `hypr/scripts/popouts/` | Python/GTK popup panels: settings, wifi, bluetooth, volume, calendar, notes, clipboard |
| `hypr/scripts/macos-lock/` | Status scripts used by the macOS-style lock screen |
| `waybar/` | The top bar: config, glass styling, accents |
| `swaync/` | Notification center config and glass theme |
| `glass/` | Shell state and themes: `shell.json`, `settings.json`, `themes/{dark,light,clear}.css` |
| `fish/` | Fish shell: config, functions, completions, startup snippets |
| `kitty/`, `foot/` | Matching terminal colors |
| `bin/` | `env` / `env.fish` PATH helpers sourced by the shell profiles |
| `.bashrc`, `.bash_profile`, `.profile` | Bash fallback profiles |

## Features

- **Glass everywhere** — layered transparency, blur and soft borders across bar, dock, popups and notifications
- **Three themes** — `dark`, `light` and `clear`, switchable at runtime
- **Hyprland Lua config** — modular `components/` (binds, rules, animations, monitors, gestures)
- **macOS-style lock + idle** — `hyprlock` theme with live clock, battery, CPU/RAM and weather
- **Popout panels** — settings, wifi, bluetooth, battery, volume, calendar, clipboard, notes
- **Glass bar** — workspaces, clock, network, audio, bluetooth, battery, temperature, recorder toggle
- **Fish first** — starship prompt, eza, zoxide, direnv, git abbreviations; bash as fallback
- **Matching terminals** — kitty and foot ship the same palette

## Dependencies

```sh
sudo pacman -S hyprland waybar swaynotificationcenter \
  hyprlock hypridle kitty foot fish starship \
  python-gobject gtk4 libnotify grim slurp wl-clipboard
```

Optional: `eza`, `zoxide`, `direnv`, `fastfetch`, `lazygit`, `git-lfs`.

The Rust programs (dock, widgets, popouts, Lucent) and the SDDM theme live in
[**glasswing**](https://github.com/alliseeislight/glasswing).

---

## Install

```sh
git clone https://github.com/alliseeislight/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer:

1. copies any existing `~/.config/{hypr,waybar,swaync,glass,fish,kitty,foot}`
   (and `~/.bashrc`, `~/.bash_profile`, `~/.profile`) to
   `~/.config-backup-<date>`,
2. symlinks this repo's directories into `~/.config`,
3. ensures `~/.config/glass/themes` exists.

Re-running is safe. Nothing is deleted until it has been backed up.

Then grab the binaries and SDDM theme from
[glasswing](https://github.com/alliseeislight/glasswing#install), or point
Hyprland at these configs and start the bar yourself.

---

## Themes

```sh
glass-theme dark    # smoky dark glass
glass-theme light   # bright frosted glass
glass-theme clear   # maximum transparency
```

The command copies `glass/themes/<name>.css` to `glass/liquid-glass.css`,
records the choice in `glass/theme`, and restarts the dock, widgets, popouts
and Lucent so the new glass takes effect immediately.

---

## Layout

```text
dotfiles/
├── hypr/
│   ├── hyprland.conf · hyprland.lua
│   ├── components/        # binds, rules, animations, monitors, gestures
│   ├── scripts/
│   │   ├── popouts/       # GTK popup panels
│   │   └── macos-lock/    # lock screen status scripts
│   ├── hyprlock.conf
│   └── hypridle.conf
├── waybar/                # config, style, colors, accent
├── swaync/                # config, style, colors, accent
├── glass/                 # shell.json, settings.json, themes/
├── fish/ · kitty/ · foot/
├── bin/                   # env, env.fish
├── assets/                # banner + screenshots
├── install.sh
└── LICENSE
```

## Notes

**Not committed:** runtime state (`runtime.json`, `files.json`), the widget
note scratchpad, hidden-app backups, logs, caches, wallpapers/photos, compiled
binaries and every `*.bak*` / `*.pre-*` / `*.glassbak*` leftover. All personal
paths in the configs use `$HOME` (or `os.getenv("HOME")` in Lua) so the repos
are portable.

## License

[MIT](LICENSE) © alliseeislight
