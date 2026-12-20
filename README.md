# dotfiles: i3

My i3 window manager config for **Debian 13 (X11)**, set up on an ASUS TUF Gaming A15 (1920×1080).

This repo only holds the i3 config. The bar, menus, compositor and helper scripts it calls live outside it (see [Not included](#not-included)).

## Layout

```
dotfiles/
└── i3/
    └── config     → linked to ~/.config/i3/config
```

## Install

```sh
git clone https://github.com/<you>/dotfiles.git ~/dotfiles
mv ~/.config/i3 ~/.config/i3.bak 2>/dev/null   # keep any existing config
ln -s ~/dotfiles/i3 ~/.config/i3
i3-msg reload
```

Because `~/.config/i3` is a link into the repo, any edit to the config shows up in `git status` straight away.

## What it does

- **Gaps:** 8 px between windows, none at the screen edge
- **Borders:** 4 px. The focused window gets a lighter border (`#8087a8`). Borders hide when a window is alone on a workspace.
- **Spiral tiling:** each new window splits the focused one ([autotiling](https://github.com/nwg-piotr/autotiling))
- **Bar:** i3bar is hidden, [Polybar](https://github.com/polybar/polybar) is used instead
- **Floating windows:** Steam popups, pavucontrol, Qalculate, Picture-in-Picture, the network editor and the crop/screenshot tools all float
- **Power:** no screen blanking while plugged in. On battery the screen locks and turns off after 10 minutes, and it always locks before sleep.

## Keybindings

`Win` is the mod key.

### Apps

| Key | Action |
|---|---|
| `Win+Enter` / `Win+T` | Terminal (kitty) |
| `Win+Space` | App launcher (rofi) |
| `Win+W` | Firefox |
| `Win+D` | Brave |
| `Win+E` | Dolphin |
| `Win+C` | VSCodium |
| `Win+A` | Obsidian |
| `Win+Z` | btop |
| `Win+V` | Clipboard history |
| `Win+Shift+W` | Wallpaper picker |
| `Ctrl+Shift+Esc` | Task manager |
| `Win+R` | Clear RAM cache |

### Windows

| Key | Action |
|---|---|
| `Win+Q` / `Win+Shift+Q` | Close window |
| `Win+F` | Fullscreen |
| `Win+Shift+Space` | Toggle floating |
| `Win+J` / `Win+K` / `Win+;` | Focus left / down / right |
| `Win+Arrows` | Focus |
| `Win+Shift+J/K/L/;` / `Win+Shift+Arrows` | Move window |
| `Alt+Tab` / `Alt+Shift+Tab` | Cycle windows on this workspace |

### Workspaces

| Key | Action |
|---|---|
| `Win+1…0` | Go to workspace 1–10 |
| `Win+Alt+1…0` | Move window to workspace 1–10 and follow it |
| `Win+B` | Move workspace to the other monitor |
| `Win+N` / `Win+M` | Extend to HDMI / laptop screen only |

### Screenshots

| Key | Action |
|---|---|
| `Print` / `Ctrl+Print` | Whole screen |
| `Win+Shift+S` / `Win+S` | Area: the screen freezes and dims, drag a box |
| `Alt+Print` | Focused window |
| `Win+Alt+S` | Screenshot and recording menu |

Screenshots are saved to `~/Pictures/screenshots` and copied to the clipboard.

### System

| Key | Action |
|---|---|
| `Win+L` / `Win+I` | Lock screen |
| `Win+X` | Power menu |
| `Win+F1` / `F2` / `F3` | Power saver / balanced / performance |
| `Ctrl+F5` | Fan mode (ASUS) |
| `Win+Shift+C` | Reload i3 |
| `Win+Shift+R` | Restart i3 |
| `Win+Shift+E` | Exit i3 |
| Media keys | Volume, mic mute, brightness, touchpad toggle |

## Requirements

Debian packages the config calls:

```sh
sudo apt install i3 polybar picom rofi dunst kitty feh xss-lock dex brightnessctl \
  maim slop xclip jq autotiling copyq power-profiles-daemon mate-polkit
```

## Not included

The config calls these, but they aren't in this repo:

- **Scripts in `~/.local/bin/`:** `lock`, `shot`, `clip-menu`, `rofi-powermenu`, `rofi-tasks`, `rofi-screenshot`, `wallpaper-pick`, `alt-tab`, `start-dunst`, `copyq-start`, `ac-nosleep`, `drop-cache`, and the volume, brightness and fan helpers
- **Other configs:** Polybar (`~/.config/polybar/launch.sh`), rofi (`~/.config/rofi/main.rasi`) and picom

Without them, those keybindings and autostart lines do nothing. Everything else works on its own.

## Hardware-specific bits

Change these for another machine:

- **Monitor names** `eDP` and `HDMI-A-0` in the `Win+N` / `Win+M` bindings (find yours with `xrandr`)
- **ASUS fan and battery scripts** (`asus_fan_listener`, `asus_fan_toggle`, `battery_listener`)
- **The battery path** used by `ac-nosleep` (`/sys/class/power_supply/ACAD`)
