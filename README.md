# i3 config

My i3 rice for **Debian 13 (X11)**, set up on an ASUS TUF Gaming A15 (1920×1080): the look (i3, Polybar, rofi, picom, dunst, kitty, GTK/Qt theme, wallpaper) and the shortcuts, with the scripts they run. The colours follow the wallpaper.

## Layout

```
i3-config/
├── i3/           window manager + all shortcuts
├── polybar/      top bar
├── rofi/         launcher and menus
├── picom/        compositor (rounded corners, animations)
├── dunst/        notifications
├── kitty/        terminal
├── btop/         system monitor theme
├── fastfetch/
├── theme/        GTK 3/4, Qt (qt6ct), fonts, KDE colour scheme
├── scripts/      what the shortcuts run: screenshots, lock, menus, volume…
├── wallpaper/
├── icons/        notification icons
├── install.sh
└── README.md
```

## Install

```sh
git clone https://github.com/JovanEhren/dotfiles.git ~/i3-config
cd ~/i3-config
./install.sh -n     # dry run: shows what it would do
./install.sh
```

`install.sh` links the folders and scripts into place, so editing them later shows up in `git status`. Anything already in the way is moved to `~/.cache/dotfiles-backup/<time>/`, so nothing is lost.

Then log out and pick i3 at the login screen.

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
| `Win+Shift+S` / `Win+Shift+Alt+S` / `Win+S` | Area: the screen freezes and dims, drag a box (Esc cancels) |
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
| Media keys | Volume, mic mute, brightness, touchpad toggle, screen off |

## Requirements

```sh
sudo apt install i3 polybar picom rofi dunst kitty feh xss-lock dex brightnessctl \
  maim slop xclip jq autotiling copyq power-profiles-daemon mate-polkit \
  libnotify-bin x11-utils x11-xserver-utils xinput pulseaudio-utils network-manager \
  ffmpeg imagemagick bc upower btop fastfetch qt6ct \
  python3-pil python3-xlib python3-gi gir1.2-gtk-3.0
```

**Not in the repo** (get them separately):

- **Fonts:** JetBrainsMono, Iosevka and RobotoMono Nerd Fonts, plus Feather, in `~/.local/share/fonts` ([nerdfonts.com](https://www.nerdfonts.com/font-downloads)). They're 1.5 GB, too big for git.
- **[i3lock-color](https://github.com/Raymo111/i3lock-color)** at `~/.local/bin/i3lock-color` for the lock screen. Without it, `lock` falls back to plain i3lock.

## Hardware-specific bits

Change these for another machine:


- **Monitor names** `eDP` and `HDMI-A-0` in the `Win+N` / `Win+M` bindings (find yours with `xrandr`)
- **ASUS fan and battery scripts** (`asus_fan_listener`, `asus_fan_toggle`, `battery_listener`)
- **The battery path** used by `ac-nosleep` (`/sys/class/power_supply/ACAD`)
