![VOID//SIGNAL banner](assets/voidsignal-banner.svg)

<h1 align="center">TUXSENPAI — VOID//SIGNAL</h1>

<p align="center">
  A personal Linux desktop built around Hyprland.
  <br />
  Dark, minimal, and tuned to the way I like to work.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Linux-Desktop-7dcfff?style=flat-square&logo=linux&logoColor=white" alt="Linux desktop" />
  <img src="https://img.shields.io/badge/Wayland-Hyprland-bb9af7?style=flat-square" alt="Wayland and Hyprland" />
  <img src="https://img.shields.io/badge/Shell-Zsh-ff9e64?style=flat-square&logo=zsh&logoColor=white" alt="Zsh" />
  <img src="https://img.shields.io/badge/Status-Personal%20Project-7dcfff?style=flat-square" alt="Personal project" />
</p>

---

## About

**VOID//SIGNAL** is my personal Hyprland rice. The look is built around an almost-black base, with electric cyan, ultraviolet and a little orange for contrast.

This repo is where I keep the configs, small helper scripts and wallpapers that make up my desktop. It's meant to be explored and adapted — not blindly installed over an existing setup.

## The setup

| Part | What I use |
| --- | --- |
| Window manager | [Hyprland](https://hypr.land/) |
| Status bar | Waybar |
| Terminal | Ghostty |
| Launcher | Rofi |
| Shell and prompt | Zsh + Starship |
| System info | Fastfetch |
| Wallpaper | awww |
| Notifications | mako |
| File manager | Yazi |
| GTK | GTK 3 / GTK 4 settings |

### Look and feel

- Obsidian-dark background with cyan, violet and orange accents
- Rounded windows, subtle borders and animated transitions
- Compact top bar with workspaces, clock and system modules
- Custom Rofi themes and a matching Ghostty palette
- Wallpaper rotation with the last selected wallpaper remembered

## Preview

Desktop screenshots will go here. The banner above is the current project artwork; real screenshots will be added when the setup captures are ready.

## Before using it

This is a **personal configuration**, not a universal installer. It assumes you already have a working Linux, Wayland and Hyprland setup.

A few commands in my config are specific to my machine. In particular, check the browser command, monitor settings, keyboard layout and optional tools such as `whatly`, `hyprsnap` and `cursor-clip` before using it.

The configs expect these tools to be available where their related features are used:

- Hyprland, Waybar, Ghostty and Rofi
- Zsh, Starship and Fastfetch
- awww, mako and Yazi
- playerctl / playerctld
- wpctl and brightnessctl
- wlogout, hyprsnap and cursor-clip

Install dependencies using the method supported by your Linux distribution. This repository does not install packages or change system services for you.

## Get the files

Clone the repo:

```sh
git clone https://github.com/tuxsenpai/TUXSENPAI-VOID-SIGNAL.git
cd TUXSENPAI-VOID-SIGNAL
```

Back up the files you may replace:

```sh
backup="$HOME/voidsignal-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"
[ ! -e "$HOME/.config" ] || cp -a "$HOME/.config" "$backup/"
[ ! -e "$HOME/.local" ] || cp -a "$HOME/.local" "$backup/"
[ ! -e "$HOME/.zshrc" ] || cp -a "$HOME/.zshrc" "$backup/"
[ ! -e "$HOME/Pictures/Wallpapers/VoidSignal" ] || cp -a "$HOME/Pictures/Wallpapers/VoidSignal" "$backup/"
```

Copy the configs you want. Run these commands from the repository directory:

```sh
mkdir -p "$HOME/.config" "$HOME/.local" "$HOME/Pictures/Wallpapers"
cp -a .config/. "$HOME/.config/"
cp -a .local/. "$HOME/.local/"
cp -a Pictures/Wallpapers/VoidSignal "$HOME/Pictures/Wallpapers/"
chmod +x "$HOME/.local/bin/voidsignal-wallpaper-next" "$HOME/.local/bin/voidsignal-wallpaper-start"
```

If you want the included Zsh setup too, back up your current `.zshrc` first, then copy it separately:

```sh
cp -a .zshrc "$HOME/.zshrc"
```

> **Heads up:** That last command replaces your existing Zsh config. If you already have your own shell setup, don't run it as-is — merge the parts you want.

### Pick a Hyprland config

There are two examples in `.config/hypr/`:

- `hyprland.lua` — the main VOID//SIGNAL setup, using Hyprland's Lua configuration API.
- `hyprland.conf` — a smaller, traditional config.

Use the one your Hyprland installation is set up to load. They are alternatives; don't load both.

### Make it yours

Open `hyprland.lua` and check the application commands near the top:

```lua
local terminal = "ghostty"
local fileManager = "ghostty -e yazi"
local browser = "chrome"
local launcher = "rofi -show drun -show-icons"
local runner = "rofi -show run"
```

Change anything that doesn't match your system. Also review monitor settings, keyboard layout and startup commands. The `SUPER + Q` shortcut runs my optional `/usr/sbin/whatly` command; remove or replace it if you don't have it.

## Keybindings

These are from `hyprland.lua`. **SUPER** means the Windows/Super key.

### Apps and actions

| Shortcut | Action |
| --- | --- |
| `SUPER + ENTER` | Open Ghostty |
| `SUPER + E` | Open Yazi in Ghostty |
| `SUPER + B` | Open Chrome |
| `SUPER + Q` | Run optional `whatly` command |
| `SUPER + SPACE` | Rofi app launcher |
| `ALT + SPACE` | Rofi command runner |
| `SUPER + V` | Clipboard tool |
| `SUPER + P` | Select screenshot area with hyprsnap |
| `SUPER + Z` | Next wallpaper |
| `SUPER + ESC` | wlogout menu |
| `SUPER + C` | Close focused window |

### Windows and workspaces

| Shortcut | Action |
| --- | --- |
| `SUPER + A / D / W / S` | Focus left / right / up / down |
| `SUPER + SHIFT + A / D / W / S` | Move window |
| `SUPER + T` | Toggle floating |
| `SUPER + F` | Toggle maximised fullscreen |
| `SUPER + 1 ... 0` | Switch to workspaces 1–10 |
| `SUPER + SHIFT + 1 ... 0` | Move window to workspaces 1–10 |
| `SUPER + X` | Toggle the `magic` special workspace |
| `SUPER + SHIFT + X` | Move window to the `magic` special workspace |
| `SUPER + mouse wheel` | Move through existing workspaces |

Hold SUPER and drag with the left mouse button to move a window; use the right button to resize it. A three-finger horizontal swipe switches workspaces.

Volume, microphone, brightness and media keys are also mapped. They use `wpctl`, `brightnessctl` and `playerctl`.

## Wallpapers

The wallpaper collection lives at:

```text
~/Pictures/Wallpapers/VoidSignal
```

The two scripts in `.local/bin/` start the wallpaper daemon and cycle through PNG, JPG, JPEG and WebP images. The selected wallpaper is saved under your local state directory.

```sh
~/.local/bin/voidsignal-wallpaper-start
~/.local/bin/voidsignal-wallpaper-next
```

The Lua config starts the wallpaper script with Hyprland. If you're using the traditional config, add that startup command yourself after setting up awww.

## Where things live

```text
.config/
├── environment.d/
├── fastfetch/
├── ghostty/
├── gtk-3.0/
├── gtk-4.0/
├── hypr/
├── rofi/
├── waybar/
└── starship.toml
.local/
└── bin/
Pictures/
└── Wallpapers/
    └── VoidSignal/
assets/
└── voidsignal-banner.svg
.zshrc
README.md
```

## Notes

- This repo is a snapshot of my own desktop. Your hardware, display layout and installed applications may be different.
- Some commands and settings are personal; review them before copying.
- Theme, icon, font and wallpaper assets may have their own licences. Check their original sources before redistributing them.

---

<p align="center">
  Made by <a href="https://github.com/tuxsenpai">TuxSenpai</a>
  <br />
  <sub>Take what you like, change what you need, make it yours.</sub>
</p>
