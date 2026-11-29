# TUXSENPAI — VOID//SIGNAL

A personal Linux desktop setup built around **Hyprland**.

VOID//SIGNAL is my take on a dark, minimal desktop: an Obsidian-like base, with electric cyan, ultraviolet and orange accents. The goal is a setup that feels clean and practical to use, while still having its own character.

This repository contains the configuration files, scripts and wallpapers I use to build that environment. It is a personal dotfiles project, not a one-click installer.

> **Platform:** Linux · Wayland · Hyprland  
> **Style:** Obsidian dark · Cyan · Ultraviolet · Orange

---

## Overview

The setup brings together:

| Component | Purpose |
| --- | --- |
| **Hyprland** | Window management, animations, rules and keybindings |
| **Waybar** | Workspaces, clock, media, network and system information |
| **Ghostty** | Terminal |
| **Rofi** | Application launcher and command runner |
| **Zsh + Starship** | Shell and prompt |
| **Fastfetch** | System information |
| **awww** | Wallpaper daemon and transitions |
| **GTK settings** | Dark application preferences |

The repository also includes wallpaper scripts and the VOID//SIGNAL wallpaper collection.

## Preview

Screenshots will be added here once the final desktop captures are ready.

## Requirements

You should already have a working **Linux + Wayland + Hyprland** session. This repository provides configuration; it does not install Hyprland, applications, fonts or system packages.

Main applications and tools used by the configuration:

- Hyprland, Waybar, Ghostty and Rofi
- Zsh and Starship
- Fastfetch and awww
- mako for notifications
- yazi as the file manager
- playerctl / playerctld for media controls
- wlogout for the power menu
- cursor-clip for clipboard actions
- hyprsnap for area screenshots
- brightnessctl for brightness controls
- wpctl for audio controls
- Chrome as the browser command
- whatly for one personal shortcut

Some of these are optional or specific to my machine. If you do not use a tool, change or remove the related command in the configuration. Install dependencies with the package manager and method supported by your own distribution.

## Installation

These steps copy the included configuration into your home directory. Review the files before applying them, especially if you already have a customized desktop.

### 1. Clone the repository

```sh
git clone https://github.com/tuxsenpai/TUXSENPAI-VOID-SIGNAL.git
cd TUXSENPAI-VOID-SIGNAL
```

### 2. Back up your current configuration

Do not skip this if you have an existing setup you want to keep.

```sh
backup="$HOME/voidsignal-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"
[ ! -e "$HOME/.config" ] || cp -a "$HOME/.config" "$backup/"
[ ! -e "$HOME/.local" ] || cp -a "$HOME/.local" "$backup/"
[ ! -e "$HOME/.zshrc" ] || cp -a "$HOME/.zshrc" "$backup/"
[ ! -e "$HOME/Pictures/Wallpapers/VoidSignal" ] || cp -a "$HOME/Pictures/Wallpapers/VoidSignal" "$backup/"
```

### 3. Copy the configuration

Run from the root of the cloned repository:

```sh
mkdir -p "$HOME/.config" "$HOME/.local" "$HOME/Pictures/Wallpapers"
cp -a .config/. "$HOME/.config/"
cp -a .local/. "$HOME/.local/"
cp -a Pictures/Wallpapers/VoidSignal "$HOME/Pictures/Wallpapers/"
cp -a .zshrc "$HOME/.zshrc"
chmod +x "$HOME/.local/bin/voidsignal-wallpaper-next" "$HOME/.local/bin/voidsignal-wallpaper-start"
```

**Note:** Copying `.zshrc` replaces your current Zsh configuration. If you already maintain your own shell setup, skip that command and merge only the settings you want.

### 4. Choose your Hyprland configuration

Two configuration examples are included:

- `hyprland.lua` — the main VOID//SIGNAL configuration, using Hyprland's Lua API.
- `hyprland.conf` — a smaller, traditional configuration with a separate basic set of keybindings.

They are alternatives. Use the one your Hyprland installation is configured to load; do not load both together. The keybindings below describe `hyprland.lua`.

### 5. Review machine-specific settings

Open `~/.config/hypr/hyprland.lua` and review the application commands near the top:

```lua
local terminal = "ghostty"
local fileManager = "ghostty -e yazi"
local browser = "chrome"
local launcher = "rofi -show drun -show-icons"
local runner = "rofi -show run"
```

Change these to match the applications installed on your system. Also review monitor settings, keyboard layout, startup commands and paths.

The `SUPER + Q` shortcut runs `/usr/sbin/whatly`, a personal command on my machine. Remove it or replace it if you do not have that command.

## Keybindings

The following shortcuts are from `hyprland.lua`. **SUPER** refers to the Windows/Super key.

### Applications and actions

| Shortcut | Action |
| --- | --- |
| `SUPER + ENTER` | Open Ghostty |
| `SUPER + E` | Open Yazi in Ghostty |
| `SUPER + B` | Open Chrome |
| `SUPER + Q` | Run the optional `whatly` command |
| `SUPER + SPACE` | Open the Rofi application launcher |
| `ALT + SPACE` | Open the Rofi command runner |
| `SUPER + V` | Launch `cursor-clip` |
| `SUPER + P` | Select an area with `hyprsnap` |
| `SUPER + Z` | Switch to the next wallpaper |
| `SUPER + ESC` | Open the `wlogout` menu |
| `SUPER + C` | Close the focused window |

### Window management

| Shortcut | Action |
| --- | --- |
| `SUPER + A / D / W / S` | Focus left / right / up / down |
| `SUPER + SHIFT + A / D / W / S` | Move the window left / right / up / down |
| `SUPER + T` | Toggle floating mode |
| `SUPER + F` | Toggle maximised fullscreen |

### Workspaces

| Shortcut | Action |
| --- | --- |
| `SUPER + 1 ... 0` | Switch to workspaces 1–10 (`0` is 10) |
| `SUPER + SHIFT + 1 ... 0` | Move the focused window to workspaces 1–10 |
| `SUPER + X` | Show or hide the `magic` special workspace |
| `SUPER + SHIFT + X` | Move the focused window to the `magic` special workspace |
| `SUPER + mouse wheel` | Move through existing workspaces |

### Mouse and touchpad

| Gesture | Action |
| --- | --- |
| `SUPER + left-click + drag` | Move a window |
| `SUPER + right-click + drag` | Resize a window |
| Three-finger horizontal swipe | Switch workspace |

### Media and hardware keys

| Key | Action |
| --- | --- |
| Volume up / down | Change output volume |
| Volume mute | Toggle output mute |
| Microphone mute | Toggle input mute |
| Brightness up / down | Adjust screen brightness |
| Play / pause | Toggle media playback |
| Previous / next | Change track |

Media controls use `playerctl`, audio controls use `wpctl`, and brightness controls use `brightnessctl`.

## Wallpapers

The included wallpaper scripts use:

```text
~/Pictures/Wallpapers/VoidSignal
```

The installation steps copy the collection to that location. The startup script launches `awww-daemon` and restores the last wallpaper when possible; otherwise, it selects the first image it finds. The next-wallpaper script cycles through PNG, JPG, JPEG and WebP files.

You can run the scripts manually:

```sh
~/.local/bin/voidsignal-wallpaper-start
~/.local/bin/voidsignal-wallpaper-next
```

The Lua configuration starts the wallpaper script with Hyprland. If you use the traditional configuration, add the startup command to your own autostart after installing and testing `awww`.

## Customization

The main places to make the setup your own:

- **Hyprland:** `~/.config/hypr/hyprland.lua` — colours, gaps, animations, rules and shortcuts.
- **Waybar:** `~/.config/waybar/config.jsonc` and `styles.css` — modules and appearance.
- **Rofi:** `~/.config/rofi/` — launcher settings and themes.
- **Ghostty:** `~/.config/ghostty/config.ghostty` — terminal appearance and behaviour.
- **Starship:** `~/.config/starship.toml` — shell prompt.
- **Wallpapers:** `~/Pictures/Wallpapers/VoidSignal` — add your own supported images.

Reload Hyprland or restart your session when a change requires it. Environment and startup changes may need a fresh login.

## Troubleshooting

- **A keybinding does nothing:** Check that its command is installed and available in your `PATH`. Some commands, including `whatly`, `hyprsnap` and `cursor-clip`, are personal extras.
- **The browser or file manager will not open:** Review the `browser` and `fileManager` commands near the top of `hyprland.lua`.
- **The wallpaper does not change:** Check that `awww-daemon` is running, `awww query` works and the wallpaper directory contains supported images.
- **Waybar does not start:** Confirm Waybar is installed and that the config and stylesheet paths in the Hyprland startup hook are correct.
- **The desktop behaves unexpectedly after copying:** Restore your backup and apply the configuration in smaller parts to identify the conflicting setting.

## Repository structure

```text
.config/
  environment.d/
  fastfetch/
  ghostty/
  gtk-3.0/
  gtk-4.0/
  hypr/
  rofi/
  waybar/
  starship.toml
.local/
  bin/
Pictures/
  Wallpapers/
    VoidSignal/
.zshrc
README.md
```

## Credits and asset notes

VOID//SIGNAL is my personal configuration, but not every theme, icon, font or wallpaper included here was necessarily created by me. Individual assets may have their own licences and attribution requirements. Please check the original source and its licence before reusing or redistributing them.

---

Made by **[TuxSenpai](https://github.com/tuxsenpai)**.

If you use this setup, feel free to adapt it to your workflow. Make it yours.
