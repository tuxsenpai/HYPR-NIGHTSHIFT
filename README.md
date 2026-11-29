# TUXSENPAI — VOID//SIGNAL

Hey! This is my personal Linux desktop setup, built around **Hyprland**.

I wanted something dark and clean without making the desktop feel lifeless, so I went with an Obsidian-dark base and a few electric cyan, purple and orange accents. This repo is where I keep the configs, scripts and wallpapers that bring it together.

If you like the look, feel free to try it, change things around and make it your own. Just don't copy everything blindly — a few commands and app choices are specific to my setup.

## A look at the desktop

_Screenshots coming soon._

I'll add desktop, launcher and terminal screenshots here once I've got the shots I want.

## What's in here?

- **Hyprland** — my window manager setup, animations, gaps, window rules and keybindings
- **Waybar** — a top bar for workspaces, clock, audio, network and system usage
- **Ghostty** — terminal config
- **Zsh + Starship** — shell and prompt
- **Rofi** — app launcher and command runner, with the included themes
- **Fastfetch** — system info and logo
- **Wallpapers** — the VOID//SIGNAL wallpaper collection, plus scripts to switch between them
- **GTK settings** — dark theme preferences

## Before you start

You'll need a working **Linux + Wayland + Hyprland** desktop. This repo only provides my config files; it won't install packages or set up Hyprland for you.

The main things I use are:

- Hyprland
- Waybar
- Ghostty
- Rofi
- Zsh and Starship
- Fastfetch
- `awww` for wallpapers

A few keybindings and startup commands also use:

- `mako` for notifications
- `yazi` as the file manager
- `playerctl` / `playerctld` for media keys
- `wlogout` for the power menu
- `cursor-clip` for clipboard actions
- `hyprsnap` for area screenshots
- `brightnessctl` for screen brightness
- `wpctl` for audio controls
- `chrome` as the browser command
- `whatly` for one personal shortcut

You don't need every optional tool. If you don't use one, just change or remove the related line in the config. Install packages using whatever method makes sense for your distro — I'm keeping this repo package-manager independent.

## Getting it on your system

### 1. Grab the repo

```sh
git clone https://github.com/tuxsenpai/TUXSENPAI-VOID-SIGNAL.git
cd TUXSENPAI-VOID-SIGNAL
```

### 2. Back up your current configs

Please don't skip this if you already have a desktop setup you care about. Some files in this repo have the same names as files you may already use.

Here's a simple backup of the folders this rice touches:

```sh
backup="$HOME/voidsignal-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"
[ ! -e "$HOME/.config" ] || cp -a "$HOME/.config" "$backup/"
[ ! -e "$HOME/.local" ] || cp -a "$HOME/.local" "$backup/"
[ ! -e "$HOME/.zshrc" ] || cp -a "$HOME/.zshrc" "$backup/"
[ ! -e "$HOME/Pictures/Wallpapers/VoidSignal" ] || cp -a "$HOME/Pictures/Wallpapers/VoidSignal" "$backup/"
```

### 3. Copy the files

Run this from inside the cloned repo:

```sh
mkdir -p "$HOME/.config" "$HOME/.local" "$HOME/Pictures/Wallpapers"
cp -a .config/. "$HOME/.config/"
cp -a .local/. "$HOME/.local/"
cp -a Pictures/Wallpapers/VoidSignal "$HOME/Pictures/Wallpapers/"
cp -a .zshrc "$HOME/.zshrc"
chmod +x "$HOME/.local/bin/voidsignal-wallpaper-next" "$HOME/.local/bin/voidsignal-wallpaper-start"
```

That last `.zshrc` command replaces your current Zsh config. If you've already got your own setup, leave that line out and copy over only the bits you want.

### 4. Pick the Hyprland config you want to use

There are two config examples in the repo:

- `hyprland.lua` — this is the main config I use for VOID//SIGNAL. It uses Hyprland's Lua API.
- `hyprland.conf` — a smaller, traditional config with a separate, basic set of keybindings.

Use the one your Hyprland setup is actually loading. They are two alternatives, not files you should load together. The keybinding list below is for **`hyprland.lua`**.

### 5. Change my app choices to yours

Open `~/.config/hypr/hyprland.lua`. Near the top you'll find these:

```lua
local terminal = "ghostty"
local fileManager = "ghostty -e yazi"
local browser = "chrome"
local launcher = "rofi -show drun -show-icons"
local runner = "rofi -show run"
```

Swap the commands for the apps you actually have installed. Also check the `SUPER + Q` shortcut: it runs `/usr/sbin/whatly`, which is just a personal command on my machine. Remove it or point it somewhere useful on yours.

Have a look at the monitor, scaling, keyboard layout and autostart settings too. I've left the keyboard layout as US and the monitor on automatic detection, so you may want to change those.

## Keybindings

These are the shortcuts from my **Lua config**. `SUPER` is the Windows/Super key.

### Apps and actions

| Shortcut | What it does |
| --- | --- |
| `SUPER + ENTER` | Open Ghostty |
| `SUPER + E` | Open Yazi in Ghostty |
| `SUPER + B` | Open Chrome |
| `SUPER + Q` | Run my optional `whatly` command |
| `SUPER + SPACE` | Open the Rofi app launcher |
| `ALT + SPACE` | Open the Rofi command runner |
| `SUPER + V` | Launch `cursor-clip` |
| `SUPER + P` | Select an area with `hyprsnap` |
| `SUPER + Z` | Switch to the next wallpaper |
| `SUPER + ESC` | Open the `wlogout` menu |
| `SUPER + C` | Close the focused window |

### Windows

| Shortcut | What it does |
| --- | --- |
| `SUPER + A / D / W / S` | Focus the window left / right / up / down |
| `SUPER + SHIFT + A / D / W / S` | Move the window left / right / up / down |
| `SUPER + T` | Toggle floating mode |
| `SUPER + F` | Toggle maximised fullscreen |

### Workspaces

| Shortcut | What it does |
| --- | --- |
| `SUPER + 1 ... 0` | Switch to workspaces 1–10 (`0` is 10) |
| `SUPER + SHIFT + 1 ... 0` | Send the focused window to workspaces 1–10 |
| `SUPER + X` | Show or hide the `magic` special workspace |
| `SUPER + SHIFT + X` | Send the focused window to the `magic` special workspace |
| `SUPER + mouse wheel` | Move through existing workspaces |

### Mouse and touchpad

| Gesture | What it does |
| --- | --- |
| `SUPER + left-click + drag` | Move a window |
| `SUPER + right-click + drag` | Resize a window |
| Three-finger horizontal swipe | Switch workspace |

### Media and hardware keys

| Key | What it does |
| --- | --- |
| Volume up / down | Change output volume |
| Volume mute | Toggle output mute |
| Microphone mute | Toggle input mute |
| Brightness up / down | Change screen brightness |
| Play / pause | Toggle media playback |
| Previous / next | Change track |

Media controls need `playerctl`; audio controls use `wpctl`; brightness controls use `brightnessctl`.

## Wallpapers

The wallpaper scripts look here:

```text
~/Pictures/Wallpapers/VoidSignal
```

The copy step above puts the included collection there. The startup script starts `awww-daemon` and restores the last wallpaper if it can; otherwise it uses the first image it finds. The next script cycles through PNG, JPG, JPEG and WebP files.

You can try them manually:

```sh
~/.local/bin/voidsignal-wallpaper-start
~/.local/bin/voidsignal-wallpaper-next
```

If you're using my Lua config, wallpaper startup is already in the Hyprland start hook. With the traditional config, add the startup script to your own autostart after you've installed and tested `awww`.

## Making it yours

A few places to start:

- **Hyprland:** change colours, gaps, animations and shortcuts in `~/.config/hypr/hyprland.lua`.
- **Waybar:** edit `~/.config/waybar/config.jsonc` for modules and `styles.css` for appearance.
- **Rofi:** themes and launcher settings live in `~/.config/rofi/`.
- **Ghostty:** edit `~/.config/ghostty/config.ghostty`.
- **Starship:** edit `~/.config/starship.toml`.
- **Wallpapers:** drop your own PNG, JPG, JPEG or WebP images into the wallpaper folder.

After changing Hyprland settings, reload the config or restart your session if needed. Some environment and startup changes only take effect after logging in again.

## If something doesn't work

- **A shortcut does nothing?** Check that the command behind it is installed. Some commands, especially `whatly`, `hyprsnap` and `cursor-clip`, are personal extras.
- **Browser or file manager won't open?** Change the `browser` or `fileManager` command near the top of `hyprland.lua`.
- **Wallpaper stays the same?** Make sure `awww-daemon` is running, `awww query` works and the wallpaper folder has images in it.
- **Waybar is missing?** Check that Waybar is installed and that the config and CSS paths in the Lua startup hook are correct.
- **Something went wrong after copying?** Restore your backup and copy the configs over one at a time. That makes it much easier to find the problem.

## Folder layout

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

## A note about wallpapers and other assets

This is my personal config, but not every theme, icon, font or wallpaper in it was necessarily made by me. Assets can have their own licences and attribution rules, so please check those before reusing or redistributing them.

---

Made by **TuxSenpai**. Hope you enjoy it — and feel free to tweak it until it feels like yours.
