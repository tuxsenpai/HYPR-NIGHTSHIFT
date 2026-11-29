![VOID//SIGNAL](assets/voidsignal-banner.svg)

# TUXSENPAI — VOID//SIGNAL

A personal Hyprland desktop setup. Dark colours, a few bright accents, and configs I actually use.

VOID//SIGNAL is where I keep my window-manager setup, Waybar, terminal and shell configs, small scripts, and wallpapers. It is a snapshot of my desktop rather than an installer or a ready-made distribution.

## What’s included

| Component | Config |
| --- | --- |
| Window manager | Hyprland (Lua config, plus a small `.conf` alternative) |
| Bar | Waybar |
| Terminal | Ghostty |
| Launcher | Rofi |
| Shell | Zsh with Starship |
| System info | Fastfetch |
| Wallpaper | awww |
| Notifications | mako |
| File manager | Yazi |
| Desktop theme | GTK 3 / GTK 4 |

The look uses a near-black base with cyan, violet and orange accents. Most of the setup is kept deliberately simple; the small details live in the configs.

## Preview

The banner is project artwork, not a desktop screenshot. I’ll add actual captures of the running setup here.

## Before copying anything

These are my own configs, so expect to make a few changes before using them:

- Check the monitor, keyboard layout and application commands in `.config/hypr/hyprland.lua`.
- The Lua config starts Waybar, mako, playerctld, the wallpaper script and cursor-clip. Remove any startup command for a tool you don't use.
- The `SUPER + Q` binding calls `whatly`; change or remove it if that command is not on your system.
- The included Zsh config is optional. Read it before replacing your existing `.zshrc`.
- Install the programs you need yourself. There is no installer and no package manager is run by this repository.

## Get the files

Clone the repository:

```zsh
git clone https://github.com/tuxsenpai/TUXSENPAI-VOID-SIGNAL.git
cd TUXSENPAI-VOID-SIGNAL
```

Back up your existing files before copying anything. For example:

```zsh
backup="$HOME/voidsignal-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"
[ ! -e "$HOME/.config" ] || cp -a "$HOME/.config" "$backup/"
[ ! -e "$HOME/.local" ] || cp -a "$HOME/.local" "$backup/"
[ ! -e "$HOME/.zshrc" ] || cp -a "$HOME/.zshrc" "$backup/"
[ ! -e "$HOME/Pictures/Wallpapers/VoidSignal" ] || cp -a "$HOME/Pictures/Wallpapers/VoidSignal" "$backup/"
```

Copy only the parts you want:

```zsh
mkdir -p "$HOME/.config" "$HOME/.local" "$HOME/Pictures/Wallpapers"
cp -a .config/. "$HOME/.config/"
cp -a .local/. "$HOME/.local/"
cp -a Pictures/Wallpapers/VoidSignal "$HOME/Pictures/Wallpapers/"
chmod +x "$HOME/.local/bin/voidsignal-wallpaper-start" "$HOME/.local/bin/voidsignal-wallpaper-next"
```

If you also want the shell setup, back up your current file first. This replaces it:

```zsh
cp -a .zshrc "$HOME/.zshrc"
```

## Hyprland configs

There are two alternatives in `.config/hypr/`:

- `hyprland.lua` is the main configuration used for VOID//SIGNAL.
- `hyprland.conf` is a smaller traditional config.

Use the format supported by your Hyprland setup. Don't load both at once. The two files are separate examples and their bindings are not identical.

## Wallpaper scripts

The collection is in `Pictures/Wallpapers/VoidSignal/`. The scripts in `.local/bin/` start awww and move to the next supported image. The selected image is stored in your user state directory.

```zsh
~/.local/bin/voidsignal-wallpaper-start
~/.local/bin/voidsignal-wallpaper-next
```

## Repository layout

```text
.config/
├── environment.d/
├── fastfetch/
├── ghostty/
├── gtk-3.0/
├── gtk-4.0/
├── hypr/
├── rofi/
├── starship.toml
└── waybar/
.local/bin/              Wallpaper scripts
Pictures/Wallpapers/     Wallpaper collection
assets/                  Project artwork
.zshrc                   Optional Zsh config
.gitignore
README.md
```

## A note on reuse

Feel free to take ideas or adapt the configs. Check the licences of bundled themes, fonts, icons and wallpapers at their original sources before redistributing those assets. Review the files before copying them onto your own system.

---

[GitHub profile](https://github.com/tuxsenpai)
