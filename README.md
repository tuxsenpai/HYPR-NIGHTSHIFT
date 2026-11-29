# TUXSENPAI — VOID//SIGNAL

A dark, minimal Linux desktop rice built around **Hyprland**.

Electric cyan, ultraviolet and orange accents over an Obsidian-dark base. VOID//SIGNAL is a personal desktop configuration that you can use as a starting point, customise, and make your own.

> **Important:** This repository contains configuration files, scripts and wallpapers. It is not an installer and it does not install system packages or configure your machine automatically. Read the notes below before copying anything.

## Preview

_Add your desktop screenshots here._

Suggested screenshots:
- Full desktop with Waybar visible
- Rofi application launcher
- Ghostty terminal and Starship prompt
- A few of the included wallpapers

## Features

- **Hyprland:** Lua-based configuration, animations, rounded corners, gaps, window rules and workspace controls
- **Waybar:** top panel with workspaces, clock, audio, network, CPU, memory and tray
- **Ghostty:** terminal appearance and shell integration
- **Zsh + Starship:** shell setup and prompt
- **Rofi:** application launcher and run prompt with VOID//SIGNAL themes
- **Fastfetch:** terminal system information and custom logo
- **Wallpapers:** included VOID//SIGNAL wallpaper collection
- **Wallpaper scripts:** start the wallpaper daemon and rotate through the collection
- **GTK settings:** dark desktop preferences

## Requirements

You need a working **Linux + Wayland + Hyprland** setup first.

### Main components

- Hyprland with support for the configuration format you choose
- Waybar
- Ghostty
- Rofi
- Zsh and Starship
- Fastfetch
- `awww` wallpaper daemon/client

### Utilities used by keybindings or startup

- `mako` — notifications
- `yazi` — terminal file manager
- `playerctl` / `playerctld` — media controls
- `wlogout` — logout and power menu
- `cursor-clip` — clipboard utility
- `hyprsnap` — screenshot/region capture command
- `brightnessctl` — brightness keys
- `wpctl` — audio controls (normally provided by WirePlumber)
- `chrome` — the browser command configured in the Lua file
- `whatly` — optional custom command currently bound to `SUPER + Q`

Some utilities are optional. If you do not use one, change or remove its keybinding/autostart entry before using the configuration. Your own browser, terminal, file manager and notification daemon may have different command names.

**No package-manager commands are provided here:** install the required components using the method appropriate for your Linux distribution.

## Installation

### 1. Clone the repository

```sh
git clone https://github.com/tuxsenpai/TUXSENPAI-VOID-SIGNAL.git
cd TUXSENPAI-VOID-SIGNAL
```

### 2. Back up your current configuration

Applying the files can replace files with matching names in your home directory. Back up your existing configuration before continuing.

For example:

```sh
backup="$HOME/voidsignal-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"
[ ! -e "$HOME/.config" ] || cp -a "$HOME/.config" "$backup/"
[ ! -e "$HOME/.local" ] || cp -a "$HOME/.local" "$backup/"
[ ! -e "$HOME/.zshrc" ] || cp -a "$HOME/.zshrc" "$backup/"
[ ! -e "$HOME/Pictures/Wallpapers/VoidSignal" ] || cp -a "$HOME/Pictures/Wallpapers/VoidSignal" "$backup/"
```

Keep the backup somewhere safe. The commands below copy the repository's configuration into your home directory and may overwrite matching files.

### 3. Copy the configuration

Run these commands from the cloned repository directory:

```sh
mkdir -p "$HOME/.config" "$HOME/.local" "$HOME/Pictures/Wallpapers"
cp -a .config/. "$HOME/.config/"
cp -a .local/. "$HOME/.local/"
cp -a Pictures/Wallpapers/VoidSignal "$HOME/Pictures/Wallpapers/"
cp -a .zshrc "$HOME/.zshrc"
chmod +x "$HOME/.local/bin/voidsignal-wallpaper-next" "$HOME/.local/bin/voidsignal-wallpaper-start"
```

If you do not want to replace your current Zsh setup, skip the `cp -a .zshrc "$HOME/.zshrc"` line and manually merge the settings you want.

### 4. Choose your Hyprland configuration

This repository includes two examples:

- `~/.config/hypr/hyprland.lua` — the main, feature-rich Lua configuration used by this rice. It uses the Hyprland Lua API.
- `~/.config/hypr/hyprland.conf` — a smaller, traditional Hyprland configuration example with a different and more limited set of keybindings.

Use the format supported and selected by your Hyprland setup. **Do not try to load both as if they were one configuration.** If your setup uses the Lua configuration, make sure Hyprland is configured to load that Lua entry point. If you use the traditional `hyprland.conf`, review its bindings separately; the keybind reference below describes the Lua configuration.

### 5. Review personal settings before logging in

Open `~/.config/hypr/hyprland.lua` and adjust the commands near the top:

```lua
local terminal = "ghostty"
local fileManager = "ghostty -e yazi"
local browser = "chrome"
local launcher = "rofi -show drun -show-icons"
local runner = "rofi -show run"
```

Change these values to applications installed on your system. Also review the `SUPER + Q` binding: it currently runs `/usr/sbin/whatly`, which is a personal/optional command and may not exist on your machine.

Check your monitor scaling, keyboard layout, autostart commands and any optional utilities. The Lua configuration currently sets a US keyboard layout and uses automatic monitor selection.

### 6. Wallpaper setup

The included wallpaper scripts expect this directory:

```text
~/Pictures/Wallpapers/VoidSignal
```

The installation commands above copy the included wallpaper folder to that location. The startup script launches `awww-daemon`, waits for it to respond, and applies the saved wallpaper (or the first available image). The next-wallpaper script cycles through PNG, JPG, JPEG and WebP images.

If you use the Lua configuration, wallpaper startup is already included in its Hyprland start hook. If you use the traditional `hyprland.conf`, add the wallpaper startup script to your own autostart section after installing and testing `awww`.

To test the scripts manually:

```sh
~/.local/bin/voidsignal-wallpaper-start
~/.local/bin/voidsignal-wallpaper-next
```

## Keybindings

The following reference is for **`hyprland.lua`**. `SUPER` means the Windows/Super key. These bindings can be changed in the `KEYBINDINGS` section of that file.

### Applications

| Shortcut | Action |
| --- | --- |
| `SUPER + ENTER` | Open Ghostty |
| `SUPER + E` | Open Yazi in Ghostty |
| `SUPER + B` | Open Chrome (change the browser command if needed) |
| `SUPER + Q` | Run `/usr/sbin/whatly` (optional custom command) |
| `SUPER + SPACE` | Open Rofi application launcher |
| `ALT + SPACE` | Open Rofi command runner |
| `SUPER + V` | Launch `cursor-clip` |
| `SUPER + P` | Capture an area with `hyprsnap` |
| `SUPER + Z` | Switch to the next wallpaper |
| `SUPER + ESC` | Open `wlogout` power menu |
| `SUPER + C` | Close the active window |

### Window management

| Shortcut | Action |
| --- | --- |
| `SUPER + A / D / W / S` | Move focus left / right / up / down |
| `SUPER + SHIFT + A / D / W / S` | Move the active window left / right / up / down |
| `SUPER + T` | Toggle floating mode |
| `SUPER + F` | Toggle maximised fullscreen |

### Workspaces

| Shortcut | Action |
| --- | --- |
| `SUPER + 1 ... 0` | Switch to workspaces 1–10 (`0` is workspace 10) |
| `SUPER + SHIFT + 1 ... 0` | Move the active window to workspaces 1–10 |
| `SUPER + X` | Toggle the `magic` special workspace |
| `SUPER + SHIFT + X` | Move the active window to the `magic` special workspace |
| `SUPER + mouse wheel` | Cycle through existing workspaces |

### Mouse and touchpad

| Shortcut / gesture | Action |
| --- | --- |
| `SUPER + left-click + drag` | Move a window |
| `SUPER + right-click + drag` | Resize a window |
| Three-finger horizontal swipe | Switch workspace |

### Media, audio and brightness keys

| Key | Action |
| --- | --- |
| Volume up / down | Change default output volume |
| Volume mute | Toggle output mute |
| Microphone mute | Toggle default input mute |
| Brightness up / down | Adjust screen brightness |
| Play / pause | Toggle media playback |
| Previous / next | Control media playback |

Media keys require `playerctl`; audio keys use `wpctl`; brightness keys use `brightnessctl`.

## What gets installed where?

The repository mirrors paths under your home directory:

| Repository path | Destination |
| --- | --- |
| `.config/hypr/` | `~/.config/hypr/` |
| `.config/waybar/` | `~/.config/waybar/` |
| `.config/ghostty/` | `~/.config/ghostty/` |
| `.config/rofi/` | `~/.config/rofi/` |
| `.config/fastfetch/` | `~/.config/fastfetch/` |
| `.config/starship.toml` | `~/.config/starship.toml` |
| `.local/bin/` | `~/.local/bin/` |
| `Pictures/Wallpapers/VoidSignal/` | `~/Pictures/Wallpapers/VoidSignal/` |
| `.zshrc` | `~/.zshrc` |

Other included GTK and environment settings are copied under their matching `~/.config` paths as well.

## Customisation

- **Colours and appearance:** edit the Hyprland, Waybar, Ghostty and Rofi configuration files under `~/.config`.
- **Keybindings:** edit the `KEYBINDINGS` section in `hyprland.lua`. Replace optional commands with applications available on your system.
- **Waybar:** change module order, clock format and styling in `waybar/config.jsonc` and `waybar/styles.css`.
- **Rofi:** choose or edit the theme files in `~/.config/rofi/`.
- **Wallpapers:** add your own PNG, JPG, JPEG or WebP images to `~/Pictures/Wallpapers/VoidSignal`.
- **Terminal and prompt:** customise `~/.config/ghostty/config.ghostty`, `~/.config/starship.toml` and `~/.zshrc`.

After changing Hyprland settings, reload or restart Hyprland as appropriate. Some environment and startup changes may require a full session restart.

## Troubleshooting

- **A keybinding does nothing:** check that its command is installed and available in `PATH`. The `whatly`, `hyprsnap` and `cursor-clip` commands are optional/personal utilities.
- **Browser or file manager does not open:** update the `browser` or `fileManager` variables near the top of `hyprland.lua`.
- **Wallpaper does not change:** confirm that `awww-daemon` is running, `awww query` responds, and images exist in `~/Pictures/Wallpapers/VoidSignal`.
- **Waybar does not appear:** check that Waybar is installed and inspect its config and style paths in the Lua autostart hook.
- **A copied config breaks your existing setup:** restore the backup you made before copying, then merge settings gradually.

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

## Credits and licensing

This is a personal configuration project. Configuration files, themes, fonts, icons and wallpaper artwork may have different authors and licenses. Check the original license and attribution requirements for each asset before redistributing it. Do not assume that every included wallpaper or third-party theme is covered by one common license.

---

Made by **TuxSenpai**. Make it yours.
